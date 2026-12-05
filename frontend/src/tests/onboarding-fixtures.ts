import type { GoalTrack, MissingFact, OnboardingState, RaceDistance, RunnerProfile } from "@/graphql/generated/graphql"

export const EVERY_REQUIRED_FACT: MissingFact[] = [
  "DATE_OF_BIRTH",
  "WEEKLY_VOLUME",
  "LONGEST_EASY_TIME",
  "AVAILABILITY",
  "INJURY_HISTORY",
  "CURRENT_PAIN",
  "GOAL_TRACK",
]

type ProfileFacts = Partial<
  Pick<
    RunnerProfile,
    | "distanceUnit"
    | "weeklyDistanceMetres"
    | "weeklyMinutes"
    | "longestEasyMinutes"
    | "availability"
    | "goalTrack"
    | "raceDistance"
    | "targetTimeSeconds"
    | "goalDate"
  >
>

export const profileReply = (dateOfBirth: string | null, facts: ProfileFacts = {}) => ({
  __typename: "RunnerProfile",
  id: "profile-1",
  dateOfBirth,
  distanceUnit: null,
  weeklyDistanceMetres: null,
  weeklyMinutes: null,
  longestEasyMinutes: null,
  availability: null,
  goalTrack: null as GoalTrack | null,
  raceDistance: null as RaceDistance | null,
  targetTimeSeconds: null as number | null,
  goalDate: null as string | null,
  ...facts,
})

/** `me.onboarding` as the API answers it. */
export const onboardingReply = (
  state: OnboardingState,
  missingFacts: MissingFact[] = [],
  profile: ReturnType<typeof profileReply> | null = state === "NOT_STARTED" ? null : profileReply("1990-05-17"),
) => ({ __typename: "Onboarding", state, missingFacts, profile })

export const completedOnboarding = () => onboardingReply("COMPLETE")

/** `me` for an account that is through onboarding unless the test says otherwise. */
export const meData = (onboarding: ReturnType<typeof onboardingReply> = completedOnboarding()) => ({
  me: { __typename: "User", id: "account-1", onboarding },
})

export const graphqlResponse = (body: object) => Promise.resolve(new Response(JSON.stringify(body), { headers: { "content-type": "application/json" } }))
