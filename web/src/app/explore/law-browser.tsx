"use client"

import { useEffect, useMemo, useRef, useState } from "react"
import Link from "next/link"
import { useRouter, useSearchParams } from "next/navigation"
import type { BasisMention, Article, ArticleRef, CorpusDoc, DocJson, TreeNode } from "@/lib/types"
import { ArticleText, VERSION_BAD, describeCross, describeTarget, describeVersion } from "@/components/article-text"
import { Input } from "@/components/ui/input"
import { Seal } from "@/components/seal"
import { cn2int, flkDetail, int2cn, leanFile } from "@/lib/site"
import { cn } from "@/lib/utils"
import { DocPicker } from "./doc-picker"
import { DocTable } from "@/components/doc-table"

export const CIVIL_CODE = "ff808081729d1efe01729d50b5c500bf"
export const LABOR_CONTRACT_LAW = "2c909fdd678bf17901678bf74d7106b3"
const START: Record<string, string> = { [CIVIL_CODE]: "1127", [LABOR_CONTRACT_LAW]: "47" }

type Incoming = { from: Article; ref: ArticleRef }

/** 条在网址和列表里的键："120"，或者"之一"写成 "120-1" */
const keyOf = (n: number, s = 0) => (s ? `${n}-${s}` : String(n))
const artKey = (a: Article) => keyOf(a.n, a.s)
const keyLabel = (k: string) => {
  const [n, s] = k.split("-").map(Number)
  return `第${int2cn(n)}条${s ? `之${int2cn(s)}` : ""}`
}

/** 引用指向哪一条（整编、整章、条的范围取第一条） */
function targetKey(r: ArticleRef): string | null {
  if (r.external || r.ok === false || !r.span) return null
  const t = r.target
  if (t.kind === "article" || t.kind === "para" || t.kind === "item" || t.kind === "itemOfArticle") return keyOf(t.a, t.s)
  return keyOf(r.span[0])
}

/** "1127"、"第一千一百二十七条"、"第一百二十条之一"、"120-1" */
function parseQuery(q: string): string | null {
  const t = q.trim().replace(/^第/, "").replace(/条$/, "")
  const m = t.match(/^([\d零〇一二两三四五六七八九十百千]+)(?:条?(?:之|-)([\d零〇一二两三四五六七八九十]+))?$/)
  if (!m) return null
  const num = (x: string) => (/^\d+$/.test(x) ? Number(x) : cn2int(x))
  return keyOf(num(m[1]), m[2] ? num(m[2]) : 0)
}

const PAGE = 40

/** 连续、所在章节相同的条为一组：中间那一栏一次显示一组。不分章的长文件每 40 条一组。 */
function runs(articles: Article[]): Article[][] {
  const out: Article[][] = []
  let prev = ""
  for (const a of articles) {
    const p = a.path.join("/")
    if (!out.length || p !== prev || out[out.length - 1].length >= PAGE) out.push([])
    out[out.length - 1].push(a)
    prev = p
  }
  return out
}

/** 一组的名字：章节标题，没有就写条号范围 */
function runTitle(g: Article[]): string {
  const p = g[0].path.at(-1)
  return p ?? `${g[0].label}至${g[g.length - 1].label}`
}

const THEOREM_TEXT: [RegExp, string][] = [
  [/^skeleton_from_text$/, "骨架就是从全文数出来的"],
  [/^numbering$/, "条号连续"],
  [/^missing$/, "缺的条号确实不在"],
  [/_unresolved$/, "每处引用都找得到目标"],
  [/^faults_none$/, "标红的引用确实找不到目标"],
  [/_missing_none$/, "标红的法律间引用在被引法律现行文本里确实找不到"],
  [/^then_.*_found$/, "被引法律修订过的，引用目标在当时的版本里找得到"],
  [/_found$/, "引用其他法律的条款在现行文本里找得到"],
  [/_same$/, "当时引的那一条，现行文本一字未改"],
  [/_moved_/, "当时引的那一条，原文一字不差挪到了别的条"],
  [/_changed$/, "当时引的那一条，现行文本内容不同"],
  [/_quoted$/, "引用文字都出自原文"],
]

