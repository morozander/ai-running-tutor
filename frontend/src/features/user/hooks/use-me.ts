import type { ErrorLike } from "@apollo/client"
import { useQuery } from "@apollo/client/react"

import type { MeQuery, MeQueryVariables } from "@/graphql/generated/graphql"
import { FIND_MY_USER } from "@/graphql/queries/user"

export type UseMeResult = {
  me: MeQuery["me"] | undefined
  error: ErrorLike | undefined
  isLoading: boolean
}

export function useMe(): UseMeResult {
  const { data, error, loading } = useQuery<MeQuery, MeQueryVariables>(FIND_MY_USER)

  return { me: data?.me, error, isLoading: loading }
}
