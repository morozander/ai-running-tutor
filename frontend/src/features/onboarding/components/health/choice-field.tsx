import type { ReactNode } from "react"
import { type Control, type FieldPath, type FieldValues, useController } from "react-hook-form"

export type Choice = { value: string; label: string }

type ChoiceFieldProps<TValues extends FieldValues> = {
  name: FieldPath<TValues>
  legend: string
  control: Control<TValues>
  choices: readonly Choice[]
  /** Further questions that belong to the answer. */
  children?: ReactNode
  onChoose?: (value: string) => void
}

/** One question answered by picking one of a few choices. */
export function ChoiceField<TValues extends FieldValues>({ control, name, legend, choices, onChoose, children }: ChoiceFieldProps<TValues>) {
  const { field, fieldState } = useController({ control, name })
  const message = fieldState.error?.message

  return (
    <fieldset className="grid gap-2">
      <legend className="mb-2 font-medium text-sm">{legend}</legend>
      {choices.map((choice, index) => (
        <label key={choice.value} className="flex cursor-pointer items-center gap-2 text-sm">
          <input
            ref={index === 0 ? field.ref : undefined}
            type="radio"
            name={field.name}
            value={choice.value}
            checked={field.value === choice.value}
            aria-invalid={!!message}
            onBlur={field.onBlur}
            onChange={() => {
              field.onChange(choice.value)
              onChoose?.(choice.value)
            }}
          />
          {choice.label}
        </label>
      ))}
      {message && (
        <p role="alert" className="text-destructive text-sm">
          {message}
        </p>
      )}
      {children}
    </fieldset>
  )
}
