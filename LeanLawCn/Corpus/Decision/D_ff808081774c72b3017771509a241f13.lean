-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b3017771509a241f13

/-! # 全国人民代表大会常务委员会关于地区和市合并后市人民代表大会提前换届问题的决定（失效）

有关法律问题和重大问题的决定。全国人民代表大会常务委员会，1983-05-09 公布，1983-05-09 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b3017771509a241f13` 的官方 docx，SHA-256 `3368f3b281be52e0ff4f7bfe91cda692606bc6846828c40a4fe63d6b2fc174a9`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["合并后市人民代表大会提前换届问题的决定",
   "（一九八三年五月九日第五届全国人民代表大会常务委员会第二十七次会议通过）",
   "目前许多省、自治区正在进行地区和市合并或者地区和市合并的试点工作，为了有利于这一重大改革的顺利进行，现决定：由于地区和市合并，市人民代表大会需要提前换届的，可以由省、自治区的人民代表大会常务委员会决定，并报全国人民代表大会常务委员会备案。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于地区和市合并后市人民代表大会提前换届问题的决定（失效）", category := "有关法律问题和重大问题的决定（部分）",
    published := "1983-05-09", effective := "1983-05-09", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b3017771509a241f13
