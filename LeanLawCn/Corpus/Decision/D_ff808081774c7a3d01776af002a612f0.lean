-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d01776af002a612f0

/-! # 第八届全国人民代表大会第五次会议关于批准设立重庆直辖市的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1997-03-14 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d01776af002a612f0` 的官方 docx，SHA-256 `74b038aacb9c682c0c324510aa9f210cba9acef992f1f0fbcfd5e2a5c63825c5`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第八届全国人民代表大会第五次会议审议了国务院关于提请审议设立重庆直辖市的议案，决定：",
   "一、批准设立重庆直辖市，撤销原重庆市。",
   "二、重庆直辖市管辖原重庆市、万县市、涪陵市和黔江地区所辖行政区域。",
   "三、重庆直辖市设立后，由国务院依据宪法和有关法律的规定，对其管辖的行政区域的建置和划分作相应的调整。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "第八届全国人民代表大会第五次会议关于批准设立重庆直辖市的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1997-03-14", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d01776af002a612f0
