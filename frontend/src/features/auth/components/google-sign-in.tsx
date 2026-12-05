import { toast } from "sonner"

import GoogleIcon from "@/components/icons/google-icon"
import Button from "@/components/ui/button"
import useAuth from "@/context/auth-provider/use-auth"
import { getAuthErrorMessage } from "@/features/auth/model/auth-errors"

export function GoogleSignIn() {
  const { signInWithGoogle } = useAuth()

  const onClick = () => signInWithGoogle().catch(error => toast.error(getAuthErrorMessage(error, "Google sign-in failed. Try again.")))

  return (
    <>
      <Button type="button" variant="outline" className="w-full cursor-pointer gap-3" onClick={onClick}>
        <GoogleIcon />
        Continue with Google
      </Button>
      <div className="relative">
        <div className="absolute inset-0 flex items-center">
          <span className="w-full border-t" />
        </div>
        <div className="relative flex justify-center text-xs uppercase">
          <span className="bg-background px-2 text-muted-foreground">or</span>
        </div>
      </div>
    </>
  )
}
