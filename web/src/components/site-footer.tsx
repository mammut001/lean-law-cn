import summary from "@/data/summary.json"
import { REPO } from "@/lib/site"

export function SiteFooter() {
  return (
    <footer className="mt-24 border-t border-rule bg-paper-2 text-sm text-ink-2">
      <div className="mx-auto grid max-w-[1200px] gap-6 px-5 py-10 sm:grid-cols-[2fr_1fr] sm:px-8">
        <div className="space-y-2">
          <p>
            法律文本来自
            <a className="mx-1 text-ink underline underline-offset-4" href="https://flk.npc.gov.cn">
              国家法律法规数据库
            </a>
            ，{summary.sources.official_retrieved} 下载。根据《著作权法》第五条，法律、法规不适用著作权保护。
          </p>
          <p>
            这里的检查只针对文本的结构：引用能不能找到目标，引用文字是不是出自原文。它不判断法律用得对不对，也不是法律意见。
          </p>
        </div>
        <div className="space-y-2 sm:text-right">
          <p>
            源码、数据和全部结果在
            <a className="ml-1 text-ink underline underline-offset-4" href={REPO}>
              GitHub
            </a>
          </p>
          <p>Lean 4.36，只用核心库</p>
        </div>
      </div>
    </footer>
  )
}
