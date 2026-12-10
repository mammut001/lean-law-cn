import type { Metadata } from "next"
import summary from "@/data/summary.json"
import { GROUP_ORDER, GROUP_SHORT, fmt } from "@/lib/site"
import { CorpusTable } from "./corpus-table"

export const metadata: Metadata = { title: "全语料" }

type G = { documents?: number; checked_documents?: number; articles?: number; internal_references?: number; without_articles?: number; amending_documents?: number }

export default function CorpusPage() {
  const by = summary.corpus.by_group as Record<string, G>
  return (
    <div className="mx-auto max-w-[1200px] px-5 pt-10 sm:px-8">
      <h1 className="font-serif text-[2rem] font-bold text-ink">全语料</h1>
      <p className="mt-2 max-w-[42rem] text-ink-2">
        国家法律法规数据库里标为有效或尚未生效的国家层面文件，{summary.sources.official_retrieved} 下载，共 {fmt(summary.corpus.documents)} 份。
        每一份在 Lean 里都有自己的模块，点标题读全文。修正案、修改决定之类在改写别的文件，不参加本文件内部的引用检查；
        不分条的文件在 Lean 里只有全文，另外参加废止法律的扫描。
      </p>
      <div className="mt-8 overflow-x-auto">
        <table className="w-full min-w-[40rem] text-sm">
          <thead>
            <tr className="border-b border-rule text-left text-ink-2">
              <th className="py-2 pr-4 font-normal">类别</th>
              <th className="py-2 pr-4 text-right font-normal">份数</th>
              <th className="py-2 pr-4 text-right font-normal">参加引用检查</th>
              <th className="py-2 pr-4 text-right font-normal">条数</th>
              <th className="py-2 pr-4 text-right font-normal">内部引用</th>
              <th className="py-2 text-right font-normal">不分条</th>
            </tr>
          </thead>
          <tbody>
            {GROUP_ORDER.map((g) => {
              const v = by[g] ?? {}
              return (
                <tr key={g} className="border-b border-rule/70">
                  <td className="py-2 pr-4 text-ink">{GROUP_SHORT[g] ?? g}</td>
                  <td className="py-2 pr-4 text-right tabular-nums">{fmt(v.documents ?? 0)}</td>
                  <td className="py-2 pr-4 text-right tabular-nums">{fmt(v.checked_documents ?? 0)}</td>
                  <td className="py-2 pr-4 text-right tabular-nums">{v.articles ? fmt(v.articles) : "—"}</td>
                  <td className="py-2 pr-4 text-right tabular-nums">{v.internal_references !== undefined ? fmt(v.internal_references) : "—"}</td>
                  <td className="py-2 text-right tabular-nums">{fmt(v.without_articles ?? 0)}</td>
                </tr>
              )
            })}
            <tr className="font-semibold">
              <td className="py-2 pr-4">合计</td>
              <td className="py-2 pr-4 text-right tabular-nums">{fmt(summary.corpus.documents)}</td>
              <td className="py-2 pr-4 text-right tabular-nums">{fmt(summary.corpus.checked_documents)}</td>
              <td className="py-2 pr-4 text-right tabular-nums">{fmt(summary.corpus.articles)}</td>
              <td className="py-2 pr-4 text-right tabular-nums">{fmt(summary.corpus.internal_references)}</td>
              <td className="py-2 text-right tabular-nums">{fmt(summary.corpus.without_articles)}</td>
            </tr>
          </tbody>
        </table>
      </div>
      <CorpusTable />
    </div>
  )
}
