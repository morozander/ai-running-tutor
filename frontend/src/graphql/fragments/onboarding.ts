import { graphql } from "@/graphql/generated"

/**
 * An account's onboarding. `me` and every onboarding mutation spread this fragment by name, so a
 * mutation's answer updates what every screen reads.
 */
export const ONBOARDING_FIELDS = graphql(`
  fragment OnboardingFields on Onboarding {
    state
    missingFacts
    profile {
      id
      dateOfBirth
      distanceUnit
      weeklyDistanceMetres
      weeklyMinutes
      longestEasyMinutes
      availability {
        day
        minutes
      }
      injuryHistory {
        noPastInjuries
        injuries
      }
      currentPain
      goalTrack
      raceDistance
      targetTimeSeconds
      goalDate
      pastRace {
        distance
        timeSeconds
        date
      }
      cooperResultMetres
      longRunDay
      hasCrossTrainingAccess
      perceivedAerobicComfort
      hasHeartRateMonitor
      lactateThresholdHeartRate {
        bpm
        measuredOn
      }
      measuredMaxHeartRate {
        bpm
        measuredOn
      }
    }
  }
`)
