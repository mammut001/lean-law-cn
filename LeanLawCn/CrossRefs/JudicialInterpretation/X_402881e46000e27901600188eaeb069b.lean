-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e27901600188eaeb069b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7105c05af

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e27901600188eaeb069b

/-! # 最高人民法院关于人民调解协议司法确认程序的若干规定：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国人民调解法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7105c05af`，2011-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7105c05af : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国人民调解法》第三十三条", target := .article 33 }]

/-- 《中华人民共和国人民调解法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7105c05af_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7105c05af.skeleton to_D_2c909fdd678bf17901678bf7105c05af = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7105c05af_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e27901600188eaeb069b.articles to_D_2c909fdd678bf17901678bf7105c05af = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e27901600188eaeb069b
