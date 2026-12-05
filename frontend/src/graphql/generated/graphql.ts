/* eslint-disable */
import type { TypedDocumentNode as DocumentNode } from "@graphql-typed-document-node/core"
export type Maybe<T> = T | null
export type InputMaybe<T> = T | null | undefined
export type Exact<T extends { [key: string]: unknown }> = { [K in keyof T]: T[K] }
export type MakeOptional<T, K extends keyof T> = Omit<T, K> & { [SubKey in K]?: Maybe<T[SubKey]> }
export type MakeMaybe<T, K extends keyof T> = Omit<T, K> & { [SubKey in K]: Maybe<T[SubKey]> }
export type MakeEmpty<T extends { [key: string]: unknown }, K extends keyof T> = { [_ in K]?: never }
export type Incremental<T> = T | { [P in keyof T]?: P extends " $fragmentName" | "__typename" ? T[P] : never }
/** All built-in and custom scalars, mapped to their actual values */
export type Scalars = {
  ID: { input: string; output: string }
  String: { input: string; output: string }
  Boolean: { input: boolean; output: boolean }
  Int: { input: number; output: number }
  Float: { input: number; output: number }
  /** A date-time string at UTC, such as 2019-12-03T09:54:33Z, compliant with the date-time format. */
  DateTime: { input: any; output: any }
}

export type AboutYouInput = {
  /** YYYY-MM-DD */
  dateOfBirth: Scalars["String"]["input"]
}

export type AvailabilityDay = {
  __typename?: "AvailabilityDay"
  day: Weekday
  /** The time limit of a session on this day */
  minutes: Scalars["Int"]["output"]
}

export type AvailabilityDayInput = {
  day: Weekday
  minutes: Scalars["Int"]["input"]
}

export type AvailabilityInput = {
  days: Array<AvailabilityDayInput>
}

/** The pain a runner reports having now */
export type CurrentPain = "NIGGLE" | "NONE" | "SHARP"

/** The unit a runner reads distances in */
export type DistanceUnit = "KILOMETRES" | "MILES"

export type ExtrasInput = {
  cooperResultMetres?: InputMaybe<Scalars["Int"]["input"]>
  hasCrossTrainingAccess?: InputMaybe<Scalars["Boolean"]["input"]>
  hasHeartRateMonitor?: InputMaybe<Scalars["Boolean"]["input"]>
  lactateThresholdHeartRate?: InputMaybe<HeartRateInput>
  /** One of the available days */
  longRunDay?: InputMaybe<Weekday>
  measuredMaxHeartRate?: InputMaybe<HeartRateInput>
  pastRace?: InputMaybe<PastRaceInput>
  /** From 1 to 5 */
  perceivedAerobicComfort?: InputMaybe<Scalars["Int"]["input"]>
}

export type GoalInput = {
  /** YYYY-MM-DD, after today */
  goalDate?: InputMaybe<Scalars["String"]["input"]>
  goalTrack: GoalTrack
  raceDistance?: InputMaybe<RaceDistance>
  targetTimeSeconds?: InputMaybe<Scalars["Int"]["input"]>
}

/** The runner's current intent */
export type GoalTrack = "FINISH_LINE" | "LONGEVITY" | "PERFORMANCE"

export type HealthInput = {
  currentPain: CurrentPain
  /** In the runner’s own words; empty when there are none */
  injuries: Array<Scalars["String"]["input"]>
  /** True only when the runner says they have had no injury */
  noPastInjuries: Scalars["Boolean"]["input"]
}

export type HeartRateInput = {
  /** Beats per minute */
  bpm: Scalars["Int"]["input"]
  /** YYYY-MM-DD, today or earlier */
  measuredOn: Scalars["String"]["input"]
}

export type HeartRateMeasurement = {
  __typename?: "HeartRateMeasurement"
  /** Beats per minute */
  bpm: Scalars["Int"]["output"]
  /** YYYY-MM-DD */
  measuredOn: Scalars["String"]["output"]
}

export type InjuryHistory = {
  __typename?: "InjuryHistory"
  /** Empty when there are none */
  injuries: Array<Scalars["String"]["output"]>
  /** The runner said they have had none */
  noPastInjuries: Scalars["Boolean"]["output"]
}

/** A required fact the runner has not given yet */
export type MissingFact =
  | "AVAILABILITY"
  | "CURRENT_PAIN"
  | "DATE_OF_BIRTH"
  | "GOAL_TRACK"
  | "INJURY_HISTORY"
  | "LONGEST_EASY_TIME"
  | "RACE_DISTANCE"
  | "TARGET_TIME"
  | "WEEKLY_VOLUME"

