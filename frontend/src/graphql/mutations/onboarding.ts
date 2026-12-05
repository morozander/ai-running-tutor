import { gql } from "@apollo/client/core"

import { ONBOARDING_FIELDS } from "@/graphql/queries/onboarding"

export const SAVE_ABOUT_YOU = gql`
  ${ONBOARDING_FIELDS}
  mutation SaveAboutYou($input: AboutYouInput!) {
    saveAboutYou(input: $input) {
      ...OnboardingFields
    }
  }
`

export const SAVE_HEALTH = gql`
  ${ONBOARDING_FIELDS}
  mutation SaveHealth($input: HealthInput!) {
    saveHealth(input: $input) {
      ...OnboardingFields
    }
  }
`

export const REPORT_PAIN_STOPPED = gql`
  ${ONBOARDING_FIELDS}
  mutation ReportPainStopped {
    reportPainStopped {
      ...OnboardingFields
    }
  }
`

export const SAVE_GOAL = gql`
  ${ONBOARDING_FIELDS}
  mutation SaveGoal($input: GoalInput!) {
    saveGoal(input: $input) {
      ...OnboardingFields
    }
  }
`
