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

export const SAVE_RUNNING_NOW = gql`
  ${ONBOARDING_FIELDS}
  mutation SaveRunningNow($input: RunningNowInput!) {
    saveRunningNow(input: $input) {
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

export const SAVE_AVAILABILITY = gql`
  ${ONBOARDING_FIELDS}
  mutation SaveAvailability($input: AvailabilityInput!) {
    saveAvailability(input: $input) {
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

export const SAVE_EXTRAS = gql`
  ${ONBOARDING_FIELDS}
  mutation SaveExtras($input: ExtrasInput!) {
    saveExtras(input: $input) {
      ...OnboardingFields
    }
  }
`

export const FINISH_ONBOARDING = gql`
  ${ONBOARDING_FIELDS}
  mutation FinishOnboarding {
    finishOnboarding {
      ...OnboardingFields
    }
  }
`
