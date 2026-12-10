-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7f9d60889
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818364d90301837cd35c6538e5

/-! # 最高人民法院关于办理人身安全保护令案件适用法律若干问题的规定：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国反家庭暴力法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7f9d60889`，2016-03-01 施行的现行文本）4 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7f9d60889 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条", target := .article 37 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条第四项", target := .itemOfArticle 29 4 }]

/-- 《中华人民共和国反家庭暴力法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7f9d60889_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7f9d60889.skeleton to_D_2c909fdd678bf17901678bf7f9d60889 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7f9d60889_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.articles to_D_2c909fdd678bf17901678bf7f9d60889 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）3 处，都找得到。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十四条第一款", target := .para 94 1 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条", target := .article 96 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百零八条", target := .article 108 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十七条第七项", target := .itemOfArticle 127 7 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国刑法》第三百一十三条", target := .article 313 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818364d90301837cd35c6538e5
