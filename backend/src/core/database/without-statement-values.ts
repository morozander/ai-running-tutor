import { DriverException } from '@mikro-orm/core';

/**
 * The message of a driver exception quotes the whole statement, values included.
 * Where those are health facts, throw what this returns instead: it names the
 * failure without them, so it is safe to log and to record on a span.
 */
export function withoutStatementValues(error: unknown): unknown {
  if (!(error instanceof DriverException)) return error;

  const { name, code, constraint } = error as DriverException & { constraint?: string };
  return new Error(
    `Database statement failed: ${name} (SQLSTATE ${code}, constraint ${constraint ?? 'none'})`,
  );
}
