import { MikroORM } from '@mikro-orm/postgresql';
import config from '../../mikro-orm.config';

/** Brings the db-test database up to the committed migrations (a no-op when current). */
export async function migrateTestDatabase(): Promise<void> {
  // db-test is a plain local Postgres, so the CLI config's SSL options are dropped.
  const orm = await MikroORM.init({
    ...config,
    driverOptions: {},
    // Never write a snapshot file into the source tree from a test run.
    migrations: { ...config.migrations, snapshot: false },
  });
  try {
    const connection = orm.em.getConnection();
    // Test files start together: one migrates while the others wait their turn.
    await connection.transactional(async (lock) => {
      await connection.execute(
        "select pg_advisory_xact_lock(hashtext('test-migrations'))",
        [],
        'run',
        lock,
      );
      await orm.getMigrator().up();
    });
  } finally {
    await orm.close();
  }
}
