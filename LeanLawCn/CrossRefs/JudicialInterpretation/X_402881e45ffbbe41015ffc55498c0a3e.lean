-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc55498c0a3e

/-! # 最高人民法院关于审理国际贸易行政案件若干问题的规定：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条第一款", target := .para 52 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条第一款", target := .para 53 1 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf858550a0f_missing : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条第二款", target := .para 71 2 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_missing_none : noneResolve LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e.articles to_D_2c909fdd678bf17901678bf858550a0f_missing = true := by decide +kernel

/-- 引用《中华人民共和国立法法》（`LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503`，2023-03-15 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181865edc140186d9d6f1cb2503 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 5, text := "第二款", target := .para 63 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第七十一条", target := .article 71 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 5, text := "第七十二条", target := .article 72 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 7, text := "第七十三条", target := .article 73 }]

/-- 《中华人民共和国立法法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181865edc140186d9d6f1cb2503_found : unresolved LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.skeleton to_D_ff808181865edc140186d9d6f1cb2503 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181865edc140186d9d6f1cb2503_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc55498c0a3e.articles to_D_ff808181865edc140186d9d6f1cb2503 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc55498c0a3e
