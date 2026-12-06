import { Cake } from "lucide-react"

import { AboutYouForm } from "@/features/onboarding/components/about-you/about-you-form"
import { OnboardingScreen } from "@/features/onboarding/components/onboarding-screen"
import { useMe } from "@/features/user"

/** Offers a correction of the date of birth and nothing else. The gate moves an adult on. */
export function Under18Screen() {
  const { me } = useMe()

  if (!me) return null

  return (
    <OnboardingScreen title="No plan is offered under 18" icon={<Cake />} description="If your date of birth is wrong, correct it here." centered>
      <AboutYouForm onboarding={me.onboarding} submitLabel="Correct date of birth" />
    </OnboardingScreen>
  )
}
