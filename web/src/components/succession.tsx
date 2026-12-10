"use client"

import { useState } from "react"
import { Switch } from "@/components/ui/switch"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { cn } from "@/lib/utils"

// 与 LeanLawCn/Computable/Succession.lean 一一对应
type Rel = "spouse" | "child" | "parent" | "sibling" | "grandparent" | "maternalGrandparent" | "widowedChildInLaw"
type Status = "ok" | "renounced" | "disqualified"
type Heir = { rel: Rel; present: boolean; status: Status }

const RELS: { rel: Rel; label: string; order: 1 | 2; note?: string }[] = [
  { rel: "spouse", label: "配偶", order: 1 },
  { rel: "child", label: "子女", order: 1 },
  { rel: "parent", label: "父母", order: 1 },
  { rel: "widowedChildInLaw", label: "丧偶儿媳或女婿", order: 1, note: "对公婆或岳父母尽了主要赡养义务（第一千一百二十九条）" },
  { rel: "sibling", label: "兄弟姐妹", order: 2 },
  { rel: "grandparent", label: "祖父母", order: 2 },
  { rel: "maternalGrandparent", label: "外祖父母", order: 2 },
]
const order = (r: Rel) => RELS.find((x) => x.rel === r)!.order
const eligible = (h: Heir) => h.present && h.status === "ok"
const hasOrder = (hs: Heir[], k: number) => hs.some((h) => eligible(h) && order(h.rel) === k)
const activeOrder = (hs: Heir[]) => (hasOrder(hs, 1) ? 1 : hasOrder(hs, 2) ? 2 : 0)
const inherits = (hs: Heir[], h: Heir) => eligible(h) && activeOrder(hs) === order(h.rel)

function reason(hs: Heir[], h: Heir): string {
  if (!h.present) return ""
  if (h.status === "renounced") return "放弃了继承"
  if (h.status === "disqualified") return "丧失了继承权"
  if (inherits(hs, h)) return "继承"
  return "有第一顺序继承人继承，第二顺序不继承"
}

export function SuccessionPlayground() {
  const [hs, setHs] = useState<Heir[]>(
    RELS.map((r) => ({ rel: r.rel, present: r.rel === "spouse" || r.rel === "sibling", status: "ok" })),
  )
  const set = (rel: Rel, patch: Partial<Heir>) => setHs((xs) => xs.map((h) => (h.rel === rel ? { ...h, ...patch } : h)))
  const act = activeOrder(hs)

  return (
    <div className="space-y-5">
      <p className="font-serif text-xl leading-snug text-ink">
        {act === 0
          ? "没有能继承的法定继承人。这种情况模型不处理（见第一千一百六十条）。"
          : act === 1
            ? "由第一顺序继承人继承。"
            : "没有第一顺序继承人继承，由第二顺序继承人继承。"}
      </p>
      <div className="divide-y divide-rule border-y border-rule">
        {RELS.map((r) => {
          const h = hs.find((x) => x.rel === r.rel)!
          const ok = inherits(hs, h)
          const id = `heir-${r.rel}`
          return (
            <div key={r.rel} className="grid grid-cols-[auto_minmax(0,1fr)] items-center gap-x-4 gap-y-2 py-2.5 sm:grid-cols-[auto_minmax(0,1fr)_9.5rem_9rem]">
              <Switch id={id} checked={h.present} onCheckedChange={(v) => set(r.rel, { present: v })} aria-label={`有${r.label}`} />
              <label htmlFor={id} className="min-w-0">
                <span className="text-ink">{r.label}</span>
                <span className="ml-2 text-sm text-ink-3">第{r.order === 1 ? "一" : "二"}顺序</span>
                {r.note && <span className="block text-xs leading-snug text-ink-3">{r.note}</span>}
              </label>
              <Select
                value={h.status}
                onValueChange={(v) => set(r.rel, { status: v as Status })}
                disabled={!h.present}
              >
                <SelectTrigger className="col-start-2 h-8 w-full sm:col-start-auto" aria-label={`${r.label}的情况`}>
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="ok">没有放弃</SelectItem>
                  <SelectItem value="renounced">放弃继承</SelectItem>
                  <SelectItem value="disqualified">丧失继承权</SelectItem>
                </SelectContent>
              </Select>
              <span className={cn("col-start-2 text-sm sm:col-start-auto", ok ? "font-semibold text-ink" : "text-ink-3")}>{reason(hs, h)}</span>
            </div>
          )
        })}
      </div>
    </div>
  )
}
