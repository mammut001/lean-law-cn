"use client"

import { useEffect, useMemo, useState, useSyncExternalStore } from "react"
import Link from "next/link"
import type { BriefArticle, Citation, RepealedLaw } from "@/lib/types"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { CrossTab, type CrossMissing, type CrossSummary } from "./cross-tab"
import { VersionsTab, type VersionMoved, type VersionSummary } from "./versions-tab"
import { HierarchyTab, type HierarchyData, type HierarchySummary } from "./hierarchy-tab"
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table"
import { Input } from "@/components/ui/input"
import { Switch } from "@/components/ui/switch"
import { Label } from "@/components/ui/label"
import { ArticleText } from "@/components/article-text"
import { Seal } from "@/components/seal"

type RefFault = {
  id: string
  lean: string
  doc: string
  group: string
  published: string
  article: BriefArticle
  p: number
  i: number
  st: number
  en: number
  text: string
}
type StructFault = { id: string; lean: string; doc: string; group: string; published: string; problem: string }
type Anomaly = { doc: string; group: string; published: string; where: string; kind: string; context: string }
type LrbText = { law: string; article: string | number; para: string | number; item: string | number; lrb: string; official: string; diff: string }

const TABS = ["repealed", "cross", "versions", "hierarchy", "refs", "structure", "text", "laws", "lrb"]
const subscribeHash = (cb: () => void) => {
  window.addEventListener("hashchange", cb)
  return () => window.removeEventListener("hashchange", cb)
}

const noopSubscribe = () => () => {}

const short = (t: string) => t.replace("中华人民共和国", "")

