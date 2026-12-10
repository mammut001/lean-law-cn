-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750aac018e88ecd4826245
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437
import LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081818e750aac018e88ecd4826245

/-! # 最高人民法院关于内地与香港特别行政区法院相互认可和执行民商事案件判决的安排：引用的法律后来修订过，对照当时的版本

本文件 2024-01-25 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国反不正当竞争法》2 处。本文件公布时施行的是2019-04-23 公布、2019-04-23 施行的版本（`LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace`）。 -/
def then_D_ff808181971552b40197b1016efc5437 : List Ref :=
  [{ fromArticle := 11, fromPara := 3, fromItem := 0, piece := 1, text := "《中华人民共和国反不正当竞争法》第六条", target := .article 6 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国反不正当竞争法》第六条", target := .article 6 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181971552b40197b1016efc5437_found : unresolved LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.skeleton then_D_ff808181971552b40197b1016efc5437 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181971552b40197b1016efc5437_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750aac018e88ecd4826245.articles then_D_ff808181971552b40197b1016efc5437 = true := by decide +kernel

/-- 第6条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181971552b40197b1016efc5437_a6_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 6 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081818e750aac018e88ecd4826245
