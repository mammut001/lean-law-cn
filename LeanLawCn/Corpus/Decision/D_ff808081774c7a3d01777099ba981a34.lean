-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d01777099ba981a34

/-! # 全国人民代表大会关于授权厦门市人民代表大会及其常务委员会和厦门市人民政府分别制定法规和规章在厦门经济特区实施的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1994-03-22 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d01777099ba981a34` 的官方 docx，SHA-256 `10714f10068d574fd07b7b9cbc561c5f5fe79dc02416214bf3b11cddc79715d4`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第八届全国人民代表大会第二次会议审议了福建省袁启彤等36名全国人大代表在八届全国人大一次会议上提出的关于授权厦门市人大及其常委会和厦门市政府分别制定法规和规章的议案，决定授权厦门市人民代表大会及其常务委员会根据经济特区的具体情况和实际需要，遵循宪法的规定以及法律和行政法规的基本原则，制定法规，在厦门经济特区实施，并报全国人民代表大会常务委员会、国务院和福建省人民代表大会常务委员会备案；授权厦门市人民政府制定规章并在厦门经济特区组织实施。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于授权厦门市人民代表大会及其常务委员会和厦门市人民政府分别制定法规和规章在厦门经济特区实施的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1994-03-22", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d01777099ba981a34
