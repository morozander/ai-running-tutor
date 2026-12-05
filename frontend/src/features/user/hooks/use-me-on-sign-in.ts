import { useApolloClient } from "@apollo/client/react"
import { Hub } from "aws-amplify/utils"
import { useEffect } from "react"

import type { MeQuery, MeQueryVariables } from "@/graphql/generated/graphql"
import { FIND_MY_USER } from "@/graphql/queries/user"

/**
 * Asks the API who the account is right after every sign-in, wherever the user
 * lands: that request is what creates the account's user row (ADR 0001).
 * It goes to the network, so an earlier session's cached answer never stands in.
 */
export function useMeOnSignIn(): void {
  const client = useApolloClient()

  useEffect(
    () =>
      Hub.listen("auth", ({ payload }) => {
        if (payload.event !== "signedIn") return

        client.query<MeQuery, MeQueryVariables>({ query: FIND_MY_USER, fetchPolicy: "network-only" }).catch(() => {
          // Nothing to add here: the link chain ends the session on an auth
          // rejection, and a screen that needs the account reports its own error.
        })
      }),
    [client],
  )
}
