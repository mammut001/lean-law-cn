-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb5209a302ec

/-! # 最高人民检察院关于对报请批准逮捕的案件可否侦查问题的批复

司法解释。最高人民检察院，1998-05-12 公布，1998-05-12 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb0c10015ffb5209a302ec` 的官方 docx，SHA-256 `6dded798f8ce28d6691afe4bb17e65275a633703e2289118bcbd99cc7403412d`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第二次会议通过）",
   "高检发释字〔1998〕2号",
   "海南省人民检察院：",
   "你院琼检发刑捕字〔1998〕1号《关于执行＜关于刑事诉讼法实施中若干问题的规定＞有关问题的请示》收悉。经研究，批复如下：",
   "人民检察院审查公安机关提请逮捕的案件，经审查，应当作出批准或者不批准逮捕的决定，对报请批准逮捕的案件不另行侦查。人民检察院在审查批捕中如果认为报请批准逮捕的证据存有疑问的，可以复核有关证据，讯问犯罪嫌疑人、询问证人，以保证批捕案件的质量，防止错捕或漏捕。",
   "最高人民检察院",
   "1998年5月12日"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民检察院关于对报请批准逮捕的案件可否侦查问题的批复", category := "司法解释",
    published := "1998-05-12", effective := "1998-05-12", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb5209a302ec
