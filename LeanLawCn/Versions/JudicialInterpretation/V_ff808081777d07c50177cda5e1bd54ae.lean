-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cda5e1bd54ae
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cda5e1bd54ae

/-! # 最高人民法院关于审理专利授权确权行政案件适用法律若干问题的规定（一）：引用的法律后来修订过，对照当时的版本

本文件 2020-09-10 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国专利法》16 处。本文件公布时施行的是2008-12-27 公布、2009-10-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3`）。 -/
def then_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 3, text := "第二十六条第四款", target := .para 26 4 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第四款", target := .para 26 4 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第四款", target := .para 26 4 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 3, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第三款", target := .para 22 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条第二款", target := .para 27 2 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第一款", target := .para 23 1 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 3, text := "第二十三条第二款", target := .para 23 2 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第一款", target := .para 23 1 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第二款", target := .para 23 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第三款", target := .para 23 3 },
   { fromArticle := 24, fromPara := 1, fromItem := 2, piece := 1, text := "第三十一条第二款", target := .para 31 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.skeleton then_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cda5e1bd54ae.articles then_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 第26条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a26_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 26 26 = true := by decide +kernel

/-- 第22条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a22_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 22 22 = true := by decide +kernel

/-- 第27条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a27_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 27 27 = true := by decide +kernel

/-- 第23条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a23_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 23 23 = true := by decide +kernel

/-- 第9条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a9_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 9 9 = true := by decide +kernel

/-- 第31条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a31_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 31 31 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cda5e1bd54ae
