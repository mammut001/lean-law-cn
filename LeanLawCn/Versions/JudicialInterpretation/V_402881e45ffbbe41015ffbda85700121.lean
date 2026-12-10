-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbda85700121
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbda85700121

/-! # 最高人民法院关于办理减刑、假释案件具体应用法律的规定：引用的法律后来修订过，对照当时的版本

本文件 2016-11-14 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》10 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第七十八条第一款", target := .para 78 1 },
   { fromArticle := 18, fromPara := 2, fromItem := 0, piece := 2, text := "第七十八条", target := .article 78 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第二款", target := .para 81 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第八十六条", target := .article 86 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 86 2 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbda85700121.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第78条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a78_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 78 78 = true := by decide +kernel

/-- 第81条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a81_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 81 81 = true := by decide +kernel

/-- 第86条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a86_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 86 86 = true := by decide +kernel

/-- 第70条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a70_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 70 70 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》2 处。本文件公布时施行的是2012-03-14 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条", target := .article 253 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 3, text := "第二百五十四条", target := .article 254 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.skeleton then_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbda85700121.articles then_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 第253条：当时的全文，一字不差就是现行版本的第264条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a253_moved_a264 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 253 264 = true := by decide +kernel

/-- 第253条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a253_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 253 = true := by decide +kernel

/-- 第254条：当时的全文，一字不差就是现行版本的第265条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a254_moved_a265 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 254 265 = true := by decide +kernel

/-- 第254条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a254_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 254 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbda85700121
