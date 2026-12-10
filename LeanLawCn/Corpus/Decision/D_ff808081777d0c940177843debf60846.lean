-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d0c940177843debf60846

/-! # 第七届全国人民代表大会第一次会议关于建立海南经济特区的决议

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1988-04-13 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d0c940177843debf60846` 的官方 docx，SHA-256 `40d6472c0cfea742b6d7d8c2756d14f1ae4899bfa36578517665173ecb5ba743`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会第一次会议审议了国务院关于建立海南经济特区的议案，决定：",
   "一、划定海南岛为海南经济特区。",
   "二、授权海南省人民代表大会及其常务委员会，根据海南经济特区的具体情况和实际需要，遵循国家有关法律、全国人民代表大会及其常务委员会有关决定和国务院有关行政法规的原则制定法规，在海南经济特区实施，并报全国人民代表大会常务委员会和国务院备案。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "第七届全国人民代表大会第一次会议关于建立海南经济特区的决议", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1988-04-13", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d0c940177843debf60846