function theoremGroups(names: string[]) {
  const out: { text: string; names: string[] }[] = []
  for (const n of names) {
    const text = THEOREM_TEXT.find(([re]) => re.test(n))?.[1] ?? n
    const g = out.find((x) => x.text === text)
    if (g) g.names.push(n)
    else out.push({ text, names: [n] })
  }
  return out
}

export function LawBrowser() {
  const sp = useSearchParams()
  const router = useRouter()
  const docId = sp.get("doc") ?? (sp.get("law") === "lcl" ? LABOR_CONTRACT_LAW : CIVIL_CODE)
  const [docs, setDocs] = useState<Record<string, DocJson | "missing">>({})
  const [index, setIndex] = useState<CorpusDoc[] | null>(null)
  const [query, setQuery] = useState("")
  const [tocOpen, setTocOpen] = useState(false)
  const loaded = docs[docId]
  const doc = loaded && loaded !== "missing" ? loaded : null

  useEffect(() => {
    fetch("/data/corpus.json")
      .then((r) => r.json())
      .then(setIndex)
  }, [])
  useEffect(() => {
    if (docs[docId]) return
    fetch(`/data/docs/${docId}.json`)
      .then((r) => (r.ok ? r.json() : "missing"))
      .then((d: DocJson | "missing") => setDocs((x) => ({ ...x, [docId]: d })))
  }, [docId, docs])

  const go = (id: string, key?: string) =>
    router.replace(`/explore?doc=${id}${key ? `&a=${key}` : ""}`, { scroll: false })

  const byKey = useMemo(() => new Map(doc?.articles.map((a) => [artKey(a), a]) ?? []), [doc])
  const firstOf = useMemo(() => {
    const m = new Map<number, Article>()
    for (const a of doc?.articles ?? []) if (!m.has(a.n)) m.set(a.n, a)
    return m
  }, [doc])
  const incoming = useMemo(() => {
    const m = new Map<string, Incoming[]>()
    for (const a of doc?.articles ?? []) {
      for (const r of a.refs) {
        if (r.external || r.ok === false || !r.span) continue
        const [lo, hi] = r.span
        if (hi - lo > 20) continue // 整编、整章的引用不逐条挂
        const single = lo === hi && ["article", "para", "item", "itemOfArticle"].includes(r.target.kind)
        for (const b of doc!.articles) {
          if (b.n < lo || b.n > hi || b === a) continue
          if (single && b.s !== (r.target.s ?? 0)) continue
          const k = artKey(b)
          const list = m.get(k) ?? []
          if (!list.some((x) => x.from === a && x.ref.text === r.text)) list.push({ from: a, ref: r })
          m.set(k, list)
        }
      }
    }
    return m
  }, [doc])

  const groups = useMemo(() => (doc ? runs(doc.articles) : []), [doc])
  const wanted = sp.get("a") ?? START[docId]
  const current = (wanted && byKey.get(wanted)) || doc?.articles[0]
  // 网址里的 a= 在这份文件里没有：不再悄悄跳回第一条，说明一下
  const badA = doc && sp.get("a") && !byKey.has(sp.get("a")!) ? sp.get("a") : null
  // 输入的是条号，但这份文件里没有这一条
  const typedKey = doc ? parseQuery(query) : null
  const noSuchArticle = doc && typedKey !== null && !byKey.has(typedKey)
  const groupIdx = groups.findIndex((g) => current && g.includes(current))
  const searchHits = useMemo(() => {
    const q = query.trim()
    if (!doc || !q || parseQuery(q) !== null) return null
    return doc.articles.filter((a) => a.paras.some((p) => p.t.includes(q) || p.items.some((i) => i.includes(q)))).slice(0, 60)
  }, [doc, query])
  const shown = searchHits ?? groups[groupIdx] ?? []

  const listRef = useRef<HTMLDivElement>(null)
  useEffect(() => {
    if (!current) return
    const el = listRef.current?.querySelector(`[data-k="${artKey(current)}"]`)
    el?.scrollIntoView({ block: "nearest", behavior: "smooth" })
  }, [current, doc])

  const pick = (n: number) => {
    const a = firstOf.get(n)
    if (a) go(docId, artKey(a))
  }
  const leanPath = (a: Article) => doc?.lean.file ?? `${doc?.lean.dir}/${a.module}.lean`
  const faults = doc?.articles.reduce((k, a) => k + a.refs.filter((r) => r.ok === false).length, 0) ?? 0
  const titles = useMemo(() => new Map(index?.map((d) => [d.id, d.title]) ?? []), [index])

  return (
    <div className="mt-6 space-y-6">
      <div className="flex flex-wrap items-center gap-3">
        <DocPicker docs={index} current={docId} onPick={(id) => go(id)} />
        {doc && doc.articles.length > 0 && (
          <form
            className="flex min-w-[14rem] flex-1"
            onSubmit={(e) => {
              e.preventDefault()
              const k = parseQuery(query)
              if (k && byKey.has(k)) {
                go(docId, k)
                setQuery("")
              }
            }}
          >
            <Input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="条号（47、第四十七条）或原文中的词"
              aria-label="在这份文件里查找"
              className="h-10 max-w-sm"
            />
          </form>
        )}
      </div>
      {noSuchArticle && doc && (
        <p role="status" className="text-sm text-zhu-2">
          没有这一条：这份文件{doc.articles.length ? `只有第一条到第${int2cn(doc.articles[doc.articles.length - 1].n)}条` : "不分条"}，没有“{query.trim()}”。
        </p>
      )}
      {badA && (
        <p role="status" className="text-sm text-zhu-2">
          网址里的条号“{badA}”在这份文件里没有，先显示的是{current ? current.label : "开头"}。
        </p>
      )}

      {loaded === "missing" ? (
        <p className="text-ink-2">没有编号为 {docId} 的文件。用上面的框按标题找一份。</p>
      ) : !doc ? (
        <p className="text-ink-3">正在载入全文……</p>
      ) : (
        <>
          <DocHeader doc={doc} faults={faults} />
          {doc.articles.length === 0 ? (
            <div className="max-w-[46rem] space-y-6">
              <Plain lines={doc.preamble} tables={doc.tables} />
              {doc.appendix.length > 0 && <Plain title="附件" lines={doc.appendix} tables={doc.tables} />}
            </div>
          ) : (
            <div
              className={cn(
                "grid gap-8",
                doc.tree.length ? "lg:grid-cols-[15rem_minmax(0,1fr)_17rem]" : "lg:grid-cols-[minmax(0,1fr)_17rem]",
              )}
            >
              {doc.tree.length > 0 && (
                <details
                  className="rounded-[3px] border border-rule lg:hidden"
                  open={tocOpen}
                  onToggle={(e) => setTocOpen(e.currentTarget.open)}
                >
                  <summary className="cursor-pointer px-3 py-2.5 text-sm text-ink">
                    目录
                    {current && current.path.length > 0 && (
                      <span className="ml-2 text-ink-3">现在在：{current.path[current.path.length - 1]}</span>
                    )}
                  </summary>
                  <div className="max-h-[60vh] overflow-y-auto border-t border-rule px-3 py-2 text-sm">
                    <Tree
                      nodes={doc.tree}
                      current={current?.n}
                      onPick={(n, leaf) => {
                        pick(n)
                        if (leaf) setTocOpen(false) // 点编、章时留着目录，展开下一级
                      }}
                    />
                  </div>
                </details>
              )}
              {doc.tree.length > 0 && (
                <nav aria-label="目录" className="hidden lg:block">
                  <div className="sticky top-4 max-h-[calc(100vh-2rem)] overflow-y-auto pr-2 text-sm">
                    <Tree nodes={doc.tree} current={current?.n} onPick={pick} />
                  </div>
                </nav>
              )}

              <div ref={listRef} className="min-w-0 space-y-6">
                {!searchHits && groupIdx === 0 && doc.preamble.length > 0 && <Plain lines={doc.preamble} tables={doc.tables} />}
                <p className="text-sm text-ink-3">
                  {searchHits
                    ? searchHits.length === 0
                      ? `没有找到含“${query.trim()}”的条文`
                      : `含“${query.trim()}”的条文：${searchHits.length === 60 ? "前 60 条" : `${searchHits.length} 条`}`
                    : groups[groupIdx]
                      ? runTitle(groups[groupIdx])
                      : ""}
                </p>
                {shown.map((a) => (
                  <div
                    key={artKey(a)}
                    data-k={artKey(a)}
                    className={cn(
                      "scroll-mt-6 rounded-[3px] px-3 py-2 transition-colors",
                      a === current ? "bg-paper-2 shadow-[inset_3px_0_0_var(--ink)]" : "hover:bg-paper-2/60",
                    )}
                    onClick={(e) => {
                      if ((e.target as HTMLElement).closest("button")) return
                      go(docId, artKey(a))
                    }}
                  >
                    <ArticleText
                      label={a.label}
                      paras={a.paras}
                      refs={a.refs}
                      mark={searchHits ? findMark(a, query.trim()) : null}
                      onRef={(r) => {
                        if (r.external) {
                          const v = r.v
                          if (v?.to && r.x?.doc) go(r.x.doc, v.to) // 原文现在在别的条
                          else if (v?.status === "replaced" && v.old) go(v.old.doc, r.x?.key) // 只有当时的版本里有
                          else if (r.x?.status === "ok" && r.x.doc) go(r.x.doc, r.x.key)
                          return
                        }
                        const k = targetKey(r)
                        if (k && byKey.has(k)) go(docId, k)
                        else if (r.span) pick(r.span[0])
                      }}
                    />
                  </div>
                ))}
                {!searchHits && groups.length > 1 && (
                  <div className="flex justify-between gap-4 border-t border-rule pt-4 text-sm">
                    {groupIdx > 0 ? (
                      <button type="button" className="text-ink underline underline-offset-4" onClick={() => go(docId, artKey(groups[groupIdx - 1][0]))}>
                        上一部分
                      </button>
                    ) : (
                      <span />
                    )}
                    {groupIdx < groups.length - 1 && (
                      <button type="button" className="text-ink underline underline-offset-4" onClick={() => go(docId, artKey(groups[groupIdx + 1][0]))}>
                        下一部分：{runTitle(groups[groupIdx + 1])}
                      </button>
                    )}
                  </div>
                )}
                {!searchHits && groupIdx === groups.length - 1 && doc.appendix.length > 0 && (
                  <Plain title="附件" lines={doc.appendix} tables={doc.tables} />
                )}
              </div>

              {current && (
                <aside className="space-y-6 text-sm lg:sticky lg:top-4 lg:self-start">
                  <div className="space-y-1">
                    <p className="font-serif text-lg text-ink">{current.label}</p>
                    <p className="text-ink-3">{current.path.join("　")}</p>
                  </div>
                  <div className="space-y-1">
                    <p className="text-ink-2">在 Lean 里叫</p>
                    <code className="block font-mono text-[0.8125rem] break-all text-ink">{current.lean}</code>
                    <a className="text-ink underline underline-offset-4" href={leanFile(leanPath(current))} target="_blank" rel="noreferrer">
                      看源文件
                    </a>
                  </div>
                  {doc.checked && (
                    <>
                      <RefList
                        title="这一条引用了"
                        empty="没有引用本文件其他条款"
                        items={current.refs
                          .filter((r) => !r.external)
                          .map((r) => ({
                            key: `${r.p}-${r.i}-${r.st}-${r.target.kind}-${r.target.a}-${r.target.p}-${r.target.i}`,
                            text: r.text,
                            to: (r.ok === false ? "找不到：" : "") + describeTarget(r),
                            k: targetKey(r),
                            bad: r.ok === false,
                          }))}
                        onGo={(k) => go(docId, k)}
                      />
                      <RefList
                        title="被这些条引用"
                        empty="本文件没有其他条款引用它"
                        items={(incoming.get(artKey(current)) ?? []).map(({ from, ref }) => ({
                          key: `${artKey(from)}-${ref.st}-${ref.text}`,
                          text: ref.text,
                          to: from.label,
                          k: artKey(from),
                        }))}
                        onGo={(k) => go(docId, k)}
                      />
                    </>
                  )}
                  {current.refs.some((r) => r.external) && (
                    <CrossList refs={current.refs.filter((r) => r.external)} onGo={go} />
                  )}
                  {(doc.citedBy[artKey(current)] ?? []).length > 0 && (
                    <CitedBy items={doc.citedBy[artKey(current)]} titles={titles} onGo={go} />
                  )}
                </aside>
              )}
            </div>
          )}
        </>
      )}
    </div>
  )
}

