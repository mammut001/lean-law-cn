-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7eba9086b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6200302cb

namespace LeanLawCn.CrossRefs.Law.X_2c909fdd678bf17901678bf7eba9086b

/-! # 中华人民共和国商业银行法：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国中国人民银行法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6200302cb`，2004-02-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf6200302cb : List Ref :=
  [{ fromArticle := 62, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国中国人民银行法》第三十二条", target := .article 32 },
   { fromArticle := 62, fromPara := 2, fromItem := 0, piece := 3, text := "第三十四条", target := .article 34 }]

/-- 《中华人民共和国中国人民银行法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf6200302cb_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6200302cb.skeleton to_D_2c909fdd678bf17901678bf6200302cb = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf6200302cb_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7eba9086b.articles to_D_2c909fdd678bf17901678bf6200302cb = true := by decide +kernel

end LeanLawCn.CrossRefs.Law.X_2c909fdd678bf17901678bf7eba9086b
