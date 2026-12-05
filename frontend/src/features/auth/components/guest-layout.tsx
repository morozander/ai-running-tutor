import { useState } from "react"
import { Navigate, Outlet, useLocation } from "react-router"

import Loader from "@/components/ui/loader"
import useAuth from "@/context/auth-provider/use-auth"
import { type PendingAccount, PendingAccountContext } from "@/features/auth/hooks/pending-account"
import { getRedirectPath } from "@/features/auth/model/redirect"

export function GuestLayout() {
  const { isAuthenticated, isLoading } = useAuth()
  const { state } = useLocation()
  const [pendingAccount, setPendingAccount] = useState<PendingAccount>()

  if (isLoading) {
    return <Loader />
  }

  if (isAuthenticated) {
    return <Navigate to={getRedirectPath(state)} replace />
  }

  return (
    <PendingAccountContext value={{ pendingAccount, setPendingAccount }}>
      <Outlet />
    </PendingAccountContext>
  )
}
