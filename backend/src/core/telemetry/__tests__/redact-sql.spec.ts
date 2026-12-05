import { redactSqlLiterals } from '../redact-sql';

describe('redactSqlLiterals', () => {
  it('replaces dates, text and numbers, and keeps names and placeholders', () => {
    const statement = `insert into "runner_profiles" ("id", "date_of_birth", "note", "bpm") values ('0b6e', '1990-05-17', E'o\\'brien''s knee', 172) returning "u0"."id", $1`;

    expect(redactSqlLiterals(statement)).toBe(
      `insert into "runner_profiles" ("id", "date_of_birth", "note", "bpm") values (?, ?, ?, ?) returning "u0"."id", $1`,
    );
  });
});
