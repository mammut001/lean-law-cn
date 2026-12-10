import Link from "next/link"
import graphData from "@/data/civil-code-graph.json"
import gridData from "@/data/corpus-grid.json"
import findings from "@/data/findings.json"
import repealed from "@/data/repealed.json"
import lean from "@/data/lean-sources.json"
import summary from "@/data/summary.json"
import lrb from "@/data/lawrefbook.json"
import type { Article, BriefArticle, Citation, Graph, GridRow } from "@/lib/types"
import { fmt, int2cn } from "@/lib/site"
import { Section, Basis } from "@/components/section"
import { ArcDiagram } from "@/components/arc-diagram"
import { ArticleText } from "@/components/article-text"
import { LeanCode, pickDecls } from "@/components/lean-code"
import { Seal } from "@/components/seal"
import { CorpusGrid } from "@/components/corpus-grid"
import { RepealTimeline } from "@/components/repeal-timeline"
import { SeveranceCalculator } from "@/components/severance"
import { SuccessionPlayground } from "@/components/succession"
import { IncomeTaxCalculator } from "@/components/income-tax"
import { DocTable } from "@/components/doc-table"

const graph = graphData as Graph
const arts = lean.articles as unknown as Record<string, Article>
const corpus = summary.corpus

function edgeCounts(g: Graph) {
  let cross = 0
  for (const e of g.edges) if (!(e.t <= e.f && e.f <= e.t2)) cross++
  return { cross, near: g.edges.length - cross }
}

function initialEdge(g: Graph) {
  // 先给一处跨编的引用：合同编的保证合同参照第二编物权的规定
  const i = g.edges.findIndex((e) => e.k === "book" && !(e.t <= e.f && e.f <= e.t2))
  if (i >= 0) return i
  let best = 0
  g.edges.forEach((e, j) => {
    if (Math.abs(e.f - e.t) > Math.abs(g.edges[best].f - g.edges[best].t)) best = j
  })
  return best
}

