import re
from dataclasses import dataclass


@dataclass
class ColumnMapping:
    """Связь исходного столбца с целевым столбцом."""

    source_table: str
    source_column: str
    target_column: str
    transform_rule: str
    expression_sql: str


@dataclass
class ParsedLineage:
    """Происхождение данных для одной инструкции SQL."""

    statement_type: str
    target_table: str
    transform_type: str
    source_tables: list[str]
    column_mappings: list[ColumnMapping]
    ctes: list[str]


@dataclass(frozen=True)
class _Token:
    text: str
    kind: str
    start: int
    end: int


@dataclass
class _Query:
    tables: list[str]
    outputs: list[tuple[str, str, str, list[tuple[str, str]]]]
    aggregate: bool = False
    join: bool = False
    where: bool = False


@dataclass
class _Relation:
    names: tuple[tuple[str, ...], ...]
    table: str = ""
    query: _Query | None = None


_LEXEME = re.compile(
    r"(?P<word>[^\W\d][\w$]*)|"
    r"(?P<number>\d+(?:\.\d+)?(?:[eE][+-]?\d+)?)|"
    r"(?P<symbol>::|[^\s])",
    re.UNICODE,
)
_DOLLAR = re.compile(r"\$(?:[^\W\d]\w*)?\$")
_COMMENT_MARKER = re.compile(r"/\*|\*/")
_MASK = {"regexp_replace", "md5", "sha256", "encode", "overlay"}
_AGGREGATE = {"sum", "count", "avg", "min", "max", "array_agg", "string_agg"}
_CLAUSES = {
    "where", "group", "having", "window", "order", "limit", "offset", "fetch",
    "for", "union", "intersect", "except", "returning",
}
_RELATION_KEYWORDS = _CLAUSES | {
    "as", "join", "inner", "left", "right", "full", "cross", "natural", "outer",
    "on", "using", "tablesample", "with",
}
_EXPRESSION_KEYWORDS = {
    "all", "and", "any", "as", "asc", "at", "between", "both", "case", "collate",
    "current_date", "current_time", "current_timestamp", "current_user", "desc",
    "distinct", "else", "end", "escape", "false", "filter", "first", "following",
    "from", "in", "is", "last", "leading", "like", "ilike", "localtime",
    "localtimestamp", "not", "null", "nulls", "or", "order", "over", "partition",
    "preceding", "range", "row", "rows", "then", "time", "trailing", "true",
    "unbounded", "when", "where", "within", "zone",
}


def _lex(sql: str) -> tuple[str, list[_Token]]:
    """Заменяет комментарии пробелами и выделяет токены с их позициями."""
    cleaned = list(sql)
    tokens = []
    pos = 0
    while pos < len(sql):
        start = pos
        char = sql[pos]
        if char.isspace():
            pos += 1
            continue
        if sql.startswith("--", pos):
            while pos < len(sql) and sql[pos] not in "\r\n":
                pos += 1
            cleaned[start:pos] = " " * (pos - start)
            continue
        if sql.startswith("/*", pos):
            depth = 1
            pos += 2
            for marker in _COMMENT_MARKER.finditer(sql, pos):
                depth += 1 if marker.group() == "/*" else -1
                if depth == 0:
                    pos = marker.end()
                    break
            else:
                pos = len(sql)
            cleaned[start:pos] = [
                c if c in "\r\n" else " " for c in sql[start:pos]
            ]
            continue

        escape_string = char in "Ee" and sql.startswith("'", pos + 1)
        if char in "'\"" or escape_string:
            quote = "'" if escape_string else char
            pos += 2 if escape_string else 1
            while pos < len(sql):
                if escape_string and sql[pos] == "\\":
                    pos = min(pos + 2, len(sql))
                    continue
                if sql[pos] == quote:
                    pos += 1
                    if pos == len(sql) or sql[pos] != quote:
                        break
                pos += 1
            kind = "quoted" if quote == '"' else "string"
        elif char == "$" and (delimiter := _DOLLAR.match(sql, pos)):
            closing = sql.find(delimiter.group(), delimiter.end())
            pos = len(sql) if closing < 0 else closing + len(delimiter.group())
            kind = "string"
        else:
            match = _LEXEME.match(sql, pos)
            if match is None:
                pos += 1
                continue
            pos = match.end()
            kind = match.lastgroup or "symbol"
        tokens.append(_Token(sql[start:pos], kind, start, pos))
    return "".join(cleaned), tokens


