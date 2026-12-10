-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bcb4901a23ac872793e08
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64d550393

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181a22bcb4901a23ac872793e08

/-! # 戒毒条例：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国禁毒法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64d550393`，2008-06-01 施行的现行文本）4 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf64d550393 : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国禁毒法》第三十八条第一款", target := .para 38 1 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国禁毒法》第三十九条第一款", target := .para 39 1 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国禁毒法》第四十七条第二款", target := .para 47 2 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 47 3 }]

/-- 《中华人民共和国禁毒法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf64d550393_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64d550393.skeleton to_D_2c909fdd678bf17901678bf64d550393 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf64d550393_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bcb4901a23ac872793e08.articles to_D_2c909fdd678bf17901678bf64d550393 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181a22bcb4901a23ac872793e08
