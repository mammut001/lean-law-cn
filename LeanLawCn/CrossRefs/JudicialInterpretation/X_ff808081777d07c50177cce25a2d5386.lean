-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cce25a2d5386
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177cce25a2d5386

/-! # 最高人民法院关于证券纠纷代表人诉讼若干问题的规定：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第五十四条", target := .article 54 },
   { fromArticle := 5, fromPara := 1, fromItem := 1, piece := 1, text := "第一百一十九条", target := .article 119 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第五十四条第一款", target := .para 54 1 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cce25a2d5386.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国证券法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6`，2020-03-01 施行的现行文本）4 处，都找得到。 -/
def to_D_ff80808171e9e18101727e32b94d7de6 : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 5, text := "第九十五条第一款", target := .para 95 1 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 7, text := "第二款", target := .para 95 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 9, text := "第九十五条第三款", target := .para 95 3 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 3, text := "第九十五条第二款", target := .para 95 2 }]

/-- 《中华人民共和国证券法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6.skeleton to_D_ff80808171e9e18101727e32b94d7de6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cce25a2d5386.articles to_D_ff80808171e9e18101727e32b94d7de6 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177cce25a2d5386
