import { gql } from "@apollo/client/core"

import { ONBOARDING_FIELDS } from "@/graphql/queries/onboarding"

// Just an example query
export const USER_FIELDS = gql`
  fragment UserFields on User {
    id
  }
`

export const FIND_MY_USER = gql`
  ${USER_FIELDS}
  ${ONBOARDING_FIELDS}
  query Me {
    me {
      ...UserFields
      onboarding {
        ...OnboardingFields
      }
    }
  }
`