export default function Home() {
  const { cross, near } = edgeCounts(graph)
  const refFault = findings.refFaults[0]
  const gap = findings.structureFaults[0]
  const typo = findings.anomalies.find((a) => a.kind.includes("漏了"))
  const crossEx = findings.crossExample
  const short = (t: string) => t.replace("中华人民共和国", "")
  const xl = summary.cross_law
  const xv = summary.cross_law_versions
  const okCompared = ["same", "cosmetic", "revised", "moved", "moved_revised", "replaced", "range"].reduce(
    (k, x) => k + (xv.ok[x as keyof typeof xv.ok] ?? 0),
    0,
  )
  const layout = findings.anomalies.filter((a) => !a.kind.includes("漏了"))
  const layoutDocs = new Set(layout.map((a) => a.doc)).size
  const cites = repealed.citations as Citation[]
  const citing = new Set(cites.filter((c) => !c.repealClause && !c.amending).map((c) => c.doc)).size
  const cat = lrb.catalogue as unknown as Record<string, { total: number }> & { distinct_current_titles: number }

  return (
    <>
      {/* 第一屏：民法典的自我引用 */}
      <section className="mx-auto max-w-[1200px] px-5 pt-14 sm:px-8 sm:pt-20">
        <div className="max-w-[46rem] space-y-5">
          <h1 className="font-serif text-[2.125rem] leading-[1.3] font-bold text-ink sm:text-[3rem]">
            民法典引用自己 152{"\u00a0"}次，<br className="hidden sm:block" />每一处都找得到
          </h1>
          <p className="text-[1.125rem] leading-[1.85] text-ink-2">
            我们把国家法律法规数据库的官方文本写成 Lean 4 代码：一条法律是一个值，一处“依照本法第几条”是一条数据。
            Lean 的证明内核逐一检查，被引用的条款确实存在，引用的文字也确实出自原文。
          </p>
        </div>
        <figure className="mt-12 space-y-3">
          <figcaption className="max-w-[46rem] space-y-1">
            <span className="block font-sans text-[0.9375rem] font-semibold text-ink">
              民法典 {fmt(graph.count)} 条，从左到右按条号排列
            </span>
            <span className="block text-sm leading-relaxed text-ink-2">
              {cross} 处跨条引用画成弧线；另外 {near} 处落在本条之内（“前款”“本条第二款”）或指向所在的编、章，画成短竖线。
              指向一条弧线，下面显示两边的原文。
            </span>
          </figcaption>
          <ArcDiagram graph={graph} initial={initialEdge(graph)} />
        </figure>
      </section>

      <Section
        title="从一条法律到一条定理"
        lede={<p>以民法典第一千一百二十五条为例。它有两处引用，一处“前款第三项至第五项”，一处“本条第一款”。</p>}
      >
        <ol className="grid gap-x-10 gap-y-10 lg:grid-cols-[minmax(0,4fr)_minmax(0,7fr)]">
          <li className="space-y-3 lg:row-span-2">
            <h3 className="font-sans font-semibold text-ink">1　官方文本</h3>
            <p className="text-sm text-ink-2">从数据库下载 Word 文件，按条、款、项切开。带下划线的是程序认出来的引用。</p>
            <ArticleText
              label={arts["民法典1125"].label}
              paras={arts["民法典1125"].paras}
              refs={arts["民法典1125"].refs}
              className="text-[1rem]"
            />
          </li>
          <li className="space-y-3">
            <h3 className="font-sans font-semibold text-ink">2　写成 Lean 的值</h3>
            <p className="text-sm text-ink-2">
              每一款按引用的位置切成几片，连起来就是原文。每处引用记下出处、是第几片、原文和目标。
            </p>
            <LeanCode wrap code={`${lean.a1125}\n\n-- 引用表里的四行\n${lean.refs1125}`} />
          </li>
          <li className="space-y-3">
            <h3 className="font-sans font-semibold text-ink">3　内核检查</h3>
            <p className="text-sm text-ink-2">
              两条定理覆盖整个继承编：每处引用的目标都在民法典的骨架里，每处引用的文字都是出处原文的一片。
              原文改一个字，它们就编译不过。
            </p>
            <LeanCode wrap code={lean.theorems6.replaceAll(" := by decide +kernel", "\n    := by decide +kernel")} />
            <div className="flex items-center gap-3 pt-1">
              <Seal size={44} />
              <p className="text-sm text-ink-2">
                <code className="font-mono text-[0.8125rem]">decide +kernel</code> 让内核自己把整张表算一遍，不依赖编译后的代码，也不用自定义公理。
              </p>
            </div>
          </li>
        </ol>
      </Section>

      <Section
        id="corpus"
        title={`现行的国家层面文件，一共 ${fmt(corpus.documents)} 份`}
        lede={
          <p>
            宪法、法律、行政法规、司法解释……数据库里标为有效或尚未生效的文件，全部下载下来，每一份写成一个 Lean 模块，
            一共 {fmt(lean.corpus.total)} 条定理。其中 {fmt(corpus.checked_documents)} 份有条文、不是在修改别的法律，
            共 {fmt(corpus.internal_references)} 处内部引用，内核证明只有 {corpus.reference_faults} 处找不到目标，其余全都找得到。
            它们引用其他法律的 {fmt(xl.ok + xl.missing)} 处，到被引法律的现行文本里查，{fmt(xl.missing)} 处找不到。
            <Link href="/explore" className="ml-1 text-ink underline underline-offset-4">
              逐份翻看全文
            </Link>
          </p>
        }
      >
        <CorpusGrid rows={gridData as GridRow[]} />
      </Section>

      <Section id="findings" title="查出来的问题" lede={<p>官方文本里，程序和 Lean 一共标出这几类问题。每一处都对照过原文。</p>}>
        <div className="space-y-14">
          <Finding
            doc={refFault.doc}
            meta={`${refFault.group}，${refFault.published} 公布`}
            basis={<Seal size={46} />}
            note={
              <>
                第七条只有一款。第（三）项里的“前款”，指向的是一个不存在的款；从上下文看，说的应是前两项报告的时间。
                这一处写成了 Lean 定理：按官方文本，这个引用找不到。
              </>
            }
          >
            <ArticleText
              label={refFault.article.label}
              paras={refFault.article.paras}
              mark={[refFault.p, refFault.i, refFault.st, refFault.en]}
            />
          </Finding>

          {gap && (
            <Finding
              doc={gap.doc}
              meta={`${gap.group}，${gap.published} 公布`}
              basis={<Seal size={46} />}
              note={
                <>
                  数据库 Word 文本里，第一条后面这一段前面没有“第二条”，条号从第一条直接跳到第三条。
                  Lean 定理证明这份文件的骨架里没有第二条。它在数据库里没有公报原版可以对照，多半是排版时漏掉了条号。
                </>
              }
            >
              <GapView before={gap.before[0] as BriefArticle} />
            </Finding>
          )}

          {typo && (
            <Finding
              doc={typo.doc}
              meta={`${typo.group}，${typo.published} 公布，${typo.where}`}
              basis={<Basis kind="mechanical" />}
              note={<>条号后漏了“条”字，应为“第二百三十六条第三款第六项”。</>}
            >
              <TypoView context={typo.context} />
            </Finding>
          )}

          {crossEx && (
            <Finding
              doc={crossEx.doc}
              meta={`${crossEx.group}，${crossEx.published} 公布`}
              basis={<Seal size={46} />}
              note={
                <>
                  “{crossEx.text}”引的是《{short(crossEx.cited)}》。现行文本（{crossEx.citedEffective} 施行）的
                  {crossEx.citedArticle?.label}讲的是“{crossEx.citedArticle?.paras[0].t.slice(0, 16)}……”，不分项，
                  Lean 定理证明这一处找不到。
                  {crossEx.v?.status === "moved" && crossEx.v.old && crossEx.v.to && (
                    <>
                      拿这份解释公布时施行的版本（{crossEx.v.old.published} 公布）对照，Lean 定理还证明：那一版的
                      {crossEx.citedArticle?.label}，全文一字不差就是现行的第{int2cn(Number(crossEx.v.to))}条。
                    </>
                  )}
                  这份解释里这样找不到的引用一共 {crossEx.count} 处。
                </>
              }
            >
              <ArticleText label={crossEx.article.label} paras={crossEx.article.paras} refs={crossEx.article.refs as Article["refs"]} />
            </Finding>
          )}

          <p className="max-w-[42rem] text-[0.9375rem] text-ink-2">
            法律之间的引用：{fmt(xl.citing_documents)} 份文件引用其他法律的条款，认出被引法律和条款的{" "}
            {fmt(xl.ok + xl.missing)} 处，在被引法律的现行文本里 {xl.missing} 处找不到，其中 {xl.missing_cited_newer}{" "}
            处是被引法律后来修订了、引用方没跟着改。找得到的 {fmt(xl.ok)} 处里也有 {fmt(xl.ok_cited_newer)}{" "}
            处的被引法律是后来修订的，条号还在，说的未必还是原来那一条：拿当时的版本对照了 {fmt(okCompared)} 处，
            Lean 证明其中 {xv.ok.moved} 处当时引的那一条原文已经一字不差挪到了别的条号，另有 {xv.ok.moved_revised + xv.ok.replaced}{" "}
            处改写后挪了或者同一个条号已是别的内容。
            <Link href="/findings#cross" className="ml-1 text-ink underline underline-offset-4">
              看找不到的 {xl.missing} 处
            </Link>
            <Link href="/findings#versions" className="ml-3 text-ink underline underline-offset-4">
              看挪了的 {xv.ok.moved + xv.ok.moved_revised + xv.ok.replaced} 处
            </Link>
          </p>

          <p className="max-w-[42rem] text-[0.9375rem] text-ink-2">
            上位法和下位法：{fmt(summary.hierarchy.documents)} 份文件写明了制定依据（“根据《X》……制定本条例”），Lean 证明认出的{" "}
            {fmt(summary.hierarchy.higher + summary.hierarchy.same + summary.hierarchy.repealed + summary.hierarchy.unknown)}{" "}
            处依据没有一处位阶比本文件低；但有 {summary.hierarchy.repealed} 处依据已经整部废止（多是并入了生态环境法典、民法典），
            {summary.hierarchy.stale_changed} 处上位法后来修改，下位法引它的条已经挪了或改了。
            <Link href="/findings#hierarchy" className="ml-1 text-ink underline underline-offset-4">
              看上位法和下位法
            </Link>
          </p>

          <p className="max-w-[42rem] text-[0.9375rem] text-ink-2">
            另有 {layoutDocs} 份司法解释的 Word 文本，{layout.length} 处条号后面没有空格，或者空格放在了“条”字前面。
            生成时按条号顺序改正，逐处记录。
            <Link href="/findings" className="ml-1 text-ink underline underline-offset-4">
              看全部明细
            </Link>
          </p>
        </div>
      </Section>

      <Section
        id="repealed"
        title="废止了，还在被引用"
        lede={
          <p>
            数据库里有 {repealed.laws.length} 部法律已经整部废止，现行文件里仍有 {citing} 份在引用它们。
            每一行是一份文件：灰线从它公布那天画到所引法律废止那天，红线从废止那天延续到今天。
            其中 3 份是新旧法衔接的过渡性规定；查得到废止日期的，全都公布在废止之前，之后没有修改，引用就留在了那里。
          </p>
        }
      >
        <RepealTimeline citations={cites} />
      </Section>

      <Section
        id="computable"
        title="能算的条文"
        lede={<p>有些条文本身就是一个算法。把它写成 Lean 函数，就能证明它的性质，也能拿来算。</p>}
      >
        <div className="space-y-20">
          <div className="space-y-8">
            <div className="grid gap-x-10 gap-y-6 lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
              <div className="space-y-3">
                <h3 className="font-serif text-xl font-bold text-ink">经济补偿</h3>
                <ArticleText
                  label={`劳动合同法${arts["劳动合同法47"].label}`}
                  paras={arts["劳动合同法47"].paras.slice(0, 2)}
                  className="text-[1rem]"
                />
              </div>
              <ProvedList
                items={[
                  ["twiceSeverance_mono", "工作时间越长，补偿不会越少。"],
                  ["severance_cap", "高收入者的补偿最多是当地月平均工资的 36 倍。"],
                  ["severance_regular", "月工资不超过三倍的，补偿与当地平均工资无关。"],
                  ["text_47", "模型依据的就是第四十七条第一、二款的原文。"],
                ]}
              />
            </div>
            <SeveranceCalculator />
            <details className="group">
              <summary className="cursor-pointer text-sm text-ink-2 underline underline-offset-4">看 Lean 里的定义</summary>
              <LeanCode className="mt-3" code={pickDecls(lean.Severance, ["halfMonths", "base", "units", "twiceSeverance"])} />
            </details>
          </div>

          <div className="space-y-8">
            <div className="grid gap-x-10 gap-y-6 lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
              <div className="space-y-3">
                <h3 className="font-serif text-xl font-bold text-ink">法定继承的顺序</h3>
                <ArticleText
                  label={`民法典${arts["民法典1127"].label}`}
                  paras={arts["民法典1127"].paras.slice(0, 2)}
                  className="text-[1rem]"
                />
                <ArticleText
                  label={`民法典${arts["民法典1129"].label}`}
                  paras={arts["民法典1129"].paras}
                  className="text-[1rem]"
                />
              </div>
              <ProvedList
                items={[
                  ["second_excluded", "只要有第一顺序继承人继承，第二顺序继承人都不继承。"],
                  ["second_inherits", "没有时，能继承的第二顺序继承人都参与继承。"],
                  ["first_inherits", "第一顺序继承人只要能继承，就参与继承。"],
                  ["renounced_not_inherit", "放弃继承的人不参与继承。放弃继承和丧失继承权分开记。"],
                ]}
              />
            </div>
            <SuccessionPlayground />
            <details>
              <summary className="cursor-pointer text-sm text-ink-2 underline underline-offset-4">看 Lean 里的定义</summary>
              <LeanCode
                className="mt-3"
                code={pickDecls(lean.Succession, ["Relation", "order", "Heir", "Heir.eligible", "hasOrder", "activeOrder", "inherits"])}
              />
            </details>
          </div>

          <div className="space-y-8">
            <div className="grid gap-x-10 gap-y-6 lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
              <div className="space-y-3">
                <h3 className="font-serif text-xl font-bold text-ink">个人所得税</h3>
                <ArticleText
                  label={`个人所得税法${arts["个人所得税法3"].label}`}
                  paras={arts["个人所得税法3"].paras}
                  className="text-[1rem]"
                />
                <DocTable rows={lean.iitTables[0]} caption="个人所得税税率表一（综合所得适用），法律所附" />
                <p className="text-sm text-ink-3">
                  全年一次性奖金单独计税不在法律里，依据是财政部、税务总局公告 2023 年第 30 号（执行至 2027 年底）：
                  奖金除以 12，按“按月换算后的综合所得税率表”定税率和速算扣除数。Lean 检查了那张表就是上面这张按月换算。
                </p>
              </div>
              <ProvedList
                items={[
                  ["table1_text", "模型的两张税率表，逐格就是法律所附表格的原文。"],
                  ["quick_deduction", "速算扣除数的算法和逐档分段计算，对任何收入结果都相同。"],
                  ["after1_mono", "综合所得收入多，税后不会少。"],
                  ["monthly_from_table1", "年终奖用的月度税率表，就是税率表一按月换算。"],
                  ["jump_36000", "年终奖 36000 元多发 1 元，税多 2310.10 元。"],
                  ["dead_36000", "奖金在 36000 到 38566.66 元之间，到手不比 36000 元时多；另外五个区间同理。"],
                ]}
              />
            </div>
            <IncomeTaxCalculator />
            <details>
              <summary className="cursor-pointer text-sm text-ink-2 underline underline-offset-4">看 Lean 里的定义</summary>
              <LeanCode className="mt-3" code={pickDecls(lean.IncomeTax, ["table1", "progressive", "quick1", "bonusTax"])} />
            </details>
          </div>
        </div>
      </Section>

      <Section id="how" title="每个结论是怎么知道的">
        <div className="grid gap-x-10 gap-y-8 md:grid-cols-3">
          <div className="space-y-3">
            <Seal size={52} />
            <h3 className="font-sans font-semibold text-ink">Lean 证明</h3>
            <p className="text-[0.9375rem] text-ink-2">
              内核按文本结构检查过的定理，一共 {fmt(lean.total)} 条：
              全语料每份文件的骨架都从全文数出来，条号连续或者缺了哪几条，{fmt(corpus.internal_references)}
              处内部引用、{fmt(xl.ok + xl.missing)} 处法律之间的引用能不能找到目标、引用文字是不是原文；
              被引法律修订前后，被引的那一条是否一字未改、挪到了哪一条；经济补偿和继承顺序的性质。
            </p>
          </div>
          <div className="space-y-3">
            <div className="flex h-[52px] items-center">
              <Basis kind="mechanical" />
            </div>
            <h3 className="font-sans font-semibold text-ink">程序发现</h3>
            <p className="text-[0.9375rem] text-ink-2">
              Python 程序得出、没写成定理的：从 Word 里认出条、款、项和引用；排版问题和笔误；现行文件引用已废止的法律；
              和 LawRefBook 的对照。
            </p>
          </div>
          <div className="space-y-3">
            <div className="flex h-[52px] items-center">
              <Basis kind="reading" />
            </div>
            <h3 className="font-sans font-semibold text-ink">人工判断</h3>
            <p className="text-[0.9375rem] text-ink-2">
              人读出来的看法，比如“前款”指的应是前两项、多半是排版漏了条号。这些从不标成证明。
            </p>
          </div>
        </div>
        <p className="mt-8 max-w-[42rem] text-[0.9375rem] text-ink-2">
          证明只针对文本的结构：一处引用能不能找到目标、引用的文字是不是原文。它不判断引用在法律上用得对不对，更不涉及法律解释。
          <Link href="/method" className="ml-1 text-ink underline underline-offset-4">
            方法和全部定理
          </Link>
        </p>
      </Section>

      <Section
        id="lawrefbook"
        title="和 LawRefBook 语料对照"
        lede={
          <p>
            项目最初用的是 LawRefBook 整理的语料（2025 年 4 月的快照）。按标题对照数据库现行的 {fmt(cat.distinct_current_titles)} 个标题：
          </p>
        }
      >
        <CatalogueBar cat={cat} />
        <p className="mt-6 max-w-[42rem] text-[0.9375rem] text-ink-2">
          反过来，语料里另有 {cat["数据库中已整部废止"]?.total ?? 0} 份文件在数据库里已经整部废止。民法典 1260 条逐条比过，文字完全一致；
          劳动合同法有 {lrb.texts.length} 处不同，全是语料把全角冒号录成了半角。
        </p>
      </Section>
    </>
  )
}

