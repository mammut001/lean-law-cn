-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff95001600050cfa903fe

/-! # 最高人民法院关于刑事案件终审判决和裁定何时发生法律效力问题的批复

司法解释。最高人民法院，2004-07-26 公布，2004-07-29 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff95001600050cfa903fe` 的官方 docx，SHA-256 `efcdfce8ab35205c983703ade70a53c4d88c7ce4562656f03793ae2fc84e2fa4`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2004〕7号",
   "（2004年7月20日最高人民法院审判委员会第1320次会议通过　2004年7月26日最高人民法院公告公布　自2004年7月29日起施行）",
   "各省、自治区、直辖市高级人民法院，解放军军事法院，新疆维吾尔自治区高级人民法院生产建设兵团分院：",
   "近来，有的法院反映，关于刑事案件终审判决和裁定何时发生法律效力问题不明确。经研究，批复如下：",
   "根据《中华人民共和国刑事诉讼法》第一百六十三条、第一百九十五条和第二百零八条规定的精神，终审的判决和裁定自宣告之日起发生法律效力。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于刑事案件终审判决和裁定何时发生法律效力问题的批复", category := "司法解释",
    published := "2004-07-26", effective := "2004-07-29", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff95001600050cfa903fe
