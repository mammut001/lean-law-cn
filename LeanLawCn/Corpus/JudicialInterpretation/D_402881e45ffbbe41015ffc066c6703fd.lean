-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc066c6703fd

/-! # 最高人民法院关于被告人对行为性质的辩解是否影响自首成立问题的批复

司法解释。最高人民法院，2004-03-26 公布，2004-04-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc066c6703fd` 的官方 docx，SHA-256 `27ae86432599f24a37a99b10fb21372ffff1212ca5d1605fa0e62b708970fc80`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2004〕2号",
   "（2004年3月23日最高人民法院审判委员会第1312次会议通过　2004年3月26日最高人民法院公告公布　自2004年4月1日起施行）",
   "广西壮族自治区高级人民法院：",
   "你院2003年6月10日《关于被告人对事实性质的辩解是否影响投案自首的成立的请示》收悉。经研究，答复如下：",
   "根据刑法第六十七条第一款和最高人民法院《关于处理自首和立功具体应用法律若干问题的解释》第一条的规定，犯罪以后自动投案，如实供述自己的罪行的，是自首。被告人对行为性质的辩解不影响自首的成立。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于被告人对行为性质的辩解是否影响自首成立问题的批复", category := "司法解释",
    published := "2004-03-26", effective := "2004-04-01", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc066c6703fd
