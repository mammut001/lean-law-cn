"use client"

import { useEffect, useMemo, useRef, useState } from "react"
import type { Citation } from "@/lib/types"

type Row = {
  doc: string
  group: string
  published: string
  laws: string[]
  repealedOn: string
  repealedBy: string
  transitional: boolean
  hits: Citation[]
}

const TODAY = "2026-12-10"
const START = 1980
const END = 2027.2

const year = (d: string) => {
  const [y, m, dd] = d.split("-").map(Number)
  return y + (m - 1) / 12 + (dd - 1) / 365
}

function buildRows(cites: Citation[]): { by: string; date: string; rows: Row[] }[] {
  const m = new Map<string, Row>()
  for (const c of cites) {
    if (c.repealClause || c.amending) continue
    const r =
      m.get(c.doc) ??
      ({ doc: c.doc, group: c.group, published: c.published, laws: [], repealedOn: "", repealedBy: "", transitional: true, hits: [] } as Row)
    if (!r.laws.includes(c.law)) r.laws.push(c.law)
    if (c.repealedOn && (!r.repealedOn || c.repealedOn < r.repealedOn)) {
      r.repealedOn = c.repealedOn
      r.repealedBy = c.repealedBy
    }
    r.transitional &&= c.transitional
    r.hits.push(c)
    m.set(c.doc, r)
  }
  const groups = new Map<string, Row[]>()
  for (const r of m.values()) {
    const k = r.repealedBy || "?"
    groups.set(k, [...(groups.get(k) ?? []), r])
  }
  return [...groups.entries()]
    .map(([by, rows]) => ({
      by,
      date: rows[0].repealedOn,
      rows: rows.sort((a, b) => a.published.localeCompare(b.published)),
    }))
    .sort((a, b) => (a.date || "9999").localeCompare(b.date || "9999"))
}

const short = (t: string) => t.replace("中华人民共和国", "")

export function RepealTimeline({ citations }: { citations: Citation[] }) {
  const groups = useMemo(() => buildRows(citations), [citations])
  const trackRef = useRef<HTMLDivElement>(null)
  const [w, setW] = useState(640)
  const [sel, setSel] = useState<Row | null>(null)
  useEffect(() => {
    if (!trackRef.current) return
    const ro = new ResizeObserver(([e]) => setW(Math.round(e.contentRect.width)))
    ro.observe(trackRef.current)
    return () => ro.disconnect()
  }, [])
  const x = (y: number) => ((y - START) / (END - START)) * w
  const now = year(TODAY)
  const ticks = [1980, 1990, 2000, 2010, 2020]

  return (
    <div className="space-y-4">
      {/* 年份刻度：和下面每一行的轨道对齐 */}
      <div className="grid grid-cols-[minmax(0,1fr)] gap-x-6 md:grid-cols-[17rem_minmax(0,1fr)]">
        <div className="hidden md:block" />
        <div ref={trackRef} className="relative h-6 text-xs text-ink-3">
          {ticks.map((t) => (
            <span key={t} className="absolute top-0 -translate-x-1/2 tabular-nums" style={{ left: x(t) }}>
              {t}
            </span>
          ))}
          <span className="absolute top-0 -translate-x-full whitespace-nowrap text-ink-2" style={{ left: x(now) }}>
            今天
          </span>
        </div>
      </div>

      {groups.map((g) => (
        <section key={g.by} className="space-y-1.5">
          <h4 className="grid gap-x-6 border-t border-rule pt-3 text-sm md:grid-cols-[17rem_minmax(0,1fr)]">
            <span className="font-semibold text-ink">
              {g.by === "?" ? "废止日期不明" : `${short(g.by)}施行，${g.date}`}
            </span>
            <span className="text-ink-3">
              {g.by === "?"
                ? "现行文本里找不到废止这些法律的条款"
                : g.rows.every((r) => r.transitional)
                  ? `被它废止的法律，${g.rows.length} 份现行文件在过渡性规定里提到`
                  : `被它废止的法律，仍有 ${g.rows.filter((r) => !r.transitional).length} 份现行文件在引用`}
            </span>
          </h4>
          {g.rows.map((r) => {
            const p = year(r.published)
            const d = r.repealedOn ? year(r.repealedOn) : null
            const on = sel?.doc === r.doc
            return (
              <button
                type="button"
                key={r.doc}
                onMouseEnter={() => setSel(r)}
                onFocus={() => setSel(r)}
                onClick={() => setSel(r)}
                className={`grid w-full grid-cols-[minmax(0,1fr)] items-center gap-x-6 rounded-[2px] py-0.5 text-left md:grid-cols-[17rem_minmax(0,1fr)] ${on ? "bg-paper-2" : "hover:bg-paper-2"}`}
              >
                <span className="truncate text-[0.8125rem] text-ink-2" title={r.doc}>
                  {short(r.doc)}
                  {r.transitional && <span className="ml-1 text-ink-3">（过渡性规定）</span>}
                </span>
                <svg width={w} height={12} className="block h-3 w-full" viewBox={`0 0 ${w} 12`} aria-hidden>
                  {d !== null && !r.transitional ? (
                    <>
                      <line x1={x(p)} x2={x(d)} y1={6} y2={6} stroke="var(--ink-3)" strokeWidth={2} />
                      <line x1={x(d)} x2={x(now)} y1={6} y2={6} stroke="var(--zhu)" strokeWidth={on ? 3.5 : 2.5} />
                    </>
                  ) : (
                    <line
                      x1={x(p)}
                      x2={x(now)}
                      y1={6}
                      y2={6}
                      stroke="var(--ink-3)"
                      strokeWidth={2}
                      strokeDasharray={r.transitional ? "3 3" : undefined}
                    />
                  )}
                  <circle cx={x(p)} cy={6} r={3.5} fill="var(--ink)" />
                </svg>
              </button>
            )
          })}
        </section>
      ))}

      <div className="min-h-[6rem] border-t border-rule pt-4" aria-live="polite">
        {sel ? (
          <div className="space-y-2">
            <p className="font-serif text-lg text-ink">
              {sel.doc}
              <span className="ml-2 font-sans text-sm text-ink-3">
                {sel.group}，{sel.published} 公布
              </span>
            </p>
            <p className="text-sm text-ink-2">
              引用《{sel.laws.join("》《")}》
              {sel.repealedOn && `，这部法律 ${sel.repealedOn} 起废止`}
              {sel.transitional && "。这一处是在处理新旧法衔接，属于合理引用"}
            </p>
            <ul className="space-y-1">
              {sel.hits.slice(0, 3).map((h, i) => (
                <li key={i} className="law text-[0.9375rem] text-ink-2">
                  <span className="mr-2 font-sans text-xs text-ink-3">{h.where}</span>……{h.context}……
                </li>
              ))}
            </ul>
          </div>
        ) : (
          <p className="text-sm text-ink-3">指向一行，看这份文件引用的原文。</p>
        )}
      </div>
    </div>
  )
}
