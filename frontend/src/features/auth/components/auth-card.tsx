import type { ReactNode } from "react"

type AuthCardProps = {
  title: string
  children: ReactNode
}

export function AuthCard({ title, children }: AuthCardProps) {
  return (
    <section className="container mx-auto flex min-h-[80vh] items-center justify-center p-2">
      <div className="w-full max-w-sm space-y-6">
        <h1 className="text-center font-bold text-2xl">{title}</h1>
        {children}
      </div>
    </section>
  )
}
