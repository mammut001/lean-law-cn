-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3d4bf207b7
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.History.Law.H_npc_xzss1989

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc3d4bf207b7

/-! # 最高人民法院关于行政诉讼撤诉若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2008-01-14 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国行政诉讼法》1 处。本文件公布时施行的是1989-04-04 公布、1990-10-01 施行的版本（`LeanLawCn.History.Law.H_npc_xzss1989`）。 -/
def then_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第五十一条", target := .article 51 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.History.Law.H_npc_xzss1989.skeleton then_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3d4bf207b7.articles then_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 第51条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf858550a0f_a51_changed : changedText LeanLawCn.History.Law.H_npc_xzss1989.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.articles 51 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc3d4bf207b7
