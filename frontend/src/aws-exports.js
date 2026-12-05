import { env } from "@/shared/config/env"
import { ROUTES } from "@/shared/config/routes"

/** @type {import('aws-amplify').ResourcesConfig} */
const amplifyConfig = {
  Auth: {
    Cognito: {
      userPoolId: env.VITE_AWS_USER_POOL_ID,
      userPoolClientId: env.VITE_AWS_USER_POOL_WEB_CLIENT_ID,
      // Local dev/test only: point Amplify at cognito-local (e.g. http://localhost:9229)
      // when VITE_COGNITO_ENDPOINT is set. Omitted in real envs so AWS Cognito is used.
      ...(env.VITE_COGNITO_ENDPOINT ? { userPoolEndpoint: env.VITE_COGNITO_ENDPOINT } : {}),
      loginWith: {
        oauth: {
          domain: `${env.VITE_COGNITO_DOMAIN}.auth.${env.VITE_AWS_REGION}.amazoncognito.com`,
          scopes: ["email", "openid", "profile"],
          redirectSignIn: [`${env.VITE_APP_BASE_URL}${ROUTES.CALLBACK}`],
          redirectSignOut: [`${env.VITE_APP_BASE_URL}/`],
          responseType: "code",
          providers: ["Google"],
        },
      },
    },
  },
  API: {
    GraphQL: {
      endpoint: env.VITE_APP_API_URL,
      region: env.VITE_AWS_REGION,
      defaultAuthMode: "userPool",
    },
  },
}

export default amplifyConfig
