"use client"

import { useMemo, useState } from "react"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Slider } from "@/components/ui/slider"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { fmt } from "@/lib/site"

// 与 LeanLawCn/Computable/IncomeTax.lean 一一对应。金额用"分"，税额用"分 × 100"，没有舍入。
const TABLE1: [number, number, number][] = [
  // [上限（元，最后一档为无穷）, 税率 %, 速算扣除数（元）]
  [36000, 3, 0],
  [144000, 10, 2520],
  [300000, 20, 16920],
  [420000, 25, 31920],
  [660000, 30, 52920],
  [960000, 35, 85920],
  [Infinity, 45, 181920],
]
const MONTHLY: [number, number, number][] = [
  [3000, 3, 0],
  [12000, 10, 210],
  [25000, 20, 1410],
  [35000, 25, 2660],
  [55000, 30, 4410],
  [80000, 35, 7160],
  [Infinity, 45, 15160],
]

/** 综合所得：应纳税所得额 x（分）-> [税额（分 × 100）, 税率, 速算扣除数（元）] */
function quick1(x: number): [number, number, number] {
  const [, r, q] = TABLE1.find(([hi]) => x <= hi * 100)!
  return [x * r - q * 10000, r, q]
}
/** 全年一次性奖金：奖金 b（分）÷ 12 后在按月换算的表里找税率和速算扣除数 */
function bonusTax(b: number): [number, number, number] {
  const [, r, q] = MONTHLY.find(([hi]) => b <= hi * 1200)!
  return [b * r - q * 10000, r, q]
}
const yuan = (v: number) => (v / 10000).toLocaleString("zh-CN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })

/** 无效区间（元）：奖金在 (上限, 右端] 里，到手不比正好发到上限时多。右端与 Lean 定理 dead_… 相同 */
const DEAD: [number, number, string][] = [
  [36000, 38566.66, "dead_36000"],
  [144000, 160500, "dead_144000"],
  [300000, 318333.33, "dead_300000"],
  [420000, 447500, "dead_420000"],
  [660000, 706538.46, "dead_660000"],
  [960000, 1120000, "dead_960000"],
]
const JUMP: Record<number, string> = {
  36000: "2310.10",
  144000: "13200.20",
  300000: "13750.25",
  420000: "19250.30",
  660000: "30250.35",
  960000: "88000.45",
}

export function IncomeTaxCalculator() {
  return (
    <Tabs defaultValue="bonus">
      <TabsList>
        <TabsTrigger value="bonus">全年一次性奖金</TabsTrigger>
        <TabsTrigger value="annual">综合所得（年度）</TabsTrigger>
      </TabsList>
      <TabsContent value="bonus" className="pt-6">
        <Bonus />
      </TabsContent>
      <TabsContent value="annual" className="pt-6">
        <Annual />
      </TabsContent>
    </Tabs>
  )
}

function Annual() {
  const [income, setIncome] = useState(200000)
  const [special, setSpecial] = useState(24000)
  const [extra, setExtra] = useState(24000)
  const [other, setOther] = useState(0)
  const taxable = Math.max(0, income - 60000 - special - extra - other)
  const [t, r, q] = quick1(taxable * 100)
  return (
    <div className="grid gap-x-10 gap-y-8 lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
      <div className="space-y-6">
        <NumField label="全年收入额" value={income} max={2000000} step={1000} onChange={setIncome} />
        <NumField label="专项扣除（三险一金）" value={special} max={200000} step={500} onChange={setSpecial} />
        <NumField label="专项附加扣除" value={extra} max={200000} step={500} onChange={setExtra} />
        <NumField label="依法确定的其他扣除" value={other} max={100000} step={500} onChange={setOther} />
      </div>
      <div className="space-y-4">
        <p className="font-serif text-[2rem] leading-tight text-ink">
          应纳税 <span className="tabular-nums">{yuan(t)}</span> 元
        </p>
        <ul className="space-y-1 text-[0.9375rem] text-ink-2">
          <li>
            应纳税所得额 = {fmt(income)} − 60000（第六条的费用六万元）− 各项扣除 ={" "}
            <span className="tabular-nums">{fmt(taxable)}</span> 元。
          </li>
          <li>
            落在税率表一的 {r}% 一档：{fmt(taxable)} × {r}% − {fmt(q)}（速算扣除数）= {yuan(t)} 元。
          </li>
          <li>
            实际税负 {taxable ? ((t / 10000 / Math.max(income, 1)) * 100).toFixed(2) : "0.00"}%（占全年收入额），到手{" "}
            {yuan(income * 10000 - t)} 元。
          </li>
        </ul>
        <p className="text-sm text-ink-3">
          Lean 证明速算扣除数的算法和逐档分段计算对任何收入都相同（quick_deduction），而且收入多、税后不会少（after1_mono）：
          综合所得没有“多挣一元、到手反而少”的区间。
        </p>
      </div>
    </div>
  )
}

function Bonus() {
  const [b, setB] = useState(38000)
  const [hover, setHover] = useState<number | null>(null)
  const [t, r, q] = bonusTax(Math.round(b * 100))
  const after = Math.round(b * 100) * 100 - t
  const dead = DEAD.find(([lo, hi]) => b > lo && b <= hi)
  const atLo = dead ? dead[0] * 10000 - bonusTax(dead[0] * 100)[0] : 0

  const W = 560
  const H = 200
  const L = 48
  const BOT = 24
  const MAX = 200000
  const pts = useMemo(() => {
    const xs: number[] = []
    for (let v = 0; v <= MAX; v += 250) xs.push(v)
    for (const k of [36000, 144000]) xs.push(k, k + 1)
    return xs.sort((a, c) => a - c).map((v) => [v, (v * 10000 - bonusTax(v * 100)[0]) / 10000] as [number, number])
  }, [])
  const sx = (v: number) => L + (v / MAX) * (W - L - 8)
  const sy = (v: number) => 8 + (1 - v / 160000) * (H - 8 - BOT)
  let d = ""
  pts.forEach(([v, a], i) => {
    const prev = pts[i - 1]
    d += i === 0 || (prev && v - prev[0] === 1) ? ` M ${sx(v)} ${sy(a)}` : ` L ${sx(v)} ${sy(a)}`
  })
  const shown = hover ?? b
  const shownAfter = (Math.round(shown * 100) * 100 - bonusTax(Math.round(shown * 100))[0]) / 10000

  return (
    <div className="space-y-10">
      <div className="grid gap-x-10 gap-y-8 lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
        <div className="space-y-6">
          <NumField label="全年一次性奖金" value={b} max={MAX} step={100} onChange={setB} />
          <p className="text-[0.9375rem] text-ink-2">
            奖金除以 12 得到 {(b / 12).toLocaleString("zh-CN", { maximumFractionDigits: 2 })} 元，在按月换算后的税率表里是 {r}%
            一档，速算扣除数 {fmt(q)}：
            <br />
            {fmt(b)} × {r}% − {fmt(q)} = {yuan(t)} 元。
          </p>
          {dead && (
            <p className="rounded-[3px] bg-zhu-wash px-3 py-2 text-[0.9375rem] text-zhu-2">
              落在无效区间（{fmt(dead[0])}，{fmt(dead[1])}]：奖金少发到 {fmt(dead[0])} 元，到手反而多 {yuan(atLo - after)} 元。
              Lean 定理 <code className="font-mono text-[0.8125rem]">{dead[2]}</code> 证明了这一段里到手都不比 {fmt(dead[0])} 元时多。
            </p>
          )}
        </div>
        <div className="space-y-4">
          <p className="font-serif text-[2rem] leading-tight text-ink">
            税 <span className="tabular-nums">{yuan(t)}</span> 元，到手 <span className="tabular-nums">{yuan(after)}</span> 元
          </p>
          <figure>
            <svg
              viewBox={`0 0 ${W} ${H}`}
              className="h-auto w-full"
              role="img"
              aria-label="奖金 0 到 20 万元时到手的钱"
              onMouseLeave={() => setHover(null)}
              onMouseMove={(e) => {
                const rc = e.currentTarget.getBoundingClientRect()
                const px = ((e.clientX - rc.left) / rc.width) * W
                setHover(Math.max(0, Math.min(MAX, Math.round((((px - L) / (W - L - 8)) * MAX) / 100) * 100)))
              }}
            >
              {DEAD.filter(([lo]) => lo < MAX).map(([lo, hi]) => (
                <rect key={lo} x={sx(lo)} y={8} width={Math.max(2, sx(Math.min(hi, MAX)) - sx(lo))} height={H - 8 - BOT} fill="var(--zhu-wash)" />
              ))}
              {[0, 50000, 100000, 150000].map((v) => (
                <g key={v}>
                  <line x1={L} x2={W - 8} y1={sy(v)} y2={sy(v)} stroke="var(--rule)" />
                  <text x={L - 6} y={sy(v)} textAnchor="end" dominantBaseline="middle" className="fill-ink-3 text-[11px]">
                    {v ? `${v / 10000} 万` : "0"}
                  </text>
                </g>
              ))}
              {[0, 36000, 144000, 200000].map((v) => (
                <text key={v} x={sx(v)} y={H - 6} textAnchor={v === 0 ? "start" : v === MAX ? "end" : "middle"} className="fill-ink-3 text-[11px]">
                  {v ? `${v / 10000} 万` : "0"}
                </text>
              ))}
              <path d={d} fill="none" stroke="var(--ink)" strokeWidth={2} />
              <line x1={sx(shown)} x2={sx(shown)} y1={8} y2={H - BOT} stroke={hover === null ? "var(--zhu)" : "var(--ink-3)"} />
              <circle cx={sx(shown)} cy={sy(shownAfter)} r={4} fill={hover === null ? "var(--zhu)" : "var(--ink)"} />
            </svg>
            <figcaption className="text-sm text-ink-3">
              {hover === null
                ? "奖金 0 到 20 万元时到手的钱。红底是无效区间：在 3.6 万、14.4 万元处多发一元，税一下子多出几千上万元。"
                : `奖金 ${fmt(hover)} 元：到手 ${shownAfter.toLocaleString("zh-CN", { maximumFractionDigits: 2 })} 元`}
            </figcaption>
          </figure>
        </div>
      </div>

      <div className="overflow-x-auto">
        <table className="w-full text-[0.9375rem]">
          <thead>
            <tr className="border-b border-ink text-left text-ink">
              <th className="py-1.5 pr-4 font-semibold">奖金刚过</th>
              <th className="py-1.5 pr-4 font-semibold">多发 1 元，税多</th>
              <th className="py-1.5 pr-4 font-semibold">无效区间</th>
              <th className="py-1.5 font-semibold">Lean 定理</th>
            </tr>
          </thead>
          <tbody>
            {DEAD.map(([lo, hi, name]) => (
              <tr key={lo} className="border-b border-rule">
                <td className="py-1.5 pr-4 tabular-nums">{fmt(lo)} 元</td>
                <td className="py-1.5 pr-4 tabular-nums text-zhu-2">{JUMP[lo]} 元</td>
                <td className="py-1.5 pr-4 tabular-nums">
                  （{fmt(lo)}，{hi.toLocaleString("zh-CN", { maximumFractionDigits: 2 })}]
                </td>
                <td className="py-1.5 font-mono text-[0.8125rem] text-ink-2">
                  jump_{lo}、{name}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

function NumField({
  label,
  value,
  max,
  step,
  onChange,
}: {
  label: string
  value: number
  max: number
  step: number
  onChange: (v: number) => void
}) {
  const id = `it-${label}`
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
            inputMode="decimal"
            className="h-8 w-32 text-right tabular-nums"
            value={value}
            min={0}
            step={step}
            onChange={(e) => onChange(Math.max(0, Math.round((Number(e.target.value) || 0) * 100) / 100))}
          />
          <span className="text-sm text-ink-3">元</span>
        </span>
      </div>
      <Slider value={[Math.min(value, max)]} min={0} max={max} step={step} onValueChange={([v]) => onChange(v)} aria-label={label} />
    </div>
  )
}
