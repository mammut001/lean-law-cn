-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb0af7054f8
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3
import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177cdb0af7054f8

/-! # 最高人民法院关于审理涉船员纠纷案件若干问题的规定：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第二十八条", target := .article 28 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第二十八条", target := .article 28 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb0af7054f8.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 引用《中华人民共和国劳动合同法》（`LeanLawCn.LaborContractLaw`，2013-07-01 施行的现行文本）1 处，都找得到。 -/
def to_LaborContractLaw : List Ref :=
  [{ fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国劳动合同法》第八十二条", target := .article 82 }]

/-- 《中华人民共和国劳动合同法》现行文本里，这些目标都找得到。 -/
theorem to_LaborContractLaw_found : unresolved LeanLawCn.LaborContractLaw.skeleton to_LaborContractLaw = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_LaborContractLaw_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb0af7054f8.articles to_LaborContractLaw = true := by decide +kernel

/-- 引用《中华人民共和国涉外民事关系法律适用法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3`，2011-04-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf714ae05c3 : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国涉外民事关系法律适用法》第四十三条", target := .article 43 }]

/-- 《中华人民共和国涉外民事关系法律适用法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf714ae05c3_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3.skeleton to_D_2c909fdd678bf17901678bf714ae05c3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf714ae05c3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb0af7054f8.articles to_D_2c909fdd678bf17901678bf714ae05c3 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177cdb0af7054f8
