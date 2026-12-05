import { Navigate, Outlet, useLocation } from "react-router"

import Button from "@/components/ui/button"
import Loader from "@/components/ui/loader"
import useAuth from "@/context/auth-provider/use-auth"
import { getOnboardingScreens, isOnboardingPath } from "@/features/onboarding/model/steps"
import { useMe } from "@/features/user"
import { ROUTES } from "@/shared/config/routes"

type OnboardingGateProps = {
  /** A page anyone may read stays open when the API cannot say who the runner is. */
  isPublicPage?: boolean
}

/**
 * Wraps every page but the auth ones, which send a signed-in visitor on to a wrapped one.
 * Until onboarding is complete a signed-in runner is led to it from all of them, and
 * afterwards its routes lead home. A signed-out visitor passes: they are not asked who
 * they are, and what needs an account is the auth guard's to refuse.
 */
export function OnboardingGate({ isPublicPage = false }: OnboardingGateProps) {
  const { isAuthenticated, isLoading: isCheckingSession } = useAuth()
  const { me, error, isLoading, refetch } = useMe()
  const { pathname } = useLocation()

  if (isCheckingSession) return <Loader />
  if (!isAuthenticated) return <Outlet />

  if (!me) {
    if (!error || isLoading) return <Loader />
    if (isPublicPage) return <Outlet />

    return (
      <section className="mx-auto flex w-full max-w-md flex-col items-start gap-4 p-4">
        <p role="alert">We couldn't load your account.</p>
        <Button className="cursor-pointer" type="button" onClick={refetch}>
          Try again
        </Button>
      </section>
    )
  }

  if (me.onboarding.state === "COMPLETE") {
    return isOnboardingPath(pathname) ? <Navigate to={ROUTES.DASHBOARD} replace /> : <Outlet />
  }

  const { current, open } = getOnboardingScreens(me.onboarding)
  return open.includes(pathname) ? <Outlet /> : <Navigate to={current} replace />
}
