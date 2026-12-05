import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';

describe('The Cognito webhook (e2e)', () => {
  let app: INestApplication;

  beforeAll(async () => {
    app = await startTestApp();
  });

  afterAll(async () => {
    await app?.close();
  });

  // The global exception filter speaks GraphQL; REST callers keep HTTP statuses.
  it('answers a bad secret with HTTP 401', async () => {
    const response = await request(app.getHttpServer())
      .post('/webhooks/cognito/user-confirmed')
      .set('x-webhook-secret', 'wrong')
      .send({ userId: 'someone', email: 'someone@example.com' });

    expect(response.status).toBe(401);
    expect(response.body).toMatchObject({ statusCode: 401, message: 'Invalid webhook secret' });
  });
});
