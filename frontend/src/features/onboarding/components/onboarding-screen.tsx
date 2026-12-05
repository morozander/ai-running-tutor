import type { ReactNode } from "react"

export function OnboardingScreen({ title, children }: { title: string; children: ReactNode }) {
  return (
    <section className="mx-auto flex w-full max-w-md flex-col gap-4 p-4">
      <h1 className="font-semibold text-2xl">{title}</h1>
      {children}
    </section>
  )
}
