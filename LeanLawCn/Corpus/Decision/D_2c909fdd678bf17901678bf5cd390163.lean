-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_2c909fdd678bf17901678bf5cd390163

/-! # 全国人民代表大会常务委员会关于增加《中华人民共和国澳门特别行政区基本法》附件三所列全国性法律的决定（1999）

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1999-12-20 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf5cd390163` 的官方 docx，SHA-256 `f0b304b8c62226e69dc7f2ab09986067f004fbb4a26e303b766a7fe69bc5be01`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["《中华人民共和国澳门特别行政区基本法》",
   "附件三所列全国性法律的决定",
   "（1999年12月20日第九届全国人民代表大会常务委员会第十三次会议通过）",
   "在《中华人民共和国澳门特别行政区基本法》附件三中增加下列全国性法律：",
   "1、《中华人民共和国专属经济区和大陆架法》；",
   "2、《中华人民共和国澳门特别行政区驻军法》。",
   "以上全国性法律，自1999年12月20日起由澳门特别行政区公布或立法实施。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于增加《中华人民共和国澳门特别行政区基本法》附件三所列全国性法律的决定（1999）", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1999-12-20", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_2c909fdd678bf17901678bf5cd390163