const RANK_NAME: Record<string, string> = {
  宪法: "宪法",
  法律: "法律",
  法律解释: "法律解释",
  修正案: "法律",
  有关法律问题和重大问题的决定: "全国人大及其常委会的决定",
  行政法规: "行政法规",
  监察法规: "监察法规",
  司法解释: "司法解释",
}

/** 制定依据：认出的上位法，废止、不在数据库里、后来又修改过的都标出来 */
function BasisLine({ basis }: { basis: BasisMention[] }) {
  return (
    <p className="text-[0.9375rem] text-ink-2">
      制定依据：
      {basis.map((b, i) => (
        <span key={i}>
          {i > 0 && "；"}
          {b.doc ? (
            <Link href={`/explore?doc=${b.doc}`} className="text-ink underline underline-offset-4">
              {b.name}
            </Link>
          ) : (
            b.name
          )}
          {b.status === "repealed" ? (
            <span className="text-zhu-2">（已经整部废止）</span>
          ) : b.status === "unknown" ? (
            <span className="text-ink-3">（不在数据库里）</span>
          ) : (
            <span className="text-ink-3">
              （{RANK_NAME[b.group ?? ""] ?? b.group}
              {b.status === "same" ? "，与本文件同一位阶" : b.status === "lower" ? "，位阶比本文件低" : ""}
              {b.stale && `，现行版本 ${b.published} 公布，在本文件之后`}）
            </span>
          )}
          {b.stale && b.changed > 0 && (
            <span className="text-zhu-2">
              本文件引它的条按版本对照过 {b.compared} 处，{b.changed} 处在现行版本里已经挪了或改了
            </span>
          )}
        </span>
      ))}
      。
    </p>
  )
}

