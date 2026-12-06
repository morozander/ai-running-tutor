import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const SAVE_AVAILABILITY = graphql(`
  mutation SaveAvailability($input: AvailabilityInput!) {
    saveAvailability(input: $input) {
      ...OnboardingFields
    }
  }
`)

export const useSaveAvailability = () => useMutation(SAVE_AVAILABILITY)
