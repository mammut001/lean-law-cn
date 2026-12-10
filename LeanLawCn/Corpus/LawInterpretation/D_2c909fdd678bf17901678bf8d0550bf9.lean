-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d0550bf9

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》有关出口退税、抵扣税款的其他发票规定的解释

法律解释。全国人民代表大会常务委员会，2005-12-29 公布，2005-12-29 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d0550bf9` 的官方 docx，SHA-256 `e63a2140b96e6efe8bbf2fc9c858b32be0ac5dd0d2c3787bff0ebcd3dd854f62`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了刑法规定的“出口退税、抵扣税款的其他发票”的含义问题，解释如下：",
   "刑法规定的“出口退税、抵扣税款的其他发票”，是指除增值税专用发票以外的，具有出口退税、抵扣税款功能的收付款凭证或者完税凭证。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》有关出口退税、抵扣税款的其他发票规定的解释", category := "法律解释",
    published := "2005-12-29", effective := "2005-12-29", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d0550bf9
