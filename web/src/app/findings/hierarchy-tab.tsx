import Link from "next/link"
import { Basis } from "@/components/section"
import { Seal } from "@/components/seal"
import { fmt } from "@/lib/site"
import type { BasisStatus } from "@/lib/types"

/** 一处制定依据：本文件（id、doc*）和依据（upper*） */
export type HierarchyRow = {
  id: string
  docTitle: string
  docGroup: string
  docPublished: string
  name: string
  title: string
  status: BasisStatus
  upperId: string | null
  upperGroup: string | null
  upperPublished: string | null
  stale: boolean
  compared: number
  changed: number
}
export type Detention = {
  id: string
  doc: string
  group: string
  published: string
  key: string
  label: string
  para: number
  text: string
  match: string
  lawNearby: boolean
}
export type HierarchyData = {
  repealed: HierarchyRow[]
  unknown: HierarchyRow[]
  same: HierarchyRow[]
  stale: HierarchyRow[]
  detentions: Detention[]
}
export type HierarchySummary = Record<string, number>

const short = (t: string) => t.replace("中华人民共和国", "")

function DocLink({ id, title }: { id: string; title: string }) {
  return (
    <Link href={`/explore?doc=${id}`} className="text-ink underline-offset-4 hover:underline">
      {title}
    </Link>
  )
}

