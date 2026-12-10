-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc2f598706ad
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.History.Law.H_npc_gjpc2010

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc2f598706ad

/-! # 最高人民法院关于国家赔偿案件立案工作的规定：引用的法律后来修订过，对照当时的版本

本文件 2012-01-13 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国国家赔偿法》13 处。本文件公布时施行的是2010-04-29 公布、2010-12-01 施行的版本（`LeanLawCn.History.Law.H_npc_gjpc2010`）。 -/
def then_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第二十一条", target := .article 21 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 7, text := "第三十八条", target := .article 38 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第二十五条", target := .article 25 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条", target := .article 12 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二十五条", target := .article 25 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.History.Law.H_npc_gjpc2010.skeleton then_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc2f598706ad.articles then_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 第17条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a17_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 17 17 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a18_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 18 18 = true := by decide +kernel

/-- 第21条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a21_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 21 21 = true := by decide +kernel

/-- 第38条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a38_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 38 38 = true := by decide +kernel

/-- 第24条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a24_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 24 24 = true := by decide +kernel

/-- 第25条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a25_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 25 25 = true := by decide +kernel

/-- 第12条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a12_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 12 12 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc2f598706ad
