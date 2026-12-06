import { z } from "zod"

// The server's limits, so an answer one accepts is never refused by the other.
export const MAX_INJURIES = 10
const MAX_NAME_LENGTH = 100

const injurySchema = z.object({
  name: z.string().trim().min(1, "Enter the injury, or remove it.").max(MAX_NAME_LENGTH, `Use at most ${MAX_NAME_LENGTH} characters.`),
})

export const healthSchema = z.object({
  injuryHistory: z.enum(["none", "named"], "Say whether you have had an injury."),
  /** Empty unless the history is "named". */
  injuries: z.array(injurySchema).max(MAX_INJURIES, `At most ${MAX_INJURIES} injuries can be named.`),
  currentPain: z.enum(["NONE", "NIGGLE", "SHARP"], "Say whether you have pain now."),
})

export type HealthValues = z.infer<typeof healthSchema>
