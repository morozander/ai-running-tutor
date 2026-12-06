import type { ComponentProps } from "react"
import type { ControllerProps, FieldPath, FieldValues } from "react-hook-form"

import FormControl from "@/components/form/components/form-control"
import FormDescription from "@/components/form/components/form-description"
import FormField from "@/components/form/components/form-field"
import FormItem from "@/components/form/components/form-item"
import FormLabel from "@/components/form/components/form-label"
import FormMessage from "@/components/form/components/form-message"
import Input from "@/components/ui/input"

type InputFieldProps<TFieldValues extends FieldValues = FieldValues, TName extends FieldPath<TFieldValues> = FieldPath<TFieldValues>> = Pick<
  ControllerProps<TFieldValues, TName>,
  "name" | "control"
> & {
  label: string
  placeholder: string
  type?: string
  autoComplete?: string
  inputMode?: ComponentProps<"input">["inputMode"]
  className?: string
  description?: string
  /** Keeps the label for screen readers only. */
  hideLabel?: boolean
  /** A unit shown inside the end of the input. */
  suffix?: string
}

function InputField<TFieldValues extends FieldValues = FieldValues, TName extends FieldPath<TFieldValues> = FieldPath<TFieldValues>>({
  control,
  name,
  label,
  placeholder,
  type,
  autoComplete,
  inputMode,
  className,
  description,
  hideLabel,
  suffix,
}: InputFieldProps<TFieldValues, TName>) {
  return (
    <FormField
      control={control}
      name={name}
      render={({ field }) => (
        <FormItem className={className}>
          <FormLabel className={hideLabel ? "sr-only" : undefined}>{label}</FormLabel>
          <div className="relative">
            <FormControl>
              <Input
                className={suffix ? "pr-12" : undefined}
                type={type}
                autoComplete={autoComplete}
                inputMode={inputMode}
                placeholder={placeholder}
                {...field}
              />
            </FormControl>
            {suffix && (
              <span aria-hidden className="pointer-events-none absolute inset-y-0 right-3 flex items-center text-muted-foreground text-sm">
                {suffix}
              </span>
            )}
          </div>
          {description && <FormDescription>{description}</FormDescription>}
          <FormMessage />
        </FormItem>
      )}
    />
  )
}

export default InputField
