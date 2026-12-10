-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160009c1f5d098c

/-! # 最高人民法院关于第二审人民法院因追加、更换当事人发回重审的民事裁定书上，应如何列当事人问题的批复

司法解释。最高人民法院，1990-04-14 公布，1990-04-14 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff9500160009c1f5d098c` 的官方 docx，SHA-256 `480d4acfd0b9557d7dce93278c5937559b5bc1a4ec87c850ff460301eac4aa17`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["1990年4月14日      法民〔1990〕8号",
   "山东省高级人民法院：",
   "你院鲁法（经）函〔1990〕19号《关于在第二审追加当事人后调解不成发回重审的民事裁定书上，是否列上被追加的当事人问题的请示报告》收悉。经研究，我们认为：",
   "第二审人民法院审理需要追加或更换当事人的案件，如调解不成，应发回重审。在发回重审的民事裁定书上，不应列被追加或更换的当事人。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于第二审人民法院因追加、更换当事人发回重审的民事裁定书上，应如何列当事人问题的批复", category := "司法解释",
    published := "1990-04-14", effective := "1990-04-14", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160009c1f5d098c
