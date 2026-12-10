-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbef49e10245
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19991225

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbef49e10245

/-! # 最高人民法院、最高人民检察院关于办理生产、销售伪劣商品刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2001-04-09 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》14 处。本文件公布时施行的是1999-12-25 公布、1999-12-25 施行的版本（`LeanLawCn.History.Law.H_xingfa19991225`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 4, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十九条", target := .article 149 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十三条", target := .article 143 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十四条", target := .article 144 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十五条", target := .article 145 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第四百一十四条", target := .article 414 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条至第一百四十八条", target := .articleRange 140 148 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19991225.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbef49e10245.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第140条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a140_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 140 140 = true := by decide +kernel

/-- 第149条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a149_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 149 149 = true := by decide +kernel

/-- 第141条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a141_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 141 = true := by decide +kernel

/-- 第143条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a143_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 143 = true := by decide +kernel

/-- 第144条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a144_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 144 = true := by decide +kernel

/-- 第145条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a145_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 145 = true := by decide +kernel

/-- 第147条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a147_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 147 147 = true := by decide +kernel

/-- 第414条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a414_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 414 414 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbef49e10245
