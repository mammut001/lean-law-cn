-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc92022a0fd4
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_npc_xss1996
import LeanLawCn.History.Law.H_xingfa19991225

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc92022a0fd4

/-! # 最高人民法院关于审理拐卖妇女案件适用法律有关问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2000-01-03 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》2 处。本文件公布时施行的是1999-12-25 公布、1999-12-25 施行的版本（`LeanLawCn.History.Law.H_xingfa19991225`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十条", target := .article 240 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19991225.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc92022a0fd4.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第240条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a240_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 240 240 = true := by decide +kernel

/-- 第6条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a6_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 6 6 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》1 处。本文件公布时施行的是1996-03-17 公布、1997-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_xss1996`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十八条第二款", target := .para 128 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.History.Law.H_npc_xss1996.skeleton then_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc92022a0fd4.articles then_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 第128条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a128_changed : changedText LeanLawCn.History.Law.H_npc_xss1996.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 128 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc92022a0fd4
