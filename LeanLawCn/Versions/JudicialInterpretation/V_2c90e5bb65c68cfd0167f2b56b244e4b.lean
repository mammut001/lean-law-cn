-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf86e5b0a69

namespace LeanLawCn.Versions.JudicialInterpretation.V_2c90e5bb65c68cfd0167f2b56b244e4b

/-! # 最高人民法院关于审理仲裁司法审查案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2017-12-26 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》3 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百三十七条", target := .article 237 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百七十四条", target := .article 274 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 2, text := "《中华人民共和国民事诉讼法》第二百三十七条第二款第六项", target := .item 237 2 6 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第237条：当时的全文，一字不差就是现行版本的第248条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a237_moved_a248 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 237 248 = true := by decide +kernel

/-- 第237条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a237_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 237 = true := by decide +kernel

/-- 第274条：当时的全文，一字不差就是现行版本的第291条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a274_moved_a291 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 274 291 = true := by decide +kernel

/-- 第274条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a274_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 274 = true := by decide +kernel

/-- 引用《中华人民共和国仲裁法》1 处。本文件公布时施行的是2017-09-01 公布、2018-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf86e5b0a69`）。 -/
def then_D_58d7569a322b4eca9b22feaa4f5d7d4f : List Ref :=
  [{ fromArticle := 18, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国仲裁法》第五十八条第一款第六项", target := .item 58 1 6 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_58d7569a322b4eca9b22feaa4f5d7d4f_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf86e5b0a69.skeleton then_D_58d7569a322b4eca9b22feaa4f5d7d4f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_58d7569a322b4eca9b22feaa4f5d7d4f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b.articles then_D_58d7569a322b4eca9b22feaa4f5d7d4f = true := by decide +kernel

/-- 第58条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a58_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf86e5b0a69.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 58 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_2c90e5bb65c68cfd0167f2b56b244e4b
