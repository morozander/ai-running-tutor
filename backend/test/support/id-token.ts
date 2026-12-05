import { createSign, generateKeyPairSync } from 'node:crypto';

export const TEST_REGION = 'eu-central-1';
export const TEST_USER_POOL_ID = 'eu-central-1_TestPool';
export const TEST_CLIENT_ID = 'test-client-id';

const TEST_ISSUER = `https://cognito-idp.${TEST_REGION}.amazonaws.com/${TEST_USER_POOL_ID}`;
const KEY_ID = 'test-key';

const keyPair = generateKeyPairSync('rsa', { modulusLength: 2048 });
const foreignKeyPair = generateKeyPairSync('rsa', { modulusLength: 2048 });

/** The public half of the signing key, in the shape the issuer's JWKS endpoint serves. */
const { n, e } = keyPair.publicKey.export({ format: 'jwk' }) as { n: string; e: string };
export const testJwks = { keys: [{ kty: 'RSA', kid: KEY_ID, alg: 'RS256', use: 'sig', n, e }] };

const encode = (value: object): string => Buffer.from(JSON.stringify(value)).toString('base64url');

/** An id token as Cognito issues it. `claims` overrides single claims. */
export function signIdToken(
  claims: Record<string, unknown> = {},
  options: { foreignKey?: boolean } = {},
): string {
  const now = Math.floor(Date.now() / 1000);
  const body = [
    encode({ alg: 'RS256', typ: 'JWT', kid: KEY_ID }),
    encode({
      iss: TEST_ISSUER,
      aud: TEST_CLIENT_ID,
      token_use: 'id',
      iat: now,
      exp: now + 3600,
      ...claims,
    }),
  ].join('.');

  const { privateKey } = options.foreignKey ? foreignKeyPair : keyPair;
  const signature = createSign('RSA-SHA256').update(body).sign(privateKey, 'base64url');

  return `${body}.${signature}`;
}
