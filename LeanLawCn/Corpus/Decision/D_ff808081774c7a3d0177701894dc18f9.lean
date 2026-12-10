-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177701894dc18f9

/-! # 全国人民代表大会常务委员会关于教师节的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1985-01-21 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d0177701894dc18f9` 的官方 docx，SHA-256 `97356d8dc20e7486fe9230a52be22b38a61fb0b29158efc95d56e2292b60c3b0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第六届全国人民代表大会常务委员会第九次会议同意国务院关于建立教师节的议案，决定九月十日为教师节。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于教师节的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1985-01-21", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177701894dc18f9
