import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const SAVE_GOAL = graphql(`
  mutation SaveGoal($input: GoalInput!) {
    saveGoal(input: $input) {
      ...OnboardingFields
    }
  }
`)

export const useSaveGoal = () => useMutation(SAVE_GOAL)