export function FindingsTabs({
  refFaults,
  structureFaults,
  anomalies,
  citations,
  laws,
  lrbTexts,
  crossMissing,
  crossSummary,
  versionMoved,
  versionSummary,
  hierarchy,
  hierarchySummary,
}: {
  refFaults: RefFault[]
  structureFaults: StructFault[]
  anomalies: Anomaly[]
  citations: Citation[]
  laws: RepealedLaw[]
  lrbTexts: LrbText[]
  crossMissing: CrossMissing[]
  crossSummary: CrossSummary
  versionMoved: VersionMoved[]
  versionSummary: VersionSummary
  hierarchy: HierarchyData
  hierarchySummary: HierarchySummary
}) {
  const citing = citations.filter((c) => !c.repealClause && !c.amending)
  // 网址里的 #cross 之类直接打开对应的标签
  const hash = useSyncExternalStore(subscribeHash, () => window.location.hash.slice(1), () => "")
  // 水合那一刻 hydrated 为 false，页面还显示服务端渲染的第一个标签。网址带 #标签 时，页面里的小脚本先把标签区藏起来，
  // 等客户端读到 hash、切到对的标签后再显示，免得先闪一下第一个标签
  const hydrated = useSyncExternalStore(noopSubscribe, () => true, () => false)
  useEffect(() => {
    if (hydrated) document.documentElement.removeAttribute("data-pending-tab")
  }, [hydrated])
  const [picked, setPicked] = useState<string | null>(null)
  const tab = picked ?? (TABS.includes(hash) ? hash : "repealed")
  return (
    <Tabs
      value={tab}
      onValueChange={(v) => {
        setPicked(v)
        history.replaceState(null, "", `#${v}`)
      }}
      className="mt-8"
      data-findings-tabs
    >
      <TabsList className="h-auto w-full flex-wrap justify-start group-data-horizontal/tabs:h-auto [&>*]:flex-none">
        <TabsTrigger value="repealed">引用已废止的法律（{new Set(citing.map((c) => c.doc)).size} 份）</TabsTrigger>
        <TabsTrigger value="cross">法律之间的引用（找不到 {crossMissing.length}）</TabsTrigger>
        <TabsTrigger value="versions">引用的条挪了（{versionMoved.length}）</TabsTrigger>
        <TabsTrigger value="hierarchy">上位法和下位法（依据废止 {hierarchy.repealed.length}）</TabsTrigger>
        <TabsTrigger value="refs">找不到目标的引用（{refFaults.length}）</TabsTrigger>
        <TabsTrigger value="structure">缺条号（{structureFaults.length}）</TabsTrigger>
        <TabsTrigger value="text">官方文本的排版与笔误（{anomalies.length}）</TabsTrigger>
        <TabsTrigger value="laws">整部废止的法律（{laws.length}）</TabsTrigger>
        <TabsTrigger value="lrb">LawRefBook 文本差异（{lrbTexts.length}）</TabsTrigger>
      </TabsList>

      <TabsContent value="repealed" className="pt-6">
        <CitationTable citations={citations} />
      </TabsContent>

      <TabsContent value="cross" className="pt-6">
        <CrossTab items={crossMissing} summary={crossSummary} versions={versionSummary} />
      </TabsContent>

      <TabsContent value="versions" className="pt-6">
        <VersionsTab items={versionMoved} summary={versionSummary} />
      </TabsContent>

      <TabsContent value="hierarchy" className="pt-6">
        <HierarchyTab data={hierarchy} summary={hierarchySummary} />
      </TabsContent>

      <TabsContent value="refs" className="space-y-10 pt-6">
        {refFaults.map((f, i) => (
          <article key={i} className="grid gap-x-10 gap-y-4 lg:grid-cols-[minmax(0,7fr)_minmax(0,4fr)]">
            <div className="space-y-3">
              <h3 className="font-serif text-lg text-ink">
                {f.doc}
                <span className="ml-2 font-sans text-sm text-ink-3">
                  {f.group}，{f.published}
                </span>
              </h3>
              <ArticleText label={f.article.label} paras={f.article.paras} mark={[f.p, f.i, f.st, f.en]} />
            </div>
            <div className="flex items-start gap-3 lg:pt-9">
              <Seal size={46} />
              <p className="text-[0.9375rem] text-ink-2">
                “{f.text}”指向的款在官方文本中不存在。Lean 定理{" "}
                <code className="font-mono text-[0.8125rem] break-all">{f.lean}.faults_none</code> 证明了这一点。
                <Link className="ml-1 text-ink underline underline-offset-4" href={`/explore?doc=${f.id}&a=${f.article.n}`}>
                  在条文页看
                </Link>
              </p>
            </div>
          </article>
        ))}
      </TabsContent>

      <TabsContent value="structure" className="pt-6">
        <SimpleTable
          head={["文件", "类别", "公布日期", "问题", "依据"]}
          rows={structureFaults.map((f) => [
            <Link key="d" className="text-ink underline underline-offset-4" href={`/explore?doc=${f.id}`}>
              {f.doc}
            </Link>,
            f.group,
            f.published,
            f.problem,
            <span key="b" className="inline-flex items-center gap-2" title={`${f.lean}.missing`}>
              <Seal size={26} />
              <code className="font-mono text-xs">missing</code>
            </span>,
          ])}
        />
      </TabsContent>

      <TabsContent value="text" className="pt-6">
        <SimpleTable
          head={["文件", "公布日期", "位置", "情况", "上下文"]}
          rows={anomalies.map((a) => [a.doc, a.published, a.where, a.kind, a.context ? `……${a.context}……` : ""])}
        />
      </TabsContent>

      <TabsContent value="laws" className="pt-6">
        <SimpleTable
          head={["法律", "最后版本", "废止日期", "废止它的文件"]}
          rows={laws.map((l) => [short(l.title), l.lastVersion, l.repealedOn || "查不到", l.repealedBy ? short(l.repealedBy) : "现行文本里没有废止条款"])}
        />
        <p className="mt-4 max-w-[42rem] text-sm text-ink-3">
          “整部废止”指数据库里这个标题的所有版本都标为已废止。废止日期取现行文本里废止条款所在文件的施行日期。
        </p>
      </TabsContent>

      <TabsContent value="lrb" className="pt-6">
        <SimpleTable
          head={["法律", "条", "款", "项", "差异"]}
          rows={lrbTexts.map((t) => [t.law, `第${t.article}条`, `第${t.para}款`, String(t.item) === "0" ? "" : `第${t.item}项`, t.diff])}
        />
      </TabsContent>
    </Tabs>
  )
}

