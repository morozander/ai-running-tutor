import { ROUTES } from "@/shared/config/routes"

export type RedirectState = { redirect: string }

/** Where to send someone once they're signed in: the page the guard turned them away from, else the dashboard. */
export function getRedirectPath(state: unknown): string {
  const redirect = (state as Partial<RedirectState> | null)?.redirect
  return typeof redirect === "string" && redirect.startsWith("/") && !redirect.startsWith("//") ? redirect : ROUTES.DASHBOARD
}
