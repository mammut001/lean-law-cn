-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179abd986f3189b

/-! # 最高人民法院关于审理船舶碰撞纠纷案件若干问题的规定：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）7 处，都找得到。其中 7 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十五条", target := .article 165 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百七十条", target := .article 170 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第八章", target := .chapter 1 8 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第八章", target := .chapter 1 8 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第八章", target := .chapter 1 8 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 2, text := "第四章", target := .chapter 1 4 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十一章", target := .chapter 1 11 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c_missing : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十九条第三款", target := .para 169 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十九条第二款", target := .para 169 2 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找不到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_missing_none : noneResolve LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b.articles to_D_1349e6aadd4947fe83ff811739825d3c_missing = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 8, fromPara := 2, fromItem := 0, piece := 2, text := "第二百八十二条", target := .article 282 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 4, text := "第二百八十三条", target := .article 283 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179abd986f3189b