export type Mutation = {
  __typename?: "Mutation"
  /** Press Finish, which completes onboarding */
  finishOnboarding: Onboarding
  /** Generate a presigned URL for uploading a file directly to S3 */
  getPresignedUploadUrl: PresignedUploadUrlResponse
  /** Report that sharp pain has stopped */
  reportPainStopped: Onboarding
  /** Save the About you step of onboarding */
  saveAboutYou: Onboarding
  /** Save the Availability step of onboarding */
  saveAvailability: Onboarding
  /** Save the Optional extras step of onboarding */
  saveExtras: Onboarding
  /** Save the Goal step of onboarding */
  saveGoal: Onboarding
  /** Save the Health step of onboarding */
  saveHealth: Onboarding
  /** Save the Your running now step of onboarding */
  saveRunningNow: Onboarding
}

export type MutationgetPresignedUploadUrlArgs = {
  input: PresignedUploadUrlInput
}

export type MutationsaveAboutYouArgs = {
  input: AboutYouInput
}

export type MutationsaveAvailabilityArgs = {
  input: AvailabilityInput
}

export type MutationsaveExtrasArgs = {
  input: ExtrasInput
}

export type MutationsaveGoalArgs = {
  input: GoalInput
}

export type MutationsaveHealthArgs = {
  input: HealthInput
}

export type MutationsaveRunningNowArgs = {
  input: RunningNowInput
}

export type Onboarding = {
  __typename?: "Onboarding"
  missingFacts: Array<MissingFact>
  /** Null while not started */
  profile?: Maybe<RunnerProfile>
  state: OnboardingState
}

/** Where an account stands in onboarding */
export type OnboardingState = "COMPLETE" | "IN_PROGRESS" | "NOT_STARTED" | "SHARP_PAIN" | "UNDER_18"

export type PastRace = {
  __typename?: "PastRace"
  /** YYYY-MM-DD */
  date: Scalars["String"]["output"]
  distance: RaceDistance
  timeSeconds: Scalars["Int"]["output"]
}

export type PastRaceInput = {
  /** YYYY-MM-DD, today or earlier */
  date: Scalars["String"]["input"]
  distance: RaceDistance
  timeSeconds: Scalars["Int"]["input"]
}

export type PresignedDownloadUrlInput = {
  key: Scalars["String"]["input"]
}

export type PresignedDownloadUrlResponse = {
  __typename?: "PresignedDownloadUrlResponse"
  expiresIn: Scalars["Float"]["output"]
  key: Scalars["String"]["output"]
  url: Scalars["String"]["output"]
}

export type PresignedUploadUrlInput = {
  contentType: Scalars["String"]["input"]
  folder?: InputMaybe<Scalars["String"]["input"]>
}

export type PresignedUploadUrlResponse = {
  __typename?: "PresignedUploadUrlResponse"
  expiresIn: Scalars["Float"]["output"]
  key: Scalars["String"]["output"]
  url: Scalars["String"]["output"]
}

export type Query = {
  __typename?: "Query"
  /** Generate a presigned URL for downloading a file from S3 */
  getPresignedDownloadUrl: PresignedDownloadUrlResponse
  /** Get the currently authenticated user, creating it on first use */
  me: User
  /** Get a user by ID (admin only) */
  user: User
}

export type QuerygetPresignedDownloadUrlArgs = {
  input: PresignedDownloadUrlInput
}

export type QueryuserArgs = {
  id: Scalars["ID"]["input"]
}

/** A race distance */
export type RaceDistance = "FIVE_K" | "HALF_MARATHON" | "MARATHON" | "TEN_K"

