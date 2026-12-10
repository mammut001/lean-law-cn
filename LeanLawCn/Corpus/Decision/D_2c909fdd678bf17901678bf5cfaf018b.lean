-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_2c909fdd678bf17901678bf5cfaf018b

/-! # 全国人民代表大会常务委员会关于增加《中华人民共和国澳门特别行政区基本法》附件三所列全国性法律的决定（2017）

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2017-11-04 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf5cfaf018b` 的官方 docx，SHA-256 `3273a78bb7dcc5f49b7c433d9d499faf11836be2c63f1b44a40c7636e9670e31`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["《中华人民共和国澳门特别行政区基本法》",
   "附件三所列全国性法律的决定",
   "（2017年11月4日第十二届全国人民代表大会常务委员会第三十次会议通过）",
   "第十二届全国人民代表大会常务委员会第三十次会议决定：在《中华人民共和国澳门特别行政区基本法》附件三中增加全国性法律《中华人民共和国国歌法》。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于增加《中华人民共和国澳门特别行政区基本法》附件三所列全国性法律的决定（2017）", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2017-11-04", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_2c909fdd678bf17901678bf5cfaf018b
