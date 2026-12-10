-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac01780077d2291b77
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e757ac01780077d2291b77

/-! # 最高人民法院关于适用《中华人民共和国民法典》有关担保制度的解释：引用其他法律

按目标计一共 21 处。21 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）19 处，都找得到。其中 19 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第五百零四条", target := .article 504 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第五百五十二条", target := .article 552 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第六百九十五条第一款", target := .para 695 1 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 3, text := "第六百九十六条第一款", target := .para 696 1 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 5, text := "第六百九十七条第二款", target := .para 697 2 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 7, text := "第六百九十九条", target := .article 699 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 9, text := "第七百条", target := .article 700 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 11, text := "第七百零一条", target := .article 701 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 13, text := "第七百零二条", target := .article 702 },
   { fromArticle := 26, fromPara := 2, fromItem := 0, piece := 1, text := "第六百八十七条第二款", target := .para 687 2 },
   { fromArticle := 28, fromPara := 2, fromItem := 0, piece := 1, text := "第六百八十七条第二款", target := .para 687 2 },
   { fromArticle := 30, fromPara := 3, fromItem := 0, piece := 2, text := "第四百二十三条", target := .article 423 },
   { fromArticle := 36, fromPara := 2, fromItem := 0, piece := 1, text := "第五百五十二条", target := .article 552 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第四百五十条", target := .article 450 },
   { fromArticle := 64, fromPara := 2, fromItem := 0, piece := 1, text := "第六百四十二条", target := .article 642 },
   { fromArticle := 66, fromPara := 1, fromItem := 0, piece := 1, text := "第七百六十八条", target := .article 768 },
   { fromArticle := 68, fromPara := 3, fromItem := 0, piece := 3, text := "第一百四十六条第二款", target := .para 146 2 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac01780077d2291b77.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 28, fromPara := 1, fromItem := 1, piece := 1, text := "第二百五十七条第三项、第五项", target := .itemOfArticle 257 3 },
   { fromArticle := 28, fromPara := 1, fromItem := 1, piece := 1, text := "第二百五十七条第三项、第五项", target := .itemOfArticle 257 5 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac01780077d2291b77.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e757ac01780077d2291b77
