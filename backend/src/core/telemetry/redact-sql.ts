/**
 * A quoted literal (plain or `E'...'`), or a number or boolean that is not part of a name
 * or `$1`.
 */
const SQL_LITERAL =
  /\bE'(?:\\[\s\S]|''|[^'\\])*'|'(?:''|[^'])*'|(?<![\w$."])(?:\d+(?:\.\d+)?|true|false)(?![\w"])/gi;

/**
 * A statement with its values replaced by `?`. The ORM writes values into the SQL it
 * sends, and they include health facts, which stay out of traces.
 */
export function redactSqlLiterals(sql: string): string {
  return sql.replace(SQL_LITERAL, '?');
}
