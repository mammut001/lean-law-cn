-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc13e6df04cc

/-! # 最高人民法院关于撤销缓刑时罪犯在宣告缓刑前羁押的时间能否折抵刑期问题的批复

司法解释。最高人民法院，2002-04-10 公布，2002-04-18 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc13e6df04cc` 的官方 docx，SHA-256 `133d3616cdcbd700c25f29dcc4449c35c303344b83508bf54efe4a3c158135b6`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2002〕11号",
   "（2002年4月8日最高人民法院审判委员会第1220次会议通过　2002年4月10日最高人民法院公告公布　自2002年4月18日起施行）",
   "各省、自治区、直辖市高级人民法院，解放军军事法院，新疆维吾尔自治区高级人民法院生产建设兵团分院：",
   "最近，有的法院反映，关于在撤销缓刑时罪犯在宣告缓刑前羁押的时间能否折抵刑期的问题不明确。经研究，批复如下：",
   "根据刑法第七十七条的规定，对被宣告缓刑的犯罪分子撤销缓刑执行原判刑罚的，对其在宣告缓刑前羁押的时间应当折抵刑期。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于撤销缓刑时罪犯在宣告缓刑前羁押的时间能否折抵刑期问题的批复", category := "司法解释",
    published := "2002-04-10", effective := "2002-04-18", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc13e6df04cc
