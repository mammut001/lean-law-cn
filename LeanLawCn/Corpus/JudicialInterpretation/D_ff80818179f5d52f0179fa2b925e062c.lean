-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d52f0179fa2b925e062c

/-! # 最高人民法院关于对林业行政机关依法作出具体行政行为申请人民法院强制执行问题的复函

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80818179f5d52f0179fa2b925e062c` 的官方 docx，SHA-256 `d21906b1e8cddfb14c4045f23b46b2fa0aa4daa2da74672511f89805d5a8e468`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["林业部：",
   "你部林函策字（1993）308号函收悉，经研究，同意你部所提意见，即：林业主管部门依法作出的具体行政行为，自然人、法人或者非法人组织在法定期限内既不起诉又不履行的，林业主管部门依据行政诉讼法第九十七条的规定可以申请人民法院强制执行，人民法院应予受理。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于对林业行政机关依法作出具体行政行为申请人民法院强制执行问题的复函", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d52f0179fa2b925e062c
