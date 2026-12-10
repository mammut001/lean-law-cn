-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc83d1bc0e7f

/-! # 最高人民检察院关于强迫借贷行为适用法律问题的批复

司法解释。最高人民检察院，2014-04-17 公布，2014-04-17 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc83d1bc0e7f` 的官方 docx，SHA-256 `86c33417f756005d7ffc66da6789e5f7f3ece570fddd322d47d58749c8875458`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第十九次会议通过）",
   "高检发释字〔2014〕1号",
   "广东省人民检察院：",
   "你院《关于强迫借贷案件法律适用的请示》（粤检发研字〔2014〕9号）收悉。经研究，批复如下：",
   "以暴力、胁迫手段强迫他人借贷，属于刑法第二百二十六条第二项规定的“强迫他人提供或者接受服务”，情节严重的，以强迫交易罪追究刑事责任；同时构成故意伤害罪等其他犯罪的，依照处罚较重的规定定罪处罚。以非法占有为目的，以借贷为名采用暴力、胁迫手段获取他人财物，符合刑法第二百六十三条或者第二百七十四条规定的，以抢劫罪或者敲诈勒索罪追究刑事责任。",
   "此复",
   "最高人民检察院",
   "2014年4月17日"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民检察院关于强迫借贷行为适用法律问题的批复", category := "司法解释",
    published := "2014-04-17", effective := "2014-04-17", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc83d1bc0e7f
