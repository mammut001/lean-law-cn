"use client"

import { useEffect, useMemo, useRef, useState } from "react"
import { useRouter, useSearchParams } from "next/navigation"
import type { Article, ArticleRef, Law, TreeNode } from "@/lib/types"
import { ArticleText, describeTarget } from "@/components/article-text"
import { Input } from "@/components/ui/input"
import { Tabs, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { cn2int, leanFile } from "@/lib/site"
import { cn } from "@/lib/utils"

const LAWS = {
  cc: { file: "/data/civil-code.json", name: "民法典", dir: "LeanLawCn/CivilCode/Text" },
  lcl: { file: "/data/labor-contract-law.json", name: "劳动合同法", dir: "LeanLawCn/LaborContractLaw/Text" },
} as const
type LawKey = keyof typeof LAWS

type Incoming = { from: Article; ref: ArticleRef }

/** 目录树里"最小的一层"：有条文、没有下级的节点（章或节） */
function leaves(nodes: TreeNode[], out: TreeNode[] = []): TreeNode[] {
  for (const n of nodes) {
    if (n.children.length) leaves(n.children, out)
    else out.push(n)
  }
  return out
}

function parseQuery(q: string): number | null {
  const t = q.trim().replace(/^第|条$/g, "")
  if (/^\d+$/.test(t)) return Number(t)
  if (/^[零〇一二两三四五六七八九十百千]+$/.test(t)) return cn2int(t)
  return null
}

export function LawBrowser() {
  const sp = useSearchParams()
  const router = useRouter()
  const lawKey: LawKey = sp.get("law") === "lcl" ? "lcl" : "cc"
  const selected = Number(sp.get("a") || (lawKey === "cc" ? 1127 : 47))
  const [laws, setLaws] = useState<Partial<Record<LawKey, Law>>>({})
  const [query, setQuery] = useState("")
  const law = laws[lawKey]

  useEffect(() => {
    if (laws[lawKey]) return
    fetch(LAWS[lawKey].file)
      .then((r) => r.json())
      .then((d: Law) => setLaws((x) => ({ ...x, [lawKey]: d })))
  }, [lawKey, laws])

  const go = (key: LawKey, n: number) => router.replace(`/explore?law=${key}&a=${n}`, { scroll: false })

  const byNum = useMemo(() => new Map(law?.articles.map((a) => [a.n, a]) ?? []), [law])
  const incoming = useMemo(() => {
    const m = new Map<number, Incoming[]>()
    for (const a of law?.articles ?? []) {
      for (const r of a.refs) {
        if (r.external || !r.span) continue
        const [lo, hi] = r.span
        if (hi - lo > 20) continue // 整编、整章的引用不逐条挂
        for (let n = lo; n <= hi; n++) {
          if (n === a.n) continue
          const list = m.get(n) ?? []
          if (!list.some((x) => x.from.n === a.n && x.ref.text === r.text)) list.push({ from: a, ref: r })
          m.set(n, list)
        }
      }
    }
    return m
  }, [law])

  const groups = useMemo(() => (law ? leaves(law.tree) : []), [law])
  const current = byNum.get(selected) ?? law?.articles[0]
  const group = groups.find((g) => current && g.range[0] <= current.n && current.n <= g.range[1])
  const searchHits = useMemo(() => {
    const q = query.trim()
    if (!law || !q || parseQuery(q) !== null) return null
    return law.articles.filter((a) => a.paras.some((p) => p.t.includes(q) || p.items.some((i) => i.includes(q)))).slice(0, 60)
  }, [law, query])
  const shown = searchHits ?? (group ? law!.articles.filter((a) => a.n >= group.range[0] && a.n <= group.range[1]) : [])

  const listRef = useRef<HTMLDivElement>(null)
  useEffect(() => {
    const el = listRef.current?.querySelector(`[data-n="${current?.n}"]`)
    el?.scrollIntoView({ block: "nearest", behavior: "smooth" })
  }, [current?.n, law])

  return (
    <div className="mt-8 space-y-6">
      <div className="flex flex-wrap items-center gap-4">
        <Tabs value={lawKey} onValueChange={(v) => go(v as LawKey, v === "cc" ? 1127 : 47)}>
          <TabsList>
            <TabsTrigger value="cc">民法典</TabsTrigger>
            <TabsTrigger value="lcl">劳动合同法</TabsTrigger>
          </TabsList>
        </Tabs>
        <form
          className="flex min-w-[16rem] flex-1 gap-2"
          onSubmit={(e) => {
            e.preventDefault()
            const n = parseQuery(query)
            if (n && byNum.has(n)) {
              go(lawKey, n)
              setQuery("")
            }
          }}
        >
          <Input
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="输入条号（1127、第一千一百二十七条）或原文中的词"
            aria-label="查找条文"
            className="max-w-md"
          />
        </form>
        {law && (
          <a href={law.version.detail_url} target="_blank" rel="noreferrer" className="text-sm text-ink-2 underline underline-offset-4">
            {law.version.title}，{law.version.published}，数据库原文
          </a>
        )}
      </div>

      {!law ? (
        <p className="text-ink-3">正在载入{LAWS[lawKey].name}全文……</p>
      ) : (
        <div className="grid gap-8 lg:grid-cols-[15rem_minmax(0,1fr)_17rem]">
          <nav aria-label="目录" className="hidden lg:block">
            <div className="sticky top-4 max-h-[calc(100vh-2rem)] overflow-y-auto pr-2 text-sm">
              <Tree nodes={law.tree} current={current?.n} onPick={(n) => go(lawKey, n)} />
            </div>
          </nav>

          <div ref={listRef} className="min-w-0 space-y-6">
            <p className="text-sm text-ink-3">
              {searchHits
                ? `含“${query.trim()}”的条文：${searchHits.length === 60 ? "前 60 条" : `${searchHits.length} 条`}`
                : group?.title}
            </p>
            {shown.map((a) => (
              <div
                key={a.n}
                data-n={a.n}
                className={cn(
                  "scroll-mt-6 rounded-[3px] px-3 py-2 transition-colors",
                  a.n === current?.n ? "bg-paper-2 shadow-[inset_3px_0_0_var(--ink)]" : "hover:bg-paper-2/60",
                )}
                onClick={(e) => {
                  if ((e.target as HTMLElement).closest("button")) return
                  go(lawKey, a.n)
                }}
              >
                <ArticleText
                  label={a.label}
                  paras={a.paras}
                  refs={a.refs}
                  mark={searchHits ? findMark(a, query.trim()) : null}
                  onRef={(r) => r.span && go(lawKey, r.span[0])}
                />
              </div>
            ))}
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
                <a
                  className="text-ink underline underline-offset-4"
                  href={leanFile(`${LAWS[lawKey].dir}/${current.module}.lean`)}
                  target="_blank"
                  rel="noreferrer"
                >
                  看源文件
                </a>
              </div>
              <RefList
                title="这一条引用了"
                empty="没有引用本法其他条款"
                items={current.refs
                  .filter((r) => !r.external)
                  .map((r) => ({ key: `${r.p}-${r.i}-${r.st}-${r.target.kind}-${r.target.a}-${r.target.p}-${r.target.i}`, text: r.text, to: describeTarget(r), n: r.span?.[0] }))}
                onGo={(n) => go(lawKey, n)}
              />
              <RefList
                title="被这些条引用"
                empty="本法没有其他条款引用它"
                items={(incoming.get(current.n) ?? []).map(({ from, ref }) => ({
                  key: `${from.n}-${ref.st}-${ref.text}`,
                  text: ref.text,
                  to: from.label,
                  n: from.n,
                }))}
                onGo={(n) => go(lawKey, n)}
              />
              {current.refs.some((r) => r.external) && (
                <div className="space-y-1">
                  <p className="text-ink-2">引用其他法律</p>
                  <ul className="space-y-1 text-ink-3">
                    {current.refs
                      .filter((r) => r.external)
                      .map((r, i) => (
                        <li key={i}>{r.text}</li>
                      ))}
                  </ul>
                </div>
              )}
            </aside>
          )}
        </div>
      )}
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
  items: { key: string; text: string; to: string; n?: number }[]
  onGo: (n: number) => void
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
                disabled={!it.n}
                onClick={() => it.n && onGo(it.n)}
                className="text-left text-ink underline decoration-ink-3 underline-offset-4 hover:decoration-ink disabled:no-underline"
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

function Tree({ nodes, current, onPick, depth = 0 }: { nodes: TreeNode[]; current?: number; onPick: (n: number) => void; depth?: number }) {
  return (
    <ul className={cn("space-y-0.5", depth > 0 && "ml-3 border-l border-rule pl-2")}>
      {nodes.map((n) => {
        const inside = current !== undefined && n.range[0] <= current && current <= n.range[1]
        return (
          <li key={`${n.title}-${n.range[0]}`}>
            <button
              type="button"
              onClick={() => onPick(n.range[0])}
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

