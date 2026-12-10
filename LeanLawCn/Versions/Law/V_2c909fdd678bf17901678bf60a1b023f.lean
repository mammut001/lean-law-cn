-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_npc_mss1991

namespace LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf60a1b023f

/-! # 中华人民共和国海事诉讼特别程序法：引用的法律后来修订过，对照当时的版本

本文件 1999-12-25 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》2 处。本文件公布时施行的是1991-04-09 公布、1991-04-09 施行的版本（`LeanLawCn.History.Law.H_npc_mss1991`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 6, fromPara := 2, fromItem := 1, piece := 1, text := "《中华人民共和国民事诉讼法》第二十九条", target := .article 29 },
   { fromArticle := 6, fromPara := 2, fromItem := 2, piece := 1, text := "《中华人民共和国民事诉讼法》第二十八条", target := .article 28 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss1991.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第29条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a29_same : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 29 29 = true := by decide +kernel

/-- 第28条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a28_same : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 28 28 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf60a1b023f
