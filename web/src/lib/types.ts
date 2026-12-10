// 由 tools/export_web.py 导出的数据结构

export type Target = {
  kind: "article" | "para" | "item" | "itemOfArticle" | "articleRange" | "book" | "chapter" | "section" | "external"
  a: number
  p?: number
  i?: number
  b?: number
  s?: number
  law?: string
}

export type ArticleRef = {
  p: number // 款（从 1 起）
  i: number // 项（0 表示在款的正文里）
  st: number
  en: number
  text: string
  external: boolean
  target: Target
  span: [number, number] | null
  /** 内部引用能否找到目标（全语料文件才有；民法典、劳动合同法的引用全都找得到） */
  ok?: boolean
}

export type Para = { t: string; items: string[] }

export type Article = {
  n: number
  s: number
  label: string
  book: number
  path: string[]
  lean: string
  module: string
  paras: Para[]
  refs: ArticleRef[]
}

export type TreeNode = { title: string; range: [number, number]; children: TreeNode[] }

export type Law = {
  title: string
  version: { title: string; published: string; effective: string; status: string; detail_url: string; sha256: string }
  tree: TreeNode[]
  articles: Article[]
}

/** 条文页的一份文件（web/public/data/docs/<编号>.json） */
export type DocJson = {
  id: string
  title: string
  group: string
  category: string
  issuer: string
  published: string
  effective: string
  status: string
  /** 是否检查了引用（修正、授权、批准类文件和不分条的文件不检查） */
  checked: boolean
  tables: number
  preamble: string[]
  appendix: string[]
  lean: { ns: string; file: string | null; dir: string | null; theorems: string[] }
  tree: TreeNode[]
  articles: Article[]
}

export type Graph = {
  title: string
  count: number
  books: { idx: number; title: string; lo: number; hi: number }[]
  articles: [number, number][]
  edges: { f: number; t: number; t2: number; k: Target["kind"]; x: string }[]
}

export type BriefArticle = { n: number; s?: number; label: string; paras: Para[] }

export type CorpusDoc = {
  id: string
  title: string
  group: string
  published: string
  effective: string
  status: string
  articles: number
  refs: number
  checked: boolean
  refFaults: number
  structureFaults: number
  anomalies: number
  repealedCitations: number
  lrb: string
}

// [类别, 标题, 公布日期, 有发现, 引用已废止法律, 编号]
export type GridRow = [string, string, string, number, number, string]

export type Citation = {
  law: string
  repealedOn: string
  repealedBy: string
  doc: string
  group: string
  published: string
  where: string
  context: string
  repealClause: boolean
  transitional: boolean
  amending: boolean
  afterRepeal: boolean | null
}

export type RepealedLaw = { title: string; short: string; lastVersion: string; repealedOn: string; repealedBy: string }
