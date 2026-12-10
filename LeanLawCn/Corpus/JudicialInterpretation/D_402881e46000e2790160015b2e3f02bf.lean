-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160015b2e3f02bf

/-! # 最高人民法院关于能否将国有土地使用权折价抵偿给抵押权人问题的批复

司法解释。最高人民法院，1998-09-03 公布，1998-09-09 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46000e2790160015b2e3f02bf` 的官方 docx，SHA-256 `478eb8b96e32053e3d91fe67854fe59bdf04c25457e6213a8676f09974e5ae71`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔1998〕25号",
   "（1998年9月1日最高人民法院审判委员会第1019次会议通过　1998年9月3日最高人民法院公告公布　自1998年9月9日起施行）",
   "四川省高级人民法院：",
   "你院川高法〔1998〕19号《关于能否将国有土地使用权以国土部门认定的价格抵偿给抵押权人的请示》收悉。经研究，答复如下：",
   "在依法以国有土地使用权作抵押的担保纠纷案件中，债务履行期届满抵押权人未受清偿的，可以通过拍卖的方式将土地使用权变现。如果无法变现，债务人又没有其他可供清偿的财产时，应当对国有土地使用权依法评估。人民法院可以参考政府土地管理部门确认的地价评估结果将土地使用权折价，经抵押权人同意，将折价后的土地使用权抵偿给抵押权人，土地使用权由抵押权人享有。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于能否将国有土地使用权折价抵偿给抵押权人问题的批复", category := "司法解释",
    published := "1998-09-03", effective := "1998-09-09", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160015b2e3f02bf
