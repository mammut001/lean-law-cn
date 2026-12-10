import type { Metadata } from "next"
import { Suspense } from "react"
import { LawBrowser } from "./law-browser"

export const metadata: Metadata = { title: "条文" }

export default function ExplorePage() {
  return (
    <div className="mx-auto max-w-[1200px] px-5 pt-10 sm:px-8">
      <h1 className="font-serif text-[2rem] font-bold text-ink">条文</h1>
      <p className="mt-2 max-w-[42rem] text-ink-2">
        民法典和劳动合同法的官方全文。带下划线的是本法内部的引用，点一下跳到被引的条；虚线是引用其他法律。
        右边列出这一条引用了谁、被谁引用，以及它在 Lean 里的名字。
      </p>
      <Suspense fallback={<p className="mt-10 text-ink-3">正在载入……</p>}>
        <LawBrowser />
      </Suspense>
    </div>
  )
}
