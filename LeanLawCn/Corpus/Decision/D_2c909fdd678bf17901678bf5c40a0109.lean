-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_2c909fdd678bf17901678bf5c40a0109

/-! # 全国人民代表大会常务委员会关于增加《中华人民共和国香港特别行政区基本法》附件三所列全国性法律的决定（2005）

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2005-10-27 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf5c40a0109` 的官方 docx，SHA-256 `23c4b0ab7ee4dbd0fe87c692e593f745fb52f4e617de8c05bc59da108792b69d`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["《中华人民共和国香港特别行政区基本法》",
   "附件三所列全国性法律的决定",
   "（2005年10月27日通过）",
   "第十届全国人民代表大会常务委员会第十八次会议决定：在《中华人民共和国香港特别行政区基本法》附件三中增加全国性法律《中华人民共和国外国中央银行财产司法强制措施豁免法》。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于增加《中华人民共和国香港特别行政区基本法》附件三所列全国性法律的决定（2005）", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2005-10-27", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_2c909fdd678bf17901678bf5c40a0109
