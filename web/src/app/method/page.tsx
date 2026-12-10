import type { Metadata } from "next"
import lean from "@/data/lean-sources.json"
import summary from "@/data/summary.json"
import { LeanCode, pickDecls } from "@/components/lean-code"
import { Seal } from "@/components/seal"
import { Basis } from "@/components/section"
import { REPO, fmt, leanFile } from "@/lib/site"

export const metadata: Metadata = { title: "方法" }

const CORPUS_KINDS: [string, string][] = [
  ["skeleton_from_text", "骨架就是从全文数出来的"],
  ["numbering", "条号连续"],
  ["missing", "缺的条号确实不在"],
  ["refs_unresolved", "每处引用都找得到目标"],
  ["refs_quoted", "引用文字都出自原文"],
  ["faults_none", "找不到目标的引用确实找不到"],
  ["faults_quoted", "这些引用的文字也出自原文"],
]

const CROSS_KINDS: [string, string][] = [
  ["found", "引用的条款在被引法律的现行文本里找得到"],
  ["quoted", "这些引用文字都出自引用方原文"],
  ["missing_none", "找不到的确实找不到"],
  ["missing_quoted", "这些引用文字也出自原文"],
]

const VERSION_KINDS: [string, string, string][] = [
  ["then_found", "then_…_found", "引用目标在引用方公布时施行的版本里找得到"],
  ["then_quoted", "then_…_quoted", "这些引用文字都出自引用方原文"],
  ["then_none", "then_…_missing_none", "当时的版本里也找不到"],
  ["same", "…_a<N>_same", "旧版本那一条和现行同号条全文一字不差"],
  ["moved", "…_a<N>_moved_a<M>", "旧版本第 N 条的全文一字不差就是现行第 M 条"],
  ["changed", "…_a<N>_changed", "旧版本和现行版本都有第 N 条，全文不同"],
]

const H2 = ({ children }: { children: React.ReactNode }) => (
  <h2 className="font-serif text-[1.5rem] font-bold text-ink">{children}</h2>
)

