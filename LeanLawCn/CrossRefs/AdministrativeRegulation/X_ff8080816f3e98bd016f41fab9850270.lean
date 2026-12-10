-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41fab9850270
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8464c09c9

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e98bd016f41fab9850270

/-! # 中华人民共和国红十字标志使用办法：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国红十字会法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8464c09c9`，2017-05-08 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf8464c09c9 : List Ref :=
  [{ fromArticle := 23, fromPara := 2, fromItem := 0, piece := 2, text := "《中华人民共和国红十字会法》第二十七条", target := .article 27 }]

/-- 《中华人民共和国红十字会法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf8464c09c9_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8464c09c9.skeleton to_D_2c909fdd678bf17901678bf8464c09c9 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf8464c09c9_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41fab9850270.articles to_D_2c909fdd678bf17901678bf8464c09c9 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e98bd016f41fab9850270
