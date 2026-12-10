"use client"

import Link from "next/link"
import { useMemo, useState } from "react"
import type { GridRow } from "@/lib/types"
import { GROUP_ORDER, GROUP_SHORT, flkDetail, fmt } from "@/lib/site"

/**
 * 1713 份现行文件，每份一个方块。按类别分组，组内从旧到新。
 * 实心朱红：本文件里查出问题；朱红框：引用了已经整部废止的法律。
 */
export function CorpusGrid({ rows }: { rows: GridRow[] }) {
  const groups = useMemo(() => {
    const m = new Map<string, GridRow[]>()
    for (const g of GROUP_ORDER) m.set(g, [])
    for (const r of rows) m.get(r[0])?.push(r)
    for (const v of m.values()) v.sort((a, b) => a[2].localeCompare(b[2]))
    return [...m.entries()].filter(([, v]) => v.length)
  }, [rows])
  const [sel, setSel] = useState<GridRow | null>(null)

  return (
    <div className="space-y-6">
      <div className="space-y-5">
        {groups.map(([g, docs]) => (
          <div key={g} className="grid gap-x-6 gap-y-2 sm:grid-cols-[9rem_1fr]">
            <div className="text-sm leading-tight text-ink-2">
              <div className="text-ink">{GROUP_SHORT[g] ?? g}</div>
              <div className="tabular-nums text-ink-3">{fmt(docs.length)} 份</div>
            </div>
            <div className="flex flex-wrap gap-[3px]" role="list" aria-label={`${g}，${docs.length} 份`}>
              {docs.map((d) => {
                const fault = d[3] === 1
                const cites = d[4] === 1
                return (
                  <button
                    type="button"
                    role="listitem"
                    key={d[5]}
                    aria-label={`${d[1]}，${d[2]}${fault ? "，查出问题" : ""}${cites ? "，引用已废止的法律" : ""}`}
                    onMouseEnter={() => setSel(d)}
                    onFocus={() => setSel(d)}
                    onClick={() => setSel(d)}
                    className={[
                      "size-[9px] rounded-[1px] outline-offset-1",
                      fault ? "bg-zhu" : cites ? "bg-paper shadow-[inset_0_0_0_1.5px_var(--zhu)]" : "bg-[#c3c8d0]",
                      sel?.[5] === d[5] ? "ring-2 ring-ink ring-offset-1" : "",
                    ].join(" ")}
                  />
                )
              })}
            </div>
          </div>
        ))}
      </div>

      <div className="flex min-h-[4.5rem] flex-wrap items-start justify-between gap-x-8 gap-y-3 border-t border-rule pt-4">
        <div className="min-w-0 flex-1">
          {sel ? (
            <>
              <p className="font-serif text-lg leading-snug text-ink">{sel[1]}</p>
              <p className="mt-1 text-sm text-ink-2">
                {GROUP_SHORT[sel[0]] ?? sel[0]}，{sel[2]} 公布
                {sel[3] === 1 && <span className="ml-2 text-zhu">查出问题</span>}
                {sel[4] === 1 && <span className="ml-2 text-zhu">引用已废止的法律</span>}
                <Link className="ml-3 text-ink underline underline-offset-4" href={`/explore?doc=${sel[5]}`}>
                  读全文
                </Link>
                <a
                  className="ml-3 text-ink underline underline-offset-4"
                  href={flkDetail(sel[1], sel[5])}
                  target="_blank"
                  rel="noreferrer"
                >
                  数据库原文
                </a>
              </p>
            </>
          ) : (
            <p className="text-sm text-ink-3">指向或点一个方块，看是哪份文件。</p>
          )}
        </div>
        <ul className="flex flex-wrap gap-x-5 gap-y-1 text-sm text-ink-2">
          <li className="flex items-center gap-2">
            <span className="size-[9px] rounded-[1px] bg-[#c3c8d0]" />
            没有发现
          </li>
          <li className="flex items-center gap-2">
            <span className="size-[9px] rounded-[1px] bg-zhu" />
            查出问题
          </li>
          <li className="flex items-center gap-2">
            <span className="size-[9px] rounded-[1px] shadow-[inset_0_0_0_1.5px_var(--zhu)]" />
            引用已废止的法律
          </li>
        </ul>
      </div>
    </div>
  )
}
