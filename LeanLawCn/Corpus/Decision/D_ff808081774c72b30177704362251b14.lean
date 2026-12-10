-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b30177704362251b14

/-! # 全国人民代表大会常务委员会关于设立全民国防教育日的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2001-08-31 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b30177704362251b14` 的官方 docx，SHA-256 `08427d0b74ce7355d3545c9e56b179603c896196ad458e6cf6f7c4167b4fc5e3`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为普及国防教育，增强全民的国防观念，根据《中华人民共和国国防教育法》第十二条的规定，第九届全国人民代表大会常务委员会第二十三次会议决定：每年九月的第三个星期六为全民国防教育日。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于设立全民国防教育日的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2001-08-31", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b30177704362251b14
