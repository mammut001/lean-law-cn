-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40db64700798
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40db64700798

/-! # 中华人民共和国食品安全法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2019-10-11 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国食品安全法》28 处。本文件公布时施行的是2018-12-29 公布、2018-12-29 施行的版本（`LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9`）。 -/
def then_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第六十三条", target := .article 63 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 29, fromPara := 2, fromItem := 0, piece := 1, text := "第六十三条第三款", target := .para 63 3 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第八十八条", target := .article 88 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第九十三条", target := .article 93 },
   { fromArticle := 47, fromPara := 2, fromItem := 0, piece := 1, text := "第九十三条", target := .article 93 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "第九十四条第三款", target := .para 94 3 },
   { fromArticle := 57, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零五条", target := .article 105 },
   { fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十条", target := .article 110 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十三条至第一百二十六条", target := .articleRange 123 126 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十二条", target := .article 132 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十五条第一款", target := .para 125 1 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十六条第一款", target := .para 126 1 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十五条第一款", target := .para 125 1 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 3, text := "第一百二十六条", target := .article 126 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 5, text := "第三十三条第一款第五项、第七项", target := .item 33 1 5 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 5, text := "第三十三条第一款第五项、第七项", target := .item 33 1 7 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 7, text := "第一百二十六条第一款", target := .para 126 1 },
   { fromArticle := 71, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十六条第一款", target := .para 126 1 },
   { fromArticle := 73, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条第五款", target := .para 140 5 },
   { fromArticle := 75, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十五条第二款", target := .para 125 2 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 63 2 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十三条", target := .article 123 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十条第一款", target := .para 120 1 },
   { fromArticle := 84, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十五条", target := .article 145 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.skeleton then_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40db64700798.articles then_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

/-- 第63条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a63_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 63 63 = true := by decide +kernel

/-- 第29条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a29_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 29 29 = true := by decide +kernel

/-- 第47条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a47_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 47 47 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a111_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 111 111 = true := by decide +kernel

/-- 第88条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a88_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 88 88 = true := by decide +kernel

/-- 第93条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a93_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 93 93 = true := by decide +kernel

/-- 第94条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a94_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 94 94 = true := by decide +kernel

/-- 第105条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a105_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 105 105 = true := by decide +kernel

/-- 第110条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a110_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 110 110 = true := by decide +kernel

/-- 第132条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a132_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 132 = true := by decide +kernel

/-- 第125条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a125_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 125 125 = true := by decide +kernel

/-- 第126条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a126_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 126 126 = true := by decide +kernel

/-- 第33条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a33_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 33 33 = true := by decide +kernel

/-- 第140条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a140_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 140 140 = true := by decide +kernel

/-- 第123条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a123_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 123 123 = true := by decide +kernel

/-- 第120条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a120_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 120 120 = true := by decide +kernel

/-- 第145条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a145_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 145 145 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40db64700798
