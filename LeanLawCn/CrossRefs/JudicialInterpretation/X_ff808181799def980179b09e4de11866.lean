-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09e4de11866
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6726303f7

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09e4de11866

/-! # 最高人民法院关于审理涉及农村土地承包经营纠纷调解仲裁案件适用法律若干问题的解释：引用其他法律

按目标计一共 4 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：被引文件不分条 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国农村土地承包经营纠纷调解仲裁法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6726303f7`，2010-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf6726303f7 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 }]

/-- 《中华人民共和国农村土地承包经营纠纷调解仲裁法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf6726303f7_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6726303f7.skeleton to_D_2c909fdd678bf17901678bf6726303f7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf6726303f7_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09e4de11866.articles to_D_2c909fdd678bf17901678bf6726303f7 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第四百八十七条", target := .article 487 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09e4de11866.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09e4de11866
