import Link from "next/link"
import { describeT } from "@/components/article-text"
import { Seal } from "@/components/seal"
import { fmt, int2cn } from "@/lib/site"
import type { Target } from "@/lib/types"
import { comparedCount, type VersionSummary } from "./versions-tab"

export type CrossMissing = {
  id: string
  doc: string
  group: string
  published: string
  key: string
  label: string
  text: string
  law: string
  citedId: string
  cited: string
  citedEffective: string
  newer: boolean
  target: Target
  citedShape: number[] | null
  citedMax: number
  v: { status: string; old: { doc: string; published: string } | null; to: string | null; ratio: number } | null
}

export type CrossSummary = {
  references: number
  citing_documents: number
  cited_documents: number
  ok: number
  missing: number
  repealed: number
  not_in_db: number
  old_version: number
  no_articles: number
  unparsed: number
  ok_cited_newer: number
  missing_cited_newer: number
}

/** 为什么找不到：被引的条在现行文本里是什么样子 */
function why(m: CrossMissing): string {
  const t = m.target
  const c = (n?: number) => int2cn(n ?? 0)
  const art = `第${c(t.a)}条${t.s ? `之${c(t.s)}` : ""}`
  const sh = m.citedShape
  if (!sh || t.kind === "article" || t.kind === "articleRange") return `现行文本没有${art}，最多到第${c(m.citedMax)}条`
  if (t.kind === "para") return `现行文本${art}只有${c(sh.length)}款`
  if (t.kind === "item") {
    if ((t.p ?? 0) > sh.length) return `现行文本${art}只有${c(sh.length)}款`
    const n = sh[(t.p ?? 1) - 1]
    return n ? `现行文本${art}第${c(t.p)}款只有${c(n)}项` : `现行文本${art}第${c(t.p)}款不分项`
  }
  const withItems = sh.filter((n) => n > 0)
  if (!withItems.length) return `现行文本${art}不分项`
  if (withItems.length > 1) return `现行文本${art}有${c(withItems.length)}款分项，没说是哪一款的`
  return `现行文本${art}只有${c(withItems[0])}项`
}

export function CrossTab({ items, summary: s, versions: v }: { items: CrossMissing[]; summary: CrossSummary; versions: VersionSummary }) {
  const docs = new Map<string, CrossMissing[]>()
  for (const m of items) docs.set(m.id, [...(docs.get(m.id) ?? []), m])
  const checked = s.ok + s.missing
  const compared = comparedCount(v)
  return (
    <div className="space-y-10">
      <div className="max-w-[46rem] space-y-3 text-[0.9375rem] leading-[1.85] text-ink-2">
        <p>
          {fmt(s.citing_documents)} 份文件引用了其他法律的条款，按目标计 {fmt(s.references)} 处。认出了被引法律和条款的{" "}
          {fmt(checked)} 处，到被引法律在数据库里的现行文本中查找：{fmt(s.ok)} 处找得到，{fmt(s.missing)} 处找不到。
          找得到、找不到都写成了 Lean 定理。
        </p>
        <p>
          找不到的 {s.missing} 处里，{s.missing_cited_newer} 处的被引法律，现行版本是在引用方公布之后才施行的：引用方写的时候多半没错，
          后来被引法律修订、条文重排，引用方没有跟着改。另外 {s.missing - s.missing_cited_newer} 处，引用方公布时被引法律的现行版本已经施行。
        </p>
        <p>
          找得到的 {fmt(s.ok)} 处里，也有 {fmt(s.ok_cited_newer)} 处的被引法律是后来才修订的。条号还在，说的可能已经不是原来那一条，
          所以拿引用方公布时施行的旧版本逐条对照过：能对照的 {fmt(compared)} 处里，{v.ok.moved} 处当时引的那一条，原文一字不差挪到了别的条号
          （Lean 证明），{v.ok.moved_revised} 处改写后最像另一条，{v.ok.replaced} 处同一个条号已经是别的内容。
          其余 {fmt(s.ok_cited_newer - compared)} 处没法对照：旧版本找不到，或者现行版本在引用方公布时已经公布、只是还没施行。
          结果在“引用的条挪了”那一栏。
        </p>
        <p className="text-ink-3">
          没法查的：引的是已废止的法律 {s.repealed} 处，数据库现行文件里没有这个名字 {s.not_in_db} 处（条约、部门规章、旧的试行法等），
          说的是修改前的版本 {s.old_version} 处，被引文件不分条 {s.no_articles} 处，没认出法律名或条号 {s.unparsed} 处。
        </p>
      </div>

      <div className="space-y-8">
        {[...docs.values()].sort((a, b) => b.length - a.length).map((ms) => (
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
                <li key={i} className="grid gap-x-6 gap-y-1 py-3 text-[0.9375rem] sm:grid-cols-[minmax(0,1fr)_minmax(0,1.2fr)_auto]">
                  <div>
                    <Link href={`/explore?doc=${m.id}&a=${m.key}`} className="text-ink underline decoration-ink-3 underline-offset-4">
                      {m.label}
                    </Link>
                    <span className="law ml-2 text-zhu-2">“{m.text}”</span>
                  </div>
                  <div className="text-ink-2">
                    <Link href={`/explore?doc=${m.citedId}&a=${m.target.s ? `${m.target.a}-${m.target.s}` : m.target.a}`} className="text-ink underline decoration-ink-3 underline-offset-4">
                      《{m.cited}》
                    </Link>
                    {describeT(m.target)}：{why(m)}。
                    {m.v?.old && (m.v.status === "moved" || m.v.status === "moved_revised") && m.v.to && (
                      <span className="block">
                        对照本文件公布时施行的版本（{m.v.old.published} 公布）：当时的这一条
                        {m.v.status === "moved" ? "，原文现在一字不差在" : "，改写后最像现在的"}
                        <Link
                          href={`/explore?doc=${m.citedId}&a=${m.v.to}`}
                          className="text-ink underline decoration-ink-3 underline-offset-4"
                        >
                          第{int2cn(Number(m.v.to.split("-")[0]))}条
                        </Link>
                        {m.v.status === "moved" ? "（Lean 证明）" : "（程序估计）"}。
                      </span>
                    )}
                    <span className={m.newer ? "block text-ink-3" : "block text-zhu-2"}>
                      {m.newer
                        ? `被引法律的现行版本 ${m.citedEffective} 才施行，晚于引用方公布`
                        : `引用方公布时，被引法律的现行版本（${m.citedEffective} 施行）已经施行`}
                    </span>
                  </div>
                  <div className="flex items-start">
                    <Seal size={30} />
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
