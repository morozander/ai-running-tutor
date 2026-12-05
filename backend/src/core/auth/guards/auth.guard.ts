import { UserRole } from '@modules/domain/user/entities/user.entity';
import {
  type CanActivate,
  type ExecutionContext,
  ForbiddenException,
  Injectable,
  Logger,
} from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { GqlExecutionContext } from '@nestjs/graphql';
import {
  FetchError,
  JwksValidationError,
  JwtBaseError,
  JwtExpiredError,
} from 'aws-jwt-verify/error';
import { CognitoService, type CognitoUserPayload } from '../cognito/cognito.service';
import type { CurrentUserPayload } from '../decorators/current-user.decorator';
import { ROLES_KEY } from '../decorators/roles.decorator';
import { TokenRejectedException } from '../exceptions/token-rejected.exception';

/**
 * Guard that validates Cognito id tokens
 *
 * Extracts the token from the Authorization header and validates it.
 * On success, attaches the user payload to the request.
 * Rejects with a `TokenRejectedException` carrying a distinct code per cause.
 */
@Injectable()
export class AuthGuard implements CanActivate {
  // Set to true to disable auth (for development)
  private readonly isDisabled = false;
  private readonly logger = new Logger(AuthGuard.name);

  constructor(
    private readonly cognitoService: CognitoService,
    private readonly reflector: Reflector,
  ) {}

  async canActivate(context: ExecutionContext): Promise<boolean> {
    if (this.isDisabled) {
      return true;
    }

    const request = this.getRequest(context);

    const authHeader = request.headers.authorization || request.headers.Authorization;
    if (!authHeader) {
      this.logger.log('Rejected a request without a token');
      throw new TokenRejectedException('TOKEN_NOT_PROVIDED');
    }

    const cognitoPayload = await this.verifyToken(this.extractToken(authHeader));
    const role = this.mapCognitoGroupToRole(cognitoPayload.groups);

    // Validate role-based access if @Roles() decorator is used
    this.validateRoles(context, role);

    const payload: CurrentUserPayload = {
      userId: cognitoPayload.sub,
      email: cognitoPayload.email,
      role,
    };

    request.user = payload;
    return true;
  }

  /**
   * Extract token from Authorization header
   */
  private extractToken(authHeader: string): string {
    const [type, token] = authHeader.split(' ');

    if (type !== 'Bearer' || !token) {
      this.logger.warn('Rejected a malformed authorization header');
      throw new TokenRejectedException('TOKEN_INVALID');
    }

    return token;
  }

  private async verifyToken(token: string): Promise<CognitoUserPayload> {
    try {
      return await this.cognitoService.validateToken(token);
    } catch (error) {
      if (error instanceof JwtExpiredError) {
        this.logger.log('Rejected an expired token');
        throw new TokenRejectedException('TOKEN_EXPIRED');
      }
      // Failing to load the signing keys says nothing about the token: surface it
      // as a server error, so clients don't sign people out over an outage.
      if (
        error instanceof JwtBaseError &&
        !(error instanceof FetchError) &&
        !(error instanceof JwksValidationError)
      ) {
        this.logger.warn(`Rejected an invalid token: ${error.message}`);
        throw new TokenRejectedException('TOKEN_INVALID');
      }
      throw error;
    }
  }

  /**
   * Map Cognito groups to application roles
   */
  private mapCognitoGroupToRole(groups: string[]): UserRole {
    // Check for admin group first
    if (groups.includes('Admin') || groups.includes('admin') || groups.includes('ADMIN')) {
      return UserRole.ADMIN;
    }

    // Default to user
    return UserRole.USER;
  }

  /**
   * Validate that user has required role
   */
  private validateRoles(context: ExecutionContext, userRole: UserRole): void {
    const requiredRoles = this.reflector.getAllAndOverride<UserRole[]>(ROLES_KEY, [
      context.getHandler(),
      context.getClass(),
    ]);

    if (!requiredRoles || requiredRoles.length === 0) {
      return; // No role restriction
    }

    if (!requiredRoles.includes(userRole)) {
      // Authenticated but not allowed: not an auth code, or clients would sign out.
      throw new ForbiddenException('Insufficient permissions');
    }
  }

  /**
   * Get request object from context (handles both REST and GraphQL)
   */
  private getRequest(context: ExecutionContext) {
    const type = context.getType<string>();

    if (type === 'graphql') {
      const ctx = GqlExecutionContext.create(context);
      return ctx.getContext().req;
    }

    // REST context
    return context.switchToHttp().getRequest();
  }
}
