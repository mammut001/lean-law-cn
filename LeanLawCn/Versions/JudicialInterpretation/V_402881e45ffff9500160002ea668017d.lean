-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160002ea668017d
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20050228

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff9500160002ea668017d

/-! # 最高人民法院关于审理未成年人刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2006-01-11 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》9 处。本文件公布时施行的是2005-02-28 公布、2005-02-28 施行的版本（`LeanLawCn.History.Law.H_xingfa20050228`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 5, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第二百六十九条", target := .article 269 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第七十二条第一款", target := .para 72 1 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条", target := .article 37 },
   { fromArticle := 18, fromPara := 2, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20050228.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160002ea668017d.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第17条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a17_changed : changedText LeanLawCn.History.Law.H_xingfa20050228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 17 = true := by decide +kernel

/-- 第269条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a269_same : sameText LeanLawCn.History.Law.H_xingfa20050228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 269 269 = true := by decide +kernel

/-- 第61条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a61_same : sameText LeanLawCn.History.Law.H_xingfa20050228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 61 61 = true := by decide +kernel

/-- 第72条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a72_changed : changedText LeanLawCn.History.Law.H_xingfa20050228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 72 = true := by decide +kernel

/-- 第37条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a37_same : sameText LeanLawCn.History.Law.H_xingfa20050228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 37 37 = true := by decide +kernel

/-- 第81条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a81_changed : changedText LeanLawCn.History.Law.H_xingfa20050228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 81 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff9500160002ea668017d
