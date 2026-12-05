import { useCallback, useEffect, useRef } from "react"
import type { FieldValues, UseFormReturn } from "react-hook-form"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

/** For after an await: false once the component that started it is gone from the screen. */
function useIsShown(): () => boolean {
  const isShown = useRef(true)

  useEffect(() => {
    isShown.current = true
    return () => {
      isShown.current = false
    }
  }, [])

  return useCallback(() => isShown.current, [])
}

/**
 * How a step's form saves. `save` sends the answers and resolves with the onboarding they
 * left behind, which moves the runner on only if they are still on the step: one who went
 * Back meanwhile stays where they went. A `save` of more than one request asks `isShown`
 * before sending the next.
 */
export function useStepSave<TValues extends FieldValues>(form: UseFormReturn<TValues>, onSaved?: (saved: OnboardingFieldsFragment) => void) {
  const handleFailure = useSaveFailure(form)
  const isShown = useIsShown()

  return async (save: (isShown: () => boolean) => Promise<OnboardingFieldsFragment | undefined>, toFormField?: (serverField: string) => string) => {
    try {
      const saved = await save(isShown)
      if (saved && isShown()) onSaved?.(saved)
    } catch (error) {
      handleFailure(error, toFormField)
    }
  }
}
