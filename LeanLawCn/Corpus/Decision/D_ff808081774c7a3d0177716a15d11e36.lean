-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177716a15d11e36

/-! # 全国人民代表大会常务委员会关于授权国务院对职工退休退职办法进行部分修改和补充的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1983-09-02 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d0177716a15d11e36` 的官方 docx，SHA-256 `bbe5605fcee39e054f1fb1364c91472da348d92a3eaeb21ea640db0349124029`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第六届全国人民代表大会常务委员会第二次会议决定：授权国务院对一九七八年五月二十四日第五届全国人民代表大会常务委员会第二次会议原则批准的《国务院关于安置老弱病残干部的暂行办法》和《国务院关于工人退休、退职的暂行办法》的部分规定作一些必要的修改和补充。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于授权国务院对职工退休退职办法进行部分修改和补充的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1983-09-02", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177716a15d11e36
