-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffb5c4c015ffb5f419e0026

/-! # 最高人民法院关于民事审判监督程序严格依法适用指令再审和发回重审若干问题的规定：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条", target := .article 200 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二百条", target := .article 200 },
   { fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "第一百九十八条第二款", target := .para 198 2 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）4 处，都找不到。其中 4 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百条第（四）项、第（五）项或者第（九）项", target := .itemOfArticle 200 4 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百条第（四）项、第（五）项或者第（九）项", target := .itemOfArticle 200 5 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百条第（四）项、第（五）项或者第（九）项", target := .itemOfArticle 200 9 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十条第一款第（四）项", target := .item 170 1 4 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "《关于适用〈中华人民共和国民事诉讼法〉的解释》第二百五十二条", target := .article 252 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffb5c4c015ffb5f419e0026
