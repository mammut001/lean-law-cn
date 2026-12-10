-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d07c5017784938127098c

/-! # 关于中华人民共和国国庆日的决议

有关法律问题和重大问题的决定。中央人民政府委员会， 公布，1949-12-02 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d07c5017784938127098c` 的官方 docx，SHA-256 `0be6b57f6c18774ba62286e6de745f45639c56c5c0cbe4106433c6409d612c5c`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["中国人民政治协商会议第一届全国委员会在一九四九年十月九日的第一次会议中，通过《请政府明定十月一日为中华人民共和国国庆日，以代替十月十日的旧国庆日》的建议案，送请中央人民政府采择施行。",
   "中央人民政府委员会认为中国人民政治协商会议第一届全国委员会的这个建议是符合历史实际和代表人民意志的，决定加以采纳。",
   "中央人民政府委员会兹宣告：自一九五零年起，即以每年的十月一日，即中华人民共和国宣告成立的伟大的日子，为中华人民共和国的国庆日。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "关于中华人民共和国国庆日的决议", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1949-12-02", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d07c5017784938127098c
