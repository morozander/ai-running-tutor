import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

const valid = {
  VITE_APP_API_URL: "http://localhost:3001/api/v1",
  VITE_APP_BASE_URL: "http://localhost:3000",
  VITE_AWS_REGION: "eu-central-1",
  VITE_COGNITO_DOMAIN: "app-dev",
  VITE_AWS_USER_POOL_ID: "eu-central-1_abc",
  VITE_AWS_USER_POOL_WEB_CLIENT_ID: "client",
}

describe("env", () => {
  beforeEach(() => {
    vi.resetModules()
    for (const [key, value] of Object.entries(valid)) vi.stubEnv(key, value)
  })

  afterEach(() => {
    vi.unstubAllEnvs()
  })

  it("exposes the parsed variables", async () => {
    const { env } = await import("@/shared/config/env")
    expect(env.VITE_APP_API_URL).toBe(valid.VITE_APP_API_URL)
  })

  it("fails at load with the name of the missing variable", async () => {
    vi.stubEnv("VITE_AWS_USER_POOL_ID", "")
    await expect(import("@/shared/config/env")).rejects.toThrow(/VITE_AWS_USER_POOL_ID/)
  })
})
