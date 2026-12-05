import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';

describe('API schema (e2e)', () => {
  let app: INestApplication;

  beforeAll(async () => {
    app = await startTestApp();
  });

  afterAll(async () => {
    await app?.close();
  });

  // Clients sign up and sign in against Cognito; the API offers no second auth path.
  it.each([
    'login',
    'refreshToken',
    'registerUser',
    'confirmRegistration',
    'resendVerificationCode',
  ])('has no %s mutation', async (mutation) => {
    const response = await request(app.getHttpServer())
      .post('/api/v1')
      .send({ query: '{ __schema { mutationType { fields { name } } } }' });

    const names = response.body.data.__schema.mutationType.fields.map(
      (field: { name: string }) => field.name,
    );
    expect(names).not.toContain(mutation);
  });
});
