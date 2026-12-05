import { Link, useLocation } from "react-router"

type AuthSwitchProps = {
  to: string
  question: string
  linkLabel: string
}

export function AuthSwitch({ question, linkLabel, to }: AuthSwitchProps) {
  const { state } = useLocation()

  return (
    <p className="text-center text-muted-foreground text-sm">
      {question}{" "}
      <Link to={to} state={state} className="text-primary underline-offset-4 hover:underline">
        {linkLabel}
      </Link>
    </p>
  )
}
