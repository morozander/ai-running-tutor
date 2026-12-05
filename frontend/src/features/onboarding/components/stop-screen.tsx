import { OnboardingScreen } from "@/features/onboarding/components/onboarding-screen"

/** Takes the wizard's place while sharp pain is reported. It names no cause and clears nobody to run. */
export function StopScreen() {
  return (
    <OnboardingScreen title="Stop running and see a clinician">
      <p>You reported sharp pain.</p>
    </OnboardingScreen>
  )
}
