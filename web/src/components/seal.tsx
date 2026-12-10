import { cn } from "@/lib/utils"

/**
 * 朱文方印，只给"Lean 内核检查过"的结论盖。两个字竖排："已验"。
 */
export function Seal({ text = "已验", size = 52, className }: { text?: string; size?: number; className?: string }) {
  const chars = [...text].slice(0, 2)
  return (
    <svg
      viewBox="0 0 100 100"
      width={size}
      height={size}
      role="img"
      aria-label="Lean 内核已验证"
      className={cn("shrink-0 -rotate-3", className)}
    >
      <rect x="3" y="3" width="94" height="94" rx="6" fill="var(--zhu)" />
      <rect x="10" y="10" width="80" height="80" rx="3" fill="none" stroke="#fff" strokeWidth="3" />
      {chars.map((c, i) => (
        <text
          key={i}
          x={50}
          y={i === 0 ? 33 : 71}
          textAnchor="middle"
          dominantBaseline="middle"
          fill="#fff"
          style={{ fontFamily: "var(--font-serif)", fontWeight: 900, fontSize: 36 }}
        >
          {c}
        </text>
      ))}
    </svg>
  )
}