/** 文件的出处、时效和 Lean 里证明了什么 */
function DocHeader({ doc, faults }: { doc: DocJson; faults: number }) {
  const thm = theoremGroups([
    ...doc.lean.theorems,
    ...(doc.lean.cross?.theorems ?? []),
    ...(doc.lean.versions?.theorems ?? []),
  ])
  const vs = doc.articles.flatMap((a) => a.refs.filter((r) => r.v && r.x?.status === "ok").map((r) => r.v!))
  const vCount = (k: string) => vs.filter((v) => v.status === k).length
  const vCompared = vs.filter((v) => v.old).length
  const file = doc.lean.file ?? (doc.lean.dir ? doc.lean.dir.replace(/\/Text$/, "") : null)
  const eff = doc.effective ? `${doc.effective} 施行` : "数据库未标注施行日期"
  const xs = doc.articles.flatMap((a) => a.refs.filter((r) => r.x).map((r) => r.x!))
  const xok = xs.filter((x) => x.status === "ok").length
  const xmiss = xs.filter((x) => x.status === "missing").length
  const cited = Object.values(doc.citedBy).flat()
  const citers = new Set(cited.map((c) => c[0])).size
  return (
    <div className="space-y-3 border-b border-rule pb-5">
      <p className="text-[0.9375rem] text-ink-2">
        {doc.group === doc.category ? doc.group : `${doc.group}（${doc.category}）`}，{doc.issuer}，{doc.published} 公布，{eff}，
        {doc.status}。
        {doc.origin?.kind === "npc" ? (
          <a className="ml-2 text-ink underline underline-offset-4" href={doc.origin.url} target="_blank" rel="noreferrer">
            中国人大网原文
          </a>
        ) : doc.origin?.kind !== "amend" ? (
          <a className="ml-2 text-ink underline underline-offset-4" href={flkDetail(doc.title, doc.id)} target="_blank" rel="noreferrer">
            数据库原文
          </a>
        ) : null}
        {file && (
          <a
            className="ml-3 text-ink underline underline-offset-4"
            href={doc.lean.file ? leanFile(file) : `${leanFile(file).replace("/blob/", "/tree/")}`}
            target="_blank"
            rel="noreferrer"
          >
            Lean 模块 {doc.lean.ns}
          </a>
        )}
      </p>
      {doc.current !== undefined && (
        <p className="text-[0.9375rem] text-zhu-2">
          {doc.origin?.kind === "npc"
            ? `国家法律法规数据库没有收这一版，文本取自中国人大网（${doc.origin.where}）。`
            : doc.origin?.kind === "amend"
              ? `数据库里没有这一版：由数据库 2009 年的刑法文本依次用上${doc.origin.steps.length ? ` ${doc.origin.steps.length} 次修改（最后一次是${doc.origin.steps[doc.origin.steps.length - 1]}）` : "（没有修改，即 1997 年文本）"}推出。`
              : "这是数据库里标为“已修改”的旧版本。"}
          只用来对照：引用它的文件公布时，施行的是这一版。
          {doc.current && (
            <Link href={`/explore?doc=${doc.current}`} className="ml-1 text-ink underline underline-offset-4">
              看现行版本
            </Link>
          )}
        </p>
      )}
      {doc.basis && doc.basis.length > 0 && <BasisLine basis={doc.basis} />}
      {thm.length > 0 ? (
        <div className="flex items-start gap-3">
          <Seal size={36} className="mt-0.5" />
          <div className="text-[0.9375rem] text-ink">
            <p className="text-ink-2">Lean 内核已证明：</p>
            <ul className="flex flex-wrap gap-x-5 gap-y-1">
              {thm.map((g) => (
                <li key={g.text} title={g.names.join("、")}>
                  {g.text}
                  {g.names.length > 1 && <span className="ml-1 text-ink-3 tabular-nums">（{g.names.length} 条定理）</span>}
                </li>
              ))}
            </ul>
          </div>
        </div>
      ) : (
        <p className="text-[0.9375rem] text-ink-3">这份文件不分条，Lean 里只有全文，没有定理。</p>
      )}
      {doc.articles.length > 0 && !doc.checked && (
        <p className="text-[0.9375rem] text-ink-3">
          {doc.current !== undefined
            ? "旧版本只用来对照，不单独检查它的内部引用。"
            : "这是修正、修改或者授权、批准一类的文件，条文里的“第X条”说的是被修改的法律，所以不检查引用。"}
        </p>
      )}
      {xs.length > 0 && (
        <p className="text-[0.9375rem] text-ink-2">
          引用其他法律 {xs.length} 处：在被引法律的现行文本里 {xok} 处找得到
          {xmiss > 0 && <span className="text-zhu-2">，{xmiss} 处找不到（红色波浪线）</span>}
          {xs.length - xok - xmiss > 0 && `，${xs.length - xok - xmiss} 处没法查（已废止、数据库里没有或修改前的版本）`}。
          {doc.lean.cross && (
            <>
              {" "}找得到、找不到都写成了定理：
              <a
                className="text-ink underline underline-offset-4"
                href={leanFile(doc.lean.cross.ns.replaceAll(".", "/") + ".lean")}
                target="_blank"
                rel="noreferrer"
              >
                {doc.lean.cross.ns.split(".").slice(-2).join(".")}
              </a>
              。
            </>
          )}
        </p>
      )}
      {vCompared > 0 && (
        <p className="text-[0.9375rem] text-ink-2">
          其中被引法律后来修订过、对照了本文件公布时施行的版本的 {vCompared} 处：{vCount("same")} 处原文没变
          {vCount("moved") > 0 && <span className="text-zhu-2">，{vCount("moved")} 处原文一字不差挪到了别的条</span>}
          {vCount("moved_revised") > 0 && <span className="text-zhu-2">，{vCount("moved_revised")} 处改写后挪了</span>}
          {vCount("replaced") > 0 && <span className="text-zhu-2">，{vCount("replaced")} 处同一个条号已是别的内容</span>}
          {vCount("revised") + vCount("cosmetic") > 0 && `，${vCount("revised") + vCount("cosmetic")} 处同一条改过`}
          。红色虚线标出的就是已经指向别的内容的引用。
        </p>
      )}
      {cited.length > 0 && (
        <p className="text-[0.9375rem] text-ink-2">
          被其他 {citers} 份文件引用 {cited.length} 处，各条右边列出是谁引用的。
        </p>
      )}
      {faults > 0 && (
        <p className="text-[0.9375rem] text-zhu-2">
          有 {faults} 处引用在本文件里找不到目标，原文中用红色波浪线标出。
        </p>
      )}
    </div>
  )
}

