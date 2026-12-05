import { Navigate, Outlet, useLocation } from "react-router"

import Button from "@/components/ui/button"
import Loader from "@/components/ui/loader"
import { getOnboardingScreens, isOnboardingPath } from "@/features/onboarding/model/steps"
import { useMe } from "@/features/user"
import { ROUTES } from "@/shared/config/routes"

/**
 * Sits inside the auth guard. Until onboarding is complete every guarded route leads to
 * it, and afterwards its routes lead home.
 */
export function OnboardingGate() {
  const { me, error, isLoading, refetch } = useMe()
  const { pathname } = useLocation()

  if (!me) {
    if (!error || isLoading) return <Loader />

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
