import type { ErrorLike } from "@apollo/client"
import useAuth from "@/context/auth-provider/use-auth"
import { meApi } from "@/features/user/api/me"
import type { MeQuery } from "@/graphql/generated/graphql"

type UseMeResult = {
  me: MeQuery["me"] | undefined
  error: ErrorLike | undefined
  isLoading: boolean
  refetch: () => void
}

export function useMe(): UseMeResult {
  const { isAuthenticated } = useAuth()
  const { data, error, loading, refetch } = meApi.useGetMe({ skip: !isAuthenticated })

  return {
    me: data?.me,
    error,
    isLoading: loading,
    // A failure shows up as `error`, so the promise has nothing to add.
    refetch: () => void refetch().catch(() => {}),
  }
}
