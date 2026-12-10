"use client"

import { useEffect, useMemo, useRef, useState } from "react"
import type { Article, ArticleRef, Graph } from "@/lib/types"
import { artLabel } from "@/lib/site"
import { ArticleText, describeTarget } from "@/components/article-text"
import { Seal } from "@/components/seal"
import { Button } from "@/components/ui/button"
import { ChevronLeft, ChevronRight } from "lucide-react"

type Edge = Graph["edges"][number] & { cls: "cross" | "within" | "unit"; idx: number }

const SHORT: Record<string, string> = {
  "第一编 总则": "总则",
  "第二编 物权": "物权",
  "第三编 合同": "合同",
  "第四编 人格权": "人格权",
  "第五编 婚姻家庭": "婚姻家庭",
  "第六编 继承": "继承",
  "第七编 侵权责任": "侵权责任",
}

function classify(g: Graph): Edge[] {
  return g.edges.map((e, idx) => {
    const inside = e.t <= e.f && e.f <= e.t2
    const unit = e.k === "book" || e.k === "chapter" || e.k === "section"
    return { ...e, idx, cls: inside ? (unit ? "unit" : "within") : "cross" }
  })
}

function useWidth<T extends HTMLElement>(initial: number) {
  const ref = useRef<T>(null)
  const [w, setW] = useState(initial)
  useEffect(() => {
    if (!ref.current) return
    const ro = new ResizeObserver(([e]) => setW(Math.round(e.contentRect.width)))
    ro.observe(ref.current)
    return () => ro.disconnect()
  }, [])
  return [ref, w] as const
}

export function ArcDiagram({ graph, initial }: { graph: Graph; initial: number }) {
  const edges = useMemo(() => classify(graph), [graph])
  const cross = useMemo(() => edges.filter((e) => e.cls === "cross").sort((a, b) => a.f - b.f || a.t - b.t), [edges])
  const [boxRef, width] = useWidth<HTMLDivElement>(1100)
  const [hover, setHover] = useState<number | null>(null)
  const [pinned, setPinned] = useState<number>(initial)
  const [texts, setTexts] = useState<Map<number, Article> | null>(null)

  useEffect(() => {
    fetch("/data/civil-code-ref-articles.json")
      .then((r) => r.json())
      .then((arts: Article[]) => setTexts(new Map(arts.map((a) => [a.n, a]))))
      .catch(() => setTexts(new Map()))
  }, [])

  const N = graph.count
  const pad = 8
  const H = Math.min(240, Math.max(120, width * 0.22))
  const base = H + 14
  const x = (n: number) => pad + ((n - 1) / (N - 1)) * (width - 2 * pad)
  const maxR = Math.max(...cross.map((e) => Math.abs(x(e.f) - x((e.t + e.t2) / 2)) / 2), 1)

  const arcPath = (e: Edge) => {
    const a = x(e.f)
    const b = x((e.t + e.t2) / 2)
    const [x1, x2] = a < b ? [a, b] : [b, a]
    const rx = Math.max((x2 - x1) / 2, 0.5)
    const ry = Math.max(H * Math.sqrt(rx / maxR), 4)
    return `M ${x1} ${base} A ${rx} ${ry} 0 0 1 ${x2} ${base}`
  }

  const current = edges[hover ?? pinned]
  const step = (d: number) => {
    const i = cross.findIndex((e) => e.idx === pinned)
    const next = cross[(i + d + cross.length) % cross.length]
    setPinned(next.idx)
    setHover(null)
  }

  return (
    <div className="space-y-6">
      <div ref={boxRef} className="relative w-full select-none">
        <svg
          width={width}
          height={base + 46}
          viewBox={`0 0 ${width} ${base + 46}`}
          role="img"
          aria-label={`民法典 ${N} 条的内部引用：${cross.length} 处跨条引用画成弧线`}
          className="block h-auto w-full"
          onMouseLeave={() => setHover(null)}
        >
          {/* 编：交替的两种墨色 */}
          {graph.books.map((b, i) => {
            const x1 = x(b.lo) - 0.5
            const x2 = x(b.hi) + 0.5
            const label = SHORT[b.title] ?? (b.title || "附则")
            const fits = x2 - x1 > label.length * 13 + 6
            return (
              <g key={b.lo}>
                <rect
                  x={x1}
                  y={base + 2}
                  width={Math.max(x2 - x1, 1.5)}
                  height={8}
                  fill={b.idx === 0 ? "var(--rule)" : i % 2 ? "#9aa2b0" : "var(--ink-2)"}
                />
                {fits && (
                  <text x={(x1 + x2) / 2} y={base + 30} textAnchor="middle" className="fill-ink-2 text-[13px]">
                    {label}
                  </text>
                )}
              </g>
            )
          })}
          {/* 条内引用和"本编""本章"：基线上方的短竖线 */}
          {edges
            .filter((e) => e.cls !== "cross")
            .map((e) => (
              <line
                key={`t${e.idx}`}
                x1={x(e.f)}
                x2={x(e.f)}
                y1={base}
                y2={base - (e.cls === "unit" ? 10 : 6)}
                stroke={current?.idx === e.idx ? "var(--zhu)" : "var(--ink-3)"}
                strokeWidth={current?.idx === e.idx ? 2 : 1}
              />
            ))}
          {/* 跨条引用：弧线 */}
          {cross.map((e) => {
            const on = current?.idx === e.idx
            return (
              <path
                key={`a${e.idx}`}
                d={arcPath(e)}
                fill="none"
                stroke={on ? "var(--zhu)" : "var(--ink)"}
                strokeOpacity={on ? 1 : current ? 0.28 : 0.45}
                strokeWidth={on ? 2 : 1}
              />
            )
          })}
          {/* 被引的范围（第X条至第Y条、某一编）：基线上的一道粗线 */}
          {current && current.t2 > current.t && (
            <line x1={x(current.t)} x2={x(current.t2)} y1={base - 1} y2={base - 1} stroke="var(--zhu)" strokeWidth={3} />
          )}
          {/* 命中区域：比弧线宽 */}
          {cross.map((e) => (
            <path
              key={`h${e.idx}`}
              d={arcPath(e)}
              fill="none"
              stroke="transparent"
              strokeWidth={10}
              onMouseEnter={() => setHover(e.idx)}
              onClick={() => setPinned(e.idx)}
              className="cursor-pointer"
            >
              <title>{`${artLabel(e.f)}：${e.x}`}</title>
            </path>
          ))}
        </svg>
      </div>

      <RefPanel edge={current} texts={texts} onStep={step} pinned={hover === null} total={cross.length}
        position={cross.findIndex((e) => e.idx === current?.idx) + 1} />
    </div>
  )
}

