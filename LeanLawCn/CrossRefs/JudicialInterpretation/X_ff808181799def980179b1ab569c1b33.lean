-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1ab569c1b33
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b1ab569c1b33

/-! # 最高人民法院关于适用《中华人民共和国民事诉讼法》审判监督程序若干问题的解释：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）9 处，都找得到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第二百条", target := .article 200 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 3, text := "第二百条", target := .article 200 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十一条", target := .article 211 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零七条第一款", target := .para 207 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一百九十八条", target := .article 198 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1ab569c1b33.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条第（五）项", target := .itemOfArticle 200 5 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条第（十二）项", target := .itemOfArticle 200 12 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1ab569c1b33.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b1ab569c1b33
