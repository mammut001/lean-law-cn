-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000b49abc0b1c

/-! # 最高人民法院关于海事法院可否适用小额诉讼程序问题的批复

司法解释。最高人民法院，2013-06-19 公布，2013-06-26 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff950016000b49abc0b1c` 的官方 docx，SHA-256 `12309ff3f9ce9963c640ab9478259aff93cbba200f68ab863e0b9ad0e5b2825f`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2013〕16号",
   "（2013年5月27日最高人民法院审判委员会第1579次会议通过　2013年6月19日最高人民法院公告公布　自2013年6月26日起施行）",
   "上海市高级人民法院：",
   "你院《关于海事法院适用小额诉讼程序的请示》（沪高法〔2013〕5号）收悉。经研究，批复如下：",
   "2012年修订的《中华人民共和国民事诉讼法》简易程序一章规定了小额诉讼程序，《中华人民共和国海事诉讼特别程序法》第九十八条规定海事法院可以适用简易程序。因此，海事法院可以适用小额诉讼程序审理简单的海事、海商案件。",
   "适用小额诉讼程序的标的额应以实际受理案件的海事法院或其派出法庭所在的省、自治区、直辖市上年度就业人员年平均工资百分之三十为限。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于海事法院可否适用小额诉讼程序问题的批复", category := "司法解释",
    published := "2013-06-19", effective := "2013-06-26", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000b49abc0b1c
