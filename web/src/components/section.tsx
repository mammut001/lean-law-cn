import { cn } from "@/lib/utils"

export function Section({
  id,
  title,
  lede,
  children,
  className,
}: {
  id?: string
  title: React.ReactNode
  lede?: React.ReactNode
  children: React.ReactNode
  className?: string
}) {
  return (
    <section id={id} className={cn("mx-auto max-w-[1200px] scroll-mt-6 px-5 pt-20 sm:px-8", className)}>
      <div className="max-w-[42rem] space-y-3">
        <h2 className="font-serif text-[1.75rem] leading-snug font-bold text-ink sm:text-[2rem]">{title}</h2>
        {lede && <div className="space-y-3 text-[1.0625rem] leading-[1.85] text-ink-2">{lede}</div>}
      </div>
      <div className="mt-8">{children}</div>
    </section>
  )
}

/** "程序发现""人工判断"：方形墨框小标签。"Lean 证明"用印章，不用这个。 */
export function Basis({ kind }: { kind: "mechanical" | "reading" }) {
  return (
    <span
      className={cn(
        "inline-flex items-center rounded-[2px] px-1.5 py-0.5 text-xs leading-none",
        kind === "mechanical" ? "border border-ink-2 text-ink-2" : "border border-dashed border-ink-3 text-ink-3",
      )}
    >
      {kind === "mechanical" ? "程序发现" : "人工判断"}
    </span>
  )
}