function Finding({
  doc,
  meta,
  basis,
  note,
  children,
}: {
  doc: string
  meta: string
  basis: React.ReactNode
  note: React.ReactNode
  children: React.ReactNode
}) {
  return (
    <article className="grid gap-x-10 gap-y-4 lg:grid-cols-[minmax(0,7fr)_minmax(0,4fr)]">
      <div className="space-y-3">
        <h3 className="font-serif text-lg leading-snug text-ink">
          {doc}
          <span className="ml-2 font-sans text-sm text-ink-3">{meta}</span>
        </h3>
        {children}
      </div>
      <div className="flex items-start gap-3 lg:pt-9">
        <div className="shrink-0 pt-0.5">{basis}</div>
        <p className="text-[0.9375rem] leading-relaxed text-ink-2">{note}</p>
      </div>
    </article>
  )
}

function GapView({ before }: { before: BriefArticle }) {
  const [first, ...rest] = before.paras
  return (
    <div className="law space-y-1">
      <p className="indent-[2em]">
        <span className="art-label">{before.label}</span>
        {first.t}
      </p>
      {rest.map((p, i) => (
        <p key={i} className="relative indent-[2em] bg-zhu-wash/70 shadow-[inset_3px_0_0_var(--zhu)]">
          <span className="mr-1 font-sans text-sm font-semibold text-zhu">〔缺“第二条”〕</span>
          {p.t}
        </p>
      ))}
      <p className="indent-[2em] text-ink-3">
        <span className="art-label">第三条</span>……
      </p>
    </div>
  )
}

