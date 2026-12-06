import type { RouteObject } from "react-router"

import { StopScreen } from "@/features/onboarding/components/stop-screen"
import { Under18Screen } from "@/features/onboarding/components/under-18-screen"
import { WizardStep } from "@/features/onboarding/components/wizard-step/wizard-step"
import { ONBOARDING_STEPS } from "@/features/onboarding/model/steps"
import { ROUTES } from "@/shared/config/routes"

/** To be nested inside the onboarding gate, which decides who sees which of them. */
export const onboardingRoutes: RouteObject[] = [
  // The gate always sends this one on, to the step that needs an answer.
  { path: ROUTES.ONBOARDING, element: null },
  ...ONBOARDING_STEPS.map(step => ({ path: step.path, element: <WizardStep key={step.id} stepId={step.id} /> })),
  { path: ROUTES.ONBOARDING_UNDER_18, Component: Under18Screen },
  { path: ROUTES.ONBOARDING_STOP, Component: StopScreen },
]
