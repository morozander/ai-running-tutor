import { type ArgumentsHost, Logger } from '@nestjs/common';
import type { GraphQLError } from 'graphql';
import { DomainValidationException } from '../domain.exceptions';
import { GraphQLExceptionFilter } from '../graphql-exception.filter';

describe('GraphQLExceptionFilter', () => {
  describe('catch', () => {
    const graphqlHost = {
      getType: () => 'graphql',
      getArgs: () => [undefined, {}, {}, { fieldName: 'me' }],
    } as unknown as ArgumentsHost;

    it('logs an unexpected error without the email addresses in it', () => {
      const log = jest.spyOn(Logger.prototype, 'error').mockImplementation(() => {});

      new GraphQLExceptionFilter().catch(
        new Error("insert failed: Key (email)=(o'brien+run@example.co.uk) is taken"),
        graphqlHost,
      );

      const logged = log.mock.calls[0]?.join('\n');
      expect(logged).toContain('insert failed: Key (email)=([email]) is taken');
      expect(logged).not.toContain('example.co.uk');
      log.mockRestore();
    });

    it('names the field at fault in a validation error', () => {
      const answer = new GraphQLExceptionFilter().catch(
        new DomainValidationException('Date of birth must be a date', 'dateOfBirth'),
        graphqlHost,
      );

      expect((answer as GraphQLError).extensions).toEqual({
        code: 'DOMAIN_VALIDATION_ERROR',
        statusCode: 400,
        field: 'dateOfBirth',
      });
    });
  });
});
