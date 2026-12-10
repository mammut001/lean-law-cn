-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b301777095284d1b68

/-! # 全国人民代表大会关于设立中华人民共和国澳门特别行政区的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1993-03-31 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b301777095284d1b68` 的官方 docx，SHA-256 `a767b71437cfa9ebc1940daaa781d4753136f693b9d10760b41f340cdd7a2fdc`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第八届全国人民代表大会第一次会议根据《中华人民共和国宪法》第三十一条和第六十二条第十三项的规定，决定：",
   "一、自1999年12月20日起设立澳门特别行政区。",
   "二、澳门特别行政区的区域包括澳门半岛、氹仔岛和路环岛。澳门特别行政区的行政区域图由国务院另行公布。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于设立中华人民共和国澳门特别行政区的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1993-03-31", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b301777095284d1b68
