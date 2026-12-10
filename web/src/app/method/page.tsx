import type { Metadata } from "next"
import lean from "@/data/lean-sources.json"
import summary from "@/data/summary.json"
import { LeanCode, pickDecls } from "@/components/lean-code"
import { Seal } from "@/components/seal"
import { Basis } from "@/components/section"
import { REPO, leanFile } from "@/lib/site"

export const metadata: Metadata = { title: "方法" }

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
              内核按文本结构检查过的定理。生成器不过滤任何引用：哪怕只有一处找不到目标，对应的 <code className="font-mono text-[0.8125rem]">…_unresolved</code>{" "}
              定理就编译不过。
            </p>
          </div>
          <div className="space-y-2">
            <div className="flex h-12 items-center">
              <Basis kind="mechanical" />
            </div>
            <h3 className="font-semibold text-ink">程序发现</h3>
            <p className="text-[0.9375rem] text-ink-2">
              Python 程序得出、没写成定理的：全语料 {summary.corpus.internal_references} 处引用的检查、缺条号、排版问题、对已废止法律的引用。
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
        <H2>全部 {thms.length} 条定理</H2>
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
          code={`python3 -I tools/fetch_flk.py --corpus data/flk     # 按清单下载约 1700 份官方 docx\npython3 -I tools/build.py --flk data/flk --lawrefbook data/laws`}
        />
        <p className="text-[0.9375rem] text-ink-2">
          民法典、劳动合同法的官方文件在仓库的 sources/flk 目录；全语料的清单 corpus.json 记着每份的版本和 SHA-256，生成前逐份校验。
        </p>
      </section>
    </div>
  )
}
