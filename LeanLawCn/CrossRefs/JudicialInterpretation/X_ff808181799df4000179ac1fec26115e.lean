-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac1fec26115e
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ac1fec26115e

/-! # 最高人民法院关于适用《中华人民共和国企业破产法》若干问题的规定（二）：引用其他法律

按目标计一共 44 处。44 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）6 处，都找得到。其中 6 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第三百零三条", target := .article 303 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 3, text := "第五百三十八条", target := .article 538 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 5, text := "第五百三十九条", target := .article 539 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 37, fromPara := 2, fromItem := 0, piece := 1, text := "第六百四十一条", target := .article 641 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac1fec26115e.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）36 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零八条", target := .article 108 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条", target := .article 31 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第三十二条", target := .article 32 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条", target := .article 31 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第三十二条", target := .article 32 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第三十一条", target := .article 31 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 3, text := "第三十二条", target := .article 32 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二条第一款", target := .para 2 1 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条", target := .article 31 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十八条", target := .article 128 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 },
   { fromArticle := 21, fromPara := 3, fromItem := 0, piece := 1, text := "第十二条", target := .article 12 },
   { fromArticle := 21, fromPara := 3, fromItem := 0, piece := 3, text := "第一百零八条", target := .article 108 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 3, text := "第十九条", target := .article 19 },
   { fromArticle := 23, fromPara := 2, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第二条第一款", target := .para 2 1 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 3, text := "第三十六条", target := .article 36 },
   { fromArticle := 24, fromPara := 3, fromItem := 0, piece := 5, text := "第一百一十三条第三款", target := .para 113 3 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 39, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 1, text := "第二条第一款", target := .para 2 1 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条", target := .article 40 },
   { fromArticle := 45, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 45, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条", target := .article 40 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第二十一条", target := .article 21 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac1fec26115e.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 47, fromPara := 2, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 47, fromPara := 3, fromItem := 0, piece := 1, text := "第三十七条", target := .article 37 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac1fec26115e.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ac1fec26115e
