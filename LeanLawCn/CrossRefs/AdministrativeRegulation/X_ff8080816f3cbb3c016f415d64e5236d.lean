-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f415d64e5236d
import LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf59eb80037

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f415d64e5236d

/-! # 高等教育自学考试暂行条例：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国宪法（1982年）》（`LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf59eb80037`，1982-12-04 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf59eb80037 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 }]

/-- 《中华人民共和国宪法（1982年）》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf59eb80037_found : unresolved LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf59eb80037.skeleton to_D_2c909fdd678bf17901678bf59eb80037 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf59eb80037_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f415d64e5236d.articles to_D_2c909fdd678bf17901678bf59eb80037 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f415d64e5236d