/** 这一条引用的其他法律：在被引法律现行文本里找得到的可以点过去 */
function CrossList({ refs, onGo }: { refs: ArticleRef[]; onGo: (id: string, key?: string) => void }) {
  const seen = new Set<string>()
  const items = refs.filter((r) => {
    const k = `${r.p}-${r.i}-${r.st}`
    if (seen.has(k)) return false
    seen.add(k)
    return true
  })
  return (
    <div className="space-y-1.5">
      <p className="text-ink-2">引用其他法律</p>
      <ul className="space-y-1.5">
        {items.map((r) => {
          const x = r.x
          return (
            <li key={`${r.p}-${r.i}-${r.st}`}>
              {x?.status === "ok" && x.doc ? (
                <button
                  type="button"
                  onClick={() => onGo(x.doc!, x.key)}
                  className="text-left text-ink underline decoration-ink-3 underline-offset-4 hover:decoration-ink"
                >
                  {describeCross(r)}
                </button>
              ) : (
                <span className={x?.status === "missing" ? "text-zhu-2" : "text-ink-3"}>{describeCross(r)}</span>
              )}
              {x?.newer && (x.status === "ok" || x.status === "missing") && !r.v && (
                <span className="block text-xs text-ink-3">
                  被引法律的现行版本 {x.effective} 才施行，晚于本文件公布
                  {x.status === "ok" ? "，同一个条号说的可能已是别的内容" : ""}
                </span>
              )}
              {r.v && (
                <span
                  className={cn("block text-xs", VERSION_BAD.includes(r.v.status) ? "text-zhu-2" : "text-ink-3")}
                >
                  被引法律的现行版本 {x?.effective} 才施行。{describeVersion(r)}。
                  {r.v.old && (
                    <button
                      type="button"
                      className="ml-1 underline underline-offset-2"
                      onClick={() => onGo(r.v!.old!.doc, x?.key)}
                    >
                      看当时的版本
                    </button>
                  )}
                  {r.v.to && x?.doc && (
                    <button type="button" className="ml-2 underline underline-offset-2" onClick={() => onGo(x.doc!, r.v!.to!)}>
                      看现在的{keyLabel(r.v.to)}
                    </button>
                  )}
                </span>
              )}
            </li>
          )
        })}
      </ul>
    </div>
  )
}

