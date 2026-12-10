-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09c45801846
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d0c940177b849e10d2bd1

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09c45801846

/-! # 最高人民法院关于审理商品房买卖合同纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 3 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十三条", target := .article 563 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09c45801846.articles to_CivilCode = true := by decide +kernel

/-- 引用《城市房地产开发经营管理条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d0c940177b849e10d2bd1`，2020-11-29 施行的现行文本）1 处，都找得到。 -/
def to_D_ff808081777d0c940177b849e10d2bd1 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "《城市房地产开发经营管理条例》第三十二条", target := .article 32 }]

/-- 《城市房地产开发经营管理条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081777d0c940177b849e10d2bd1_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d0c940177b849e10d2bd1.skeleton to_D_ff808081777d0c940177b849e10d2bd1 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081777d0c940177b849e10d2bd1_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09c45801846.articles to_D_ff808081777d0c940177b849e10d2bd1 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09c45801846
