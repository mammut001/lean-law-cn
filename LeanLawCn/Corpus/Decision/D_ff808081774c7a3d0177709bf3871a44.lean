-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177709bf3871a44

/-! # 全国人民代表大会关于授权汕头市和珠海市人民代表大会及其常务委员会、人民政府分别制定法规和规章在各自的经济特区实施的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1996-03-17 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d0177709bf3871a44` 的官方 docx，SHA-256 `e8c0b4574e8b9e1e3af1149b4f1a3072a3105d39cfa0ca5a23ccf099fcd6234b`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第八届全国人民代表大会第四次会议决定：授权汕头市和珠海市人民代表大会及其常务委员会根据其经济特区的具体情况和实际需要，遵循宪法的规定以及法律和行政法规的基本原则，制定法规，分别在汕头和珠海经济特区实施，并报全国人民代表大会常务委员会、国务院和广东省人民代表大会常务委员会备案；授权汕头市和珠海市人民政府制定规章并分别在汕头和珠海经济特区组织实施。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于授权汕头市和珠海市人民代表大会及其常务委员会、人民政府分别制定法规和规章在各自的经济特区实施的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1996-03-17", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177709bf3871a44
