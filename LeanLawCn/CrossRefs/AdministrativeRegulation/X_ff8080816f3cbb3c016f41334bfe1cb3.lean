-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41334bfe1cb3
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8112508ed

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f41334bfe1cb3

/-! # 取水许可和水资源费征收管理条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国水法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8112508ed`，2016-09-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf8112508ed : List Ref :=
  [{ fromArticle := 48, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国水法》第六十九条", target := .article 69 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国水法》第七十条", target := .article 70 }]

/-- 《中华人民共和国水法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf8112508ed_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8112508ed.skeleton to_D_2c909fdd678bf17901678bf8112508ed = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf8112508ed_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41334bfe1cb3.articles to_D_2c909fdd678bf17901678bf8112508ed = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f41334bfe1cb3
