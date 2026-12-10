-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.JudicialInterpretation.H_ff808181799def980179b1a97b5b1b31
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081817b96971c017b9bbbb82913ea

/-! # 最高人民法院关于审理使用人脸识别技术处理个人信息相关民事案件适用法律若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2021-07-27 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》2 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第五十五条", target := .article 55 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第64条：当时的全文，一字不差就是现行版本的第67条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a64_moved_a67 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 64 67 = true := by decide +kernel

/-- 第64条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a64_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 64 = true := by decide +kernel

/-- 第55条：当时的全文，一字不差就是现行版本的第58条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a55_moved_a58 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 55 58 = true := by decide +kernel

/-- 第55条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a55_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 55 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》2 处。本文件公布时施行的是2020-12-29 公布、2021-01-01 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_ff808181799def980179b1a97b5b1b31`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十条", target := .article 90 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第九十一条", target := .article 91 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_ff808181799def980179b1a97b5b1b31.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第90条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a90_same : sameText LeanLawCn.History.JudicialInterpretation.H_ff808181799def980179b1a97b5b1b31.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 90 90 = true := by decide +kernel

/-- 第91条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a91_changed : changedText LeanLawCn.History.JudicialInterpretation.H_ff808181799def980179b1a97b5b1b31.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 91 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081817b96971c017b9bbbb82913ea