function SimpleTable({ head, rows }: { head: string[]; rows: React.ReactNode[][] }) {
  return (
    <div className="overflow-x-auto">
      <Table>
        <TableHeader>
          <TableRow>
            {head.map((h) => (
              <TableHead key={h} className="text-ink-2">
                {h}
              </TableHead>
            ))}
          </TableRow>
        </TableHeader>
        <TableBody>
          {rows.map((r, i) => (
            <TableRow key={i}>
              {r.map((c, j) => (
                <TableCell key={j} className="align-top whitespace-normal text-ink">
                  {c}
                </TableCell>
              ))}
            </TableRow>
          ))}
        </TableBody>
      </Table>
    </div>
  )
}

function CitationTable({ citations }: { citations: Citation[] }) {
  const [q, setQ] = useState("")
  const [showClauses, setShowClauses] = useState(false)
  const [showAmending, setShowAmending] = useState(false)
  const rows = useMemo(
    () =>
      citations
        .filter((c) => (showClauses || !c.repealClause) && (showAmending || !c.amending))
        .filter((c) => !q || c.doc.includes(q) || c.law.includes(q) || c.context.includes(q))
        .sort((a, b) => a.law.localeCompare(b.law, "zh") || a.published.localeCompare(b.published)),
    [citations, q, showClauses, showAmending],
  )
  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center gap-x-6 gap-y-3">
        <Input value={q} onChange={(e) => setQ(e.target.value)} placeholder="按法律名、文件名或原文筛选" className="max-w-xs" aria-label="筛选" />
        <div className="flex items-center gap-2">
          <Switch id="sw-clause" checked={showClauses} onCheckedChange={setShowClauses} />
          <Label htmlFor="sw-clause" className="text-ink-2">也列出废止条款本身</Label>
        </div>
        <div className="flex items-center gap-2">
          <Switch id="sw-amend" checked={showAmending} onCheckedChange={setShowAmending} />
          <Label htmlFor="sw-amend" className="text-ink-2">也列出修正案、修改和授权类决定</Label>
        </div>
        <span className="text-sm text-ink-3 tabular-nums">{rows.length} 处</span>
      </div>
      <ul className="divide-y divide-rule border-y border-rule">
        {rows.map((c, i) => (
          <li key={i} className="grid gap-x-8 gap-y-1 py-3 md:grid-cols-[11rem_minmax(0,1fr)]">
            <div className="text-[0.9375rem]">
              <span className="text-ink">《{c.law}》</span>
              <span className="block text-sm tabular-nums text-ink-3">{c.repealedOn ? `${c.repealedOn} 废止` : "废止日期不明"}</span>
            </div>
            <div className="min-w-0 space-y-1">
              <p className="text-[0.9375rem] text-ink">
                {short(c.doc)}
                <span className="ml-2 text-sm text-ink-3">
                  {c.group}，{c.published} 公布，{c.where}
                </span>
                {(c.repealClause || c.transitional || c.amending) && (
                  <span className="ml-2 rounded-[2px] border border-rule px-1.5 py-0.5 text-xs text-ink-2">
                    {c.repealClause ? "废止条款" : c.transitional ? "过渡性规定" : "修改或授权类"}
                  </span>
                )}
              </p>
              <p className="law text-[0.9375rem] text-ink-2">……{c.context}……</p>
            </div>
          </li>
        ))}
      </ul>
    </div>
  )
}
