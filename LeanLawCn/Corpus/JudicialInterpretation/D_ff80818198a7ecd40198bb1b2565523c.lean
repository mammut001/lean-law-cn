-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198bb1b2565523c

/-! # 最高人民法院关于审理涉专利权评价报告案件适用法律问题的批复

司法解释。最高人民法院，2025-07-30 公布，2025-08-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80818198a7ecd40198bb1b2565523c` 的官方 docx，SHA-256 `e493c3550fc8c007a1b208411ef4e0a065692a992b061d3ccc553c9c5d1b187c`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2025〕11号",
   "（2025年7月18日最高人民法院审判委员会第1953次会议通过，自2025年8月1日起施行）",
   "贵州省高级人民法院：",
   "你院《关于专利权评价报告法律适用问题的请示》（黔高法请〔2024〕1号）收悉。经研究，批复如下：",
   "根据《中华人民共和国专利法》第六十六条第二款的规定，国务院专利行政部门作出的专利权评价报告是人民法院审理侵害专利权纠纷案件的证据。专利权评价报告认为涉案专利不符合《中华人民共和国专利法》规定的授予专利权条件的，人民法院不能仅据此径行裁定驳回起诉，应当结合具体案情进行释明，并依法作出裁判。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理涉专利权评价报告案件适用法律问题的批复", category := "司法解释",
    published := "2025-07-30", effective := "2025-08-01", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198bb1b2565523c
