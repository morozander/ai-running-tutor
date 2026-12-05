import { Navigate, Outlet, useLocation } from "react-router"

import Loader from "@/components/ui/loader"
import useAuth from "@/context/auth-provider/use-auth"
import type { RedirectState } from "@/features/auth/model/redirect"
import { ROUTES } from "@/shared/config/routes"

export function AuthGuard() {
  const { isAuthenticated, isLoading } = useAuth()
  const { pathname, search, hash } = useLocation()

  if (isLoading) {
    return <Loader />
  }

  if (!isAuthenticated) {
    const state: RedirectState = { redirect: `${pathname}${search}${hash}` }
    return <Navigate to={ROUTES.SIGN_IN} state={state} replace />
  }

  return <Outlet />
}
