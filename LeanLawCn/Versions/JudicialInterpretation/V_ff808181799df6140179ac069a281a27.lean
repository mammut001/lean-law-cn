-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac069a281a27
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07
import LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179ac069a281a27

/-! # 最高人民法院关于适用《中华人民共和国公司法》若干问题的规定（二）：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国公司法》8 处。本文件公布时施行的是2018-10-26 公布、2018-10-26 施行的版本（`LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134`）。 -/
def then_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条", target := .article 182 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十五条", target := .article 185 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 3, text := "第八十条", target := .article 80 },
   { fromArticle := 23, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十一条第三款", target := .para 151 3 },
   { fromArticle := 23, fromPara := 3, fromItem := 0, piece := 1, text := "第一百五十一条第三款", target := .para 151 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.skeleton then_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac069a281a27.articles then_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

/-- 第182条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a182_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 182 = true := by decide +kernel

/-- 第183条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a183_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 183 = true := by decide +kernel

/-- 第185条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a185_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 185 = true := by decide +kernel

/-- 第26条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a26_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 26 = true := by decide +kernel

/-- 第80条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a80_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 80 = true := by decide +kernel

/-- 第151条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a151_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f1cc98ad81134.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 151 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179ac069a281a27