/** 其他文件引用了这一条 */
function CitedBy({
  items,
  titles,
  onGo,
}: {
  items: [string, string, string, string][]
  titles: Map<string, string>
  onGo: (id: string, key?: string) => void
}) {
  const [all, setAll] = useState(false)
  const shown = all ? items : items.slice(0, 12)
  return (
    <div className="space-y-1.5">
      <p className="text-ink-2">被其他文件引用 {items.length} 处</p>
      <ul className="space-y-1">
        {shown.map(([id, key, text, status], i) => (
          <li key={`${id}-${key}-${i}`}>
            <button
              type="button"
              onClick={() => onGo(id, key)}
              className={cn(
                "text-left underline underline-offset-4",
                status === "missing" ? "text-zhu-2" : "text-ink decoration-ink-3 hover:decoration-ink",
              )}
            >
              {titles.get(id) ?? "另一份文件"} {keyLabel(key)}
            </button>
            <span className="ml-2 text-ink-3">“{text}”</span>
          </li>
        ))}
      </ul>
      {items.length > 12 && !all && (
        <button type="button" className="text-ink-2 underline underline-offset-4" onClick={() => setAll(true)}>
          全部 {items.length} 处
        </button>
      )}
    </div>
  )
}

function Plain({ title, lines, tables = [] }: { title?: string; lines: string[]; tables?: string[][][] }) {
  return (
    <div className="space-y-2">
      {title && <p className="font-serif text-lg text-ink">{title}</p>}
      <div className="law space-y-1">
        {lines.map((t, i) => {
          const m = t.match(/^〔表(\d+)〕$/)
          const tbl = m ? tables[Number(m[1]) - 1] : undefined
          return tbl ? (
            <DocTable key={i} rows={tbl} />
          ) : (
            <p key={i} className="indent-[2em] whitespace-pre-line">
              {t}
            </p>
          )
        })}
      </div>
    </div>
  )
}