export default function MethodPage() {
  const thms = lean.theorems
  const byModule = new Map<string, string[]>()
  for (const t of thms) {
    const parts = t.split(".")
    const mod = parts.slice(1, -1).join(".")
    byModule.set(mod, [...(byModule.get(mod) ?? []), parts[parts.length - 1]])
  }
  return (
    <div className="mx-auto max-w-[1200px] space-y-16 px-5 pt-10 sm:px-8">
      <div className="max-w-[42rem] space-y-3">
        <h1 className="font-serif text-[2rem] font-bold text-ink">方法</h1>
        <p className="text-[1.0625rem] leading-[1.85] text-ink-2">
          这个项目让 Lean 的证明内核检查法律文本“对自己说的话”：被引用的条、款、项是否存在，引用的文字是否真出自原文，条号是否连续。
          做法和 lean-us-law 一样，只是换成了中国法律，文本全部取自国家法律法规数据库。
        </p>
      </div>

      <section className="space-y-6">
        <H2>三种结论</H2>
        <div className="grid gap-x-10 gap-y-8 md:grid-cols-3">
          <div className="space-y-2">
            <Seal size={48} />
            <h3 className="font-semibold text-ink">Lean 证明</h3>
            <p className="text-[0.9375rem] text-ink-2">
              内核按文本结构检查过的定理。生成器不过滤任何引用：每份文件的内部引用分成找得到的{" "}
              <code className="font-mono text-[0.8125rem]">refs</code> 和找不到的 <code className="font-mono text-[0.8125rem]">faults</code>{" "}
              两组，各有定理，分错一处就编译不过。
            </p>
          </div>
          <div className="space-y-2">
            <div className="flex h-12 items-center">
              <Basis kind="mechanical" />
            </div>
            <h3 className="font-semibold text-ink">程序发现</h3>
            <p className="text-[0.9375rem] text-ink-2">
              Python 程序得出、没写成定理的：从 Word 里认出条、款、项和引用；排版问题和笔误；现行文件引用已废止的法律；和 LawRefBook 的对照。
            </p>
          </div>
          <div className="space-y-2">
            <div className="flex h-12 items-center">
              <Basis kind="reading" />
            </div>
            <h3 className="font-semibold text-ink">人工判断</h3>
            <p className="text-[0.9375rem] text-ink-2">人读出来的看法，比如某处“前款”指的应是前两项。这些从不标成证明。</p>
          </div>
        </div>
      </section>

      <section className="grid gap-x-10 gap-y-6 lg:grid-cols-[minmax(0,5fr)_minmax(0,7fr)]">
        <div className="max-w-[42rem] space-y-3">
          <H2>Lean 里检查什么</H2>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            每条法律是一个 <code className="font-mono text-[0.8125rem]">Article</code>：每一款按引用的位置切成几片，连起来就是原文。
            每处引用是一个 <code className="font-mono text-[0.8125rem]">Ref</code>，记下出处、第几片、原文和目标。
          </p>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            <code className="font-mono text-[0.8125rem]">Target.resolves</code> 判断目标在骨架里存在：条在，款号不超过这一条的款数，项号不超过那一款的项数，编、章、节也一样。
            <code className="font-mono text-[0.8125rem]">quotedIn</code> 判断引用的文字正是出处那一片。
          </p>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            大的检查都用 <code className="font-mono text-[0.8125rem]">decide +kernel</code>，由内核求值；不用 <code className="font-mono text-[0.8125rem]">sorry</code>、
            <code className="font-mono text-[0.8125rem]">native_decide</code> 或自定义公理。构建时打印每条定理用到的公理，只出现 Lean 自带的
            propext、Classical.choice、Quot.sound，或者一条都没有。
          </p>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            证明只针对文本的结构，不判断引用在法律上用得对不对，也不涉及法律解释。
          </p>
        </div>
        <LeanCode
          code={pickDecls(lean.Kernel, ["Target", "Ref", "Target.resolves", "quotedIn"])}
          caption="LeanLawCn/Kernel.lean 的一部分"
        />
      </section>

      <section className="space-y-6">
        <H2>全部 {fmt(lean.total)} 条定理</H2>
        <div className="max-w-[42rem] space-y-3">
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            全语料除民法典、劳动合同法以外的 {fmt(lean.corpus.modules)} 份文件，每份一个模块，在{" "}
            <a className="underline underline-offset-4" href={leanFile("LeanLawCn/Corpus")}>
              LeanLawCn/Corpus
            </a>{" "}
            下按类别分目录，模块名是数据库里的编号。每个模块里有全文和{" "}
            <code className="font-mono text-[0.8125rem]">doc : Doc</code>，有条文的另有这些定理，一共 {fmt(lean.corpus.total)} 条：
          </p>
          <table className="w-full text-[0.9375rem]">
            <tbody>
              {CORPUS_KINDS.filter(([k]) => k in lean.corpus.byKind).map(([k, text]) => (
                <tr key={k} className="border-b border-rule">
                  <td className="py-1.5 pr-4 font-mono text-[0.8125rem] text-ink">{k}</td>
                  <td className="py-1.5 pr-4 text-ink-2">{text}</td>
                  <td className="py-1.5 text-right text-ink tabular-nums">
                    {fmt(lean.corpus.byKind[k as keyof typeof lean.corpus.byKind] ?? 0)}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            法律之间的引用另放在{" "}
            <a className="underline underline-offset-4" href={leanFile("LeanLawCn/CrossRefs")}>
              LeanLawCn/CrossRefs
            </a>
            ，每份引用方文件一个模块（{fmt(lean.cross.modules)} 个），导入引用方和被引方的模块，按被引法律分组，一共{" "}
            {fmt(lean.cross.total)} 条：
          </p>
          <table className="w-full text-[0.9375rem]">
            <tbody>
              {CROSS_KINDS.filter(([k]) => k in lean.cross.byKind).map(([k, text]) => (
                <tr key={k} className="border-b border-rule">
                  <td className="py-1.5 pr-4 font-mono text-[0.8125rem] text-ink">to_…_{k}</td>
                  <td className="py-1.5 pr-4 text-ink-2">{text}</td>
                  <td className="py-1.5 text-right text-ink tabular-nums">
                    {fmt(lean.cross.byKind[k as keyof typeof lean.cross.byKind] ?? 0)}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            被引法律在引用之后修订过的，引用方公布时施行的旧版本放在{" "}
            <a className="underline underline-offset-4" href={leanFile("LeanLawCn/History")}>
              LeanLawCn/History
            </a>
            （{lean.versions.history} 份，各有骨架和条号定理，共 {lean.versions.historyTheorems} 条），对照放在{" "}
            <a className="underline underline-offset-4" href={leanFile("LeanLawCn/Versions")}>
              LeanLawCn/Versions
            </a>
            ，每份引用方一个模块（{lean.versions.modules} 个），一共 {fmt(lean.versions.total)} 条：
          </p>
          <table className="w-full text-[0.9375rem]">
            <tbody>
              {VERSION_KINDS.filter(([k]) => k in lean.versions.byKind).map(([k, name, text]) => (
                <tr key={k} className="border-b border-rule">
                  <td className="py-1.5 pr-4 font-mono text-[0.8125rem] text-ink">{name}</td>
                  <td className="py-1.5 pr-4 text-ink-2">{text}</td>
                  <td className="py-1.5 text-right text-ink tabular-nums">
                    {fmt(lean.versions.byKind[k as keyof typeof lean.versions.byKind] ?? 0)}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            旧版本大多是数据库里标为“已修改”的版本。数据库没有的：刑法只有 2009 年的版本和现行版本，修正案却都在，
            于是从 1997 年的文本起依次用上各次修正案，推出 {summary.cross_law_versions.criminal_versions} 版；推到 2021 年的那一版和数据库现行文本逐条比，
            <a className="underline underline-offset-4" href={leanFile("LeanLawCn/History/CriminalLaw.lean")}>
              LeanLawCn/History/CriminalLaw.lean
            </a>{" "}
            证明 504 条一字不差、第一百九十条差一个逗号，并证明数据库的现行文本没有并入修正案（十二）。
            其余 {summary.cross_law_versions.npc_versions} 份取自中国人大网保存的常委会公报和法律文献。
          </p>
          <p className="text-[0.9375rem] leading-[1.85] text-ink-2">
            上位法和下位法在{" "}
            <a className="underline underline-offset-4" href={leanFile("LeanLawCn/Hierarchy.lean")}>
              LeanLawCn/Hierarchy.lean
            </a>
            ：每一处“根据《X》……制定本……”记成一条 <code className="font-mono text-[0.8125rem]">Basis</code>（本文件、位置、写法、依据），
            定理证明依据的位阶不低于本文件、几处写了完整标题、上位法现行版本比本文件晚公布的有多少处。
            写法出自那一款原文、依据是否废止，由生成器检查，不在 Lean 里。
          </p>
          <p className="text-[0.9375rem] text-ink-2">民法典、劳动合同法按编拆得更细，另外还有几个手写的可计算模块：</p>
        </div>
        <div className="grid gap-x-10 gap-y-6 md:grid-cols-2">
          {[...byModule.entries()].map(([mod, names]) => (
            <div key={mod} className="space-y-1">
              <p className="text-sm text-ink-2">LeanLawCn.{mod}</p>
              <ul className="font-mono text-[0.8125rem] text-ink">
                {names.map((n) => (
                  <li key={n}>{n}</li>
                ))}
              </ul>
            </div>
          ))}
        </div>
        <p className="text-sm text-ink-3">
          列表取自构建时打印公理的 <a className="underline underline-offset-4" href={leanFile("Audit.lean")}>Audit.lean</a>。
        </p>
      </section>

      <section className="max-w-[42rem] space-y-3">
        <H2>自己跑一遍</H2>
        <p className="text-[0.9375rem] text-ink-2">编译 Lean（需要 elan；只用核心库，不依赖 Mathlib）：</p>
        <LeanCode code={`git clone ${REPO}\ncd lean-law-cn\nlake build`} />
        <p className="text-[0.9375rem] text-ink-2">从官方文本重新生成全部 Lean 文件和结果：</p>
        <LeanCode
          code={`python3 -I tools/fetch_flk.py --corpus data/flk            # 按清单下载约 1700 份官方 docx\npython3 -I tools/fetch_flk.py --history data/flk-history  # 被引法律的旧版本\npython3 -I tools/fetch_npc.py data/npc                     # 数据库没有的旧版本（中国人大网）\npython3 -I tools/build.py --flk data/flk --lawrefbook data/laws --history data/flk-history --npc data/npc`}
        />
        <p className="text-[0.9375rem] text-ink-2">
          民法典、劳动合同法的官方文件在仓库的 sources/flk 目录；全语料的清单 corpus.json 记着每份的版本和 SHA-256，生成前逐份校验。
        </p>
      </section>
    </div>
  )
}
