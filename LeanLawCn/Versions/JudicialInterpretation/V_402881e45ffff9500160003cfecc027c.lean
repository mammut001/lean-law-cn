-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160003cfecc027c
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19971001

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff9500160003cfecc027c

/-! # 最高人民法院关于适用刑法时间效力规定若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 1997-09-25 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》6 处。本文件公布时施行的是1997-03-14 公布、1997-10-01 施行的版本（`LeanLawCn.History.Law.H_xingfa19971001`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第六十五条", target := .article 65 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条第二款", target := .para 67 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第六十八条", target := .article 68 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第七十七条", target := .article 77 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第八十六条", target := .article 86 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19971001.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160003cfecc027c.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第65条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a65_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 65 = true := by decide +kernel

/-- 第67条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a67_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 67 = true := by decide +kernel

/-- 第68条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a68_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 68 = true := by decide +kernel

/-- 第77条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a77_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 77 = true := by decide +kernel

/-- 第81条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a81_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 81 = true := by decide +kernel

/-- 第86条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a86_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 86 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff9500160003cfecc027c
