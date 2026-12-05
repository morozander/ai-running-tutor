import { createMemoryRouter, RouterProvider } from "react-router"

import AuthProvider from "@/context/auth-provider/auth-provider"
import client from "@/graphql/client"
import GraphQLProvider from "@/graphql/provider"
import { routes } from "@/router/router"
import render from "@/tests/render"

/** The real routes behind the real auth and GraphQL providers, opened at `path`. */
async function renderApp(path: string) {
  await client.clearStore()
  const router = createMemoryRouter(routes, { initialEntries: [path] })

  const view = render(
    <AuthProvider>
      <GraphQLProvider>
        <RouterProvider router={router} />
      </GraphQLProvider>
    </AuthProvider>,
  )

  return { ...view, router }
}

export default renderApp