function RefPanel({
  edge,
  texts,
  onStep,
  pinned,
  total,
  position,
}: {
  edge?: Edge
  texts: Map<number, Article> | null
  onStep: (d: number) => void
  pinned: boolean
  total: number
  position: number
}) {
  if (!edge) return null
  const src = texts?.get(edge.f)
  const ref: ArticleRef | undefined = src?.refs.find((r) => r.text === edge.x && r.span?.[0] === edge.t && r.span?.[1] === edge.t2)
  const single = edge.t === edge.t2 ? texts?.get(edge.t) : undefined
  const hl: [number, number][] = []
  if (ref && single && ref.target.kind !== "article") {
    const t = ref.target
    if (t.kind === "para") hl.push([t.p!, 0])
    if (t.kind === "item") hl.push([t.p!, t.i!])
    if (t.kind === "itemOfArticle") {
      const k = single.paras.findIndex((p) => p.items.length > 0)
      hl.push([k + 1, t.i!])
    }
  }
  const sameRefs = src?.refs.filter((r) => r.text === edge.x && r.p === ref?.p && r.i === ref?.i && r.st === ref?.st) ?? []
  return (
    <div className="grid gap-x-10 gap-y-6 border-t border-rule pt-6 lg:grid-cols-2" aria-live="polite">
      <div className="space-y-3">
        <div className="flex items-center justify-between gap-4">
          <h3 className="font-sans text-[0.9375rem] font-semibold text-ink">
            {artLabel(edge.f)}
            <span className="ml-2 font-normal text-ink-3">{src?.path.join("　")}</span>
          </h3>
          {edge.cls === "cross" && (
            <div className="flex items-center gap-1 text-sm text-ink-3">
              <Button variant="ghost" size="icon" aria-label="上一处跨条引用" onClick={() => onStep(-1)}>
                <ChevronLeft />
              </Button>
              <span className="tabular-nums">
                {position}/{total}
              </span>
              <Button variant="ghost" size="icon" aria-label="下一处跨条引用" onClick={() => onStep(1)}>
                <ChevronRight />
              </Button>
            </div>
          )}
        </div>
        {src ? (
          <ArticleText label={src.label} paras={src.paras} refs={src.refs} active={(r) => sameRefs.includes(r)} />
        ) : (
          <p className="text-ink-3">正在载入条文……</p>
        )}
      </div>
      <div className="space-y-3">
        <h3 className="font-sans text-[0.9375rem] font-semibold text-ink">
          {ref ? `引用了${describeTarget(ref)}` : `引用了${artLabel(edge.t)}`}
          {edge.t2 > edge.t && <span className="ml-2 font-normal text-ink-3">共 {edge.t2 - edge.t + 1} 条</span>}
        </h3>
        {single ? (
          <ArticleText label={single.label} paras={single.paras} highlightParas={hl} />
        ) : edge.t2 > edge.t ? (
          <p className="law text-ink-2">
            被引用的是一个范围，从{artLabel(edge.t)}到{artLabel(edge.t2)}。Lean 检查的是范围两端的条都存在。
          </p>
        ) : null}
        <div className="flex items-start gap-3 pt-2">
          <Seal size={44} />
          <p className="text-sm leading-relaxed text-ink-2">
            Lean 内核证明了：被引的{edge.k === "book" ? "编" : edge.k === "chapter" ? "章" : edge.k === "section" ? "节" : "条款"}确实存在；
            “{edge.x}”这几个字就是{artLabel(edge.f)}原文里的一片。
            {!pinned && <span className="text-ink-3">点一下可以固定这一处。</span>}
          </p>
        </div>
      </div>
    </div>
  )
}
