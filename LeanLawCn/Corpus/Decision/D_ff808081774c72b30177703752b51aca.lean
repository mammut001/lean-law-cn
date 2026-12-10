-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b30177703752b51aca

/-! # 全国人民代表大会常务委员会关于设立烈士纪念日的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2014-08-31 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b30177703752b51aca` 的官方 docx，SHA-256 `1444ddcc81228dd5e2033353a5f95a1123558c769a1afd2c105ccd2760af49e8`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["近代以来，为了争取民族独立和人民自由幸福，为了国家繁荣富强，无数的英雄献出了生命，烈士的功勋彪炳史册，烈士的精神永垂不朽。为了弘扬烈士精神，缅怀烈士功绩，培养公民的爱国主义、集体主义精神和社会主义道德风尚，培育和践行社会主义核心价值观，增强中华民族的凝聚力，激发实现中华民族伟大复兴中国梦的强大精神力量，第十二届全国人民代表大会常务委员会第十次会议决定：",
   "将9月30日设立为烈士纪念日。每年9月30日国家举行纪念烈士活动。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于设立烈士纪念日的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2014-08-31", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b30177703752b51aca
