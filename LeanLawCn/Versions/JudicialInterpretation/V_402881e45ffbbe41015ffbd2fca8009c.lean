-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd2fca8009c
import LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbd2fca8009c

/-! # 最高人民法院关于审理发生在我国管辖海域相关案件若干问题的规定（二）：引用的法律后来修订过，对照当时的版本

本文件 2016-08-01 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国渔业法》2 处。本文件公布时施行的是2013-12-28 公布、2013-12-28 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703`）。 -/
def then_D_e29e88f12bc041d48b8b9086c4a4ece7 : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四十一条", target := .article 41 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_e29e88f12bc041d48b8b9086c4a4ece7_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.skeleton then_D_e29e88f12bc041d48b8b9086c4a4ece7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_e29e88f12bc041d48b8b9086c4a4ece7_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd2fca8009c.articles then_D_e29e88f12bc041d48b8b9086c4a4ece7 = true := by decide +kernel

/-- 第23条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a23_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 23 = true := by decide +kernel

/-- 第41条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a41_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 41 = true := by decide +kernel

/-- 引用《中华人民共和国刑法》6 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十二条", target := .article 322 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十条", target := .article 340 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十一条第一款", target := .para 341 1 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十一条第一款", target := .para 341 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十一条第一款", target := .para 341 1 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第三百四十一条第一款", target := .para 341 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd2fca8009c.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第322条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a322_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 322 322 = true := by decide +kernel

/-- 第340条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a340_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 340 340 = true := by decide +kernel

/-- 第341条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a341_changed : changedText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 341 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbd2fca8009c
