-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5df8840b08
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.History.Law.H_npc_gjpc2010
import LeanLawCn.History.Law.H_npc_xss1996

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc5df8840b08

/-! # 最高人民法院关于适用《中华人民共和国国家赔偿法》若干问题的解释（一）：引用的法律后来修订过，对照当时的版本

本文件 2011-02-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国国家赔偿法》5 处。本文件公布时施行的是2010-04-29 公布、2010-12-01 施行的版本（`LeanLawCn.History.Law.H_npc_gjpc2010`）。 -/
def then_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条第三款", target := .para 30 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.History.Law.H_npc_gjpc2010.skeleton then_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5df8840b08.articles then_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 第17条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a17_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 17 17 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a18_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 18 18 = true := by decide +kernel

/-- 第38条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a38_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 38 38 = true := by decide +kernel

/-- 第30条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a30_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 30 30 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》1 处。本文件公布时施行的是1996-03-17 公布、1997-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_xss1996`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 2, piece := 1, text := "第一百九十八条", target := .article 198 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.History.Law.H_npc_xss1996.skeleton then_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5df8840b08.articles then_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 第198条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a198_changed : changedText LeanLawCn.History.Law.H_npc_xss1996.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 198 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc5df8840b08