function TypoView({ context }: { context: string }) {
  const m = context.match(/第[零一二三四五六七八九十百千]+(?=第[零一二三四五六七八九十百千]+[款项])/)
  if (!m || m.index === undefined) return <p className="law">……{context}……</p>
  const end = m.index + m[0].length
  return (
    <p className="law">
      ……{context.slice(0, end)}
      <ins className="mx-0.5 rounded-[2px] bg-zhu-wash px-1 text-zhu no-underline" title="这里缺“条”字">
        条
      </ins>
      {context.slice(end)}……
    </p>
  )
}

function ProvedList({ items }: { items: [string, string][] }) {
  return (
    <div className="flex items-start gap-4 lg:pt-10">
      <Seal size={46} />
      <ul className="space-y-2">
        {items.map(([name, text]) => (
          <li key={name} className="text-[0.9375rem] text-ink-2">
            <code className="mr-2 font-mono text-[0.8125rem] text-ink">{name}</code>
            {text}
          </li>
        ))}
      </ul>
    </div>
  )
}

function CatalogueBar({ cat }: { cat: Record<string, { total: number }> }) {
  const parts = [
    { k: "版本一致", label: "版本一致", fill: "var(--ink-2)" },
    { k: "语料是旧版本", label: "语料是旧版本", fill: "#9aa2b0" },
    { k: "数据库有、语料没有", label: "语料没有", fill: "var(--paper-2)" },
    { k: "语料标注的日期比数据库晚", label: "日期差一天", fill: "var(--rule)" },
  ]
  const total = parts.reduce((s, p) => s + (cat[p.k]?.total ?? 0), 0)
  return (
    <figure className="space-y-3">
      <div className="flex h-7 w-full overflow-hidden rounded-[3px] border border-rule" role="img" aria-label="LawRefBook 与数据库标题对照">
        {parts.map((p) => {
          const n = cat[p.k]?.total ?? 0
          return n ? (
            <div
              key={p.k}
              style={{ width: `${(n / total) * 100}%`, background: p.fill }}
              className="h-full border-r-2 border-paper last:border-r-0"
              title={`${p.label}：${n}`}
            />
          ) : null
        })}
      </div>
      <ul className="flex flex-wrap gap-x-6 gap-y-1 text-sm text-ink-2">
        {parts.map((p) => (
          <li key={p.k} className="flex items-center gap-2">
            <span className="size-3 rounded-[2px] border border-rule" style={{ background: p.fill }} />
            {p.label}
            <span className="tabular-nums text-ink">{fmt(cat[p.k]?.total ?? 0)}</span>
          </li>
        ))}
      </ul>
    </figure>
  )
}
