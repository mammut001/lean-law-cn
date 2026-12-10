"use client"

import type { ArticleRef, Para } from "@/lib/types"
import { cn } from "@/lib/utils"
import { int2cn } from "@/lib/site"

type Span = { st: number; en: number; refs: ArticleRef[] }

function spansFor(refs: ArticleRef[], p: number, i: number): Span[] {
  const map = new Map<string, Span>()
  for (const r of refs) {
    if (r.p !== p || r.i !== i) continue
    const k = `${r.st}-${r.en}`
    if (!map.has(k)) map.set(k, { st: r.st, en: r.en, refs: [] })
    map.get(k)!.refs.push(r)
  }
  return [...map.values()].sort((a, b) => a.st - b.st)
}

function Segment({
  text,
  spans,
  active,
  onRef,
  mark,
}: {
  text: string
  spans: Span[]
  active?: (r: ArticleRef) => boolean
  onRef?: (r: ArticleRef) => void
  mark?: [number, number] | null
}) {
  const out: React.ReactNode[] = []
  let pos = 0
  const all: { st: number; en: number; span?: Span; mark?: boolean }[] = spans.map((s) => ({ ...s, span: s }))
  if (mark) all.push({ st: mark[0], en: mark[1], mark: true })
  all.sort((a, b) => a.st - b.st)
  for (const s of all) {
    if (s.st < pos) continue
    if (s.st > pos) out.push(text.slice(pos, s.st))
    const piece = text.slice(s.st, s.en)
    if (s.mark) {
      out.push(
        <mark key={`m${s.st}`} className="rounded-[2px] bg-zhu-wash px-0.5 text-zhu-2 underline decoration-zhu decoration-2 underline-offset-4">
          {piece}
        </mark>,
      )
    } else {
      const sp = s.span!
      const ext = sp.refs.every((r) => r.external)
      const xr = sp.refs.find((r) => r.x)?.x
      const bad = sp.refs.some((r) => r.ok === false) || xr?.status === "missing"
      const link = ext && xr?.status === "ok"
      const on = active ? sp.refs.some(active) : false
      const clickable = onRef && !bad && (!ext || link)
      const cls = cn(
        "rounded-[2px] px-0.5 decoration-1 underline-offset-[5px]",
        ext && !link ? "underline decoration-dotted decoration-ink-3" : "underline decoration-ink-2",
        link && "decoration-dashed",
        bad && "bg-zhu-wash text-zhu-2 decoration-zhu decoration-wavy decoration-solid",
        on && "bg-zhu-wash text-zhu-2 decoration-zhu decoration-2",
        clickable && "cursor-pointer hover:bg-paper-2",
      )
      const title = ext
        ? describeCross(sp.refs.find((r) => r.x) ?? sp.refs[0])
        : (bad ? "目标不存在：" : "") + sp.refs.map(describeTarget).join("；")
      out.push(
        clickable ? (
          <button
            type="button"
            key={`r${s.st}`}
            className={cn(cls, "inline font-[inherit] text-[length:inherit] leading-[inherit]")}
            onClick={() => onRef(sp.refs.find((r) => r.x) ?? sp.refs[0])}
            title={title}
          >
            {piece}
          </button>
        ) : (
          <span key={`r${s.st}`} className={cls} title={title}>
            {piece}
          </span>
        ),
      )
    }
    pos = s.en
  }
  if (pos < text.length) out.push(text.slice(pos))
  return <>{out}</>
}

/** 法律之间的引用：被引法律、目标和查找结果 */
export function describeCross(r: ArticleRef): string {
  const x = r.x
  if (!x) return "引用其他法律"
  const what = (x.targets ?? []).map(describeT).join("、")
  const law = `《${x.title ?? x.law}》`
  switch (x.status) {
    case "ok":
      return `${law}${what}`
    case "missing":
      return `${law}现行文本里没有${what}`
    case "repealed":
      return `${law}已废止`
    case "not_in_db":
      return `${law}不在数据库的现行文件里`
    case "old_version":
      return `${law}修改前的版本`
    case "no_articles":
      return `${law}不分条`
    default:
      return "没认出引的是哪部法律、哪一条"
  }
}

export function describeTarget(r: ArticleRef): string {
  return describeT(r.target)
}

export function describeT(t: ArticleRef["target"]): string {
  const c = (n?: number) => int2cn(n ?? 0)
  const art = `第${c(t.a)}条${t.s ? `之${c(t.s)}` : ""}`
  switch (t.kind) {
    case "article":
      return art
    case "para":
      return t.p ? `${art}第${c(t.p)}款` : `${art}第一款的前一款`
    case "item":
      return `${art}第${c(t.p)}款第${c(t.i)}项`
    case "itemOfArticle":
      return `${art}第${c(t.i)}项`
    case "articleRange":
      return `第${c(t.a)}条至第${c(t.b)}条`
    case "book":
      return `第${c(t.a)}编`
    case "chapter":
      return `第${c(t.a)}编第${c(t.p)}章`
    case "section":
      return `第${c(t.a)}编第${c(t.p)}章第${c(t.b)}节`
    default:
      return t.law && t.law !== "?" ? `《${t.law}》` : "其他法律"
  }
}

/** 一条法律的正文：款另起一段，项缩进；引用片段带下划线，可以点。 */
export function ArticleText({
  label,
  paras,
  refs = [],
  active,
  onRef,
  mark,
  highlightParas,
  className,
}: {
  label: string
  paras: Para[]
  refs?: ArticleRef[]
  active?: (r: ArticleRef) => boolean
  onRef?: (r: ArticleRef) => void
  /** 额外标出的一段：[款, 项, 起, 止] */
  mark?: [number, number, number, number] | null
  /** 被引用的款（或项）整体加底色：[款, 项] */
  highlightParas?: [number, number][]
  className?: string
}) {
  const hl = (p: number, i: number) => highlightParas?.some(([a, b]) => a === p && b === i)
  const markFor = (p: number, i: number): [number, number] | null =>
    mark && mark[0] === p && mark[1] === i ? [mark[2], mark[3]] : null
  return (
    <div className={cn("law space-y-1", className)}>
      {paras.map((para, k) => {
        const p = k + 1
        return (
          <div key={k} className="space-y-1">
            <p
              className={cn(
                "indent-[2em] whitespace-pre-line",
                hl(p, 0) && "bg-zhu-wash/70 shadow-[inset_3px_0_0_var(--zhu)]",
              )}
            >
              {k === 0 && <span className="art-label">{label}</span>}
              <Segment text={para.t} spans={spansFor(refs, p, 0)} active={active} onRef={onRef} mark={markFor(p, 0)} />
            </p>
            {para.items.map((it, j) => (
              <p
                key={j}
                className={cn(
                  "indent-[2em] whitespace-pre-line",
                  hl(p, j + 1) && "bg-zhu-wash/70 shadow-[inset_3px_0_0_var(--zhu)]",
                )}
              >
                <Segment
                  text={it}
                  spans={spansFor(refs, p, j + 1)}
                  active={active}
                  onRef={onRef}
                  mark={markFor(p, j + 1)}
                />
              </p>
            ))}
          </div>
        )
      })}
    </div>
  )
}
