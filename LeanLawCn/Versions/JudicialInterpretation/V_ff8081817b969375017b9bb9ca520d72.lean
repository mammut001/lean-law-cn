-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081817b969375017b9bb9ca520d72

/-! # 最高人民法院关于审理侵害植物新品种权纠纷案件具体应用法律问题的若干规定（二）：引用的法律后来修订过，对照当时的版本

本文件 2021-07-05 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》1 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第111条：当时的全文，一字不差就是现行版本的第114条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_moved_a114 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 114 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 = true := by decide +kernel

/-- 引用《中华人民共和国种子法》3 处。本文件公布时施行的是2015-11-04 公布、2016-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875`）。 -/
def then_D_ff8081817f072a2e017f0b66fb640166 : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 5, piece := 1, text := "第七十七条第一款第一项、第二项、第四项", target := .item 77 1 1 },
   { fromArticle := 17, fromPara := 1, fromItem := 5, piece := 1, text := "第七十七条第一款第一项、第二项、第四项", target := .item 77 1 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 5, piece := 1, text := "第七十七条第一款第一项、第二项、第四项", target := .item 77 1 4 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817f072a2e017f0b66fb640166_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875.skeleton then_D_ff8081817f072a2e017f0b66fb640166 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817f072a2e017f0b66fb640166_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72.articles then_D_ff8081817f072a2e017f0b66fb640166 = true := by decide +kernel

/-- 第77条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817f072a2e017f0b66fb640166_a77_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166.articles 77 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081817b969375017b9bb9ca520d72
