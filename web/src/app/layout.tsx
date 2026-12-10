import type { Metadata } from "next"
import "./globals.css"
import { TooltipProvider } from "@/components/ui/tooltip"
import { SiteHeader } from "@/components/site-header"
import { SiteFooter } from "@/components/site-footer"

export const metadata: Metadata = {
  title: {
    default: "用 Lean 检查中国法律",
    template: "%s｜用 Lean 检查中国法律",
  },
  description:
    "把国家法律法规数据库的官方文本写成 Lean 4 代码，让证明检查器核对法律文本对自己说的话：引用的条款是否存在，引用的文字是否出自原文。",
}

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="zh-CN" className="h-full antialiased">
      <body className="flex min-h-full flex-col">
        <TooltipProvider delayDuration={150}>
          <SiteHeader />
          <main className="flex-1">{children}</main>
          <SiteFooter />
        </TooltipProvider>
      </body>
    </html>
  )
}
