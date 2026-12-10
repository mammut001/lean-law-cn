-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_9c914448901f4587a67fa83ed91ff3e9

/-! # 全国人民代表大会常务委员会关于植树节的决议

有关法律问题和重大问题的决定。全国人民代表大会常务委员会，1979-02-23 公布，1979-02-23 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `9c914448901f4587a67fa83ed91ff3e9` 的官方 docx，SHA-256 `0465506f64f0125fac536f560f3a4ea10d01d720e66774a808aa73b0f1e81261`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第五届全国人民代表大会常务委员会第六次会议，根据国务院的提议，为了动员全国各族人民植树造林，加速绿化祖国，决定三月十二日为我国的植树节。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于植树节的决议", category := "有关法律问题和重大问题的决定（部分）",
    published := "1979-02-23", effective := "1979-02-23", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_9c914448901f4587a67fa83ed91ff3e9
