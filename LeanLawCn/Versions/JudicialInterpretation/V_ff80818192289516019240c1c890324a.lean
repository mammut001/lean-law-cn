-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff80818192289516019240c1c890324a

/-! # 最高人民法院关于审理食品药品惩罚性赔偿纠纷案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2024-08-21 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国食品安全法》11 处。本文件公布时施行的是2021-04-29 公布、2021-04-29 施行的版本（`LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1`）。 -/
def then_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 1, piece := 1, text := "第一百五十条", target := .article 150 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1.skeleton then_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.articles then_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

/-- 第148条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a148_same : sameText LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 148 148 = true := by decide +kernel

/-- 第150条：当时的版本和现行版本全文一字不差。 -/
theorem D_7b5a76d0461745a08d3f964916b87ef3_a150_same : sameText LeanLawCn.History.Law.H_ff8081817ab22e0c017abd8d85a205f1.articles LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.articles 150 150 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff80818192289516019240c1c890324a
