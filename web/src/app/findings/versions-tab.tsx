import Link from "next/link"
import { describeT } from "@/components/article-text"
import { Basis } from "@/components/section"
import { Seal } from "@/components/seal"
import { fmt, int2cn } from "@/lib/site"
import type { Target, VersionStatus } from "@/lib/types"

export type VersionMoved = {
  id: string
  doc: string
  group: string
  published: string
  key: string
  label: string
  text: string
  citedId: string
  cited: string
  citedEffective: string
  target: Target
  status: VersionStatus
  old: { doc: string; published: string; effective: string } | null
  to: string | null
  ratio: number
}

type Counts = Record<string, number>
export type VersionSummary = Counts & { ok: Counts; missing: Counts }

/** 找得到的引用里，能拿引用方公布时的旧版本逐条对照的处数 */
export const comparedCount = (s: VersionSummary) =>
  ["same", "cosmetic", "revised", "moved", "moved_revised", "replaced", "range"].reduce((k, x) => k + (s.ok[x] ?? 0), 0)

const keyLabel = (k: string) => {
  const [n, s] = k.split("-").map(Number)
  return `第${int2cn(n)}条${s ? `之${int2cn(s)}` : ""}`
}
const short = (t: string) => t.replace("中华人民共和国", "")

export function VersionsTab({ items, summary: s }: { items: VersionMoved[]; summary: VersionSummary }) {
  const docs = new Map<string, VersionMoved[]>()
  for (const m of items) docs.set(m.id, [...(docs.get(m.id) ?? []), m])
  const ok = s.ok
  const okCompared = comparedCount(s)
  const okNewer = okCompared + (ok.no_old ?? 0) + (ok.published_before ?? 0)
  return (
    <div className="space-y-10">
      <div className="max-w-[46rem] space-y-3 text-[0.9375rem] leading-[1.85] text-ink-2">
        <p>
          现行文本里找得到的引用中，有 {fmt(okNewer)} 处的被引法律是在引用方公布之后才修订施行的。条号还在，说的未必还是原来那一条。
          这里拿引用方公布时施行的版本逐条对照，一共 {s.old_versions} 份：数据库里标为“已修改”的旧版本{" "}
          {s.old_versions - s.npc_versions - s.criminal_versions} 份；数据库没有的，刑法由数据库 2009 年的文本依次用上各次修正案推出{" "}
          {s.criminal_versions} 版（推到 2021 年的那一版，和数据库现行文本逐条比，Lean 证明只差第一百九十条一个逗号），
          其余 {s.npc_versions} 份取自中国人大网（常委会公报、法律文献等栏目）。
        </p>
        <p>
          能对照的 {fmt(okCompared)} 处：<span className="text-zhu-2">{ok.moved} 处当时引的那一条，原文一字不差挪到了别的条号</span>
          （Lean 证明：旧版本那一条和现行另一条全文相同，和现行同号条全文不同）；{ok.moved_revised}{" "}
          处改写后最像另一条（程序估计）；{ok.replaced} 处同一个条号已经是别的内容；{ok.same} 处原文一字未改，{ok.revised + ok.cosmetic}{" "}
          处同一条改过（其中 {s.revised_target_same} 处被引的那一款、项本身没变）。
        </p>
        <p className="text-ink-3">
          没法对照的：引用方公布时施行的版本，数据库里没有、中国人大网上也还没找到的 {fmt(ok.no_old)} 处；
          引用方公布时被引法律的现行版本已经公布、只是还没施行 {fmt(ok.published_before)} 处，按引的就是现行版本算；
          “第N条至第M条”{ok.range} 处，不逐条对照。
        </p>
        <p className="text-ink-3">
          现行文本里找不到的 {s.missing.moved + s.missing.moved_revised + s.missing.replaced} 处也对照过，结论写在“法律之间的引用”那一栏里。
        </p>
      </div>

      <div className="space-y-8">
        {[...docs.values()]
          .sort((a, b) => b.length - a.length)
          .map((ms) => (
            <div key={ms[0].id} className="space-y-3">
              <p className="font-serif text-lg text-ink">
                <span className="mr-2 font-sans text-sm text-zhu-2 tabular-nums">{ms.length} 处</span>
                <Link href={`/explore?doc=${ms[0].id}`} className="underline-offset-4 hover:underline">
                  {ms[0].doc}
                </Link>
                <span className="ml-2 font-sans text-sm text-ink-3">
                  {ms[0].group}，{ms[0].published} 公布
                </span>
              </p>
              <ul className="divide-y divide-rule border-y border-rule">
                {ms.map((m, i) => (
                  <li
                    key={i}
                    className="grid gap-x-6 gap-y-1 py-3 text-[0.9375rem] sm:grid-cols-[minmax(0,1fr)_minmax(0,1.3fr)_auto]"
                  >
                    <div>
                      <Link href={`/explore?doc=${m.id}&a=${m.key}`} className="text-ink underline decoration-ink-3 underline-offset-4">
                        {m.label}
                      </Link>
                      <span className="law ml-2 text-zhu-2">“{m.text}”</span>
                    </div>
                    <div className="text-ink-2">
                      《{short(m.cited)}》
                      {m.old && (
                        <Link
                          href={`/explore?doc=${m.old.doc}&a=${m.target.s ? `${m.target.a}-${m.target.s}` : m.target.a}`}
                          className="text-ink underline decoration-ink-3 underline-offset-4"
                        >
                          {m.old.published} 公布的版本{describeT(m.target)}
                        </Link>
                      )}
                      {m.status === "moved" && m.to && (
                        <>
                          ，原文现在一字不差在{" "}
                          <Link href={`/explore?doc=${m.citedId}&a=${m.to}`} className="text-ink underline decoration-ink-3 underline-offset-4">
                            {keyLabel(m.to)}
                          </Link>
                        </>
                      )}
                      {m.status === "moved_revised" && m.to && (
                        <>
                          ，改写后最像现在的{" "}
                          <Link href={`/explore?doc=${m.citedId}&a=${m.to}`} className="text-ink underline decoration-ink-3 underline-offset-4">
                            {keyLabel(m.to)}
                          </Link>
                          （相似度 {Math.round(m.ratio * 100)}%）
                        </>
                      )}
                      {m.status === "replaced" && <>，现行的同号条已是别的内容（相似度 {Math.round(m.ratio * 100)}%）</>}。
                      <span className="block text-xs text-ink-3">现行版本 {m.citedEffective} 施行</span>
                    </div>
                    <div className="flex items-start">
                      {m.status === "moved" ? <Seal size={30} /> : <Basis kind="mechanical" />}
                    </div>
                  </li>
                ))}
              </ul>
            </div>
          ))}
      </div>
    </div>
  )
}
