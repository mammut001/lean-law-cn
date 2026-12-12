import type { MetadataRoute } from "next"
import corpus from "../../public/data/corpus.json"
import { SITE_URL } from "@/lib/site"

// 主要页面，加上每份文件的条文页（/explore?doc=…）。一份文件内的每一条不单列：它们在同一页里切换。
export default function sitemap(): MetadataRoute.Sitemap {
  const pages = ["", "/explore", "/findings", "/corpus", "/method"].map((p) => ({ url: `${SITE_URL}${p}` }))
  const docs = (corpus as { id: string }[]).map((d) => ({ url: `${SITE_URL}/explore?doc=${d.id}` }))
  return [...pages, ...docs]
}
