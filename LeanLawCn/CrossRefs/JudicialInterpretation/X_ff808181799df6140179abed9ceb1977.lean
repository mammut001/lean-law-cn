-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abed9ceb1977
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179abed9ceb1977

/-! # 最高人民法院关于审理期货纠纷案件若干问题的规定：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第二十八条", target := .article 28 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 5, text := "第三十四条", target := .article 34 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abed9ceb1977.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十二条", target := .article 172 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第五百条第三项", target := .itemOfArticle 500 3 },
   { fromArticle := 44, fromPara := 2, fromItem := 0, piece := 1, text := "第五百六十三条第一款第四项", target := .item 563 1 4 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abed9ceb1977.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179abed9ceb1977