def _key(token: _Token) -> str:
    """Возвращает ключевое слово или знак пунктуации."""
    return token.text.lower() if token.kind in {"word", "symbol"} else ""


def _at(tokens: list[_Token], index: int) -> str:
    return _key(tokens[index]) if 0 <= index < len(tokens) else ""


def _identifier(token: _Token) -> bool:
    return token.kind in {"word", "quoted"}


def _name(token: _Token) -> str:
    if token.kind == "quoted":
        return token.text[1:-1].replace('""', '"')
    return token.text.lower()


def _path(tokens: list[_Token], pos: int) -> tuple[tuple[str, ...], int]:
    if pos >= len(tokens) or not _identifier(tokens[pos]):
        return (), pos
    parts = [_name(tokens[pos])]
    pos += 1
    while _at(tokens, pos) == "." and pos + 1 < len(tokens):
        if not _identifier(tokens[pos + 1]):
            break
        parts.append(_name(tokens[pos + 1]))
        pos += 2
    return tuple(parts), pos


def _top_level(tokens: list[_Token]):
    """Перечисляет позиции вне круглых и квадратных скобок."""
    depth = 0
    for index, token in enumerate(tokens):
        key = _key(token)
        if depth == 0:
            yield index
        if key in {"(", "["}:
            depth += 1
        elif key in {")", "]"}:
            depth = max(0, depth - 1)


def _split(tokens: list[_Token], separator: str) -> list[list[_Token]]:
    parts = []
    start = 0
    for index in _top_level(tokens):
        if _at(tokens, index) == separator:
            parts.append(tokens[start:index])
            start = index + 1
    parts.append(tokens[start:])
    return parts


def _parenthesized(
    tokens: list[_Token], pos: int
) -> tuple[list[_Token], int]:
    """Возвращает содержимое скобок и позицию после закрывающей скобки."""
    if _at(tokens, pos) != "(":
        return [], pos
    depth = 1
    for end in range(pos + 1, len(tokens)):
        key = _at(tokens, end)
        if key == "(":
            depth += 1
        elif key == ")":
            depth -= 1
            if depth == 0:
                return tokens[pos + 1:end], end + 1
    return [], pos


def _columns(tokens: list[_Token]) -> list[str]:
    return [
        _name(part[0])
        for part in _split(tokens, ",")
        if part and _identifier(part[0])
    ]


def _unique(values):
    """Сохраняет порядок первого появления элементов."""
    return list(dict.fromkeys(values))


def _calls(tokens: list[_Token]) -> set[str]:
    return {
        _name(token)
        for index, token in enumerate(tokens[:-1])
        if _identifier(token) and _at(tokens, index + 1) == "("
    }


def _rule(tokens: list[_Token]) -> str:
    calls = _calls(tokens)
    if calls & _MASK or (
        "left" in calls and any(token.text == "'***'" for token in tokens)
    ):
        return "MASK"
    if calls & _AGGREGATE:
        return "AGGREGATE"
    if calls & {"coalesce", "nullif"}:
        return "COALESCE"
    if "cast" in calls or any(_key(token) == "::" for token in tokens):
        return "CAST"
    direct = tokens
    if _at(tokens, 0) == "trim":
        inner, end = _parenthesized(tokens, 1)
        if end == len(tokens):
            direct = inner
    path, end = _path(direct, 0)
    return "DIRECT" if path and end == len(direct) else "EXPRESSION"


def _resolve(path: tuple[str, ...], relations: list[_Relation]) -> list[tuple[str, str]]:
    column = path[-1]
    if len(path) > 1:
        candidates = [relation for relation in relations if path[:-1] in relation.names]
    else:
        candidates = [
            relation for relation in relations
            if relation.table or (
                relation.query is not None
                and any(output[0] == column for output in relation.query.outputs)
            )
        ]
    if len(candidates) != 1:
        return []
    relation = candidates[0]
    if relation.table:
        return [(relation.table, column)]
    if relation.query is None:
        return []
    return _unique(
        reference
        for name, _, _, references in relation.query.outputs
        if name == column
        for reference in references
    )


