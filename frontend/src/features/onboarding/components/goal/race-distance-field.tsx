import type { Control } from "react-hook-form"

import FormControl from "@/components/form/components/form-control"
import FormField from "@/components/form/components/form-field"
import FormItem from "@/components/form/components/form-item"
import FormLabel from "@/components/form/components/form-label"
import FormMessage from "@/components/form/components/form-message"
import { RACE_DISTANCE_ORDER, RACE_DISTANCES } from "@/features/onboarding/model/race"
import type { GoalValues } from "@/features/onboarding/schemas/goal-schema"

export function RaceDistanceField({ control }: { control: Control<GoalValues> }) {
  return (
    <FormField
      control={control}
      name="raceDistance"
      render={({ field }) => (
        <FormItem>
          <FormLabel>Race distance</FormLabel>
          <FormControl>
            <select
              className="h-9 w-full rounded-md border border-input bg-background px-3 text-sm shadow-xs outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50 aria-invalid:border-destructive"
              {...field}
            >
              <option value="">Choose a distance</option>
              {RACE_DISTANCE_ORDER.map(distance => (
                <option key={distance} value={distance}>
                  {RACE_DISTANCES[distance].label}
                </option>
              ))}
            </select>
          </FormControl>
          <FormMessage />
        </FormItem>
      )}
    />
  )
}
