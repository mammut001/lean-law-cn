-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503
import LeanLawCn.History.Law.H_npc_lff2000
import LeanLawCn.History.Law.H_npc_xzss1989

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc55498c0a3e

/-! # 最高人民法院关于审理国际贸易行政案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2002-08-27 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国行政诉讼法》3 处。本文件公布时施行的是1989-04-04 公布、1990-10-01 施行的版本（`LeanLawCn.History.Law.H_npc_xzss1989`）。 -/
def then_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条第一款", target := .para 52 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条第一款", target := .para 53 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条第二款", target := .para 71 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.History.Law.H_npc_xzss1989.skeleton then_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e.articles then_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 第52条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf858550a0f_a52_changed : changedText LeanLawCn.History.Law.H_npc_xzss1989.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.articles 52 = true := by decide +kernel

/-- 第53条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf858550a0f_a53_changed : changedText LeanLawCn.History.Law.H_npc_xzss1989.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.articles 53 = true := by decide +kernel

/-- 第71条：当时的全文，一字不差就是现行版本的第99条。 -/
theorem D_2c909fdd678bf17901678bf858550a0f_a71_moved_a99 : sameText LeanLawCn.History.Law.H_npc_xzss1989.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.articles 71 99 = true := by decide +kernel

/-- 第71条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf858550a0f_a71_changed : changedText LeanLawCn.History.Law.H_npc_xzss1989.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.articles 71 = true := by decide +kernel

/-- 引用《中华人民共和国立法法》5 处。本文件公布时施行的是2000-03-15 公布、2000-07-01 施行的版本（`LeanLawCn.History.Law.H_npc_lff2000`）。 -/
def then_D_ff808181865edc140186d9d6f1cb2503 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 5, text := "第二款", target := .para 63 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第七十一条", target := .article 71 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 5, text := "第七十二条", target := .article 72 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 7, text := "第七十三条", target := .article 73 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181865edc140186d9d6f1cb2503_found : unresolved LeanLawCn.History.Law.H_npc_lff2000.skeleton then_D_ff808181865edc140186d9d6f1cb2503 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181865edc140186d9d6f1cb2503_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e.articles then_D_ff808181865edc140186d9d6f1cb2503 = true := by decide +kernel

/-- 第63条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181865edc140186d9d6f1cb2503_a63_changed : changedText LeanLawCn.History.Law.H_npc_lff2000.articles LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.articles 63 = true := by decide +kernel

/-- 第71条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181865edc140186d9d6f1cb2503_a71_changed : changedText LeanLawCn.History.Law.H_npc_lff2000.articles LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.articles 71 = true := by decide +kernel

/-- 第72条：当时的全文，一字不差就是现行版本的第92条。 -/
theorem D_ff808181865edc140186d9d6f1cb2503_a72_moved_a92 : sameText LeanLawCn.History.Law.H_npc_lff2000.articles LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.articles 72 92 = true := by decide +kernel

/-- 第72条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181865edc140186d9d6f1cb2503_a72_changed : changedText LeanLawCn.History.Law.H_npc_lff2000.articles LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.articles 72 = true := by decide +kernel

/-- 第73条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181865edc140186d9d6f1cb2503_a73_changed : changedText LeanLawCn.History.Law.H_npc_lff2000.articles LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.articles 73 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc55498c0a3e
