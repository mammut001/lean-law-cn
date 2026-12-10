-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc88fce00ed9
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19981229

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc88fce00ed9

/-! # 最高人民法院关于审理倒卖车票刑事案件有关问题的解释：引用的法律后来修订过，对照当时的版本

本文件 1999-09-06 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》1 处。本文件公布时施行的是1998-12-29 公布、1998-12-29 施行的版本（`LeanLawCn.History.Law.H_xingfa19981229`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十七条第二款", target := .para 227 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19981229.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc88fce00ed9.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第227条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a227_same : sameText LeanLawCn.History.Law.H_xingfa19981229.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 227 227 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc88fce00ed9
