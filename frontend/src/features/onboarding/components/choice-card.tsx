import { Check } from "lucide-react"
import type { ComponentProps, ReactNode } from "react"

import cn from "@/lib/cn/cn"

type ChoiceCardProps = Omit<ComponentProps<"input">, "type" | "children"> & {
  type: "radio" | "checkbox"
  label: string
  /** Sits at the end of the card, outside the label: a field that belongs to the choice. */
  trailing?: ReactNode
}

/** A native radio or checkbox shown as a card. The input keeps its semantics and its focus. */
export function ChoiceCard({ type, label, trailing, className, ...input }: ChoiceCardProps) {
  return (
    <div
      className={cn(
        "flex items-center gap-3 rounded-lg border bg-background px-3 py-2.5 text-[15px] has-[input:checked]:border-primary has-[input:checked]:bg-primary-soft has-[input:checked]:text-primary-soft-foreground has-[input:focus-visible]:ring-[3px] has-[input:focus-visible]:ring-ring/50",
        className,
      )}
    >
      <label className="flex min-h-6 flex-1 cursor-pointer items-center gap-3">
        <input className="peer sr-only" type={type} {...input} />
        <span
          aria-hidden
          className={cn(
            "flex size-4 shrink-0 items-center justify-center border text-primary-foreground peer-checked:border-primary peer-checked:bg-primary",
            type === "radio" ? "rounded-full peer-checked:shadow-[inset_0_0_0_3px_var(--primary-soft)]" : "rounded-[4px] peer-checked:[&>svg]:opacity-100",
          )}
        >
          {type === "checkbox" && <Check className="size-3 opacity-0" strokeWidth={3} />}
        </span>
        {label}
      </label>
      {trailing}
    </div>
  )
}
