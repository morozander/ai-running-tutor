import { useMutation } from "@apollo/client/react"

import { graphql } from "@/graphql/generated"

const SAVE_ABOUT_YOU = graphql(`
  mutation SaveAboutYou($input: AboutYouInput!) {
    saveAboutYou(input: $input) {
      ...OnboardingFields
    }
  }
`)

export const useSaveAboutYou = () => useMutation(SAVE_ABOUT_YOU)
