-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5df8840b08
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc5df8840b08

/-! # 最高人民法院关于适用《中华人民共和国国家赔偿法》若干问题的解释（一）：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国国家赔偿法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f`，2013-01-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条第三款", target := .para 30 3 }]

/-- 《中华人民共和国国家赔偿法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.skeleton to_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5df8840b08.articles to_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 2, piece := 1, text := "第一百九十八条", target := .article 198 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5df8840b08.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc5df8840b08
