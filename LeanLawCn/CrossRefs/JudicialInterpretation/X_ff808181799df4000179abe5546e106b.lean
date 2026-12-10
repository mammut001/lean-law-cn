-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abe5546e106b
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179abe5546e106b

/-! # 最高人民法院关于审理军队、武警部队、政法机关移交、撤销企业和与党政机关脱钩企业相关纠纷案件若干问题的规定：引用其他法律

按目标计一共 4 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 2 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条", target := .article 60 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abe5546e106b.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国企业破产法》第一百一十三条第一款第一项", target := .item 113 1 1 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abe5546e106b.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179abe5546e106b
