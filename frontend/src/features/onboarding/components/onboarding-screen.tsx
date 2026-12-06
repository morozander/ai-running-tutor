import { type ReactNode, useId } from "react"

import cn from "@/lib/cn/cn"

type OnboardingScreenProps = {
  title: string
  /** The line above the title. */
  eyebrow?: string
  description?: string
  /** Wide screens show this beside the page. */
  aside?: ReactNode
  /** What sits above the title: the way back, and how far along. */
  top?: ReactNode
  /** An icon in a grey circle above the title, for a screen that holds the runner back. */
  icon?: ReactNode
  centered?: boolean
  children: ReactNode
}

/** The page frame: a sidebar on wide screens, one column on narrow ones. */
export function OnboardingScreen({ title, eyebrow, description, aside, top, icon, centered, children }: OnboardingScreenProps) {
  const titleId = useId()

  return (
    <div className="md:grid md:min-h-[calc(100vh-3.5rem)] md:grid-cols-[320px_1fr]">
      {aside && <aside className="hidden border-r bg-muted/40 p-8 md:block">{aside}</aside>}
      <section aria-labelledby={titleId} className="mx-auto flex min-h-[calc(100svh-3rem)] w-full max-w-[560px] flex-col gap-6 px-4 py-4 md:min-h-0 md:py-16">
        {top}
        {icon && (
          <div aria-hidden className="mx-auto flex size-14 items-center justify-center rounded-full bg-muted text-foreground [&_svg]:size-6">
            {icon}
          </div>
        )}
        <header className={cn("space-y-2", centered && "text-center")}>
          {eyebrow && <p className="font-bold text-primary text-xs uppercase tracking-wide">{eyebrow}</p>}
          <h1 id={titleId} className="font-bold text-2xl md:text-3xl">
            {title}
          </h1>
          {description && <p className="text-muted-foreground">{description}</p>}
        </header>
        {children}
      </section>
    </div>
  )
}
