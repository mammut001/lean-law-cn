-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb8b92c3044c

/-! # 最高人民法院、最高人民检察院关于适用刑事司法解释时间效力问题的规定

司法解释。最高人民法院、最高人民检察院，2001-12-16 公布，2001-12-17 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb5c4c015ffb8b92c3044c` 的官方 docx，SHA-256 `9807ca7bb8197570b5430c2f9e3dd840ef84eabdb2ffe49f7b8b2e87c63acc41`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["2001年6月18日最高人民检察院第九届检察委员会",
   "第九十次会议通过）",
   "高检发释字〔2001〕5号",
   "为正确适用司法解释办理案件，现对适用刑事司法解释时间效力问题提出如下意见：",
   "一、司法解释是最高人民法院对审判工作中具体应用法律问题和最高人民检察院对检察工作中具体应用法律问题所作的具有法律效力的解释，自发布或者规定之日起施行，效力适用于法律的施行期间。",
   "二、对于司法解释实施前发生的行为，行为时没有相关司法解释，司法解释施行后尚未处理或者正在处理的案件，依照司法解释的规定办理。",
   "三、对于新的司法解释实施前发生的行为，行为时已有相关司法解释，依照行为时的司法解释办理，但适用新的司法解释对犯罪嫌疑人、被告人有利的，适用新的司法解释。",
   "四、对于在司法解释施行前已办结的案件，按照当时的法律和司法解释，认定事实和适用法律没有错误的，不再变动。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院、最高人民检察院关于适用刑事司法解释时间效力问题的规定", category := "司法解释",
    published := "2001-12-16", effective := "2001-12-17", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb8b92c3044c
