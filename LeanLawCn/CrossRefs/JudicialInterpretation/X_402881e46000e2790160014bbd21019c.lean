-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160014bbd21019c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e2790160014bbd21019c

/-! # 最高人民法院关于《中华人民共和国企业破产法》施行时尚未审结的企业破产案件适用法律若干问题的规定：引用其他法律

按目标计一共 20 处。19 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：没认出法律名或条号 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）19 处，都找得到。其中 19 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 1, piece := 1, text := "第七十条第二款", target := .para 70 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 4, piece := 1, text := "第九十五条", target := .article 95 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第四十一条", target := .article 41 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第四十二条", target := .article 42 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 5, text := "第四十三条", target := .article 43 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第四十六条", target := .article 46 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二十一条", target := .article 21 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第五十八条", target := .article 58 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二十一条", target := .article 21 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第四十八条", target := .article 48 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第一款第七项、第十项", target := .item 61 1 7 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第一款第七项、第十项", target := .item 61 1 10 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十二条", target := .article 132 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十三条第三款", target := .para 113 3 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160014bbd21019c.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e2790160014bbd21019c
