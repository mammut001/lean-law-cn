-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d07c501778480128d0905

/-! # 全国人民代表大会常务委员会关于在中华人民共和国主席和副主席休假或者外出期间由全国人民代表大会常务委员会委员长接受外国使节的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1955-12-28 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d07c501778480128d0905` 的官方 docx，SHA-256 `947aefd69ab8b804581d352ef9b7e458a5169f0a55897a0996538aa64b65236b`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会一九五五年十二月二十八日第三十次会议决定：在中华人民共和国主席和副主席休假或者外出期间，由全国人民代表大会常务委员会委员长接受外国使节。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于在中华人民共和国主席和副主席休假或者外出期间由全国人民代表大会常务委员会委员长接受外国使节的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1955-12-28", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d07c501778480128d0905
