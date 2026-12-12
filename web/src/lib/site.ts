// 部署地址：robots.txt、sitemap.xml 里的绝对网址用它
export const SITE_URL = "https://lean-law-cn.vercel.app"
export const REPO = "https://github.com/mammut001/lean-law-cn"
// 网站上"看源文件"的链接指向的分支
export const BRANCH = "main"

export const leanFile = (path: string) => `${REPO}/blob/${BRANCH}/${path}`

export const flkDetail = (title: string, id: string) =>
  `https://flk.npc.gov.cn/detail?title=${encodeURIComponent(title)}&id=${id}`

export const GROUP_ORDER = [
  "宪法",
  "法律",
  "法律解释",
  "有关法律问题和重大问题的决定",
  "修正案",
  "行政法规",
  "监察法规",
  "司法解释",
] as const

export const GROUP_SHORT: Record<string, string> = {
  有关法律问题和重大问题的决定: "有关决定",
  修正案: "刑法修正案",
}

// 四位数以内不加分隔符（1260 条），万以上才加
export const fmt = (n: number) => (Math.abs(n) >= 10000 ? n.toLocaleString("zh-CN") : String(n))

const DIGITS = "零一二三四五六七八九"
export function int2cn(n: number): string {
  if (n === 0) return "零"
  const units: [number, string][] = [
    [1000, "千"],
    [100, "百"],
    [10, "十"],
    [1, ""],
  ]
  let out = ""
  let zero = false
  for (const [v, u] of units) {
    const d = Math.floor(n / v) % 10
    if (d) {
      if (zero && out) out += "零"
      out += (v === 10 && d === 1 && !out ? "" : DIGITS[d]) + u
      zero = false
    } else if (out) zero = true
  }
  return out
}

export const artLabel = (n: number) => `第${int2cn(n)}条`

const CN_D: Record<string, number> = { 零: 0, 〇: 0, 一: 1, 二: 2, 两: 2, 三: 3, 四: 4, 五: 5, 六: 6, 七: 7, 八: 8, 九: 9 }
const CN_U: Record<string, number> = { 十: 10, 百: 100, 千: 1000 }
/** 一千一百二十七 -> 1127 */
export function cn2int(s: string): number {
  let total = 0
  let cur = 0
  for (const ch of s) {
    if (ch in CN_D) cur = CN_D[ch]
    else if (ch in CN_U) {
      total += (cur || 1) * CN_U[ch]
      cur = 0
    }
  }
  return total + cur
}
