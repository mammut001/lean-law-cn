-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad19687b21c1
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad19687b21c1

/-! # 最高人民法院关于审理侵害植物新品种权纠纷案件具体应用法律问题的若干规定：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十九条", target := .article 179 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百八十五条", target := .article 1185 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad19687b21c1.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国种子法》（`LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166`，2022-03-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817f072a2e017f0b66fb640166 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第七十三条", target := .article 73 }]

/-- 《中华人民共和国种子法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817f072a2e017f0b66fb640166_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166.skeleton to_D_ff8081817f072a2e017f0b66fb640166 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817f072a2e017f0b66fb640166_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad19687b21c1.articles to_D_ff8081817f072a2e017f0b66fb640166 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad19687b21c1
