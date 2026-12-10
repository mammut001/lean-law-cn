-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6ee3870d2b

/-! # 最高人民法院关于判决宣告后又发现被判刑的犯罪分子的同种漏罪是否实行数罪并罚问题的批复

司法解释。最高人民法院，1993-04-16 公布，1993-04-16 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc6ee3870d2b` 的官方 docx，SHA-256 `db01831077048f4424b38c6cea1d6046860b9295c6607602847a423eeffa5576`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["1993年4月16日      法复〔1993〕3号",
   "江西省高级人民法院：",
   "你院赣高法〔1992〕39号《关于判决宣告后又发现被判刑的犯罪分子的同种漏罪是否按数罪并罚处理的请示》收悉。经研究，答复如下：",
   "人民法院的判决宣告并已发生法律效力以后，刑罚还没有执行完毕以前，发现被判刑的犯罪分子在判决宣告以前还有其他罪没有判决的，不论新发现的罪与原判决的罪是否属于同种罪，都应当依照刑法第六十五条的规定实行数罪并罚。但如果在第一审人民法院的判决宣告以后，被告人提出上诉或者人民检察院提出抗诉，判决尚未发生法律效力的，第二审人民法院在审理期间，发现原审被告人在第一审判决宣告以前还有同种漏罪没有判决的，第二审人民法院应当依照刑事诉讼法第一百三十六条第（三）项的规定，裁定撤销原判，发回原审人民法院重新审判，第一审人民法院重新审判时，不适用刑法关于数罪并罚的规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于判决宣告后又发现被判刑的犯罪分子的同种漏罪是否实行数罪并罚问题的批复", category := "司法解释",
    published := "1993-04-16", effective := "1993-04-16", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6ee3870d2b
