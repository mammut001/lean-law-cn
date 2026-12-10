-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40458a1d0249
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bc96801a23adac50c36c1

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40458a1d0249

/-! # 中华人民共和国进口计量器具监督管理办法：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国计量法实施细则》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bc96801a23adac50c36c1`，2026-10-29 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181a22bc96801a23adac50c36c1 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国计量法实施细则》第四十四条", target := .article 44 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 3, text := "《中华人民共和国计量法实施细则》第五十八条", target := .article 58 }]

/-- 《中华人民共和国计量法实施细则》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181a22bc96801a23adac50c36c1_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bc96801a23adac50c36c1.skeleton to_D_ff808181a22bc96801a23adac50c36c1 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181a22bc96801a23adac50c36c1_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40458a1d0249.articles to_D_ff808181a22bc96801a23adac50c36c1 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40458a1d0249
