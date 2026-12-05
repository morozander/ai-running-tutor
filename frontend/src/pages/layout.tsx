import { Outlet } from "react-router"
import Header from "@/components/header/header"
import Sonner from "@/components/ui/sonner"
import { useMeOnSignIn } from "@/features/user/hooks/use-me-on-sign-in"

function Layout() {
  useMeOnSignIn()

  return (
    <>
      <Header />
      <Outlet />
      <Sonner />
    </>
  )
}

export default Layout
