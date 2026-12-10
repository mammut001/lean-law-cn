-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad19687b21c1
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179ad19687b21c1

/-! # 最高人民法院关于审理侵害植物新品种权纠纷案件具体应用法律问题的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国种子法》1 处。本文件公布时施行的是2015-11-04 公布、2016-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875`）。 -/
def then_D_ff8081817f072a2e017f0b66fb640166 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第七十三条", target := .article 73 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817f072a2e017f0b66fb640166_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875.skeleton then_D_ff8081817f072a2e017f0b66fb640166 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817f072a2e017f0b66fb640166_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad19687b21c1.articles then_D_ff8081817f072a2e017f0b66fb640166 = true := by decide +kernel

/-- 第73条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817f072a2e017f0b66fb640166_a73_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7f2330875.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166.articles 73 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179ad19687b21c1
