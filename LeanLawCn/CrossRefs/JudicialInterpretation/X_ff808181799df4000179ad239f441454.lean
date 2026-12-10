-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f404be4af02ad
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ad239f441454

/-! # 最高人民法院关于审理著作权民事纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 22 处。22 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国著作权法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557`，2021-06-01 施行的现行文本）13 处，都找得到。其中 13 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第四十八条", target := .article 48 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第（一）项", target := .itemOfArticle 10 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二十一条第一款", target := .para 21 1 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第二十一条第二款", target := .para 21 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条第三款", target := .para 11 3 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第（二）项", target := .itemOfArticle 5 2 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 3, text := "第四十八条", target := .article 48 },
   { fromArticle := 20, fromPara := 2, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第二款", target := .para 49 2 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第一款", target := .para 49 1 }]

/-- 《中华人民共和国著作权法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.skeleton to_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454.articles to_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

/-- 引用《中华人民共和国著作权法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557`，2021-06-01 施行的现行文本）4 处，都找不到。其中 4 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4766bab1557_missing : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条第二款", target := .para 15 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第（十）项", target := .itemOfArticle 22 10 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条第（一）项", target := .itemOfArticle 48 1 }]

/-- 《中华人民共和国著作权法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.skeleton to_D_ff808081752b7d430175e4766bab1557_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454.articles to_D_ff808081752b7d430175e4766bab1557_missing = true := by decide +kernel

/-- 引用《计算机软件保护条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f404be4af02ad`，2013-01-30 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f404be4af02ad : List Ref :=
  [{ fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "《计算机软件保护条例》第二十四条第（一）项", target := .itemOfArticle 24 1 }]

/-- 《计算机软件保护条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f404be4af02ad_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f404be4af02ad.skeleton to_D_ff8080816f3cbb3c016f404be4af02ad = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f404be4af02ad_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454.articles to_D_ff8080816f3cbb3c016f404be4af02ad = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）4 处，都找得到。其中 4 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第四百九十条", target := .article 490 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十六条", target := .article 186 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百八十四条", target := .article 1184 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ad239f441454
