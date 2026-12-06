import { redactSqlLiterals } from '../redact-sql';

describe('redactSqlLiterals', () => {
  it('replaces dates, text and numbers, and keeps names and placeholders', () => {
    const statement = `insert into "runner_profiles" ("id", "date_of_birth", "note", "bpm") values ('0b6e', '1990-05-17', E'o\\'brien''s knee', 172) returning "u0"."id", $1`;

    expect(redactSqlLiterals(statement)).toBe(
      `insert into "runner_profiles" ("id", "date_of_birth", "note", "bpm") values (?, ?, ?, ?) returning "u0"."id", $1`,
    );
  });

  it('replaces booleans too, and keeps the words where they are names', () => {
    const statement = `update "runner_profiles" set "has_heart_rate_monitor" = true, "is_false" = FALSE, "true" = false where "u0"."true_up" is null`;

    expect(redactSqlLiterals(statement)).toBe(
      `update "runner_profiles" set "has_heart_rate_monitor" = ?, "is_false" = ?, "true" = ? where "u0"."true_up" is null`,
    );
  });
});
