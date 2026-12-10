-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1612e52172
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1612e52172

/-! # 最高人民法院关于审理技术合同纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 26 处。26 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）23 处，都找得到。其中 23 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第八百四十七条第二款", target := .para 847 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第八百四十七条第二款", target := .para 847 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第八百四十七条第二款", target := .para 847 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第八百四十七条", target := .article 847 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第八百四十八条", target := .article 848 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第八百五十条", target := .article 850 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第八百五十条", target := .article 850 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十三条第一款第（三）项", target := .item 563 1 3 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第五百六十三条第一款第（三）项", target := .item 563 1 3 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第八百五十一条第一款", target := .para 851 1 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第八百五十一条第四款", target := .para 851 4 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第八百五十五条", target := .article 855 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第八百六十一条", target := .article 861 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第八百六十二条", target := .article 862 },
   { fromArticle := 23, fromPara := 2, fromItem := 0, piece := 1, text := "第五百六十三条第一款第（四）项", target := .item 563 1 4 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第八百六十四条", target := .article 864 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第八百七十八条第一款", target := .para 878 1 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第八百七十八条第二款", target := .para 878 2 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第八百八十七条", target := .article 887 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第八百八十七条", target := .article 887 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 1, text := "第三编", target := .book 3 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 3, text := "第三编", target := .book 3 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1612e52172.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第三款", target := .para 10 3 },
   { fromArticle := 45, fromPara := 2, fromItem := 0, piece := 1, text := "第四十七条第二款", target := .para 47 2 },
   { fromArticle := 45, fromPara := 2, fromItem := 0, piece := 3, text := "第三款", target := .para 47 3 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1612e52172.articles to_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1612e52172
