import type { Control } from "react-hook-form"

import FormField from "@/components/form/components/form-field"
import FormItem from "@/components/form/components/form-item"
import FormMessage from "@/components/form/components/form-message"
import InputField from "@/components/form/components/input-field"
import { ChoiceCard } from "@/features/onboarding/components/choice-card"
import { WEEKDAYS, weekdayName } from "@/features/onboarding/model/weekdays"
import type { AvailabilityValues } from "@/features/onboarding/schemas/availability-schema"
import type { Weekday } from "@/graphql/generated/graphql"

/** The week, each day to be ticked, and a time limit beside every ticked one. */
export function TrainingDaysField({ control }: { control: Control<AvailabilityValues> }) {
  return (
    <FormField
      control={control}
      name="trainingDays"
      render={({ field }) => {
        const toggle = (day: Weekday) => field.onChange(field.value.includes(day) ? field.value.filter(chosen => chosen !== day) : [...field.value, day])

        return (
          <FormItem>
            <fieldset className="space-y-2">
              <legend className="mb-2 font-medium text-sm">Days you can train</legend>
              {WEEKDAYS.map(day => (
                <ChoiceCard
                  key={day}
                  type="checkbox"
                  label={weekdayName(day)}
                  checked={field.value.includes(day)}
                  onChange={() => toggle(day)}
                  onBlur={field.onBlur}
                  trailing={
                    field.value.includes(day) ? (
                      <InputField
                        control={control}
                        name={`minutes.${day}`}
                        label={`${weekdayName(day)} time limit (minutes)`}
                        hideLabel
                        suffix="min"
                        placeholder="45"
                        inputMode="numeric"
                        className="w-32"
                      />
                    ) : (
                      <span className="text-muted-foreground text-sm">Not a training day</span>
                    )
                  }
                />
              ))}
            </fieldset>
            <FormMessage />
          </FormItem>
        )
      }}
    />
  )
}
