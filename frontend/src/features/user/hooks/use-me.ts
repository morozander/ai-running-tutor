import type { ErrorLike } from "@apollo/client"
import { useQuery } from "@apollo/client/react"

import useAuth from "@/context/auth-provider/use-auth"
import type { MeQuery, MeQueryVariables } from "@/graphql/generated/graphql"
import { FIND_MY_USER } from "@/graphql/queries/user"

export type UseMeResult = {
  me: MeQuery["me"] | undefined
  error: ErrorLike | undefined
  isLoading: boolean
  refetch: () => void
}

export function useMe(): UseMeResult {
  const { isAuthenticated } = useAuth()
  const { data, error, loading, refetch } = useQuery<MeQuery, MeQueryVariables>(FIND_MY_USER, { skip: !isAuthenticated })

  return {
    me: data?.me,
    error,
    isLoading: loading,
    // A failure shows up as `error`, so the promise has nothing to add.
    refetch: () => void refetch().catch(() => {}),
  }
}
