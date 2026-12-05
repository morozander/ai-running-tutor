import type { MissingFact, OnboardingFieldsFragment } from "@/graphql/generated/graphql"
import { ROUTES } from "@/shared/config/routes"

/** The wizard's steps, in their fixed order. */
export const ONBOARDING_STEPS = [
  { id: "about-you", title: "About you", path: ROUTES.ONBOARDING_ABOUT_YOU },
  { id: "running-now", title: "Your running now", path: ROUTES.ONBOARDING_RUNNING_NOW },
  { id: "availability", title: "Availability", path: ROUTES.ONBOARDING_AVAILABILITY },
  { id: "health", title: "Health", path: ROUTES.ONBOARDING_HEALTH },
  { id: "goal", title: "Goal", path: ROUTES.ONBOARDING_GOAL },
  { id: "extras", title: "Optional extras", path: ROUTES.ONBOARDING_EXTRAS },
] as const

export type OnboardingStep = (typeof ONBOARDING_STEPS)[number]
export type OnboardingStepId = OnboardingStep["id"]

/** The step that asks for each required fact. The server decides which are missing. */
const STEP_ASKING: Record<MissingFact, OnboardingStepId> = {
  DATE_OF_BIRTH: "about-you",
  WEEKLY_VOLUME: "running-now",
  LONGEST_EASY_TIME: "running-now",
  AVAILABILITY: "availability",
  INJURY_HISTORY: "health",
  CURRENT_PAIN: "health",
  GOAL_TRACK: "goal",
  RACE_DISTANCE: "goal",
  TARGET_TIME: "goal",
}

/** The first step with a missing fact, or the last step once nothing is missing. */
function getResumeIndex(missingFacts: readonly MissingFact[]): number {
  const asking = new Set(missingFacts.map(fact => STEP_ASKING[fact]))
  const index = ONBOARDING_STEPS.findIndex(step => asking.has(step.id))
  return index === -1 ? ONBOARDING_STEPS.length - 1 : index
}

/**
 * Where a runner who is not through onboarding goes: `current` is the screen they are sent
 * to, and `open` lists every path they may stay on.
 */
export function getOnboardingScreens({ state, missingFacts }: Pick<OnboardingFieldsFragment, "state" | "missingFacts">): {
  current: string
  open: readonly string[]
} {
  if (state === "UNDER_18") return { current: ROUTES.ONBOARDING_UNDER_18, open: [ROUTES.ONBOARDING_UNDER_18] }
  if (state === "SHARP_PAIN") return { current: ROUTES.ONBOARDING_STOP, open: [ROUTES.ONBOARDING_STOP] }

  const resume = getResumeIndex(missingFacts)
  return { current: ONBOARDING_STEPS[resume].path, open: ONBOARDING_STEPS.slice(0, resume + 1).map(step => step.path) }
}

export const isOnboardingPath = (pathname: string) => pathname === ROUTES.ONBOARDING || pathname.startsWith(`${ROUTES.ONBOARDING}/`)
