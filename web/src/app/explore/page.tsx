import type { Metadata } from "next"
import { Suspense } from "react"
import summary from "@/data/summary.json"
import { fmt } from "@/lib/site"
import { LawBrowser } from "./law-browser"

export const metadata: Metadata = { title: "条文" }

export default function ExplorePage() {
  return (
    <div className="mx-auto max-w-[1200px] px-5 pt-10 sm:px-8">
      <h1 className="font-serif text-[2rem] font-bold text-ink">条文</h1>
      <p className="mt-2 max-w-[42rem] text-ink-2">
        国家法律法规数据库现行的 {fmt(summary.corpus.documents)} 份国家层面文件，全部是官方全文，每一份在 Lean 里都有自己的模块。
        带下划线的是文件内部的引用，点一下跳到被引的条；虚线是引用其他法律；红色波浪线是找不到目标的引用。
      </p>
      <Suspense fallback={<p className="mt-10 text-ink-3">正在载入……</p>}>
        <LawBrowser />
      </Suspense>
    </div>
  )
}
