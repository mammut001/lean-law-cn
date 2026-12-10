-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff80818181cdd7a70181d65a7e48303f

/-! # 最高人民法院关于审理网络消费纠纷案件适用法律若干问题的规定（一）：引用的法律后来修订过，对照当时的版本

本文件 2022-03-01 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国食品安全法》3 处。本文件公布时施行的是2021-04-29 公布、2021-04-29 施行的版本（`LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1`）。 -/
def then_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十一条", target := .article 131 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十一条", target := .article 131 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1.skeleton then_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f.articles then_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

/-- 第131条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a131_same : sameText LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 131 131 = true := by decide +kernel

/-- 第62条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a62_same : sameText LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 62 62 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff80818181cdd7a70181d65a7e48303f
