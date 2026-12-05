/**
 * Jest test setup file
 * Runs before each test file
 */

// Increase timeout for integration tests
jest.setTimeout(30000);

// Mock environment variables for tests
process.env.NODE_ENV = 'test';
// Matches the `db-test` service in docker-compose.yaml (host port 5433).
process.env.RDS_DATABASE_HOST = 'localhost';
process.env.RDS_DATABASE_PORT = '5433';
process.env.RDS_DATABASE_USERNAME = 'postgres';
process.env.RDS_DATABASE_PASSWORD = 'postgres';
// A run beside others names its own database, so they don't share rows or migrations.
process.env.RDS_DATABASE_NAME ||= 'app_database_test';
process.env.LOG_LEVEL = 'error';

// Suppress console output during tests (optional)
// Uncomment if you want cleaner test output
// global.console = {
//   ...console,
//   log: jest.fn(),
//   debug: jest.fn(),
//   info: jest.fn(),
//   warn: jest.fn(),
// };
