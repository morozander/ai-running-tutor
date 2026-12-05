import type { HealthValues } from "@/features/onboarding/schemas/health-schema"
import type { HealthInput, OnboardingFieldsFragment } from "@/graphql/generated/graphql"

/** The saved answers as the form holds them. A question not answered yet stays unanswered. */
export function toHealthValues(profile: OnboardingFieldsFragment["profile"]): Partial<HealthValues> {
  const history = profile?.injuryHistory

  return {
    injuryHistory: history ? (history.noPastInjuries ? "none" : "named") : undefined,
    injuries: history?.injuries.map(name => ({ name })) ?? [],
    currentPain: profile?.currentPain ?? undefined,
  }
}

export function toHealthInput({ injuryHistory, injuries, currentPain }: HealthValues): HealthInput {
  return { noPastInjuries: injuryHistory === "none", injuries: injuries.map(injury => injury.name), currentPain }
}
