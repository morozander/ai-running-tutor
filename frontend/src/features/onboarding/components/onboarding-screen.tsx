import { type ReactNode, useId } from "react"

export function OnboardingScreen({ title, children }: { title: string; children: ReactNode }) {
  const titleId = useId()

  return (
    <section aria-labelledby={titleId} className="mx-auto flex w-full max-w-md flex-col gap-4 p-4">
      <h1 id={titleId} className="font-semibold text-2xl">
        {title}
      </h1>
      {children}
    </section>
  )
}
