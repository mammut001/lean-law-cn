-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814a8bcb5a91
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818c24e05b018c814a8bcb5a91

/-! # 最高人民法院关于适用《中华人民共和国涉外民事关系法律适用法》若干问题的解释（二）：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国涉外民事关系法律适用法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3`，2011-04-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf714ae05c3 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第一款", target := .para 10 1 }]

/-- 《中华人民共和国涉外民事关系法律适用法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf714ae05c3_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3.skeleton to_D_2c909fdd678bf17901678bf714ae05c3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf714ae05c3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814a8bcb5a91.articles to_D_2c909fdd678bf17901678bf714ae05c3 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818c24e05b018c814a8bcb5a91
