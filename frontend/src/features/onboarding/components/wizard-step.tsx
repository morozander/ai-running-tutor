import { useNavigate } from "react-router"

import { OnboardingScreen } from "@/features/onboarding/components/onboarding-screen"
import { STEP_CONTENT } from "@/features/onboarding/components/step-content"
import { StepSidebar, StepTop } from "@/features/onboarding/components/step-progress"
import { getOnboardingScreens, ONBOARDING_STEPS, type OnboardingStepId } from "@/features/onboarding/model/steps"
import { useMe } from "@/features/user"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

/** One step in the wizard's frame: where the runner is, how far is left, and the way back. */
export function WizardStep({ stepId }: { stepId: OnboardingStepId }) {
  const { me } = useMe()
  const navigate = useNavigate()

  // The onboarding gate renders no step before `me` has answered.
  if (!me) return null

  const index = ONBOARDING_STEPS.findIndex(step => step.id === stepId)
  const previous = ONBOARDING_STEPS[index - 1]
  const next = ONBOARDING_STEPS[index + 1]
  const Content = STEP_CONTENT[stepId]

  const goOn = (saved: OnboardingFieldsFragment) => {
    const isHeld = saved.state === "UNDER_18" || saved.state === "SHARP_PAIN"
    if (isHeld) navigate(getOnboardingScreens(saved).current)
    else if (next) navigate(next.path)
  }

  const total = ONBOARDING_STEPS.length

  return (
    <OnboardingScreen
      title={ONBOARDING_STEPS[index].title}
      eyebrow={`Step ${index + 1} of ${total}, ${total - index - 1} to go`}
      aside={<StepSidebar index={index} openPaths={getOnboardingScreens(me.onboarding).open} />}
      top={<StepTop index={index} onBack={previous && (() => navigate(previous.path))} />}
    >
      <Content key={stepId} onboarding={me.onboarding} onSaved={goOn} />
    </OnboardingScreen>
  )
}
