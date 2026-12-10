-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d0c94017784416c37084e

/-! # 第七届全国人民代表大会第一次会议关于设立海南省的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1988-04-13 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d0c94017784416c37084e` 的官方 docx，SHA-256 `9ef5cf5944ab83f551b9fc278751145890723f936dbef5b2d1852c4ae3f57eb7`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会第一次会议审议了国务院关于设立海南省的议案，决定：",
   "一、批准设立海南省，撤销海南行政区。海南省人民政府驻海口市。",
   "二、海南省管辖海口市、三亚市、通什市、琼山县、琼海县、文昌县、万宁县、屯昌县、定安县、澄迈县、临高县、儋县、保亭黎族苗族自治县、琼中黎族苗族自治县、白沙黎族自治县、陵水黎族自治县、昌江黎族自治县、乐东黎族自治县、东方黎族自治县和西沙群岛、南沙群岛、中沙群岛的岛礁及其海域。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "第七届全国人民代表大会第一次会议关于设立海南省的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1988-04-13", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d0c94017784416c37084e
