-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000265fe7011e
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19991225

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff950016000265fe7011e

/-! # 最高人民法院关于审理为境外窃取、刺探、收买、非法提供国家秘密、情报案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2001-01-17 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》5 处。本文件公布时施行的是1999-12-25 公布、1999-12-25 施行的版本（`LeanLawCn.History.Law.H_xingfa19991225`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第三百九十八条", target := .article 398 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19991225.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000265fe7011e.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a111_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 111 111 = true := by decide +kernel

/-- 第398条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a398_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 398 398 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff950016000265fe7011e
