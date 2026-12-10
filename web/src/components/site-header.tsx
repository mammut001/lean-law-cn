import Link from "next/link"
import { REPO } from "@/lib/site"

const NAV = [
  { href: "/explore", label: "条文" },
  { href: "/findings", label: "发现" },
  { href: "/corpus", label: "全语料" },
  { href: "/method", label: "方法" },
]

// 红头：机关名用朱红宋体，下面一道红线
export function SiteHeader() {
  return (
    <header className="border-b-2 border-zhu bg-paper">
      <div className="mx-auto flex max-w-[1200px] flex-wrap items-baseline justify-between gap-x-8 gap-y-1 px-5 pt-5 pb-3 sm:px-8">
        <Link href="/" className="font-serif text-[1.375rem] leading-none font-bold tracking-[0.12em] text-zhu">
          用 Lean 检查中国法律
        </Link>
        <nav aria-label="主导航" className="flex items-baseline gap-5 text-[0.9375rem] text-ink-2">
          {NAV.map((n) => (
            <Link key={n.href} href={n.href} className="hover:text-ink hover:underline underline-offset-4">
              {n.label}
            </Link>
          ))}
          <a href={REPO} className="hover:text-ink hover:underline underline-offset-4">
            GitHub
          </a>
        </nav>
      </div>
    </header>
  )
}
