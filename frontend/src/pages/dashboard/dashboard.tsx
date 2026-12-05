import { useEffect } from "react"
import { toast } from "sonner"

import Loader from "@/components/ui/loader"
import { useMe } from "@/features/user/hooks/use-me"

const Dashboard = () => {
  const { me, error, isLoading } = useMe()

  useEffect(() => {
    if (error) {
      toast.error("Error occurred.")
    }
  }, [error])

  return (
    <section className="container mx-auto p-2">
      <h1 className="mb-1">Dashboard page</h1>
      {isLoading ? (
        <Loader />
      ) : (
        me && (
          <ul>
            <li>id: {me.id}</li>
          </ul>
        )
      )}
    </section>
  )
}

export default Dashboard
