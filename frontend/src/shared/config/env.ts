import * as z from "zod"

// Every VITE_* var the app reads. Keep in sync with vite-env.d.ts and .env.example:
// a missing or malformed var fails the boot here, with its name in the error.
const optional = z.string().optional()

const envSchema = z.object({
  VITE_APP_API_URL: z.url(),
  VITE_APP_BASE_URL: z.url(),
  VITE_AWS_REGION: z.string().min(1),
  VITE_COGNITO_DOMAIN: z.string().min(1),
  VITE_AWS_USER_POOL_ID: z.string().min(1),
  VITE_AWS_USER_POOL_WEB_CLIENT_ID: z.string().min(1),
  // Sub-path the app is served from (PR environments); empty = "/".
  VITE_BASE_PATH: optional,
  // cognito-local endpoint for local dev; empty in real environments.
  VITE_COGNITO_ENDPOINT: optional,
  // Sign-in flow override for cognito-local; empty keeps Amplify's SRP default.
  VITE_AUTH_FLOW_TYPE: z
    .enum(["", "USER_SRP_AUTH", "USER_PASSWORD_AUTH"])
    .optional()
    .transform(value => value || undefined),
})

const parsed = envSchema.safeParse(import.meta.env)
if (!parsed.success) {
  throw new Error(`Invalid frontend environment (see .env.example):\n${z.prettifyError(parsed.error)}`)
}

export const env = parsed.data
