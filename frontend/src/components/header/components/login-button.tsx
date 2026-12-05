import { useNavigate } from "react-router"

import Button from "@/components/ui/button"
import useAuth from "@/context/auth-provider/use-auth"
import { ROUTES } from "@/shared/config/routes"

function LoginButton() {
  const { isAuthenticated, signOut } = useAuth()
  const navigate = useNavigate()

  if (isAuthenticated) {
    return (
      <Button className="cursor-pointer" onClick={() => signOut()}>
        Log Out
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
