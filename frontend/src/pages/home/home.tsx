import { useEffect } from "react"
import { useNavigate } from "react-router"

import Loader from "@/components/ui/loader"
import useAuth from "@/context/auth-provider/use-auth"
import { useMe } from "@/features/user/hooks/use-me"
import { ROUTES } from "@/shared/config/routes"

function Home() {
  const { isAuthenticated, isLoading } = useAuth()
  const navigate = useNavigate()

  const { me } = useMe()

  useEffect(() => {
    if (isLoading) {
      return
    }

    if (isAuthenticated) {
      navigate(ROUTES.HOME)
    }
  }, [isAuthenticated, isLoading, navigate])

  if (isLoading) {
    return <Loader />
  }

  return (
    <section className="container mx-auto p-2">
      <h1>Home page</h1>
      {me && <p>{me.id}</p>}
    </section>
  )
}

export default Home
