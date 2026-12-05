import { ID_TOKEN_VERIFIER, type IdTokenVerifier } from '@core/auth/cognito/id-token-verifier';
import type { INestApplication } from '@nestjs/common';
import { Test } from '@nestjs/testing';
import { buildValidationPipe } from '@shared/http/validation-pipe';
import { migrateTestDatabase } from './database';
import { TEST_CLIENT_ID, TEST_REGION, TEST_USER_POOL_ID, testJwks } from './id-token';

/** The whole application on db-test, trusting tokens from `signIdToken`. */
export async function startTestApp(): Promise<INestApplication> {
  process.env.AWS_REGION = TEST_REGION;
  process.env.COGNITO_USER_POOL_ID = TEST_USER_POOL_ID;
  process.env.COGNITO_CLIENT_ID = TEST_CLIENT_ID;
  process.env.COGNITO_ISSUER = '';

  await migrateTestDatabase();

  const { AppModule } = await import('../../src/app.module');
  const moduleFixture = await Test.createTestingModule({ imports: [AppModule] }).compile();
  const app = moduleFixture.createNestApplication();
  app.useGlobalPipes(buildValidationPipe());
  await app.init();

  // Hand the verifier the public key, so no request leaves the test.
  app.get<IdTokenVerifier>(ID_TOKEN_VERIFIER).cacheJwks(testJwks);

  return app;
}
