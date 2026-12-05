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

/** The pain a runner reports having now */
export type CurrentPain = "NIGGLE" | "NONE" | "SHARP"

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
  /** Generate a presigned URL for uploading a file directly to S3 */
  getPresignedUploadUrl: PresignedUploadUrlResponse
  /** Report that sharp pain has stopped */
  reportPainStopped: Onboarding
  /** Save the About you step of onboarding */
  saveAboutYou: Onboarding
  /** Save the Goal step of onboarding */
  saveGoal: Onboarding
  /** Save the Health step of onboarding */
  saveHealth: Onboarding
}

export type MutationgetPresignedUploadUrlArgs = {
  input: PresignedUploadUrlInput
}

export type MutationsaveAboutYouArgs = {
  input: AboutYouInput
}

export type MutationsaveGoalArgs = {
  input: GoalInput
}

export type MutationsaveHealthArgs = {
  input: HealthInput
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
  createdAt: Scalars["DateTime"]["output"]
  currentPain?: Maybe<CurrentPain>
  /** YYYY-MM-DD */
  dateOfBirth?: Maybe<Scalars["String"]["output"]>
  /** YYYY-MM-DD */
  goalDate?: Maybe<Scalars["String"]["output"]>
  goalTrack?: Maybe<GoalTrack>
  id: Scalars["ID"]["output"]
  /** Null while not given */
  injuryHistory?: Maybe<InjuryHistory>
  raceDistance?: Maybe<RaceDistance>
  targetTimeSeconds?: Maybe<Scalars["Int"]["output"]>
  updatedAt: Scalars["DateTime"]["output"]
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

export type SaveAboutYouMutationVariables = Exact<{
  input: AboutYouInput
}>

export type SaveAboutYouMutation = { __typename?: "Mutation"; saveAboutYou: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveHealthMutationVariables = Exact<{
  input: HealthInput
}>

export type SaveHealthMutation = { __typename?: "Mutation"; saveHealth: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type ReportPainStoppedMutationVariables = Exact<{ [key: string]: never }>

export type ReportPainStoppedMutation = { __typename?: "Mutation"; reportPainStopped: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type SaveGoalMutationVariables = Exact<{
  input: GoalInput
}>

export type SaveGoalMutation = { __typename?: "Mutation"; saveGoal: { __typename?: "Onboarding" } & OnboardingFieldsFragment }

export type OnboardingFieldsFragment = {
  __typename?: "Onboarding"
  state: OnboardingState
  missingFacts: Array<MissingFact>
  profile?: {
    __typename?: "RunnerProfile"
    id: string
    dateOfBirth?: string | null
    currentPain?: CurrentPain | null
    goalTrack?: GoalTrack | null
    raceDistance?: RaceDistance | null
    targetTimeSeconds?: number | null
    goalDate?: string | null
    injuryHistory?: { __typename?: "InjuryHistory"; noPastInjuries: boolean; injuries: Array<string> } | null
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
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveAboutYouMutation, SaveAboutYouMutationVariables>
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
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveHealthMutation, SaveHealthMutationVariables>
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
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<SaveGoalMutation, SaveGoalMutationVariables>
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
              ],
            },
          },
        ],
      },
    },
  ],
} as unknown as DocumentNode<MeQuery, MeQueryVariables>
