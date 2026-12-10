-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081774c7a3d01776c5280141612
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d5318af145e

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808081774c7a3d01776c5280141612

/-! # 中华人民共和国外商投资法实施条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国外商投资法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d5318af145e`，2020-01-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f1d5318af145e : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二条第二款第一项、第三项", target := .item 2 2 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二条第二款第一项、第三项", target := .item 2 2 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 34, fromPara := 2, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 }]

/-- 《中华人民共和国外商投资法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d5318af145e_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d5318af145e.skeleton to_D_ff8080816f135f46016f1d5318af145e = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d5318af145e_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081774c7a3d01776c5280141612.articles to_D_ff8080816f135f46016f1d5318af145e = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808081774c7a3d01776c5280141612
