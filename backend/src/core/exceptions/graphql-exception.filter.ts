import { type ArgumentsHost, Catch, HttpException, HttpStatus, Logger } from '@nestjs/common';
import { BaseExceptionFilter } from '@nestjs/core';
import { GqlArgumentsHost, type GqlContextType } from '@nestjs/graphql';
import { GraphQLError } from 'graphql';
import { TokenRejectedException } from '../auth/exceptions/token-rejected.exception';
import { DomainException, DomainValidationException } from './domain.exceptions';
import { redactEmails } from './redact-emails';

/**
 * Global exception filter
 *
 * GraphQL: domain exceptions keep their code, HTTP exceptions are left to the
 * module's `formatError`, and anything else is logged and answered with a generic
 * error. Email addresses are masked in what this filter answers and logs.
 * REST (webhooks): Nest's default handling.
 */
@Catch()
export class GraphQLExceptionFilter extends BaseExceptionFilter {
  private readonly logger = new Logger(GraphQLExceptionFilter.name);

  override catch(exception: unknown, host: ArgumentsHost): Error | undefined {
    if (host.getType<GqlContextType>() !== 'graphql') {
      super.catch(exception, host);
      return undefined;
    }

    // The raising site logs what matters about a domain exception.
    if (exception instanceof DomainException) {
      return new GraphQLError(redactEmails(exception.message), {
        extensions: {
          code: exception.code,
          statusCode: exception.statusCode,
          ...(exception instanceof DomainValidationException && { field: exception.field }),
        },
      });
    }

    const fieldName = GqlArgumentsHost.create(host).getInfo()?.fieldName ?? 'unknown';

    if (exception instanceof HttpException) {
      const status = exception.getStatus();
      // The guard logs each token it rejects.
      if (!(exception instanceof TokenRejectedException)) {
        this.logger.warn(
          `HTTP exception in ${fieldName}: ${redactEmails(exception.message)} [${status}]`,
        );
      }
      return exception;
    }

    const error = exception instanceof Error ? exception : new Error(String(exception));
    this.logger.error(
      `Unhandled exception in ${fieldName}: ${redactEmails(error.message)}`,
      error.stack && redactEmails(error.stack),
    );

    return new GraphQLError('Internal server error', {
      extensions: { code: 'INTERNAL_SERVER_ERROR', statusCode: HttpStatus.INTERNAL_SERVER_ERROR },
    });
  }
}
