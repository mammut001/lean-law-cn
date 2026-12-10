-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf62b2a02df
import LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb
import LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818d170bdb018d1b9c1213139f

/-! # 最高人民法院关于审理涉外民商事案件适用国际条约和国际惯例若干问题的解释：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第二百六十八条", target := .article 268 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 引用《中华人民共和国票据法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf62b2a02df`，2004-08-28 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf62b2a02df : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "《中华人民共和国票据法》第九十五条", target := .article 95 }]

/-- 《中华人民共和国票据法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf62b2a02df_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf62b2a02df.skeleton to_D_2c909fdd678bf17901678bf62b2a02df = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf62b2a02df_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.articles to_D_2c909fdd678bf17901678bf62b2a02df = true := by decide +kernel

/-- 引用《中华人民共和国民用航空法》（`LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb`，2026-07-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_7ee5a369049e412bbd1a96a2fef74abb : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "《中华人民共和国民用航空法》第一百八十四条", target := .article 184 }]

/-- 《中华人民共和国民用航空法》现行文本里，这些目标都找得到。 -/
theorem to_D_7ee5a369049e412bbd1a96a2fef74abb_found : unresolved LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb.skeleton to_D_7ee5a369049e412bbd1a96a2fef74abb = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_7ee5a369049e412bbd1a96a2fef74abb_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.articles to_D_7ee5a369049e412bbd1a96a2fef74abb = true := by decide +kernel

/-- 引用《中华人民共和国海上交通安全法》（`LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de`，2021-09-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081817918fa9601792049b58802de : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 7, text := "《中华人民共和国海上交通安全法》第一百二十一条", target := .article 121 }]

/-- 《中华人民共和国海上交通安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817918fa9601792049b58802de_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de.skeleton to_D_ff8081817918fa9601792049b58802de = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817918fa9601792049b58802de_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.articles to_D_ff8081817918fa9601792049b58802de = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818d170bdb018d1b9c1213139f
