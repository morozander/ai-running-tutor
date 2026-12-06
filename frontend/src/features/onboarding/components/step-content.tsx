import type { ComponentType } from "react"

import { AboutYouForm } from "@/features/onboarding/components/about-you/about-you-form"
import { AvailabilityForm } from "@/features/onboarding/components/availability/availability-form"
import { ExtrasForm } from "@/features/onboarding/components/extras/extras-form"
import { GoalForm } from "@/features/onboarding/components/goal/goal-form"
import { HealthForm } from "@/features/onboarding/components/health/health-form"
import { RunningNowForm } from "@/features/onboarding/components/running-now/running-now-form"
import type { OnboardingStepId } from "@/features/onboarding/model/steps"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

export type StepContentProps = {
  onboarding: OnboardingFieldsFragment
  /** Called with the saved onboarding, to move on. */
  onSaved: (saved: OnboardingFieldsFragment) => void
}

function AboutYouStep(props: StepContentProps) {
  return <AboutYouForm {...props} submitLabel="Continue" />
}

function HealthStep(props: StepContentProps) {
  return <HealthForm {...props} submitLabel="Continue" />
}

/** What each step shows inside the wizard's frame. */
export const STEP_CONTENT: Record<OnboardingStepId, ComponentType<StepContentProps>> = {
  "about-you": AboutYouStep,
  "running-now": RunningNowForm,
  availability: AvailabilityForm,
  health: HealthStep,
  goal: GoalForm,
  extras: ExtrasForm,
}