export type RunnerProfile = {
  __typename?: "RunnerProfile"
  /** In week order */
  availability?: Maybe<Array<AvailabilityDay>>
  /** The distance covered in a Cooper test */
  cooperResultMetres?: Maybe<Scalars["Int"]["output"]>
  createdAt: Scalars["DateTime"]["output"]
  currentPain?: Maybe<CurrentPain>
  /** YYYY-MM-DD */
  dateOfBirth?: Maybe<Scalars["String"]["output"]>
  distanceUnit?: Maybe<DistanceUnit>
  /** YYYY-MM-DD */
  goalDate?: Maybe<Scalars["String"]["output"]>
  goalTrack?: Maybe<GoalTrack>
  hasCrossTrainingAccess?: Maybe<Scalars["Boolean"]["output"]>
  hasHeartRateMonitor?: Maybe<Scalars["Boolean"]["output"]>
  id: Scalars["ID"]["output"]
  /** Null while not given */
  injuryHistory?: Maybe<InjuryHistory>
  lactateThresholdHeartRate?: Maybe<HeartRateMeasurement>
  /** One of the available days */
  longRunDay?: Maybe<Weekday>
  /** The longest continuous easy running */
  longestEasyMinutes?: Maybe<Scalars["Int"]["output"]>
  measuredMaxHeartRate?: Maybe<HeartRateMeasurement>
  pastRace?: Maybe<PastRace>
  /** How the usual easy run feels, from 1 (could chat all day) to 5 */
  perceivedAerobicComfort?: Maybe<Scalars["Int"]["output"]>
  raceDistance?: Maybe<RaceDistance>
  targetTimeSeconds?: Maybe<Scalars["Int"]["output"]>
  updatedAt: Scalars["DateTime"]["output"]
  /** Null when weekly running is given as time */
  weeklyDistanceMetres?: Maybe<Scalars["Int"]["output"]>
  /** Null when weekly running is given as distance */
  weeklyMinutes?: Maybe<Scalars["Int"]["output"]>
}

export type RunningNowInput = {
  distanceUnit: DistanceUnit
  longestEasyMinutes: Scalars["Int"]["input"]
  /** Give this or weeklyMinutes */
  weeklyDistanceMetres?: InputMaybe<Scalars["Int"]["input"]>
  /** Give this or weeklyDistanceMetres */
  weeklyMinutes?: InputMaybe<Scalars["Int"]["input"]>
}

export type User = {
  __typename?: "User"
  createdAt: Scalars["DateTime"]["output"]
  email: Scalars["String"]["output"]
  firstName?: Maybe<Scalars["String"]["output"]>
  fullName: Scalars["String"]["output"]
  id: Scalars["ID"]["output"]
  lastLoginAt?: Maybe<Scalars["DateTime"]["output"]>
  lastName?: Maybe<Scalars["String"]["output"]>
  /** Readable by the account itself only */
  onboarding: Onboarding
  role: UserRole
  updatedAt: Scalars["DateTime"]["output"]
}

/** User role for access control */
export type UserRole = "ADMIN" | "USER"

/** A day of the week */
export type Weekday = "FRIDAY" | "MONDAY" | "SATURDAY" | "SUNDAY" | "THURSDAY" | "TUESDAY" | "WEDNESDAY"

export type SaveAboutYouMutationVariables = Exact<{
  input: AboutYouInput
}>

