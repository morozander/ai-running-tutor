import { defineConfig, mergeConfig } from "vitest/config"

import viteConfig from "./vite.config"

export default mergeConfig(
  viteConfig,
  defineConfig({
    test: {
      globals: true,
      environment: "jsdom",
      setupFiles: ["./src/tests/setup.ts"],
      // Fixed env, so tests don't depend on a developer's .env files.
      env: {
        VITE_APP_API_URL: "http://api.test/api/v1",
        VITE_APP_BASE_URL: "http://localhost:3000",
        VITE_AWS_REGION: "eu-central-1",
        VITE_COGNITO_DOMAIN: "app-test",
        VITE_AWS_USER_POOL_ID: "eu-central-1_test",
        VITE_AWS_USER_POOL_WEB_CLIENT_ID: "test-client",
        VITE_BASE_PATH: "",
        VITE_COGNITO_ENDPOINT: "",
        VITE_AUTH_FLOW_TYPE: "",
      },
    },
  }),
)
