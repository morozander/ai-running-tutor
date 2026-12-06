import { useTransition } from "react"
import { useNavigate } from "react-router"
import { toast } from "sonner"

import Button from "@/components/ui/button"
import useAuth from "@/context/auth-provider/use-auth"
import { ROUTES } from "@/shared/config/routes"

function LoginButton() {
  const { isAuthenticated, signOut } = useAuth()
  const navigate = useNavigate()
  const [isSigningOut, startSignOut] = useTransition()

  const onSignOut = () =>
    startSignOut(async () => {
      try {
        await signOut()
      } catch {
        toast.error("We couldn't sign you out. Try again.")
      }
    })

  if (isAuthenticated) {
    return (
      <Button className="cursor-pointer" isLoading={isSigningOut} onClick={onSignOut}>
        {isSigningOut ? "Signing out..." : "Log Out"}
      </Button>
    )
  }

  return (
    <Button className="cursor-pointer" onClick={() => navigate(ROUTES.SIGN_IN)}>
      Login
    </Button>
  )
}

export default LoginButton
