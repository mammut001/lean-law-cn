-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4086afae03c1
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7
import LeanLawCn.History.Law.H_npc_jcj1991

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4086afae03c1

/-! # 中华人民共和国进出境动植物检疫法实施条例：引用的法律后来修订过，对照当时的版本

本文件 1996-12-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国进出境动植物检疫法》5 处。本文件公布时施行的是1991-10-30 公布、1992-04-01 施行的版本（`LeanLawCn.History.Law.H_npc_jcj1991`）。 -/
def then_D_2c909fdd678bf17901678bf6ab3604e7 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第一款", target := .para 5 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第一款", target := .para 5 1 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 43, fromPara := 3, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf6ab3604e7_found : unresolved LeanLawCn.History.Law.H_npc_jcj1991.skeleton then_D_2c909fdd678bf17901678bf6ab3604e7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf6ab3604e7_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4086afae03c1.articles then_D_2c909fdd678bf17901678bf6ab3604e7 = true := by decide +kernel

/-- 第5条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf6ab3604e7_a5_same : sameText LeanLawCn.History.Law.H_npc_jcj1991.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7.articles 5 5 = true := by decide +kernel

/-- 第11条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf6ab3604e7_a11_same : sameText LeanLawCn.History.Law.H_npc_jcj1991.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7.articles 11 11 = true := by decide +kernel

/-- 第29条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf6ab3604e7_a29_same : sameText LeanLawCn.History.Law.H_npc_jcj1991.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7.articles 29 29 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf6ab3604e7_a18_same : sameText LeanLawCn.History.Law.H_npc_jcj1991.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7.articles 18 18 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4086afae03c1
