-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0
import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179b0a7f8d31899

/-! # 最高人民法院关于在民事审判工作中适用《中华人民共和国工会法》若干问题的解释：引用其他法律

按目标计一共 15 处。15 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国工会法》（`LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0`，2022-01-01 施行的现行文本）6 处，都找得到。其中 6 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817f072a2e017f0ae1a7f600f0 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条", target := .article 52 }]

/-- 《中华人民共和国工会法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817f072a2e017f0ae1a7f600f0_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.skeleton to_D_ff8081817f072a2e017f0ae1a7f600f0 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817f072a2e017f0ae1a7f600f0_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles to_D_ff8081817f072a2e017f0ae1a7f600f0 = true := by decide +kernel

/-- 引用《中华人民共和国工会法》（`LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0`，2022-01-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817f072a2e017f0ae1a7f600f0_missing : List Ref :=
  [{ fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第四十二条第一款第（二）项", target := .item 42 1 2 }]

/-- 《中华人民共和国工会法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081817f072a2e017f0ae1a7f600f0_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.skeleton to_D_ff8081817f072a2e017f0ae1a7f600f0_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817f072a2e017f0ae1a7f600f0_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles to_D_ff8081817f072a2e017f0ae1a7f600f0_missing = true := by decide +kernel

/-- 引用《中华人民共和国劳动法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737`，2018-12-29 施行的现行文本）3 处，都找得到。 -/
def to_D_ff8080816f135f46016f20f16ee11737 : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "《中华人民共和国劳动法》第二十五条第（二）项、第（三）项或者第（四）项", target := .itemOfArticle 25 2 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "《中华人民共和国劳动法》第二十五条第（二）项、第（三）项或者第（四）项", target := .itemOfArticle 25 3 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "《中华人民共和国劳动法》第二十五条第（二）项、第（三）项或者第（四）项", target := .itemOfArticle 25 4 }]

/-- 《中华人民共和国劳动法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f20f16ee11737_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737.skeleton to_D_ff8080816f135f46016f20f16ee11737 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f20f16ee11737_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles to_D_ff8080816f135f46016f20f16ee11737 = true := by decide +kernel

/-- 引用《中华人民共和国劳动合同法》（`LeanLawCn.LaborContractLaw`，2013-07-01 施行的现行文本）2 处，都找得到。 -/
def to_LaborContractLaw : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第四十六条", target := .article 46 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第四十七条", target := .article 47 }]

/-- 《中华人民共和国劳动合同法》现行文本里，这些目标都找得到。 -/
theorem to_LaborContractLaw_found : unresolved LeanLawCn.LaborContractLaw.skeleton to_LaborContractLaw = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_LaborContractLaw_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles to_LaborContractLaw = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十八条", target := .article 188 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles to_CivilCode = true := by decide +kernel

/-- 引用《诉讼费用交纳办法》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f`，2006-12-19 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8080816f3e98bd016f41e1395a015f : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "《诉讼费用交纳办法》第十四条", target := .article 14 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "《诉讼费用交纳办法》第十三条", target := .article 13 }]

/-- 《诉讼费用交纳办法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3e98bd016f41e1395a015f_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f.skeleton to_D_ff8080816f3e98bd016f41e1395a015f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3e98bd016f41e1395a015f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles to_D_ff8080816f3e98bd016f41e1395a015f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179b0a7f8d31899
