import { Outlet } from "react-router"
import Header from "@/components/header/header"
import Sonner from "@/components/ui/sonner"
import { useMeOnSignIn } from "@/features/user"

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
