-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_ff8081817ed766ea017ee6ab99ad1cbc

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff80818181cdceb30181d80b195040af

/-! # 最高人民法院关于第一审知识产权民事、行政案件管辖的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2022-04-20 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》1 处。本文件公布时施行的是2021-12-24 公布、2022-01-01 施行的版本（`LeanLawCn.History.Law.H_ff8081817ed766ea017ee6ab99ad1cbc`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第三十九条第一款", target := .para 39 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_ff8081817ed766ea017ee6ab99ad1cbc.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第39条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a39_same : sameText LeanLawCn.History.Law.H_ff8081817ed766ea017ee6ab99ad1cbc.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 39 39 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff80818181cdceb30181d80b195040af
