import { Footprints } from "lucide-react"

import cn from "@/lib/cn/cn"

/** The product mark: a teal tile with a footprint, and the name. */
export function Logo({ className }: { className?: string }) {
  return (
    <span className={cn("inline-flex items-center gap-2 font-bold text-base", className)}>
      <span aria-hidden className="flex size-7 items-center justify-center rounded-lg bg-primary text-primary-foreground">
        <Footprints className="size-4" />
      </span>
      Running Tutor
    </span>
  )
}
