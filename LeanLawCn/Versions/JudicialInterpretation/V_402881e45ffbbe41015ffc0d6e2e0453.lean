-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc0d6e2e0453
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811
import LeanLawCn.History.Law.H_npc_bxf2009

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc0d6e2e0453

/-! # 最高人民法院关于适用《中华人民共和国保险法》若干问题的解释（一）：引用的法律后来修订过，对照当时的版本

本文件 2009-09-21 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国保险法》7 处。本文件公布时施行的是2009-02-28 公布、2009-10-01 施行的版本（`LeanLawCn.History.Law.H_npc_bxf2009`）。 -/
def then_D_2c909fdd678bf17901678bf7c4060811 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 1, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 3, text := "第三十二条", target := .article 32 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 5, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 3, piece := 1, text := "第十六条第二款", target := .para 16 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 3, piece := 3, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 4, piece := 1, text := "第四十九条", target := .article 49 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf7c4060811_found : unresolved LeanLawCn.History.Law.H_npc_bxf2009.skeleton then_D_2c909fdd678bf17901678bf7c4060811 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf7c4060811_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc0d6e2e0453.articles then_D_2c909fdd678bf17901678bf7c4060811 = true := by decide +kernel

/-- 第23条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf7c4060811_a23_same : sameText LeanLawCn.History.Law.H_npc_bxf2009.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.articles 23 23 = true := by decide +kernel

/-- 第16条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf7c4060811_a16_same : sameText LeanLawCn.History.Law.H_npc_bxf2009.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.articles 16 16 = true := by decide +kernel

/-- 第32条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf7c4060811_a32_same : sameText LeanLawCn.History.Law.H_npc_bxf2009.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.articles 32 32 = true := by decide +kernel

/-- 第49条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf7c4060811_a49_same : sameText LeanLawCn.History.Law.H_npc_bxf2009.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.articles 49 49 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc0d6e2e0453
