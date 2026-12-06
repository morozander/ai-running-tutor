import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"

/** "My pain has stopped". The answer updates `me`, and the onboarding gate moves the runner on. */
export function usePainStopped() {
  const [report, { loading }] = onboardingApi.useReportPainStopped()
  const handleFailure = useSaveFailure()

  const reportPainStopped = async () => {
    try {
      await report()
    } catch (error) {
      handleFailure(error)
    }
  }

  return { reportPainStopped, isReporting: loading }
}
