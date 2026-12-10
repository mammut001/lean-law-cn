-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b96971c017b9bb65eb013bb

/-! # 最高人民法院关于审理申请注册的药品相关的专利权纠纷民事案件适用法律若干问题的规定：引用其他法律

按目标计一共 16 处。16 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）13 处，都找得到。 -/
def to_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第七十六条", target := .article 76 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条", target := .article 67 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第七十五条第二项", target := .itemOfArticle 75 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第十一条", target := .article 11 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb.articles to_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十九条第三项", target := .itemOfArticle 119 3 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b96971c017b9bb65eb013bb
