-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09e4de11866
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799def980179b09e4de11866

/-! # 最高人民法院关于审理涉及农村土地承包经营纠纷调解仲裁案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》1 处。本文件公布时施行的是2015-01-30 公布、2015-02-04 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第四百八十七条", target := .article 487 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09e4de11866.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第487条：当时的全文，一字不差就是现行版本的第485条。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a487_moved_a485 : sameText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 487 485 = true := by decide +kernel

/-- 第487条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a487_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 487 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799def980179b09e4de11866