function findMark(a: Article, q: string): [number, number, number, number] | null {
  for (let k = 0; k < a.paras.length; k++) {
    const p = a.paras[k]
    const i = p.t.indexOf(q)
    if (i >= 0) return [k + 1, 0, i, i + q.length]
    for (let j = 0; j < p.items.length; j++) {
      const x = p.items[j].indexOf(q)
      if (x >= 0) return [k + 1, j + 1, x, x + q.length]
    }
  }
  return null
}

function RefList({
  title,
  empty,
  items,
  onGo,
}: {
  title: string
  empty: string
  items: { key: string; text: string; to: string; k: string | null; bad?: boolean }[]
  onGo: (k: string) => void
}) {
  return (
    <div className="space-y-1.5">
      <p className="text-ink-2">{title}</p>
      {items.length ? (
        <ul className="space-y-1">
          {items.map((it) => (
            <li key={it.key}>
              <button
                type="button"
                disabled={!it.k}
                onClick={() => it.k && onGo(it.k)}
                className={cn(
                  "text-left underline underline-offset-4 disabled:no-underline",
                  it.bad ? "text-zhu-2" : "text-ink decoration-ink-3 hover:decoration-ink",
                )}
              >
                {it.to}
              </button>
              <span className="ml-2 text-ink-3">“{it.text}”</span>
            </li>
          ))}
        </ul>
      ) : (
        <p className="text-ink-3">{empty}</p>
      )}
    </div>
  )
}