export type SaveAboutYouMutation = { __typename?: "Mutation"; saveAboutYou: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveRunningNowMutationVariables = Exact<{
  input: RunningNowInput
}>

export type SaveRunningNowMutation = { __typename?: "Mutation"; saveRunningNow: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveHealthMutationVariables = Exact<{
  input: HealthInput
}>

export type SaveHealthMutation = { __typename?: "Mutation"; saveHealth: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveAvailabilityMutationVariables = Exact<{
  input: AvailabilityInput
}>

export type SaveAvailabilityMutation = { __typename?: "Mutation"; saveAvailability: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type ReportPainStoppedMutationVariables = Exact<{ [key: string]: never }>

export type ReportPainStoppedMutation = { __typename?: "Mutation"; reportPainStopped: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveGoalMutationVariables = Exact<{
  input: GoalInput
}>

export type SaveGoalMutation = { __typename?: "Mutation"; saveGoal: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveExtrasMutationVariables = Exact<{
  input: ExtrasInput
}>

export type SaveExtrasMutation = { __typename?: "Mutation"; saveExtras: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type FinishOnboardingMutationVariables = Exact<{ [key: string]: never }>

export type FinishOnboardingMutation = { __typename?: "Mutation"; finishOnboarding: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type OnboardingFieldsFragment = {
  __typename?: "Onboarding"
  state: OnboardingState
  missingFacts: Array<MissingFact>
  profile?: {
    __typename?: "RunnerProfile"
    id: string
    dateOfBirth?: string | null
    distanceUnit?: DistanceUnit | null
    weeklyDistanceMetres?: number | null
    weeklyMinutes?: number | null
    longestEasyMinutes?: number | null
    currentPain?: CurrentPain | null
    goalTrack?: GoalTrack | null
    raceDistance?: RaceDistance | null
    targetTimeSeconds?: number | null
    goalDate?: string | null
    cooperResultMetres?: number | null
    longRunDay?: Weekday | null
    hasCrossTrainingAccess?: boolean | null
    perceivedAerobicComfort?: number | null
    hasHeartRateMonitor?: boolean | null
    availability?: Array<{ __typename?: "AvailabilityDay"; day: Weekday; minutes: number }> | null
    injuryHistory?: { __typename?: "InjuryHistory"; noPastInjuries: boolean; injuries: Array<string> } | null
    pastRace?: { __typename?: "PastRace"; distance: RaceDistance; timeSeconds: number; date: string } | null
    lactateThresholdHeartRate?: { __typename?: "HeartRateMeasurement"; bpm: number; measuredOn: string } | null
    measuredMaxHeartRate?: { __typename?: "HeartRateMeasurement"; bpm: number; measuredOn: string } | null
  } | null
}

export type UserFieldsFragment = { __typename?: "User"; id: string }

export type MeQueryVariables = Exact<{ [key: string]: never }>

export type MeQuery = {
  __typename?: "Query"
  me: { __typename?: "User"; onboarding: { __typename?: "Onboarding" } & OnboardingFieldsFragment } & UserFieldsFragment
}

export const OnboardingFieldsFragmentDoc = {
  kind: "Document",
  definitions: [
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<OnboardingFieldsFragment, unknown>
export const UserFieldsFragmentDoc = {
  kind: "Document",
  definitions: [
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "UserFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "User" } },
      selectionSet: { kind: "SelectionSet", selections: [{ kind: "Field", name: { kind: "Name", value: "id" } }] },
    },
  ],
} as unknown as DocumentNode<UserFieldsFragment, unknown>
export const SaveAboutYouDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "SaveAboutYou" },
      variableDefinitions: [
        {
          kind: "VariableDefinition",
          variable: { kind: "Variable", name: { kind: "Name", value: "input" } },
          type: { kind: "NonNullType", type: { kind: "NamedType", name: { kind: "Name", value: "AboutYouInput" } } },
        },
      ],
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "saveAboutYou" },
            arguments: [{ kind: "Argument", name: { kind: "Name", value: "input" }, value: { kind: "Variable", name: { kind: "Name", value: "input" } } }],
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveAboutYouMutation, SaveAboutYouMutationVariables>
export const SaveRunningNowDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "SaveRunningNow" },
      variableDefinitions: [
        {
          kind: "VariableDefinition",
          variable: { kind: "Variable", name: { kind: "Name", value: "input" } },
          type: { kind: "NonNullType", type: { kind: "NamedType", name: { kind: "Name", value: "RunningNowInput" } } },
        },
      ],
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "saveRunningNow" },
            arguments: [{ kind: "Argument", name: { kind: "Name", value: "input" }, value: { kind: "Variable", name: { kind: "Name", value: "input" } } }],
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveRunningNowMutation, SaveRunningNowMutationVariables>
export const SaveHealthDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "SaveHealth" },
      variableDefinitions: [
        {
          kind: "VariableDefinition",
          variable: { kind: "Variable", name: { kind: "Name", value: "input" } },
          type: { kind: "NonNullType", type: { kind: "NamedType", name: { kind: "Name", value: "HealthInput" } } },
        },
      ],
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "saveHealth" },
            arguments: [{ kind: "Argument", name: { kind: "Name", value: "input" }, value: { kind: "Variable", name: { kind: "Name", value: "input" } } }],
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveHealthMutation, SaveHealthMutationVariables>
export const SaveAvailabilityDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "SaveAvailability" },
      variableDefinitions: [
        {
          kind: "VariableDefinition",
          variable: { kind: "Variable", name: { kind: "Name", value: "input" } },
          type: { kind: "NonNullType", type: { kind: "NamedType", name: { kind: "Name", value: "AvailabilityInput" } } },
        },
      ],
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "saveAvailability" },
            arguments: [{ kind: "Argument", name: { kind: "Name", value: "input" }, value: { kind: "Variable", name: { kind: "Name", value: "input" } } }],
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveAvailabilityMutation, SaveAvailabilityMutationVariables>
export const ReportPainStoppedDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "ReportPainStopped" },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "reportPainStopped" },
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<ReportPainStoppedMutation, ReportPainStoppedMutationVariables>
export const SaveGoalDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "SaveGoal" },
      variableDefinitions: [
        {
          kind: "VariableDefinition",
          variable: { kind: "Variable", name: { kind: "Name", value: "input" } },
          type: { kind: "NonNullType", type: { kind: "NamedType", name: { kind: "Name", value: "GoalInput" } } },
        },
      ],
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "saveGoal" },
            arguments: [{ kind: "Argument", name: { kind: "Name", value: "input" }, value: { kind: "Variable", name: { kind: "Name", value: "input" } } }],
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveGoalMutation, SaveGoalMutationVariables>
export const SaveExtrasDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "SaveExtras" },
      variableDefinitions: [
        {
          kind: "VariableDefinition",
          variable: { kind: "Variable", name: { kind: "Name", value: "input" } },
          type: { kind: "NonNullType", type: { kind: "NamedType", name: { kind: "Name", value: "ExtrasInput" } } },
        },
      ],
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "saveExtras" },
            arguments: [{ kind: "Argument", name: { kind: "Name", value: "input" }, value: { kind: "Variable", name: { kind: "Name", value: "input" } } }],
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveExtrasMutation, SaveExtrasMutationVariables>
export const FinishOnboardingDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "mutation",
      name: { kind: "Name", value: "FinishOnboarding" },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "finishOnboarding" },
            selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<FinishOnboardingMutation, FinishOnboardingMutationVariables>
