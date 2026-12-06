import { InMemoryCache } from "@apollo/client/cache"
import { ApolloClient } from "@apollo/client/core"
import { CombinedGraphQLErrors } from "@apollo/client/errors"
import { ApolloLink } from "@apollo/client/link"
import { SetContextLink } from "@apollo/client/link/context"
import { ErrorLink } from "@apollo/client/link/error"
import { HttpLink } from "@apollo/client/link/http"
import { fetchAuthSession, signOut } from "aws-amplify/auth"
import { Hub } from "aws-amplify/utils"
import { from, of } from "rxjs"
import { mergeMap, tap } from "rxjs/operators"

import { notifySessionEnded } from "@/context/auth-provider/session-ended"
import { env } from "@/shared/config/env"

const httpLink = new HttpLink({
  uri: env.VITE_APP_API_URL,
})

// The API accepts the Cognito id token only. Amplify serves it from cache and
// refreshes an expired one itself.
const authLink = new SetContextLink(async prevContext => {
  const session = await fetchAuthSession()
  const token = session.tokens?.idToken?.toString()

  return {
    ...prevContext,
    headers: {
      ...prevContext.headers,
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
    },
  }
})

const AUTH_ERROR_CODES = new Set<unknown>(["TOKEN_NOT_PROVIDED", "TOKEN_EXPIRED", "TOKEN_INVALID", "UNAUTHENTICATED"])

type ErrorCodeCarrier = { extensions?: Record<string, unknown> }

const authErrorCode = (errors: ReadonlyArray<ErrorCodeCarrier> | undefined) =>
  errors?.map(error => error.extensions?.code).find(code => AUTH_ERROR_CODES.has(code))

// Fire and forget: AuthProvider hears Amplify's "signedOut" and the guard redirects. The toast says why.
const endSession = () => {
  notifySessionEnded()
  void signOut()
}

// An expired token gets one forced refresh and replay; every other auth rejection
// ends the session. Network errors are not GraphQL errors, so they never do.
const errorLink = new ErrorLink(({ error, result, forward, operation }) => {
  if (!CombinedGraphQLErrors.is(error)) return

  const code = authErrorCode(error.errors)
  if (!code) return

  if (code !== "TOKEN_EXPIRED") {
    endSession()
    return
  }

  return from(fetchAuthSession({ forceRefresh: true })).pipe(
    mergeMap(session => {
      if (!session.tokens?.idToken) {
        endSession()
        // Nothing to replay with: hand the caller the original rejection.
        return of(result as ApolloLink.Result)
      }
      return forward(operation).pipe(
        tap(result => {
          if (authErrorCode(result.errors)) endSession()
        }),
      )
    }),
  )
})

const client = new ApolloClient({
  link: ApolloLink.from([errorLink, authLink, httpLink]),
  cache: new InMemoryCache({
    typePolicies: {
      // Only ever the signed-in account's own, and it has no id: one entry, so a
      // mutation's answer is what `me` reads next.
      Onboarding: { keyFields: [] },
    },
  }),
})

// Nothing one account was told may answer for the next one.
Hub.listen("auth", ({ payload }) => {
  if (payload.event === "signedOut") void client.clearStore()
})

export default client
