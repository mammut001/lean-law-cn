-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d07c50177b8d5366638be
import LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808081777d07c50177b8d5366638be

/-! # 中华人民共和国渔业法实施细则：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国渔业法》（`LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7`，2026-05-01 施行的现行文本）10 处，都找得到。其中 10 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_e29e88f12bc041d48b8b9086c4a4ece7 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国渔业法》(以下简称《渔业法》)第三十四条", target := .article 34 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第二十八条", target := .article 28 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第二十九条", target := .article 29 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第三十条", target := .article 30 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第三十一条", target := .article 31 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第二十八条", target := .article 28 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 5, text := "第三十一条", target := .article 31 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 7, text := "第三十二条", target := .article 32 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第八条", target := .article 8 }]

/-- 《中华人民共和国渔业法》现行文本里，这些目标都找得到。 -/
theorem to_D_e29e88f12bc041d48b8b9086c4a4ece7_found : unresolved LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.skeleton to_D_e29e88f12bc041d48b8b9086c4a4ece7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_e29e88f12bc041d48b8b9086c4a4ece7_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d07c50177b8d5366638be.articles to_D_e29e88f12bc041d48b8b9086c4a4ece7 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808081777d07c50177b8d5366638be
