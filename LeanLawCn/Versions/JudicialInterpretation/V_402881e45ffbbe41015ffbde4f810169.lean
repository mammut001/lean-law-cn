-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbde4f810169
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbde4f810169

/-! # 最高人民法院、最高人民检察院关于办理非法采矿、破坏性采矿刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2016-11-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》11 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条", target := .article 343 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 5, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 5, text := "第三百四十三条第一款", target := .para 343 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条第二款", target := .para 343 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十三条", target := .article 343 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbde4f810169.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第343条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a343_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 343 343 = true := by decide +kernel

/-- 第312条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a312_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 312 312 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbde4f810169
