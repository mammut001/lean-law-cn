-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177d837054c61da
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177d837054c61da

/-! # 最高人民法院关于审理食品安全民事纠纷案件适用法律若干问题的解释（一）：引用的法律后来修订过，对照当时的版本

本文件 2020-12-08 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国食品安全法》15 处。本文件公布时施行的是2018-12-29 公布、2018-12-29 施行的版本（`LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9`）。 -/
def then_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第一款", target := .para 148 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十一条", target := .article 131 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十三条第一款", target := .para 123 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第一百二十三条第二款", target := .para 123 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.skeleton then_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177d837054c61da.articles then_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

/-- 第148条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a148_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 148 148 = true := by decide +kernel

/-- 第62条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a62_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 62 62 = true := by decide +kernel

/-- 第131条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a131_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 131 131 = true := by decide +kernel

/-- 第123条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a123_same : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f210c09fa17a9.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 123 123 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177d837054c61da
