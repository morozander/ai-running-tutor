import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const REPORT_PAIN_STOPPED = graphql(`
  mutation ReportPainStopped {
    reportPainStopped {
      ...OnboardingFields
    }
  }
`)

export const useReportPainStopped = () => useMutation(REPORT_PAIN_STOPPED)