function Tree({
  nodes,
  current,
  onPick,
  depth = 0,
}: {
  nodes: TreeNode[]
  current?: number
  /** leaf：点的是最底一级（下面没有章、节） */
  onPick: (n: number, leaf: boolean) => void
  depth?: number
}) {
  return (
    <ul className={cn("space-y-0.5", depth > 0 && "ml-3 border-l border-rule pl-2")}>
      {nodes.map((n) => {
        const inside = current !== undefined && n.range[0] <= current && current <= n.range[1]
        return (
          <li key={`${n.title}-${n.range[0]}`}>
            <button
              type="button"
              onClick={() => onPick(n.range[0], !n.children.length)}
              className={cn(
                "w-full rounded-[2px] px-1.5 py-0.5 text-left leading-snug hover:bg-paper-2",
                inside ? "text-ink" : "text-ink-2",
                inside && !n.children.length && "bg-paper-2 font-semibold",
              )}
            >
              {n.title}
              <span className="ml-1 text-xs text-ink-3 tabular-nums">
                {n.range[0] === n.range[1] ? n.range[0] : `${n.range[0]}–${n.range[1]}`}
              </span>
            </button>
            {n.children.length > 0 && inside && (
              <Tree nodes={n.children} current={current} onPick={onPick} depth={depth + 1} />
            )}
          </li>
        )
      })}
    </ul>
  )
}
