import { Outlet } from "react-router"
import Sonner from "@/components/ui/sonner"
import { useMeOnSignIn } from "@/features/user"
import Header from "@/pages/layout/components/header/header"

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
