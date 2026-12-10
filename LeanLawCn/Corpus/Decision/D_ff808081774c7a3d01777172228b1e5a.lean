-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d01777172228b1e5a

/-! # 全国人民代表大会关于授权国务院在经济体制改革和对外开放方面可以制定暂行的规定或者条例的决定（失效）

有关法律问题和重大问题的决定。全国人民代表大会，1985-04-10 公布，1985-04-10 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d01777172228b1e5a` 的官方 docx，SHA-256 `a091dd096923ae8ca87427e484eb64a08aa095466d1f2f64fe6fcc7bf7715c21`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为了保障经济体制改革和对外开放工作的顺利进行，第六届全国人民代表大会第三次会议决定：授权国务院对于有关经济体制改革和对外开放方面的问题，必要时可以根据宪法，在同有关法律和全国人民代表大会及其常务委员会的有关决定的基本原则不相抵触的前提下，制定暂行的规定或者条例，颁布实施，并报全国人民代表大会常务委员会备案。经过实践检验，条件成熟时由全国人民代表大会或者全国人民代表大会常务委员会制定法律。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于授权国务院在经济体制改革和对外开放方面可以制定暂行的规定或者条例的决定（失效）", category := "有关法律问题和重大问题的决定（部分）",
    published := "1985-04-10", effective := "1985-04-10", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d01777172228b1e5a
