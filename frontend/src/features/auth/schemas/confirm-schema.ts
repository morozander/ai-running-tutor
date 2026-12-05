import * as z from "zod"

export const confirmSchema = z.object({
  code: z.string().trim().min(1, "Enter the code from your email."),
})

export type ConfirmValues = z.infer<typeof confirmSchema>
