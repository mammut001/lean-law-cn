-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819ff54ab801a0ae8a46022cf8
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7bb6307f3

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819ff54ab801a0ae8a46022cf8

/-! # 快递暂行条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国邮政法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7bb6307f3`，2015-04-24 施行的现行文本）5 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7bb6307f3 : List Ref :=
  [{ fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国邮政法》第五十二条", target := .article 52 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 3, text := "第五十三条", target := .article 53 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国邮政法》第二十四条", target := .article 24 },
   { fromArticle := 48, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国邮政法》第六十一条", target := .article 61 },
   { fromArticle := 48, fromPara := 3, fromItem := 0, piece := 0, text := "《中华人民共和国邮政法》第十一条", target := .article 11 }]

/-- 《中华人民共和国邮政法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7bb6307f3_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7bb6307f3.skeleton to_D_2c909fdd678bf17901678bf7bb6307f3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7bb6307f3_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819ff54ab801a0ae8a46022cf8.articles to_D_2c909fdd678bf17901678bf7bb6307f3 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819ff54ab801a0ae8a46022cf8