export function HierarchyTab({ data, summary: s }: { data: HierarchyData; summary: HierarchySummary }) {
  const named = s.higher + s.same + s.lower + s.repealed + s.unknown
  const own = data.detentions.filter((d) => !d.lawNearby)
  return (
    <div className="space-y-12">
      <div className="max-w-[46rem] space-y-3 text-[0.9375rem] leading-[1.85] text-ink-2">
        <p>
          按《立法法》，宪法高于法律，法律高于行政法规；司法解释是对法律的解释。下位法和上位法是不是“抵触”，要读懂条文的意思，
          程序判断不了。这一栏只做能机械检查的三件事。
        </p>
        <div className="flex items-start gap-3">
          <Seal size={40} className="mt-1" />
          <p>
            {fmt(s.documents)} 份文件写明了制定依据（“根据……制定本条例”之类），认出 {fmt(named)} 处依据。Lean 证明：每一处依据的写法都出自
            那一款原文；认出的依据，没有一处位阶比本文件低（{fmt(s.higher)} 处是上位法，{s.same} 处同一位阶，比如以基本法为依据的法律、
            以另一部行政法规为依据的行政法规）；{fmt(s.stale)} 处依据（不算宪法）的现行版本比本文件晚公布。
          </p>
        </div>
      </div>

      <section className="space-y-4">
        <h3 className="font-serif text-xl text-ink">
          依据已经整部废止（{data.repealed.length} 处）
          <span className="ml-3 align-middle">
            <Basis kind="mechanical" />
          </span>
        </h3>
        <p className="max-w-[46rem] text-[0.9375rem] text-ink-2">
          这些文件现在还有效，写明的制定依据却已经整部废止（按国家法律法规数据库的目录）。多数是上位法被合并进了新的法律：
          环境保护法、固体废物污染环境防治法等并入生态环境法典，物权法、民法通则并入民法典，执业医师法被医师法取代。
        </p>
        <ul className="space-y-2 text-[0.9375rem]">
          {data.repealed.map((r, i) => (
            <li key={i} className="grid gap-x-6 sm:grid-cols-[minmax(0,1fr)_minmax(0,1fr)]">
              <span>
                <DocLink id={r.id} title={r.docTitle} />
                <span className="ml-2 text-sm text-ink-3">
                  {r.docGroup}，{r.docPublished}
                </span>
              </span>
              <span className="text-zhu-2">依据 {r.name}</span>
            </li>
          ))}
        </ul>
      </section>

      <section className="space-y-4">
        <h3 className="font-serif text-xl text-ink">
          上位法改了，下位法引它的条已经对不上（{data.stale.length} 处）
          <span className="ml-3 align-middle">
            <Basis kind="mechanical" />
          </span>
        </h3>
        <p className="max-w-[46rem] text-[0.9375rem] text-ink-2">
          {fmt(s.stale)} 处依据在本文件公布以后又修改过。上位法修改本身不说明下位法错了；但下面这些文件引用上位法的条，
          拿当时施行的版本和现行版本逐条对照（见“引用的条挪了”一栏），有的已经挪到别的条号，有的改了内容：下位法没有跟着改。
        </p>
        <ul className="space-y-2 text-[0.9375rem]">
          {data.stale.map((r, i) => (
            <li key={i} className="grid gap-x-6 sm:grid-cols-[minmax(0,1fr)_minmax(0,1fr)]">
              <span>
                <DocLink id={r.id} title={r.docTitle} />
                <span className="ml-2 text-sm text-ink-3">
                  {r.docGroup}，{r.docPublished}
                </span>
              </span>
              <span>
                依据{" "}
                {r.upperId ? <DocLink id={r.upperId} title={short(r.title)} /> : short(r.title)}
                <span className="text-ink-3">（现行版本 {r.upperPublished}）</span>：
                <span className="text-zhu-2">
                  引它的 {r.compared} 处里 {r.changed} 处已经挪了或改了
                </span>
              </span>
            </li>
          ))}
        </ul>
      </section>

      <section className="space-y-4">
        <h3 className="font-serif text-xl text-ink">
          行政法规自己写了拘留（{own.length} 处）
          <span className="ml-3 align-middle">
            <Basis kind="reading" />
          </span>
        </h3>
        <p className="max-w-[46rem] text-[0.9375rem] text-ink-2">
          《行政处罚法》第十条：限制人身自由的行政处罚，只能由法律设定。行政法规、监察法规里写明拘留天数的一共{" "}
          {data.detentions.length} 处，其中 {data.detentions.length - own.length} 处同一句里先说了“依照《……法》”，是转述法律；
          剩下这几处没有提到哪部法律，程序只能把它们找出来，算不算越权，要人看：比如文件早于《行政处罚法》，
          或者另有法律、授权决定作依据。
        </p>
        <div className="space-y-6">
          {own.map((d, i) => {
            const at = d.text.indexOf(d.match)
            return (
              <div key={i} className="max-w-[46rem] space-y-1">
                <p className="text-sm text-ink-3">
                  <DocLink id={d.id} title={d.doc} />，{d.group}，{d.published} 公布，{d.label}
                  {d.para > 0 && `第${d.para + 1}款`}
                </p>
                <p className="font-serif text-[1.0625rem] leading-[1.9] text-ink">
                  {d.text.slice(0, at)}
                  <mark className="bg-zhu-wash text-ink">{d.match}</mark>
                  {d.text.slice(at + d.match.length)}
                </p>
              </div>
            )
          })}
        </div>
      </section>

      <section className="grid gap-10 lg:grid-cols-2">
        <div className="space-y-3">
          <h3 className="font-serif text-lg text-ink">依据不在数据库里（{data.unknown.length} 处）</h3>
          <ul className="space-y-1.5 text-[0.9375rem]">
            {data.unknown.map((r, i) => (
              <li key={i}>
                <DocLink id={r.id} title={short(r.docTitle)} />
                <span className="ml-2 text-ink-3">{r.name}</span>
              </li>
            ))}
          </ul>
        </div>
        <div className="space-y-3">
          <h3 className="font-serif text-lg text-ink">依据和本文件同一位阶（{data.same.length} 处）</h3>
          <ul className="space-y-1.5 text-[0.9375rem]">
            {data.same.map((r, i) => (
              <li key={i}>
                <DocLink id={r.id} title={short(r.docTitle)} />
                <span className="ml-2 text-ink-3">依据 {r.name}</span>
              </li>
            ))}
          </ul>
        </div>
      </section>
    </div>
  )
}
