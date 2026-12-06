import type { Control, FieldPath, FieldValues } from "react-hook-form"

import FormControl from "@/components/form/components/form-control"
import FormDescription from "@/components/form/components/form-description"
import FormField from "@/components/form/components/form-field"
import FormItem from "@/components/form/components/form-item"
import FormLabel from "@/components/form/components/form-label"
import FormMessage from "@/components/form/components/form-message"

type SelectFieldProps<TValues extends FieldValues> = {
  name: FieldPath<TValues>
  label: string
  control: Control<TValues>
  options: readonly { value: string; label: string }[]
  /** What the field says while nothing is chosen. */
  emptyLabel: string
  description?: string
}

/** One choice out of a list, or none. */
export function SelectField<TValues extends FieldValues>({ control, name, label, emptyLabel, options, description }: SelectFieldProps<TValues>) {
  return (
    <FormField
      control={control}
      name={name}
      render={({ field }) => (
        <FormItem>
          <FormLabel>{label}</FormLabel>
          <FormControl>
            <select
              className="h-10 w-full rounded-md border border-input bg-background px-3 text-sm shadow-xs outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50 aria-invalid:border-destructive"
              {...field}
            >
              <option value="">{emptyLabel}</option>
              {options.map(option => (
                <option key={option.value} value={option.value}>
                  {option.label}
                </option>
              ))}
            </select>
          </FormControl>
          {description && <FormDescription>{description}</FormDescription>}
          <FormMessage />
        </FormItem>
      )}
    />
  )
}
