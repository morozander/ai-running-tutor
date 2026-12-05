/* eslint-disable */

import type { TypedDocumentNode as DocumentNode } from "@graphql-typed-document-node/core"
import * as types from "./graphql"

/**
 * Map of all GraphQL operations in the project.
 *
 * This map has several performance disadvantages:
 * 1. It is not tree-shakeable, so it will include all operations in the project.
 * 2. It is not minifiable, so the string of a GraphQL query will be multiple times inside the bundle.
 * 3. It does not support dead code elimination, so it will add unused operations.
 *
 * Therefore it is highly recommended to use the babel or swc plugin for production.
 * Learn more about it here: https://the-guild.dev/graphql/codegen/plugins/presets/preset-client#reducing-bundle-size
 */
type Documents = {
  "\n  \n  mutation SaveAboutYou($input: AboutYouInput!) {\n    saveAboutYou(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": typeof types.SaveAboutYouDocument
  "\n  \n  mutation SaveRunningNow($input: RunningNowInput!) {\n    saveRunningNow(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": typeof types.SaveRunningNowDocument
  "\n  \n  mutation SaveHealth($input: HealthInput!) {\n    saveHealth(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": typeof types.SaveHealthDocument
  "\n  \n  mutation SaveAvailability($input: AvailabilityInput!) {\n    saveAvailability(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": typeof types.SaveAvailabilityDocument
  "\n  \n  mutation ReportPainStopped {\n    reportPainStopped {\n      ...OnboardingFields\n    }\n  }\n": typeof types.ReportPainStoppedDocument
  "\n  \n  mutation SaveGoal($input: GoalInput!) {\n    saveGoal(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": typeof types.SaveGoalDocument
  "\n  \n  mutation SaveExtras($input: ExtrasInput!) {\n    saveExtras(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": typeof types.SaveExtrasDocument
  "\n  \n  mutation FinishOnboarding {\n    finishOnboarding {\n      ...OnboardingFields\n    }\n  }\n": typeof types.FinishOnboardingDocument
  "\n  fragment OnboardingFields on Onboarding {\n    state\n    missingFacts\n    profile {\n      id\n      dateOfBirth\n      distanceUnit\n      weeklyDistanceMetres\n      weeklyMinutes\n      longestEasyMinutes\n      availability {\n        day\n        minutes\n      }\n      injuryHistory {\n        noPastInjuries\n        injuries\n      }\n      currentPain\n      goalTrack\n      raceDistance\n      targetTimeSeconds\n      goalDate\n      pastRace {\n        distance\n        timeSeconds\n        date\n      }\n      cooperResultMetres\n      longRunDay\n      hasCrossTrainingAccess\n      perceivedAerobicComfort\n      hasHeartRateMonitor\n      lactateThresholdHeartRate {\n        bpm\n        measuredOn\n      }\n      measuredMaxHeartRate {\n        bpm\n        measuredOn\n      }\n    }\n  }\n": typeof types.OnboardingFields
  "\n  fragment UserFields on User {\n    id\n  }\n": typeof types.UserFields
  "\n  \n  \n  query Me {\n    me {\n      ...UserFields\n      onboarding {\n        ...OnboardingFields\n      }\n    }\n  }\n": typeof types.MeDocument
}
const documents: Documents = {
  "\n  \n  mutation SaveAboutYou($input: AboutYouInput!) {\n    saveAboutYou(input: $input) {\n      ...OnboardingFields\n    }\n  }\n":
    types.SaveAboutYouDocument,
  "\n  \n  mutation SaveRunningNow($input: RunningNowInput!) {\n    saveRunningNow(input: $input) {\n      ...OnboardingFields\n    }\n  }\n":
    types.SaveRunningNowDocument,
  "\n  \n  mutation SaveHealth($input: HealthInput!) {\n    saveHealth(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": types.SaveHealthDocument,
  "\n  \n  mutation SaveAvailability($input: AvailabilityInput!) {\n    saveAvailability(input: $input) {\n      ...OnboardingFields\n    }\n  }\n":
    types.SaveAvailabilityDocument,
  "\n  \n  mutation ReportPainStopped {\n    reportPainStopped {\n      ...OnboardingFields\n    }\n  }\n": types.ReportPainStoppedDocument,
  "\n  \n  mutation SaveGoal($input: GoalInput!) {\n    saveGoal(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": types.SaveGoalDocument,
  "\n  \n  mutation SaveExtras($input: ExtrasInput!) {\n    saveExtras(input: $input) {\n      ...OnboardingFields\n    }\n  }\n": types.SaveExtrasDocument,
  "\n  \n  mutation FinishOnboarding {\n    finishOnboarding {\n      ...OnboardingFields\n    }\n  }\n": types.FinishOnboardingDocument,
  "\n  fragment OnboardingFields on Onboarding {\n    state\n    missingFacts\n    profile {\n      id\n      dateOfBirth\n      distanceUnit\n      weeklyDistanceMetres\n      weeklyMinutes\n      longestEasyMinutes\n      availability {\n        day\n        minutes\n      }\n      injuryHistory {\n        noPastInjuries\n        injuries\n      }\n      currentPain\n      goalTrack\n      raceDistance\n      targetTimeSeconds\n      goalDate\n      pastRace {\n        distance\n        timeSeconds\n        date\n      }\n      cooperResultMetres\n      longRunDay\n      hasCrossTrainingAccess\n      perceivedAerobicComfort\n      hasHeartRateMonitor\n      lactateThresholdHeartRate {\n        bpm\n        measuredOn\n      }\n      measuredMaxHeartRate {\n        bpm\n        measuredOn\n      }\n    }\n  }\n":
    types.OnboardingFields,
  "\n  fragment UserFields on User {\n    id\n  }\n": types.UserFields,
  "\n  \n  \n  query Me {\n    me {\n      ...UserFields\n      onboarding {\n        ...OnboardingFields\n      }\n    }\n  }\n": types.MeDocument,
}

