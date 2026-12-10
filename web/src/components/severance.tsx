"use client"

import { useMemo, useState } from "react"
import { Slider } from "@/components/ui/slider"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { fmt } from "@/lib/site"

// 与 LeanLawCn/Computable/Severance.lean 一一对应
export const halfMonths = (m: number) => 2 * Math.floor(m / 12) + Math.floor(((m % 12) + 11) / 12) + Math.floor((m % 12) / 6)
const base = (w: number, a: number) => (3 * a < w ? 3 * a : w)
const units = (w: number, a: number, m: number) => (3 * a < w ? Math.min(halfMonths(m), 24) : halfMonths(m))
export const twiceSeverance = (w: number, a: number, m: number) => base(w, a) * units(w, a, m)

function explain(w: number, a: number, m: number) {
  const y = Math.floor(m / 12)
  const r = m % 12
  const parts: string[] = []
  if (y) parts.push(`工作满 ${y} 年，计 ${y} 个月`)
  if (r && r < 6) parts.push(`${y ? "余下" : "工作"} ${r} 个月，不满六个月，计半个月`)
  if (r >= 6) parts.push(`${y ? "余下" : "工作"} ${r} 个月，六个月以上不满一年，按一年计`)
  if (!m) parts.push("工作不满一个月，不支付")
  const capped = 3 * a < w
  return { parts, capped, cappedYears: capped && halfMonths(m) > 24 }
}

const ym = (m: number) => `${Math.floor(m / 12) ? `${Math.floor(m / 12)} 年` : ""}${m % 12 ? ` ${m % 12} 个月` : ""}`.trim() || "0 个月"

export function SeveranceCalculator() {
  const [w, setW] = useState(10000)
  const [a, setA] = useState(8000)
  const [m, setM] = useState(43)
  const [hoverM, setHoverM] = useState<number | null>(null)
  const pay = twiceSeverance(w, a, m) / 2
  const months = units(w, a, m) / 2
  const ex = explain(w, a, m)

  const W = 560
  const Hc = 180
  const L = 44
  const B = 24
  const maxM = 240
  const series = useMemo(() => Array.from({ length: maxM + 1 }, (_, i) => twiceSeverance(w, a, i) / 2), [w, a])
  const maxY = Math.max(...series, 1)
  const sx = (i: number) => L + (i / maxM) * (W - L - 8)
  const sy = (v: number) => 8 + (1 - v / maxY) * (Hc - 8 - B)
  let step = `M ${sx(0)} ${sy(series[0])}`
  for (let i = 1; i <= maxM; i++) step += ` H ${sx(i)} V ${sy(series[i])}`
  const yTicks = [0, maxY / 2, maxY].map((v) => Math.round(v / 1000) * 1000)
  const shown = hoverM ?? m

  return (
    <div className="grid gap-x-10 gap-y-8 lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
      <div className="space-y-6">
        <Field label="月工资" unit="元" value={w} min={0} max={100000} step={500} onChange={setW} />
        <Field label="当地上年度职工月平均工资" unit="元" value={a} min={2000} max={30000} step={100} onChange={setA} />
        <div className="space-y-2">
          <div className="flex items-baseline justify-between">
            <Label htmlFor="sev-m" className="text-ink">
              工作时间
            </Label>
            <span className="tabular-nums text-ink-2">{ym(m)}</span>
          </div>
          <Slider id="sev-m" value={[m]} min={0} max={maxM} step={1} onValueChange={([v]) => setM(v)} aria-label="工作时间（月）" />
        </div>
      </div>

      <div className="space-y-4">
        <p className="font-serif text-[2rem] leading-tight text-ink">
          经济补偿 <span className="tabular-nums">{fmt(pay)}</span> 元
        </p>
        <ul className="space-y-1 text-[0.9375rem] text-ink-2">
          <li>
            共按 <span className="tabular-nums">{months}</span> 个月工资计算：{ex.parts.join("；")}。
          </li>
          {ex.capped ? (
            <li>
              月工资高于当地月平均工资的三倍（{fmt(3 * a)} 元），按 {fmt(3 * a)} 元计算，年限最多计十二年
              {ex.cappedYears && "，这里已经到顶"}。
            </li>
          ) : (
            <li>月工资不高于当地月平均工资的三倍，按实际月工资 {fmt(w)} 元计算。</li>
          )}
        </ul>
        <figure>
          <svg
            viewBox={`0 0 ${W} ${Hc}`}
            className="h-auto w-full"
            role="img"
            aria-label="工作 0 到 20 年时的经济补偿额"
            onMouseLeave={() => setHoverM(null)}
            onMouseMove={(e) => {
              const r = e.currentTarget.getBoundingClientRect()
              const px = ((e.clientX - r.left) / r.width) * W
              setHoverM(Math.max(0, Math.min(maxM, Math.round(((px - L) / (W - L - 8)) * maxM))))
            }}
          >
            {yTicks.map((t) => (
              <g key={t}>
                <line x1={L} x2={W - 8} y1={sy(t)} y2={sy(t)} stroke="var(--rule)" />
                <text x={L - 6} y={sy(t)} textAnchor="end" dominantBaseline="middle" className="fill-ink-3 text-[11px]">
                  {t >= 10000 ? `${t / 10000} 万` : fmt(t)}
                </text>
              </g>
            ))}
            {[0, 60, 120, 180, 240].map((t) => (
              <text
                key={t}
                x={sx(t)}
                y={Hc - 6}
                textAnchor={t === 0 ? "start" : t === 240 ? "end" : "middle"}
                className="fill-ink-3 text-[11px]"
              >
                {t / 12} 年
              </text>
            ))}
            <path d={step} fill="none" stroke="var(--ink)" strokeWidth={2} />
            <line x1={sx(shown)} x2={sx(shown)} y1={8} y2={Hc - B} stroke={hoverM === null ? "var(--zhu)" : "var(--ink-3)"} />
            <circle cx={sx(shown)} cy={sy(series[shown])} r={4} fill={hoverM === null ? "var(--zhu)" : "var(--ink)"} />
          </svg>
          <figcaption className="text-sm text-ink-3">
            {hoverM === null
              ? "工作 0 到 20 年时的经济补偿（按上面的工资）。每满半年跳一级。"
              : `工作 ${ym(hoverM)}：${fmt(series[hoverM])} 元`}
          </figcaption>
        </figure>
      </div>
    </div>
  )
}

function Field({
  label,
  unit,
  value,
  min,
  max,
  step,
  onChange,
}: {
  label: string
  unit: string
  value: number
  min: number
  max: number
  step: number
  onChange: (v: number) => void
}) {
  const id = `f-${label}`
  return (
    <div className="space-y-2">
      <div className="flex items-baseline justify-between gap-3">
        <Label htmlFor={id} className="text-ink">
          {label}
        </Label>
        <span className="flex items-baseline gap-1.5">
          <Input
            id={id}
            type="number"
            inputMode="numeric"
            className="h-8 w-28 text-right tabular-nums"
            value={value}
            min={min}
            step={step}
            onChange={(e) => onChange(Math.max(0, Math.round(Number(e.target.value) || 0)))}
          />
          <span className="text-sm text-ink-3">{unit}</span>
        </span>
      </div>
      <Slider value={[Math.min(value, max)]} min={min} max={max} step={step} onValueChange={([v]) => onChange(v)} aria-label={label} />
    </div>
  )
}
