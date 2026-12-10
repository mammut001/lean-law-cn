-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb7334cc0226

/-! # 最高人民检察院关于国家工作人员挪用非特定公物能否定罪的请示的批复

司法解释。最高人民检察院，2000-03-15 公布，2000-03-15 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb5c4c015ffb7334cc0226` 的官方 docx，SHA-256 `7f757d3c79adda32ddac69fc2558ffdc9ed15b838da789c3bf3df17f87480b36`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第五十七次会议通过）",
   "高检发释字〔2000〕1号",
   "山东省人民检察院：",
   "你院鲁检发研字〔1999〕第3号《关于国家工作人员挪用非特定公物能否定罪的请示》收悉。经研究认为，刑法第384条规定的挪用公款罪中未包括挪用非特定公物归个人使用的行为，对该行为不以挪用公款罪论处。如构成其他犯罪的，依照刑法的相关规定定罪处罚。",
   "此复。",
   "最高人民检察院",
   "2000年3月15日"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民检察院关于国家工作人员挪用非特定公物能否定罪的请示的批复", category := "司法解释",
    published := "2000-03-15", effective := "2000-03-15", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb7334cc0226
