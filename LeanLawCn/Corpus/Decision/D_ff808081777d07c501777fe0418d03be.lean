-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d07c501777fe0418d03be

/-! # 关于中华人民共和国国都、纪年、国歌、国旗的决议

有关法律问题和重大问题的决定。中国人民政治协商会议， 公布，1949-09-27 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d07c501777fe0418d03be` 的官方 docx，SHA-256 `f7436e30ee84d77541cf6e2298acbe25563def70b12fd9edb1f4b268efa4bdd5`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["一、全体一致通过：中华人民共和国的国都定于北平。自即日起，改名北平为北京。",
   "二、全体一致通过：中华人民共和国的纪年采用公元。今年为一九四九年。",
   "三、全体一致通过：在中华人民共和国的国歌未正式制定前，以“义勇军进行曲”为国歌。",
   "四、全体一致通过：中华人民共和国的国旗为红地五星旗，象征中国革命人民大团结。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "关于中华人民共和国国都、纪年、国歌、国旗的决议", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1949-09-27", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d07c501777fe0418d03be
