import { useMutation } from "@apollo/client/react"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import type { ReportPainStoppedMutation, ReportPainStoppedMutationVariables } from "@/graphql/generated/graphql"
import { REPORT_PAIN_STOPPED } from "@/graphql/mutations/onboarding"

/** "My pain has stopped". The answer updates `me`, and the onboarding gate moves the runner on. */
export function usePainStopped() {
  const [report, { loading }] = useMutation<ReportPainStoppedMutation, ReportPainStoppedMutationVariables>(REPORT_PAIN_STOPPED)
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
