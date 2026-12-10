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
  /** 法律之间的引用：认出的被引法律和在它现行文本里查找的结果 */
  x?: CrossRef
  /** 被引法律在引用之后修订过：对照引用方公布时施行的旧版本 */
  v?: VersionCheck
}

export type VersionStatus =
  | "same"
  | "cosmetic"
  | "revised"
  | "moved"
  | "moved_revised"
  | "replaced"
  | "deleted"
  | "then_missing"
  | "range"
  | "published_before"
  | "no_old"

export type VersionCheck = {
  status: VersionStatus
  /** 引用方公布时施行的版本 */
  old: { doc: string; published: string; effective: string } | null
  /** 原文现在在现行版本的哪一条 */
  to: string | null
  ratio: number
  /** 同一条内容改过，但被引的那一款（项）没变 */
  seg: boolean
}

export type CrossStatus = "ok" | "missing" | "repealed" | "not_in_db" | "old_version" | "no_articles" | "unparsed"

export type CrossRef = {
  status: CrossStatus
  /** 原文里的法律名 */
  law: string
  /** 被引文件的编号、标题和现行版本的施行日期 */
  doc?: string
  title?: string
  effective?: string
  /** 被引法律的现行版本在本文件公布之后才施行 */
  newer?: boolean
  /** 被引的条（网址里的键）和全部目标 */
  key?: string
  targets?: Target[]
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
  /** 原文里的表格：每个表格若干行，每行若干格；正文里写作“〔表N〕” */
  tables: string[][][]
  preamble: string[]
  appendix: string[]
  lean: {
    ns: string
    file: string | null
    dir: string | null
    theorems: string[]
    /** 这份文件引用其他法律的定理所在模块 */
    cross: { ns: string; theorems: string[] } | null
    /** 对照旧版本的定理所在模块 */
    versions: { ns: string; theorems: string[] } | null
  }
  /** 旧版本才有：同名现行版本的编号 */
  current?: string | null
  /** 旧版本才有：文本从哪里来。flk：数据库里标为“已修改”的版本；npc：数据库没有，取自中国人大网；
   *  amend：数据库没有，由更早的文本依次用上各次修改推出（刑法） */
  origin?: { kind: "flk" } | { kind: "npc"; url: string; where: string } | { kind: "amend"; steps: string[] }
  /** 制定依据（“根据《X》……制定本……”里认出的每一个 X） */
  basis?: BasisMention[]
  /** 其他文件引用了它哪一条：条 -> [引用方编号, 引用方的条, 原文, 结果] */
  citedBy: Record<string, [string, string, string, CrossStatus][]>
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

export type BasisStatus = "higher" | "same" | "lower" | "repealed" | "unknown"

/** 一处制定依据 */
export type BasisMention = {
  /** 原文里的写法 */
  name: string
  status: BasisStatus
  /** 认出的文件编号（废止的、不在数据库里的为 null） */
  doc: string | null
  title: string
  group: string | null
  /** 依据现行版本的公布日期 */
  published: string | null
  /** 依据的现行版本比本文件晚公布（宪法除外） */
  stale: boolean
  /** 本文件引用依据的条，按版本对照过的处数、其中已经挪了或改了的处数 */
  compared: number
  changed: number
}
