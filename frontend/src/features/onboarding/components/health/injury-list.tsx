import { type Control, type UseFieldArrayReturn, useFormState } from "react-hook-form"

import InputField from "@/components/form/components/input-field"
import Button from "@/components/ui/button"
import { type HealthValues, MAX_INJURIES } from "@/features/onboarding/schemas/health-schema"

type InjuryListProps = {
  list: UseFieldArrayReturn<HealthValues, "injuries">
  control: Control<HealthValues>
}

/** The injuries the runner names, and what is wrong with the list as a whole. */
export function InjuryList({ control, list: { fields, append, remove } }: InjuryListProps) {
  const { errors } = useFormState({ control, name: "injuries" })
  const message = errors.injuries?.root?.message ?? errors.injuries?.message

  return (
    <>
      {fields.map((injury, index) => (
        <div key={injury.id} className="flex items-start gap-2">
          <InputField control={control} name={`injuries.${index}.name`} label={`Injury ${index + 1}`} placeholder="In your own words" className="flex-1" />
          {fields.length > 1 && (
            <Button className="mt-5.5 cursor-pointer" variant="ghost" type="button" aria-label={`Remove injury ${index + 1}`} onClick={() => remove(index)}>
              Remove
            </Button>
          )}
        </div>
      ))}
      {fields.length > 0 && fields.length < MAX_INJURIES && (
        <Button className="cursor-pointer" variant="outline" type="button" onClick={() => append({ name: "" })}>
          Add another injury
        </Button>
      )}
      {message && (
        <p role="alert" className="text-destructive text-sm">
          {message}
        </p>
      )}
    </>
  )
}
