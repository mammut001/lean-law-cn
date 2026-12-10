-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177709504c31a29

/-! # 全国人民代表大会关于设立香港特别行政区的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1990-04-04 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d0177709504c31a29` 的官方 docx，SHA-256 `a9bef2504a0cb2a57f8bd9b8002bc1d0895a3e641ac51b8a3ad641d2c0e90626`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会第三次会议根据《中华人民共和国宪法》第三十一条和第六十二条第十三项的规定，决定：",
   "一、自1997年7月1日起设立香港特别行政区。",
   "二、香港特别行政区的区域包括香港岛、九龙半岛，以及所辖的岛屿和附近海域。香港特别行政区的行政区域图由国务院另行公布。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于设立香港特别行政区的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1990-04-04", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177709504c31a29
