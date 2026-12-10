-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b559001b98
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b1b559001b98

/-! # 最高人民法院、最高人民检察院关于检察公益诉讼案件适用法律若干问题的解释：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第五十五条第二款", target := .para 55 2 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b559001b98.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）3 处，都找不到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十九条第二项、第三项、第四项", target := .itemOfArticle 119 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十九条第二项、第三项、第四项", target := .itemOfArticle 119 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十九条第二项、第三项、第四项", target := .itemOfArticle 119 4 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b559001b98.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）7 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条第四款", target := .para 25 4 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第四十九条第二项、第三项、第四项", target := .itemOfArticle 49 2 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第四十九条第二项、第三项、第四项", target := .itemOfArticle 49 3 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第四十九条第二项、第三项、第四项", target := .itemOfArticle 49 4 },
   { fromArticle := 25, fromPara := 1, fromItem := 1, piece := 1, text := "第七十四条", target := .article 74 },
   { fromArticle := 25, fromPara := 1, fromItem := 1, piece := 3, text := "第七十五条", target := .article 75 },
   { fromArticle := 25, fromPara := 1, fromItem := 2, piece := 1, text := "第七十条", target := .article 70 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b559001b98.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b1b559001b98
