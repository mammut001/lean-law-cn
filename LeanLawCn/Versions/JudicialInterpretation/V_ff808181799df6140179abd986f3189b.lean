-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179abd986f3189b

/-! # 最高人民法院关于审理船舶碰撞纠纷案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国海商法》9 处。本文件公布时施行的是1992-11-07 公布、1993-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159`）。 -/
def then_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十五条", target := .article 165 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百七十条", target := .article 170 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第八章", target := .chapter 1 8 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第八章", target := .chapter 1 8 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第八章", target := .chapter 1 8 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十九条第三款", target := .para 169 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十九条第二款", target := .para 169 2 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 2, text := "第四章", target := .chapter 1 4 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十一章", target := .chapter 1 11 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.skeleton then_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b.articles then_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 第165条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a165_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 165 = true := by decide +kernel

/-- 第170条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a170_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 170 = true := by decide +kernel

/-- 第169条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a169_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 169 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》2 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 8, fromPara := 2, fromItem := 0, piece := 2, text := "第二百八十二条", target := .article 282 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 4, text := "第二百八十三条", target := .article 283 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abd986f3189b.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第282条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a282_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 282 = true := by decide +kernel

/-- 第283条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a283_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 283 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179abd986f3189b
