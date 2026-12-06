import type { Control, FieldPath, FieldValues } from "react-hook-form"

import FormField from "@/components/form/components/form-field"

type RadioGroupFieldProps<TFieldValues extends FieldValues> = {
  name: FieldPath<TFieldValues>
  legend: string
  control: Control<TFieldValues>
  options: readonly { value: string; label: string }[]
}

/** One choice out of a few, all on show, as a pill of segments. */
export function RadioGroupField<TFieldValues extends FieldValues>({ control, name, legend, options }: RadioGroupFieldProps<TFieldValues>) {
  return (
    <FormField
      control={control}
      name={name}
      render={({ field }) => (
        <fieldset>
          <legend className="mb-2 font-medium text-sm">{legend}</legend>
          <div className="grid auto-cols-fr grid-flow-col rounded-lg bg-muted p-1">
            {options.map(option => (
              <label
                key={option.value}
                className="flex h-8 cursor-pointer items-center justify-center rounded-md text-muted-foreground text-sm has-[input:checked]:bg-background has-[input:checked]:font-medium has-[input:checked]:text-foreground has-[input:checked]:shadow-xs has-[input:focus-visible]:ring-[3px] has-[input:focus-visible]:ring-ring/50"
              >
                <input
                  className="sr-only"
                  type="radio"
                  name={field.name}
                  value={option.value}
                  checked={field.value === option.value}
                  onChange={() => field.onChange(option.value)}
                  onBlur={field.onBlur}
                />
                {option.label}
              </label>
            ))}
          </div>
        </fieldset>
      )}
    />
  )
}
