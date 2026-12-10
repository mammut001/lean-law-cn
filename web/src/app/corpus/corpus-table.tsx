"use client"

import { useEffect, useMemo, useState } from "react"
import type { CorpusDoc } from "@/lib/types"
import { Input } from "@/components/ui/input"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table"
import { Button } from "@/components/ui/button"
import { GROUP_ORDER, GROUP_SHORT, flkDetail } from "@/lib/site"

const PAGE = 50
const FLAGS = {
  all: "全部",
  issues: "查出问题",
  repealed: "引用已废止的法律",
  older: "LawRefBook 是旧版本",
  missing: "LawRefBook 没有",
} as const
type Flag = keyof typeof FLAGS

export function CorpusTable() {
  const [docs, setDocs] = useState<CorpusDoc[] | null>(null)
  const [q, setQ] = useState("")
  const [group, setGroup] = useState("all")
  const [flag, setFlag] = useState<Flag>("all")
  const [page, setPage] = useState(0)
  useEffect(() => {
    fetch("/data/corpus.json")
      .then((r) => r.json())
      .then(setDocs)
  }, [])
  const rows = useMemo(() => {
    if (!docs) return []
    return docs
      .filter((d) => group === "all" || d.group === group)
      .filter((d) => !q || d.title.includes(q))
      .filter((d) => {
        if (flag === "issues") return d.refFaults + d.structureFaults + d.anomalies > 0
        if (flag === "repealed") return d.repealedCitations > 0
        if (flag === "older") return d.lrb === "语料是旧版本"
        if (flag === "missing") return d.lrb === "数据库有、语料没有"
        return true
      })
      .sort((a, b) => b.published.localeCompare(a.published))
  }, [docs, q, group, flag])
  const pages = Math.max(1, Math.ceil(rows.length / PAGE))

  return (
    <div className="mt-12 space-y-4">
      <h2 className="font-serif text-xl font-bold text-ink">逐份查看</h2>
      <div className="flex flex-wrap items-center gap-3">
        <Input value={q} onChange={(e) => { setQ(e.target.value); setPage(0) }} placeholder="按标题筛选" className="max-w-xs" aria-label="按标题筛选" />
        <Select value={group} onValueChange={(v) => { setGroup(v); setPage(0) }}>
          <SelectTrigger className="w-44" aria-label="类别">
            <SelectValue />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="all">全部类别</SelectItem>
            {GROUP_ORDER.map((g) => (
              <SelectItem key={g} value={g}>
                {GROUP_SHORT[g] ?? g}
              </SelectItem>
            ))}
          </SelectContent>
        </Select>
        <Select value={flag} onValueChange={(v) => { setFlag(v as Flag); setPage(0) }}>
          <SelectTrigger className="w-52" aria-label="情况">
            <SelectValue />
          </SelectTrigger>
          <SelectContent>
            {Object.entries(FLAGS).map(([k, v]) => (
              <SelectItem key={k} value={k}>
                {v}
              </SelectItem>
            ))}
          </SelectContent>
        </Select>
        <span className="text-sm text-ink-3 tabular-nums">{docs ? `${rows.length} 份` : "正在载入……"}</span>
      </div>
      <div className="overflow-x-auto">
        <Table>
          <TableHeader>
            <TableRow>
              {["标题", "类别", "公布", "时效性", "条数", "内部引用", "情况", "LawRefBook"].map((h) => (
                <TableHead key={h} className="text-ink-2">
                  {h}
                </TableHead>
              ))}
            </TableRow>
          </TableHeader>
          <TableBody>
            {rows.slice(page * PAGE, page * PAGE + PAGE).map((d) => (
              <TableRow key={d.id}>
                <TableCell className="min-w-[18rem] whitespace-normal">
                  <a href={flkDetail(d.title, d.id)} target="_blank" rel="noreferrer" className="text-ink hover:underline underline-offset-4">
                    {d.title}
                  </a>
                </TableCell>
                <TableCell className="text-ink-2">{GROUP_SHORT[d.group] ?? d.group}</TableCell>
                <TableCell className="tabular-nums text-ink-2">{d.published}</TableCell>
                <TableCell className="text-ink-2">{d.status}</TableCell>
                <TableCell className="text-right tabular-nums text-ink-2">{d.articles || "—"}</TableCell>
                <TableCell className="text-right tabular-nums text-ink-2">{d.checked ? d.refs : "—"}</TableCell>
                <TableCell className="text-xs whitespace-normal text-zhu">
                  {[
                    d.refFaults && `${d.refFaults} 处引用找不到`,
                    d.structureFaults && "缺条号",
                    d.anomalies && `${d.anomalies} 处排版或笔误`,
                    d.repealedCitations && `${d.repealedCitations} 处引用已废止法律`,
                  ]
                    .filter(Boolean)
                    .join("；")}
                </TableCell>
                <TableCell className="text-xs text-ink-3">{d.lrb === "数据库有、语料没有" ? "没有" : d.lrb === "语料是旧版本" ? "旧版本" : d.lrb === "版本一致" ? "一致" : d.lrb}</TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </div>
      {pages > 1 && (
        <div className="flex items-center gap-3 text-sm text-ink-2">
          <Button variant="outline" size="sm" disabled={page === 0} onClick={() => setPage((p) => p - 1)}>
            上一页
          </Button>
          <span className="tabular-nums">
            {page + 1} / {pages}
          </span>
          <Button variant="outline" size="sm" disabled={page >= pages - 1} onClick={() => setPage((p) => p + 1)}>
            下一页
          </Button>
        </div>
      )}
    </div>
  )
}
