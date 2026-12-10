-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0
import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818198a7eafa0199329bcc11687f

/-! # 最高人民法院关于审理劳动争议案件适用法律问题的解释（二）：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国劳动合同法》（`LeanLawCn.LaborContractLaw`，2013-07-01 施行的现行文本）6 处，都找得到。 -/
def to_LaborContractLaw : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 1, piece := 1, text := "第四十二条", target := .article 42 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第三款", target := .para 14 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第二款第三项", target := .item 14 2 3 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第一款第三项", target := .item 38 1 3 }]

/-- 《中华人民共和国劳动合同法》现行文本里，这些目标都找得到。 -/
theorem to_LaborContractLaw_found : unresolved LeanLawCn.LaborContractLaw.skeleton to_LaborContractLaw = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_LaborContractLaw_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.articles to_LaborContractLaw = true := by decide +kernel

/-- 引用《中华人民共和国劳动合同法实施条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c`，2008-09-18 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f40927caf049c : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 2, piece := 1, text := "第十七条", target := .article 17 }]

/-- 《中华人民共和国劳动合同法实施条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f40927caf049c_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c.skeleton to_D_ff8080816f3cbb3c016f40927caf049c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f40927caf049c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.articles to_D_ff8080816f3cbb3c016f40927caf049c = true := by decide +kernel

/-- 引用《中华人民共和国工会法》（`LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0`，2022-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081817f072a2e017f0ae1a7f600f0 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 3, piece := 1, text := "第十九条", target := .article 19 }]

/-- 《中华人民共和国工会法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817f072a2e017f0ae1a7f600f0_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.skeleton to_D_ff8081817f072a2e017f0ae1a7f600f0 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817f072a2e017f0ae1a7f600f0_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.articles to_D_ff8081817f072a2e017f0ae1a7f600f0 = true := by decide +kernel

/-- 引用《最高人民法院关于审理劳动争议案件适用法律问题的解释（一）》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff80808177e75f88017800739d621b12 : List Ref :=
  [{ fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于审理劳动争议案件适用法律问题的解释（一）》（法释〔2020〕26号）第三十二条第一款", target := .para 32 1 }]

/-- 《最高人民法院关于审理劳动争议案件适用法律问题的解释（一）》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808177e75f88017800739d621b12_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.skeleton to_D_ff80808177e75f88017800739d621b12 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808177e75f88017800739d621b12_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.articles to_D_ff80808177e75f88017800739d621b12 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818198a7eafa0199329bcc11687f
