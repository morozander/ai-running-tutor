import { Link, useLocation } from "react-router"

type AuthSwitchProps = {
  question: string
  linkLabel: string
  to: string
}

/** The link between sign-in and sign-up. It carries the navigation state, so the asked-for page isn't lost. */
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
