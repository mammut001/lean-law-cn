-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc
import LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081817b969375017b9b912cd009dc

/-! # 最高人民法院关于适用《中华人民共和国刑事诉讼法》的解释：引用的法律后来修订过，对照当时的版本

本文件 2021-01-26 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》2 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 189, fromPara := 3, fromItem := 0, piece := 1, text := "第一百条至第一百零五条", target := .articleRange 100 105 },
   { fromArticle := 189, fromPara := 3, fromItem := 0, piece := 3, text := "第一百零一条第三款", target := .para 101 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第101条：当时的全文，一字不差就是现行版本的第104条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a101_moved_a104 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 101 104 = true := by decide +kernel

/-- 第101条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a101_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 101 = true := by decide +kernel

/-- 引用《中华人民共和国道路交通安全法》1 处。本文件公布时施行的是2011-04-22 公布、2011-05-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff`）。 -/
def then_D_ff8081817ab231eb017abd617ef70519 : List Ref :=
  [{ fromArticle := 192, fromPara := 3, fromItem := 0, piece := 1, text := "《中华人民共和国道路交通安全法》第七十六条", target := .article 76 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817ab231eb017abd617ef70519_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff.skeleton then_D_ff8081817ab231eb017abd617ef70519 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817ab231eb017abd617ef70519_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles then_D_ff8081817ab231eb017abd617ef70519 = true := by decide +kernel

/-- 第76条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081817ab231eb017abd617ef70519_a76_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff.articles LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519.articles 76 76 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081817b969375017b9b912cd009dc
