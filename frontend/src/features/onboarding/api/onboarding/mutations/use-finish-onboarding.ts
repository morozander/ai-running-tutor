import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const FINISH_ONBOARDING = graphql(`
  mutation FinishOnboarding {
    finishOnboarding {
      ...OnboardingFields
    }
  }
`)

export const useFinishOnboarding = () => useMutation(FINISH_ONBOARDING)
