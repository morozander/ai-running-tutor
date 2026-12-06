import Button from "@/components/ui/button"
import { OnboardingScreen } from "@/features/onboarding/components/onboarding-screen"
import { usePainStopped } from "@/features/onboarding/hooks/use-pain-stopped"

/** Takes the wizard's place while sharp pain is reported. It names no cause and clears nobody to run. */
export function StopScreen() {
  const { reportPainStopped, isReporting } = usePainStopped()

  return (
    <OnboardingScreen title="Stop running and see a clinician">
      <p>You reported sharp pain.</p>
      <Button className="w-full cursor-pointer" type="button" isLoading={isReporting} onClick={reportPainStopped}>
        {isReporting ? "Saving..." : "My pain has stopped"}
      </Button>
    </OnboardingScreen>
  )
}
