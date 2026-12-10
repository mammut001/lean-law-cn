-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff80818199614db0019975a126dd3125
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf73ebd064f

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff80818199614db0019975a126dd3125

/-! # 中华人民共和国外国人入境出境管理条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国出境入境管理法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf73ebd064f`，2013-07-01 施行的现行文本）5 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf73ebd064f : List Ref :=
  [{ fromArticle := 29, fromPara := 2, fromItem := 0, piece := 1, text := "第六十条", target := .article 60 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 34, fromPara := 1, fromItem := 4, piece := 1, text := "第二十一条", target := .article 21 },
   { fromArticle := 34, fromPara := 1, fromItem := 4, piece := 3, text := "第三十一条", target := .article 31 }]

/-- 《中华人民共和国出境入境管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf73ebd064f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf73ebd064f.skeleton to_D_2c909fdd678bf17901678bf73ebd064f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf73ebd064f_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff80818199614db0019975a126dd3125.articles to_D_2c909fdd678bf17901678bf73ebd064f = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff80818199614db0019975a126dd3125
