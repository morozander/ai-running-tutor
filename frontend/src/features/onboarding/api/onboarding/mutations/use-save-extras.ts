import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const SAVE_EXTRAS = graphql(`
  mutation SaveExtras($input: ExtrasInput!) {
    saveExtras(input: $input) {
      ...OnboardingFields
    }
  }
`)

export const useSaveExtras = () => useMutation(SAVE_EXTRAS)
