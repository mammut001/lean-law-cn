-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b30177703006621a85

/-! # 全国人民代表大会常务委员会关于确认1955年至1965年期间授予的军官军衔的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1988-07-01 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b30177703006621a85` 的官方 docx，SHA-256 `bdd8c4e0d553decbfe03ef8d46ac9ce7c7cd7b0375c962999126e382d1395c46`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会常务委员会第二次会议审议了中央军事委员会关于确认1955年至1965年期间授予的军官军衔的议案，决定：对在1955年至1965年期间被授予军官军衔的人员，其军衔予以确认；犯叛国罪或者其他反革命罪的，犯其他刑事罪被依法判处死刑、无期徒刑、三年以上有期徒刑的，被开除军籍的以及按照中央军事委员会的规定不予确认的除外。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于确认1955年至1965年期间授予的军官军衔的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1988-07-01", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b30177703006621a85
