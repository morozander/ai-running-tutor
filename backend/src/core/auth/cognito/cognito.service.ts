import { Inject, Injectable, InternalServerErrorException, Logger } from '@nestjs/common';
import { ID_TOKEN_VERIFIER, type IdTokenVerifier } from './id-token-verifier';

export type CognitoUserPayload = {
  sub: string;
  email: string;
  emailVerified: boolean;
  firstName?: string;
  lastName?: string;
  username: string;
  groups: string[];
};

type CognitoIdTokenClaims = {
  sub: string;
  email: string;
  email_verified?: boolean;
  given_name?: string;
  family_name?: string;
  'cognito:username': string;
  'cognito:groups'?: string[];
};

/**
 * Service for AWS Cognito Auth operations
 *
 * Verifies id tokens and normalizes their claims.
 */
@Injectable()
export class CognitoService {
  private readonly logger = new Logger(CognitoService.name);

  constructor(@Inject(ID_TOKEN_VERIFIER) private readonly verifier: IdTokenVerifier | null) {
    if (!verifier) {
      this.logger.warn('Cognito configuration not found. Auth will not work.');
    }
  }

  /**
   * Validate a Cognito id token
   *
   * @throws aws-jwt-verify errors when the token (or fetching the signing keys) fails
   */
  async validateToken(token: string): Promise<CognitoUserPayload> {
    if (!this.verifier) {
      throw new InternalServerErrorException('Authentication is not configured');
    }

    const claims = (await this.verifier.verify(token)) as unknown as CognitoIdTokenClaims;

    return {
      sub: claims.sub,
      email: claims.email,
      emailVerified: claims.email_verified || false,
      firstName: claims.given_name,
      lastName: claims.family_name,
      username: claims['cognito:username'],
      groups: claims['cognito:groups'] || [],
    };
  }
}
