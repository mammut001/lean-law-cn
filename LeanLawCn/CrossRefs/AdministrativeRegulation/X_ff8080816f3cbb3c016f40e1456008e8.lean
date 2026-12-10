-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e1456008e8
import LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40e1456008e8

/-! # 中华人民共和国陆生野生动物保护实施条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国野生动物保护法》（`LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690`，2023-05-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818185567186018562ddd6a70690 : List Ref :=
  [{ fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十二条", target := .article 32 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十三条", target := .article 33 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十四条", target := .article 34 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十七条", target := .article 37 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 3, text := "《野生动物保护法》第三十七条", target := .article 37 }]

/-- 《中华人民共和国野生动物保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818185567186018562ddd6a70690_found : unresolved LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690.skeleton to_D_ff80818185567186018562ddd6a70690 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818185567186018562ddd6a70690_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e1456008e8.articles to_D_ff80818185567186018562ddd6a70690 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40e1456008e8
