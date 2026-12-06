import { ApolloServerPluginLandingPageLocalDefault } from '@apollo/server/plugin/landingPage/default';
import { GraphQLExceptionFilter } from '@core/exceptions/graphql-exception.filter';
import { withoutVariableValues } from '@core/exceptions/without-variable-values';
import { ApolloDriver, type ApolloDriverConfig } from '@nestjs/apollo';
import { Module } from '@nestjs/common';
import { APP_FILTER } from '@nestjs/core';
import { GraphQLModule } from '@nestjs/graphql';

@Module({
  imports: [
    GraphQLModule.forRoot<ApolloDriverConfig>({
      driver: ApolloDriver,
      autoSchemaFile: '/tmp/schema.graphql',
      sortSchema: true,
      path: 'api/v1',
      playground: false, // Disable old playground, use Apollo Sandbox instead
      // A domain exception thrown by a field resolver keeps its code too.
      fieldResolverEnhancers: ['filters'],
      introspection: process.env.NODE_ENV !== 'production',
      plugins: [ApolloServerPluginLandingPageLocalDefault()],

      // Context setup for auth
      context: ({ req, res }: { req: Request; res: Response }) => ({
        req,
        res,
      }),

      // Lambda optimization: disable subscriptions
      // subscriptions: false,

      // Error shape clients rely on: `extensions.code` is the contract. A guard's own
      // `code` (e.g. TOKEN_EXPIRED) wins over the generic one derived from the status.
      // `field` names the input at fault, when a validation error has one.
      formatError: (error) => {
        const originalError = error.extensions?.originalError as
          | { code?: string; message: string; category?: string; statusCode?: number }
          | undefined;

        return {
          message: originalError?.message || withoutVariableValues(error.message),
          path: error.path,
          extensions: {
            code: originalError?.code || error.extensions?.code || 'INTERNAL_SERVER_ERROR',
            category: originalError?.category,
            statusCode: originalError?.statusCode || error.extensions?.statusCode || 500,
            field: error.extensions?.field,
          },
        };
      },
    }),
  ],
  providers: [{ provide: APP_FILTER, useClass: GraphQLExceptionFilter }],
})
export class GraphqlModule {}
