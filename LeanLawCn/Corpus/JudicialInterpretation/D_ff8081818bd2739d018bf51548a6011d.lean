-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818bd2739d018bf51548a6011d

/-! # 最高人民法院关于公司解散纠纷案件受理费收费标准的批复

司法解释。最高人民法院，2023-09-22 公布，2023-09-22 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081818bd2739d018bf51548a6011d` 的官方 docx，SHA-256 `66a394d58e3f4badfedec27408918a38c97dfd59387e42c0ca7e9295de85d9b0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2023〕9号",
   "（2023年7月17日最高人民法院审判委员会第1896次会议通过，自2023年9月22日起施行）",
   "福建省高级人民法院：",
   "你院《关于公司解散纠纷案件受理费收取标准的请示》收悉。经研究，批复如下：",
   "同意你院审判委员会第二种意见，公司解散纠纷应当按照非财产案件确定受理费收费标准。公司强制清算案件的申请费以强制清算财产总额为基数，按照财产案件受理费标准减半计算。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于公司解散纠纷案件受理费收费标准的批复", category := "司法解释",
    published := "2023-09-22", effective := "2023-09-22", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818bd2739d018bf51548a6011d
