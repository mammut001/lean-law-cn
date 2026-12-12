import type { Metadata } from "next"
import findings from "@/data/findings.json"
import repealed from "@/data/repealed.json"
import lrb from "@/data/lawrefbook.json"
import type { Citation, RepealedLaw } from "@/lib/types"
import summary from "@/data/summary.json"
import type { CrossMissing } from "./cross-tab"
import type { VersionMoved, VersionSummary } from "./versions-tab"
import type { HierarchyData } from "./hierarchy-tab"
import { FindingsTabs } from "./findings-tabs"

export const metadata: Metadata = { title: "发现" }

// 网址带 #标签 时，在第一次绘制前先藏起标签区（样式在 globals.css），由 FindingsTabs 水合后恢复
const PENDING_TAB = 'if(location.hash.length>1)document.documentElement.setAttribute("data-pending-tab","")'

export default function FindingsPage() {
  return (
    <div className="mx-auto max-w-[1200px] px-5 pt-10 sm:px-8">
      <script dangerouslySetInnerHTML={{ __html: PENDING_TAB }} />
      <h1 className="font-serif text-[2rem] font-bold text-ink">发现</h1>
      <p className="mt-2 max-w-[42rem] text-ink-2">
        全语料检查标出的全部问题，逐条列出。每一条注明是 Lean 证明的、程序发现的，还是人工判断的。
        这些表格的原始数据在仓库的 results 目录里。
      </p>
      <FindingsTabs
        refFaults={findings.refFaults}
        structureFaults={findings.structureFaults}
        anomalies={findings.anomalies}
        citations={repealed.citations as Citation[]}
        laws={repealed.laws as RepealedLaw[]}
        lrbTexts={lrb.texts}
        crossMissing={findings.crossMissing as CrossMissing[]}
        crossSummary={summary.cross_law}
        versionMoved={findings.versionMoved as VersionMoved[]}
        versionSummary={summary.cross_law_versions as unknown as VersionSummary}
        hierarchy={findings.hierarchy as HierarchyData}
        hierarchySummary={summary.hierarchy}
      />
    </div>
  )
}
