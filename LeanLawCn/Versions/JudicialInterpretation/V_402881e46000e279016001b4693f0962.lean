-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001b4693f0962
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_npc_mss1991
import LeanLawCn.History.Law.H_npc_zcf1994

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e279016001b4693f0962

/-! # 最高人民法院关于适用《中华人民共和国仲裁法》若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2006-08-23 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国仲裁法》11 处。本文件公布时施行的是1994-08-31 公布、1995-09-01 施行的版本（`LeanLawCn.History.Law.H_npc_zcf1994`）。 -/
def then_D_58d7569a322b4eca9b22feaa4f5d7d4f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第二款", target := .para 20 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条第一款", target := .para 19 1 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第二款", target := .para 20 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第五十八条第一款第一项", target := .item 58 1 1 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 27, fromPara := 2, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_58d7569a322b4eca9b22feaa4f5d7d4f_found : unresolved LeanLawCn.History.Law.H_npc_zcf1994.skeleton then_D_58d7569a322b4eca9b22feaa4f5d7d4f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_58d7569a322b4eca9b22feaa4f5d7d4f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001b4693f0962.articles then_D_58d7569a322b4eca9b22feaa4f5d7d4f = true := by decide +kernel

/-- 第16条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a16_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 16 = true := by decide +kernel

/-- 第20条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a20_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 20 = true := by decide +kernel

/-- 第19条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a19_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 19 = true := by decide +kernel

/-- 第26条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a26_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 26 = true := by decide +kernel

/-- 第58条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a58_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 58 = true := by decide +kernel

/-- 第61条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a61_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 61 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》3 处。本文件公布时施行的是1991-04-09 公布、1991-04-09 施行的版本（`LeanLawCn.History.Law.H_npc_mss1991`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 0, piece := 3, text := "第二百六十条", target := .article 260 },
   { fromArticle := 27, fromPara := 2, fromItem := 0, piece := 3, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 27, fromPara := 2, fromItem := 0, piece := 5, text := "第二百六十条", target := .article 260 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss1991.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001b4693f0962.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第260条：当时的全文，一字不差就是现行版本的第291条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a260_moved_a291 : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 260 291 = true := by decide +kernel

/-- 第260条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a260_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 260 = true := by decide +kernel

/-- 第217条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a217_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 217 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e279016001b4693f0962
