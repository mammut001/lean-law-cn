-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159
import LeanLawCn.History.Law.H_ff8081817ab22b8a017abd83bfe30602

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081818d170bdb018d1b9c1213139f

/-! # 最高人民法院关于审理涉外民商事案件适用国际条约和国际惯例若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2023-12-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国海商法》1 处。本文件公布时施行的是1992-11-07 公布、1993-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159`）。 -/
def then_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第二百六十八条", target := .article 268 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.skeleton then_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.articles then_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 第268条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a268_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 268 = true := by decide +kernel

/-- 引用《中华人民共和国民用航空法》1 处。本文件公布时施行的是2021-04-29 公布、2021-04-29 施行的版本（`LeanLawCn.History.Law.H_ff8081817ab22b8a017abd83bfe30602`）。 -/
def then_D_7ee5a369049e412bbd1a96a2fef74abb : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "《中华人民共和国民用航空法》第一百八十四条", target := .article 184 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_7ee5a369049e412bbd1a96a2fef74abb_found : unresolved LeanLawCn.History.Law.H_ff8081817ab22b8a017abd83bfe30602.skeleton then_D_7ee5a369049e412bbd1a96a2fef74abb = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_7ee5a369049e412bbd1a96a2fef74abb_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.articles then_D_7ee5a369049e412bbd1a96a2fef74abb = true := by decide +kernel

/-- 第184条：当时的全文，一字不差就是现行版本的第260条。 -/
theorem D_7ee5a369049e412bbd1a96a2fef74abb_a184_moved_a260 : sameText LeanLawCn.History.Law.H_ff8081817ab22b8a017abd83bfe30602.articles LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb.articles 184 260 = true := by decide +kernel

/-- 第184条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_7ee5a369049e412bbd1a96a2fef74abb_a184_changed : changedText LeanLawCn.History.Law.H_ff8081817ab22b8a017abd83bfe30602.articles LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb.articles 184 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081818d170bdb018d1b9c1213139f
