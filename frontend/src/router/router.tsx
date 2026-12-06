import { createBrowserRouter, type RouteObject } from "react-router"
import { AuthGuard, GuestLayout } from "@/features/auth"
import { OnboardingGate, onboardingRoutes } from "@/features/onboarding"
import NoAccess from "@/pages/403"
import NotFound from "@/pages/404"
import Blog from "@/pages/blog/blog"
import Callback from "@/pages/callback/callback"
import Dashboard from "@/pages/dashboard/dashboard"
import ErrorPage from "@/pages/error-page"

import FormDemo from "@/pages/form-demo/form-demo"
import Home from "@/pages/home/home"
import Layout from "@/pages/layout/layout"
import MyDocument from "@/pages/pdf-document/pdf-document"
import Post from "@/pages/post/post"
import SignInPage from "@/pages/sign-in/sign-in"
import SignUpPage from "@/pages/sign-up/sign-up"
import { env } from "@/shared/config/env"
import { ROUTES } from "@/shared/config/routes"

export const routes: RouteObject[] = [
  {
    path: ROUTES.HOME,
    Component: Layout,
    errorElement: <ErrorPage />,
    children: [
      {
        Component: AuthGuard,
        children: [
          {
            Component: OnboardingGate,
            children: [
              {
                path: ROUTES.DASHBOARD,
                Component: Dashboard,
              },
              {
                path: ROUTES.FORM,
                Component: FormDemo,
              },
              {
                path: ROUTES.PDF,
                Component: MyDocument,
              },
              ...onboardingRoutes,
            ],
          },
        ],
      },
      {
        element: <OnboardingGate isPublicPage />,
        children: [
          {
            path: ROUTES.HOME,
            Component: Home,
          },
          {
            path: ROUTES.BLOG,
            Component: Blog,
          },
          {
            path: ROUTES.BLOG_POST,
            Component: Post,
          },
        ],
      },
      {
        Component: GuestLayout,
        children: [
          {
            path: ROUTES.SIGN_IN,
            Component: SignInPage,
          },
          {
            path: ROUTES.SIGN_UP,
            Component: SignUpPage,
          },
        ],
      },
      {
        path: ROUTES.CALLBACK,
        Component: Callback,
      },
    ],
  },
  {
    element: <OnboardingGate isPublicPage />,
    children: [
      {
        path: ROUTES.FORBIDDEN,
        Component: NoAccess,
      },
      {
        path: ROUTES.NOT_FOUND,
        Component: NotFound,
      },
    ],
  },
]

export default createBrowserRouter(routes, {
  basename: env.VITE_BASE_PATH || "/",
})
