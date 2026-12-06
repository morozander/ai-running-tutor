import { Check, ChevronLeft } from "lucide-react"
import { Link } from "react-router"

import { Logo } from "@/components/brand/logo"
import Button from "@/components/ui/button"
import { ONBOARDING_STEPS } from "@/features/onboarding/model/steps"
import cn from "@/lib/cn/cn"

/** The way back and a thin bar of how far along. */
export function StepTop({ index, onBack }: { index: number; onBack?: () => void }) {
  const total = ONBOARDING_STEPS.length

  return (
    <div className="flex items-center gap-3">
      {onBack && (
        <Button className="cursor-pointer md:-ml-2" variant="ghost" size="sm" type="button" onClick={onBack}>
          <ChevronLeft />
          Back
        </Button>
      )}
      <div
        role="progressbar"
        aria-label="Onboarding progress"
        aria-valuemin={1}
        aria-valuemax={total}
        aria-valuenow={index + 1}
        className="h-1.5 flex-1 overflow-hidden rounded-full bg-muted md:hidden"
      >
        <div className="h-full rounded-full bg-primary" style={{ width: `${((index + 1) / total) * 100}%` }} />
      </div>
    </div>
  )
}

/** The steps down the side of a wide screen. A step already passed links back to it while it is open. */
export function StepSidebar({ index, openPaths }: { index: number; openPaths: readonly string[] }) {
  return (
    <div className="space-y-8">
      <Logo />
      <ol className="space-y-1">
        {ONBOARDING_STEPS.map((step, position) => {
          const isDone = position < index
          const isCurrent = position === index
          const marker = (
            <span
              aria-hidden
              className={cn(
                "flex size-5 shrink-0 items-center justify-center rounded-full border font-bold text-xs",
                isDone && "border-primary bg-primary text-primary-foreground",
                isCurrent && "border-primary text-primary",
                !isDone && !isCurrent && "text-muted-foreground",
              )}
            >
              {isDone ? <Check className="size-3" /> : position + 1}
            </span>
          )
          const rowClass = cn(
            "flex items-center gap-3 rounded-lg border border-transparent px-3 py-2 text-sm",
            isCurrent && "border-border bg-background shadow-xs",
            !isDone && !isCurrent && "text-muted-foreground",
          )

          return (
            <li key={step.id} aria-current={isCurrent ? "step" : undefined}>
              {isDone && openPaths.includes(step.path) ? (
                <Link className={cn(rowClass, "hover:bg-background")} to={step.path}>
                  {marker}
                  {step.title}
                </Link>
              ) : (
                <span className={rowClass}>
                  {marker}
                  {step.title}
                </span>
              )}
            </li>
          )
        })}
      </ol>
    </div>
  )
}
