import { CombinedGraphQLErrors } from "@apollo/client/errors"
import { useApolloClient } from "@apollo/client/react"
import type { FieldPath, FieldValues, UseFormReturn } from "react-hook-form"
import { toast } from "sonner"

/** The server's refusals of a whole step, by their stable codes. */
const REFUSALS: Record<string, string> = {
  ONBOARDING_UNDER_18: "No plan is offered under 18.",
  ONBOARDING_SHARP_PAIN: "Stop running and see a clinician.",
  ONBOARDING_COMPLETE: "Onboarding is already complete.",
  ONBOARDING_FACTS_MISSING: "Some required answers are still missing.",
}

/**
 * What a step does with a save that failed. A refused field gets the server's message
 * beside it. A refused step means this screen is out of date, so `me` is asked again and
 * the gate moves the runner on. Where a form names its fields differently from the step's
 * input, `toFormField` translates the server's name. A save without a form has no field to
 * mark.
 */
export function useSaveFailure<TValues extends FieldValues>(form?: UseFormReturn<TValues>) {
  const client = useApolloClient()

  return (error: unknown, toFormField: (serverField: string) => string = name => name) => {
    const [first] = CombinedGraphQLErrors.is(error) ? error.errors : []
    const { code, field } = first?.extensions ?? {}

    const formField = typeof field === "string" ? (toFormField(field) as FieldPath<TValues>) : undefined
    if (form && first && formField && form.getValues(formField) !== undefined) {
      form.setError(formField, { message: first.message })
      return
    }

    const refusal = typeof code === "string" ? REFUSALS[code] : undefined
    if (refusal) {
      toast.error(refusal)
      client.cache.evict({ id: "ROOT_QUERY", fieldName: "me" })
      client.cache.gc()
      return
    }

    toast.error("We couldn't save your answer. Try again.")
  }
}
