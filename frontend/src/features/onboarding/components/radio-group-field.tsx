import type { Control, FieldPath, FieldValues } from "react-hook-form"

import FormField from "@/components/form/components/form-field"

type RadioGroupFieldProps<TFieldValues extends FieldValues> = {
  control: Control<TFieldValues>
  name: FieldPath<TFieldValues>
  legend: string
  options: readonly { value: string; label: string }[]
}

/** One choice out of a few, all on show. */
export function RadioGroupField<TFieldValues extends FieldValues>({ control, name, legend, options }: RadioGroupFieldProps<TFieldValues>) {
  return (
    <FormField
      control={control}
      name={name}
      render={({ field }) => (
        <fieldset className="flex flex-wrap gap-4">
          <legend className="mb-2 font-medium text-sm">{legend}</legend>
          {options.map(option => (
            <label key={option.value} className="flex cursor-pointer items-center gap-2 text-sm">
              <input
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
        </fieldset>
      )}
    />
  )
}
