-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d07c50177844b6e510821

/-! # 全国人民代表大会常务委员会关于废止《中华人民共和国农业税条例》的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会，2005-12-29 公布，2005-12-29 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d07c50177844b6e510821` 的官方 docx，SHA-256 `8e9e8532219c84c4e13cb356f00f24c482d006e8781ac520d463d160d5b39d30`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第十届全国人民代表大会常务委员会第十九次会议决定：",
   "第一届全国人民代表大会常务委员会第九十六次会议于1958年6月3日通过的《中华人民共和国农业税条例》自2006年1月1日起废止。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于废止《中华人民共和国农业税条例》的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "2005-12-29", effective := "2005-12-29", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d07c50177844b6e510821
