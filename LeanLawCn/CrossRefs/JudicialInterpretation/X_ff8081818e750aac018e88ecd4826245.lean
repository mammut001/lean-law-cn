-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750aac018e88ecd4826245
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818e750aac018e88ecd4826245

/-! # 最高人民法院关于内地与香港特别行政区法院相互认可和执行民商事案件判决的安排：引用其他法律

按目标计一共 4 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "《中华人民共和国民法典》第一百二十三条第二款第七项", target := .item 123 2 7 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750aac018e88ecd4826245.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国反不正当竞争法》（`LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437`，2025-10-15 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181971552b40197b1016efc5437 : List Ref :=
  [{ fromArticle := 11, fromPara := 3, fromItem := 0, piece := 1, text := "《中华人民共和国反不正当竞争法》第六条", target := .article 6 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国反不正当竞争法》第六条", target := .article 6 }]

/-- 《中华人民共和国反不正当竞争法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181971552b40197b1016efc5437_found : unresolved LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.skeleton to_D_ff808181971552b40197b1016efc5437 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181971552b40197b1016efc5437_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750aac018e88ecd4826245.articles to_D_ff808181971552b40197b1016efc5437 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818e750aac018e88ecd4826245