def _references(tokens: list[_Token], relations: list[_Relation]) -> list[tuple[str, str]]:
    references = []
    pos = 0
    while pos < len(tokens):
        path, end = _path(tokens, pos)
        if not path:
            pos += 1
            continue
        previous = _at(tokens, pos - 1)
        following = _at(tokens, end)
        if (
            following != "("
            and previous not in {"::", "as", "collate"}
            and (len(path) > 1 or _at(tokens, pos) not in _EXPRESSION_KEYWORDS)
        ):
            references.extend(_resolve(path, relations))
        pos = end
    return _unique(references)


def _projection(tokens: list[_Token]) -> tuple[list[_Token], str]:
    for index in _top_level(tokens):
        if (
            _at(tokens, index) == "as"
            and index + 2 == len(tokens)
            and _identifier(tokens[index + 1])
        ):
            return tokens[:index], _name(tokens[index + 1])
    path, end = _path(tokens, 0)
    return tokens, path[-1] if path and end == len(tokens) else ""


class _Parser:
    """Разбирает поддерживаемые инструкции и хранит области видимости CTE."""

    def __init__(self, sql: str, schema: str):
        self.sql = sql
        self.schema = schema
        self.cte_names: list[str] = []

    def _table(self, path: tuple[str, ...]) -> str:
        return ".".join(path if len(path) > 1 else (self.schema, *path))

    def _with(
        self, tokens: list[_Token], scope: dict[str, _Query]
    ) -> tuple[list[_Token], list[str]]:
        if _at(tokens, 0) != "with":
            return tokens, []
        recursive = _at(tokens, 1) == "recursive"
        pos = 2 if recursive else 1
        tables = []
        while pos < len(tokens) and _identifier(tokens[pos]):
            name = _name(tokens[pos])
            pos += 1
            column_tokens, pos = _parenthesized(tokens, pos)
            if _at(tokens, pos) != "as":
                return [], tables
            pos += 1
            if _at(tokens, pos) == "not":
                pos += 1
            if _at(tokens, pos) == "materialized":
                pos += 1
            body, end = _parenthesized(tokens, pos)
            if end == pos:
                return [], tables
            self.cte_names.append(name)
            if recursive:
                scope[name] = _Query([], [])
            query = self._query(body, scope, _columns(column_tokens))
            scope[name] = query or _Query([], [])
            if query:
                tables.extend(query.tables)
            pos = end
            if _at(tokens, pos) != ",":
                return tokens[pos:], tables
            pos += 1
        return [], tables

    def _relations(
        self, tokens: list[_Token], scope: dict[str, _Query]
    ) -> tuple[list[_Relation], list[str]]:
        relations = []
        tables = []
        for index in _top_level(tokens):
            if _at(tokens, index) not in {"from", "join", ","}:
                continue
            pos = index + 1
            while _at(tokens, pos) in {"only", "lateral"}:
                pos += 1
            path, end = _path(tokens, pos)
            table = ""
            query = None
            if path:
                if _at(tokens, end) == "(":
                    continue
                if len(path) == 1 and path[0] in scope:
                    query = scope[path[0]]
                else:
                    table = self._table(path)
                    tables.append(table)
            else:
                body, end = _parenthesized(tokens, pos)
                if end == pos:
                    continue
                query = self._query(body, scope)
            if query is not None:
                tables.extend(query.tables)
            if _at(tokens, end) == "as":
                end += 1
            if (
                end < len(tokens)
                and _identifier(tokens[end])
                and _at(tokens, end) not in _RELATION_KEYWORDS
            ):
                names = ((_name(tokens[end]),),)
            else:
                names = _unique((path, path[-1:])) if path else ()
            relations.append(_Relation(tuple(names), table, query))
        return relations, tables

    def _query(
        self,
        tokens: list[_Token],
        inherited: dict[str, _Query],
        columns: list[str] | None = None,
    ) -> _Query | None:
        scope = inherited.copy()
        tokens, tables = self._with(tokens, scope)
        if _at(tokens, 0) != "select":
            return None
        boundaries = [
            index for index in _top_level(tokens)
            if _at(tokens, index) in {"union", "intersect", "except"}
        ]
        if boundaries:
            end = boundaries[0]
            start = end + 1
            if _at(tokens, start) in {"all", "distinct"}:
                start += 1
            left = self._query(tokens[:end], scope, columns)
            right = self._query(tokens[start:], scope)
            if left is None:
                return None
            left.tables = _unique(tables + left.tables + (right.tables if right else []))
            if right is not None:
                left.aggregate |= right.aggregate
                left.join |= right.join
                left.where |= right.where
                for index, (name, rule, expression, references) in enumerate(left.outputs):
                    if index < len(right.outputs):
                        sources = right.outputs[index][3]
                        left.outputs[index] = (
                            name, rule, expression, _unique(references + sources)
                        )
            return left

        top = list(_top_level(tokens))
        start = 1
        if _at(tokens, start) in {"all", "distinct"}:
            start += 1
            if _at(tokens, start) == "on":
                _, start = _parenthesized(tokens, start + 1)
        projection_end = next(
            (index for index in top if _at(tokens, index) in _CLAUSES | {"from"}),
            len(tokens),
        )
        relation_end = next(
            (index for index in top if index > projection_end and _at(tokens, index) in _CLAUSES),
            len(tokens),
        )
        relation_tokens = (
            tokens[projection_end:relation_end]
            if _at(tokens, projection_end) == "from" else []
        )
        relations, physical = self._relations(relation_tokens, scope)
        tables.extend(physical)
        outputs = []
        for index, part in enumerate(_split(tokens[start:projection_end], ",")):
            expression, name = _projection(part)
            if not expression:
                continue
            if columns and index < len(columns):
                name = columns[index]
            expression_sql = self.sql[expression[0].start:expression[-1].end]
            outputs.append((
                name, _rule(expression), expression_sql, _references(expression, relations)
            ))

        return _Query(
            _unique(tables),
            outputs,
            aggregate=bool(_calls(tokens) & _AGGREGATE) or any(
                _at(tokens, index) == "group" and _at(tokens, index + 1) == "by"
                for index in top
            ),
            join=any(_at(tokens, index) == "join" for index in top),
            where=any(_at(tokens, index) == "where" for index in top),
        )

    def statement(self, tokens: list[_Token]) -> ParsedLineage | None:
        """Извлекает цель, тип преобразования и связи столбцов."""
        self.cte_names = []
        scope: dict[str, _Query] = {}
        tokens, leading_tables = self._with(tokens, scope)
        first = _at(tokens, 0)
        pos = 1
        if first == "insert" and _at(tokens, pos) == "into":
            statement_type = "INSERT"
            pos += 1
        elif first == "create":
            if [_at(tokens, pos + i) for i in range(2)] == ["or", "replace"]:
                pos += 2
            kind = _at(tokens, pos)
            pos += 1
            if kind == "view":
                statement_type = "CREATE_VIEW"
            elif kind == "materialized" and _at(tokens, pos) == "view":
                statement_type = "CREATE_MATERIALIZED_VIEW"
                pos += 1
            elif kind == "table":
                statement_type = "CREATE_TABLE_AS"
            else:
                return None
            if [_at(tokens, pos + i) for i in range(3)] == ["if", "not", "exists"]:
                pos += 3
        else:
            return None

        target, pos = _path(tokens, pos)
        if not target:
            return None
        column_tokens, pos = _parenthesized(tokens, pos)
        if first == "create":
            if _at(tokens, pos) != "as":
                return None
            pos += 1
        query = self._query(tokens[pos:], scope, _columns(column_tokens))
        if query is None:
            return None

        if statement_type == "CREATE_VIEW":
            transform_type = "VIEW"
        elif statement_type == "CREATE_MATERIALIZED_VIEW":
            transform_type = "MATVIEW"
        elif query.aggregate:
            transform_type = "AGGREGATE"
        elif query.join:
            transform_type = "JOIN"
        elif query.where:
            transform_type = "FILTER"
        else:
            transform_type = "TRANSFORM"

        mappings = [
            ColumnMapping(table, column, target_column, rule, expression)
            for target_column, rule, expression, references in query.outputs
            for table, column in references
        ]
        return ParsedLineage(
            statement_type,
            self._table(target),
            transform_type,
            _unique(leading_tables + query.tables),
            mappings,
            _unique(self.cte_names),
        )


def parse_sql_lineage(sql: str, default_schema: str = "demo_dwh") -> list[ParsedLineage]:
    """Возвращает происхождение данных для поддерживаемых инструкций PostgreSQL."""
    cleaned, tokens = _lex(sql)
    parser = _Parser(cleaned, default_schema)
    results = []
    for statement in _split(tokens, ";"):
        parsed = parser.statement(statement)
        if parsed is not None:
            results.append(parsed)
    return results