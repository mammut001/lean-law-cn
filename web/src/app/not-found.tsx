import type { Metadata } from "next"
import Link from "next/link"

export const metadata: Metadata = { title: "没有这一页" }

export default function NotFound() {
  return (
    <div className="mx-auto max-w-[1200px] px-5 pt-16 pb-8 sm:px-8">
      <p className="font-serif text-sm tracking-[0.12em] text-zhu">404</p>
      <h1 className="mt-2 font-serif text-[2rem] font-bold text-ink">没有这一页</h1>
      <p className="mt-3 max-w-[42rem] text-ink-2">
        网址可能写错了，或者这一页已经移走。可以回到首页，或者直接去查条文、看检查发现的问题。
      </p>
      <ul className="mt-6 flex flex-wrap gap-x-6 gap-y-2 text-[0.9375rem]">
        {[
          { href: "/", label: "回到首页" },
          { href: "/explore", label: "查条文" },
          { href: "/findings", label: "看发现" },
          { href: "/corpus", label: "全语料" },
          { href: "/method", label: "方法" },
        ].map((l) => (
          <li key={l.href}>
            <Link href={l.href} className="text-ink underline underline-offset-4">
              {l.label}
            </Link>
          </li>
        ))}
      </ul>
    </div>
  )
}
