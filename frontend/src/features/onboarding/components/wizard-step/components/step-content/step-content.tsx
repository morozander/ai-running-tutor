import type { ComponentType } from "react"

import { AboutYouForm } from "@/features/onboarding/components/about-you-form/about-you-form"
import { AvailabilityForm } from "@/features/onboarding/components/wizard-step/components/step-content/components/availability-form/availability-form"
import { ExtrasForm } from "@/features/onboarding/components/wizard-step/components/step-content/components/extras-form/extras-form"
import { GoalForm } from "@/features/onboarding/components/wizard-step/components/step-content/components/goal-form/goal-form"
import { HealthForm } from "@/features/onboarding/components/wizard-step/components/step-content/components/health-form/health-form"
import { RunningNowForm } from "@/features/onboarding/components/wizard-step/components/step-content/components/running-now-form/running-now-form"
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
