-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000265fe7011e
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff8081818d6a4464018de9f8ab7511e3

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffff950016000265fe7011e

/-! # 最高人民法院关于审理为境外窃取、刺探、收买、非法提供国家秘密、情报案件具体应用法律若干问题的解释：引用其他法律

按目标计一共 8 处。7 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第三百九十八条", target := .article 398 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000265fe7011e.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国保守国家秘密法》（`LeanLawCn.Corpus.Law.D_ff8081818d6a4464018de9f8ab7511e3`，2024-05-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818d6a4464018de9f8ab7511e3 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "《中华人民共和国保守国家秘密法》第二条", target := .article 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第八条", target := .article 8 }]

/-- 《中华人民共和国保守国家秘密法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818d6a4464018de9f8ab7511e3_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818d6a4464018de9f8ab7511e3.skeleton to_D_ff8081818d6a4464018de9f8ab7511e3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818d6a4464018de9f8ab7511e3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000265fe7011e.articles to_D_ff8081818d6a4464018de9f8ab7511e3 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffff950016000265fe7011e
