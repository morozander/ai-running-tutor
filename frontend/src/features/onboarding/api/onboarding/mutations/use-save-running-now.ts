import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const SAVE_RUNNING_NOW = graphql(`
  mutation SaveRunningNow($input: RunningNowInput!) {
    saveRunningNow(input: $input) {
      ...OnboardingFields
    }
  }
`)

export const useSaveRunningNow = () => useMutation(SAVE_RUNNING_NOW)
