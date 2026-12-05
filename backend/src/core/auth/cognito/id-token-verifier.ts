import type { CognitoConfig } from '@config/cognito.config';
import { COGNITO_CONFIG_KEY } from '@config/cognito.config';
import type { FactoryProvider } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { JwtVerifier } from 'aws-jwt-verify';
import { assertStringEquals } from 'aws-jwt-verify/assert';
import { FetchError } from 'aws-jwt-verify/error';
import { type Fetcher, SimpleFetcher } from 'aws-jwt-verify/https';
import { SimpleJwksCache } from 'aws-jwt-verify/jwk';

export const ID_TOKEN_VERIFIER = Symbol('ID_TOKEN_VERIFIER');

const HTTP_FETCH_TIMEOUT_MS = 3000;

/**
 * aws-jwt-verify fetches over HTTPS only. An `http:` issuer can only come from an
 * explicit COGNITO_ISSUER override (cognito-local), so plain HTTP is served here.
 */
class JwksFetcher implements Fetcher {
  private readonly https = new SimpleFetcher();

  async fetch(uri: string): Promise<ArrayBuffer> {
    if (!uri.startsWith('http:')) {
      return this.https.fetch(uri);
    }
    try {
      const response = await fetch(uri, { signal: AbortSignal.timeout(HTTP_FETCH_TIMEOUT_MS) });
      if (!response.ok) {
        throw new Error(`Status code is ${response.status}, expected 200`);
      }
      return await response.arrayBuffer();
    } catch (error) {
      throw new FetchError(uri, error instanceof Error ? error.message : error);
    }
  }
}

/**
 * Verifies Cognito id tokens: RS256 signature against the issuer's JWKS, issuer,
 * expiry, audience = app client id and `token_use = id`.
 */
function createIdTokenVerifier(config: CognitoConfig) {
  return JwtVerifier.create(
    {
      issuer: config.issuer,
      audience: config.clientId,
      jwksUri: `${config.issuer}/.well-known/jwks.json`,
      customJwtCheck: ({ header, payload }) => {
        assertStringEquals('JWT signature algorithm', header.alg, 'RS256');
        assertStringEquals('token_use', payload.token_use, 'id');
      },
    },
    { jwksCache: new SimpleJwksCache({ fetcher: new JwksFetcher() }) },
  );
}

export type IdTokenVerifier = ReturnType<typeof createIdTokenVerifier>;

/** `null` when Cognito is not configured: the app still boots, auth fails. */
export const idTokenVerifierProvider: FactoryProvider<IdTokenVerifier | null> = {
  provide: ID_TOKEN_VERIFIER,
  inject: [ConfigService],
  useFactory: (configService: ConfigService) => {
    const config = configService.get<CognitoConfig>(COGNITO_CONFIG_KEY);
    return config?.userPoolId && config.clientId ? createIdTokenVerifier(config) : null;
  },
};
