-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac01780077d2291b77

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818c24e05b018c814e6de45ab5

/-! # 最高人民法院关于适用《中华人民共和国民法典》合同编通则若干问题的解释：引用其他法律

按目标计一共 53 处。53 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）48 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十二条第一款", target := .para 142 1 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第四百六十六条第一款", target := .para 466 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 3, text := "第五百一十条", target := .article 510 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 5, text := "第五百一十一条", target := .article 511 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第四百九十六条第一款", target := .para 496 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四百九十六条第二款", target := .para 496 2 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第四百九十六条第二款", target := .para 496 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十一条", target := .article 151 },
   { fromArticle := 12, fromPara := 4, fromItem := 0, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十三条第一款", target := .para 153 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 3, text := "第五百零二条第二款", target := .para 502 2 },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 3, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十三条第一款", target := .para 153 1 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十三条第二款", target := .para 153 2 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 2, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 3, text := "第五百零四条", target := .article 504 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第一百七十二条", target := .article 172 },
   { fromArticle := 22, fromPara := 4, fromItem := 0, piece := 3, text := "第五百零四条", target := .article 504 },
   { fromArticle := 22, fromPara := 4, fromItem := 0, piece := 5, text := "第一百七十二条", target := .article 172 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第五百二十二条第二款", target := .para 522 2 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第五百二十四条第一款", target := .para 524 1 },
   { fromArticle := 31, fromPara := 2, fromItem := 0, piece := 1, text := "第五百二十五条", target := .article 525 },
   { fromArticle := 31, fromPara := 3, fromItem := 0, piece := 1, text := "第五百二十六条", target := .article 526 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十三条第一款", target := .para 533 1 },
   { fromArticle := 32, fromPara := 2, fromItem := 0, piece := 1, text := "第五百三十三条第一款", target := .para 533 1 },
   { fromArticle := 32, fromPara := 3, fromItem := 0, piece := 1, text := "第五百三十三条", target := .article 533 },
   { fromArticle := 32, fromPara := 4, fromItem := 0, piece := 1, text := "第五百三十三条", target := .article 533 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十五条", target := .article 535 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十五条第一款", target := .para 535 1 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十五条", target := .article 535 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十九条", target := .article 539 },
   { fromArticle := 43, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十九条", target := .article 539 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十八条", target := .article 538 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 3, text := "第五百三十九条", target := .article 539 },
   { fromArticle := 45, fromPara := 2, fromItem := 0, piece := 1, text := "第五百四十条", target := .article 540 },
   { fromArticle := 52, fromPara := 3, fromItem := 0, piece := 2, text := "第五百六十六条", target := .article 566 },
   { fromArticle := 52, fromPara := 3, fromItem := 0, piece := 4, text := "第五百六十七条", target := .article 567 },
   { fromArticle := 55, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十八条", target := .article 568 },
   { fromArticle := 56, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十条", target := .article 560 },
   { fromArticle := 56, fromPara := 2, fromItem := 0, piece := 1, text := "第五百六十一条", target := .article 561 },
   { fromArticle := 59, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十条第二款", target := .para 580 2 },
   { fromArticle := 60, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十四条", target := .article 584 },
   { fromArticle := 63, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十四条", target := .article 584 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十四条", target := .article 584 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十七条", target := .article 587 },
   { fromArticle := 67, fromPara := 2, fromItem := 0, piece := 1, text := "第五百八十七条", target := .article 587 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5.articles to_CivilCode = true := by decide +kernel

/-- 引用《最高人民法院关于民事诉讼证据的若干规定》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded`，2020-05-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff808081777d0c940177ccd29d894ded : List Ref :=
  [{ fromArticle := 3, fromPara := 3, fromItem := 0, piece := 1, text := "《最高人民法院关于民事诉讼证据的若干规定》第五十三条", target := .article 53 }]

/-- 《最高人民法院关于民事诉讼证据的若干规定》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081777d0c940177ccd29d894ded_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.skeleton to_D_ff808081777d0c940177ccd29d894ded = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081777d0c940177ccd29d894ded_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5.articles to_D_ff808081777d0c940177ccd29d894ded = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民法典》有关担保制度的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac01780077d2291b77`，2021-01-01 施行的现行文本）4 处，都找得到。 -/
def to_D_ff80808177e757ac01780077d2291b77 : List Ref :=
  [{ fromArticle := 28, fromPara := 3, fromItem := 0, piece := 3, text := "《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》第六十八条", target := .article 68 },
   { fromArticle := 30, fromPara := 3, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》第十三条", target := .article 13 },
   { fromArticle := 30, fromPara := 3, fromItem := 0, piece := 3, text := "第十四条", target := .article 14 },
   { fromArticle := 30, fromPara := 3, fromItem := 0, piece := 5, text := "第十八条第二款", target := .para 18 2 }]

/-- 《最高人民法院关于适用《中华人民共和国民法典》有关担保制度的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808177e757ac01780077d2291b77_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac01780077d2291b77.skeleton to_D_ff80808177e757ac01780077d2291b77 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808177e757ac01780077d2291b77_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5.articles to_D_ff80808177e757ac01780077d2291b77 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818c24e05b018c814e6de45ab5
