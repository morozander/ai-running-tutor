import { gql } from "@apollo/client/core"

/**
 * An account's onboarding. `me` and every onboarding mutation select exactly this, so a
 * mutation's answer updates what every screen reads.
 */
export const ONBOARDING_FIELDS = gql`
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
`
