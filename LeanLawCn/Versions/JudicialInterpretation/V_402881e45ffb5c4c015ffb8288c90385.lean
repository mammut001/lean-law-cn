-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb8288c90385
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb8288c90385

/-! # 最高人民法院、最高人民检察院关于办理妨害文物管理等刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2015-12-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》22 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十一条", target := .article 151 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十一条第二款", target := .para 151 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第一百五十一条第二款", target := .para 151 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 5, text := "第一百五十一条第二款", target := .para 151 2 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第一百五十一条第二款", target := .para 151 2 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 3, text := "第一百五十一条第二款", target := .para 151 2 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 5, text := "第一百五十一条第二款", target := .para 151 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十四条第一款", target := .para 324 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第三百二十四条第一款", target := .para 324 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十四条第二款", target := .para 324 2 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第三百二十四条第二款", target := .para 324 2 },
   { fromArticle := 4, fromPara := 4, fromItem := 0, piece := 1, text := "第三百二十四条第一款", target := .para 324 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第三百二十四条第三款", target := .para 324 3 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十六条", target := .article 326 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第三百二十六条", target := .article 326 },
   { fromArticle := 6, fromPara := 3, fromItem := 0, piece := 3, text := "第三百二十六条", target := .article 326 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十七条", target := .article 327 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十八条第一款", target := .para 328 1 },
   { fromArticle := 8, fromPara := 3, fromItem := 0, piece := 1, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四百一十九条", target := .article 419 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb8288c90385.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第151条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a151_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 151 151 = true := by decide +kernel

/-- 第264条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a264_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 264 264 = true := by decide +kernel

/-- 第324条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a324_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 324 324 = true := by decide +kernel

/-- 第326条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a326_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 326 326 = true := by decide +kernel

/-- 第327条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a327_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 327 327 = true := by decide +kernel

/-- 第328条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a328_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 328 328 = true := by decide +kernel

/-- 第312条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a312_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 312 312 = true := by decide +kernel

/-- 第419条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a419_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 419 419 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb8288c90385
