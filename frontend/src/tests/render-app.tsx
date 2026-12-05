import { createMemoryRouter, RouterProvider } from "react-router"

import AuthProvider from "@/context/auth-provider/auth-provider"
import client from "@/graphql/client"
import GraphQLProvider from "@/graphql/provider"
import { routes } from "@/router/router"
import render from "@/tests/render"

/** The real routes behind the real auth and GraphQL providers, opened at `path`. */
async function renderApp(path: string) {
  await client.clearStore()

  return render(
    <AuthProvider>
      <GraphQLProvider>
        <RouterProvider router={createMemoryRouter(routes, { initialEntries: [path] })} />
      </GraphQLProvider>
    </AuthProvider>,
  )
}

export default renderApp