export const MeDocument = {
  kind: "Document",
  definitions: [
    {
      kind: "OperationDefinition",
      operation: "query",
      name: { kind: "Name", value: "Me" },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          {
            kind: "Field",
            name: { kind: "Name", value: "me" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "FragmentSpread", name: { kind: "Name", value: "UserFields" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "onboarding" },
                  selectionSet: { kind: "SelectionSet", selections: [{ kind: "FragmentSpread", name: { kind: "Name", value: "OnboardingFields" } }] },
                },
              ],
            },
          },
        ],
      },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "UserFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "User" } },
      selectionSet: { kind: "SelectionSet", selections: [{ kind: "Field", name: { kind: "Name", value: "id" } }] },
    },
    {
      kind: "FragmentDefinition",
      name: { kind: "Name", value: "OnboardingFields" },
      typeCondition: { kind: "NamedType", name: { kind: "Name", value: "Onboarding" } },
      selectionSet: {
        kind: "SelectionSet",
        selections: [
          { kind: "Field", name: { kind: "Name", value: "state" } },
          { kind: "Field", name: { kind: "Name", value: "missingFacts" } },
          {
            kind: "Field",
            name: { kind: "Name", value: "profile" },
            selectionSet: {
              kind: "SelectionSet",
              selections: [
                { kind: "Field", name: { kind: "Name", value: "id" } },
                { kind: "Field", name: { kind: "Name", value: "dateOfBirth" } },
                { kind: "Field", name: { kind: "Name", value: "distanceUnit" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyDistanceMetres" } },
                { kind: "Field", name: { kind: "Name", value: "weeklyMinutes" } },
                { kind: "Field", name: { kind: "Name", value: "longestEasyMinutes" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "availability" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "day" } },
                      { kind: "Field", name: { kind: "Name", value: "minutes" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "injuryHistory" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "noPastInjuries" } },
                      { kind: "Field", name: { kind: "Name", value: "injuries" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "currentPain" } },
                { kind: "Field", name: { kind: "Name", value: "goalTrack" } },
                { kind: "Field", name: { kind: "Name", value: "raceDistance" } },
                { kind: "Field", name: { kind: "Name", value: "targetTimeSeconds" } },
                { kind: "Field", name: { kind: "Name", value: "goalDate" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "pastRace" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "distance" } },
                      { kind: "Field", name: { kind: "Name", value: "timeSeconds" } },
                      { kind: "Field", name: { kind: "Name", value: "date" } },
                    ],
                  },
                },
                { kind: "Field", name: { kind: "Name", value: "cooperResultMetres" } },
                { kind: "Field", name: { kind: "Name", value: "longRunDay" } },
                { kind: "Field", name: { kind: "Name", value: "hasCrossTrainingAccess" } },
                { kind: "Field", name: { kind: "Name", value: "perceivedAerobicComfort" } },
                { kind: "Field", name: { kind: "Name", value: "hasHeartRateMonitor" } },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "lactateThresholdHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
                {
                  kind: "Field",
                  name: { kind: "Name", value: "measuredMaxHeartRate" },
                  selectionSet: {
                    kind: "SelectionSet",
                    selections: [
                      { kind: "Field", name: { kind: "Name", value: "bpm" } },
                      { kind: "Field", name: { kind: "Name", value: "measuredOn" } },
                    ],
                  },
                },
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<MeQuery, MeQueryVariables>
