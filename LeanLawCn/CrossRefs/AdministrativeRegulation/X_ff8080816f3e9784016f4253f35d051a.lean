-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f4253f35d051a
import LeanLawCn.Corpus.Law.D_ff8081817b637904017b63a8db4f001b

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f4253f35d051a

/-! # 民兵工作条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国兵役法》（`LeanLawCn.Corpus.Law.D_ff8081817b637904017b63a8db4f001b`，2021-10-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817b637904017b63a8db4f001b : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国兵役法》第三十七条", target := .article 37 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国兵役法》第三十七条", target := .article 37 }]

/-- 《中华人民共和国兵役法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817b637904017b63a8db4f001b_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817b637904017b63a8db4f001b.skeleton to_D_ff8081817b637904017b63a8db4f001b = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817b637904017b63a8db4f001b_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f4253f35d051a.articles to_D_ff8081817b637904017b63a8db4f001b = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f4253f35d051a
