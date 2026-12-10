-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159
import LeanLawCn.History.Law.H_npc_mss1991

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e279016001ad832908ed

/-! # 最高人民法院关于适用《中华人民共和国海事诉讼特别程序法》若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2003-01-06 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》5 处。本文件公布时施行的是1991-04-09 公布、1991-04-09 施行的版本（`LeanLawCn.History.Law.H_npc_mss1991`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五章", target := .chapter 4 25 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第二十五章", target := .chapter 4 25 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 3, text := "第二百六十八条", target := .article 268 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 5, text := "第二百六十九条", target := .article 269 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss1991.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第32条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a32_same : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 32 32 = true := by decide +kernel

/-- 第268条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a268_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 268 = true := by decide +kernel

/-- 第269条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a269_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 269 = true := by decide +kernel

/-- 引用《中华人民共和国海商法》2 处。本文件公布时施行的是1992-11-07 公布、1993-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159`）。 -/
def then_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第八十八条", target := .article 88 },
   { fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第一百七十条", target := .article 170 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.skeleton then_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed.articles then_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 第88条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a88_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 88 = true := by decide +kernel

/-- 第170条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a170_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 170 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e279016001ad832908ed
