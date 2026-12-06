import { useFinishOnboarding } from "./mutations/use-finish-onboarding"
import { useReportPainStopped } from "./mutations/use-report-pain-stopped"
import { useSaveAboutYou } from "./mutations/use-save-about-you"
import { useSaveAvailability } from "./mutations/use-save-availability"
import { useSaveExtras } from "./mutations/use-save-extras"
import { useSaveGoal } from "./mutations/use-save-goal"
import { useSaveHealth } from "./mutations/use-save-health"
import { useSaveRunningNow } from "./mutations/use-save-running-now"

export const onboardingApi = {
  useSaveAboutYou,
  useSaveRunningNow,
  useSaveHealth,
  useSaveAvailability,
  useReportPainStopped,
  useSaveGoal,
  useSaveExtras,
  useFinishOnboarding,
}