/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 *
 *
 * @example
 * ```ts
 * const query = graphql(`query GetUser($id: ID!) { user(id: $id) { name } }`);
 * ```
 *
 * The query argument is unknown!
 * Please regenerate the types.
 */
export function graphql(source: string): unknown

/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation SaveAboutYou($input: AboutYouInput!) {\n    saveAboutYou(input: $input) {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation SaveAboutYou($input: AboutYouInput!) {\n    saveAboutYou(input: $input) {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation SaveRunningNow($input: RunningNowInput!) {\n    saveRunningNow(input: $input) {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation SaveRunningNow($input: RunningNowInput!) {\n    saveRunningNow(input: $input) {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation SaveHealth($input: HealthInput!) {\n    saveHealth(input: $input) {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation SaveHealth($input: HealthInput!) {\n    saveHealth(input: $input) {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation SaveAvailability($input: AvailabilityInput!) {\n    saveAvailability(input: $input) {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation SaveAvailability($input: AvailabilityInput!) {\n    saveAvailability(input: $input) {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation ReportPainStopped {\n    reportPainStopped {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation ReportPainStopped {\n    reportPainStopped {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation SaveGoal($input: GoalInput!) {\n    saveGoal(input: $input) {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation SaveGoal($input: GoalInput!) {\n    saveGoal(input: $input) {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation SaveExtras($input: ExtrasInput!) {\n    saveExtras(input: $input) {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation SaveExtras($input: ExtrasInput!) {\n    saveExtras(input: $input) {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  mutation FinishOnboarding {\n    finishOnboarding {\n      ...OnboardingFields\n    }\n  }\n",
): (typeof documents)["\n  \n  mutation FinishOnboarding {\n    finishOnboarding {\n      ...OnboardingFields\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  fragment OnboardingFields on Onboarding {\n    state\n    missingFacts\n    profile {\n      id\n      dateOfBirth\n      distanceUnit\n      weeklyDistanceMetres\n      weeklyMinutes\n      longestEasyMinutes\n      availability {\n        day\n        minutes\n      }\n      injuryHistory {\n        noPastInjuries\n        injuries\n      }\n      currentPain\n      goalTrack\n      raceDistance\n      targetTimeSeconds\n      goalDate\n      pastRace {\n        distance\n        timeSeconds\n        date\n      }\n      cooperResultMetres\n      longRunDay\n      hasCrossTrainingAccess\n      perceivedAerobicComfort\n      hasHeartRateMonitor\n      lactateThresholdHeartRate {\n        bpm\n        measuredOn\n      }\n      measuredMaxHeartRate {\n        bpm\n        measuredOn\n      }\n    }\n  }\n",
): (typeof documents)["\n  fragment OnboardingFields on Onboarding {\n    state\n    missingFacts\n    profile {\n      id\n      dateOfBirth\n      distanceUnit\n      weeklyDistanceMetres\n      weeklyMinutes\n      longestEasyMinutes\n      availability {\n        day\n        minutes\n      }\n      injuryHistory {\n        noPastInjuries\n        injuries\n      }\n      currentPain\n      goalTrack\n      raceDistance\n      targetTimeSeconds\n      goalDate\n      pastRace {\n        distance\n        timeSeconds\n        date\n      }\n      cooperResultMetres\n      longRunDay\n      hasCrossTrainingAccess\n      perceivedAerobicComfort\n      hasHeartRateMonitor\n      lactateThresholdHeartRate {\n        bpm\n        measuredOn\n      }\n      measuredMaxHeartRate {\n        bpm\n        measuredOn\n      }\n    }\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(source: "\n  fragment UserFields on User {\n    id\n  }\n"): (typeof documents)["\n  fragment UserFields on User {\n    id\n  }\n"]
/**
 * The graphql function is used to parse GraphQL queries into a document that can be used by GraphQL clients.
 */
export function graphql(
  source: "\n  \n  \n  query Me {\n    me {\n      ...UserFields\n      onboarding {\n        ...OnboardingFields\n      }\n    }\n  }\n",
): (typeof documents)["\n  \n  \n  query Me {\n    me {\n      ...UserFields\n      onboarding {\n        ...OnboardingFields\n      }\n    }\n  }\n"]

export function graphql(source: string) {
  return (documents as any)[source] ?? {}
}

export type DocumentType<TDocumentNode extends DocumentNode<any, any>> = TDocumentNode extends DocumentNode<infer TType, any> ? TType : never
