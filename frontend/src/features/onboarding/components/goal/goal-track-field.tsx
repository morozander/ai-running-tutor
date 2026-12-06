import type { Control } from "react-hook-form"

import FormField from "@/components/form/components/form-field"
import FormItem from "@/components/form/components/form-item"
import FormMessage from "@/components/form/components/form-message"
import { ChoiceCard } from "@/features/onboarding/components/choice-card"
import { GOAL_CHOICES } from "@/features/onboarding/model/goal-track"
import type { GoalValues } from "@/features/onboarding/schemas/goal-schema"

export function GoalTrackField({ control }: { control: Control<GoalValues> }) {
  return (
    <FormField
      control={control}
      name="goalTrack"
      render={({ field, fieldState }) => (
        <FormItem>
          <fieldset className="grid gap-2">
            <legend className="mb-2 font-medium text-sm">What do you want?</legend>
            {GOAL_CHOICES.map(({ track, label }, index) => (
              <ChoiceCard
                key={track}
                // The first one takes focus when the group is refused.
                ref={index === 0 ? field.ref : undefined}
                type="radio"
                label={label}
                name={field.name}
                value={track}
                checked={field.value === track}
                aria-invalid={fieldState.invalid}
                onBlur={field.onBlur}
                onChange={() => field.onChange(track)}
              />
            ))}
          </fieldset>
          <FormMessage />
        </FormItem>
      )}
    />
  )
}
