import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const SAVE_HEALTH = graphql(`
  mutation SaveHealth($input: HealthInput!) {
    saveHealth(input: $input) {
      ...OnboardingFields
    }
  }
`)

export const useSaveHealth = () => useMutation(SAVE_HEALTH)
