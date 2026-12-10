-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413251961c66
import LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f413251961c66

/-! # 中华人民共和国统计法实施条例：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国统计法》（`LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405`，2024-09-13 施行的现行文本）9 处，都找得到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181927b2d1a019289f0860a0405 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第一款", target := .para 38 1 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 3, text := "第三十九条第一款", target := .para 39 1 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 5, text := "第三十八条", target := .article 38 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 7, text := "第三十九条", target := .article 39 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 1, text := "第四十一条第二款", target := .para 41 2 },
   { fromArticle := 50, fromPara := 1, fromItem := 4, piece := 1, text := "第四十一条第一款", target := .para 41 1 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 }]

/-- 《中华人民共和国统计法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181927b2d1a019289f0860a0405_found : unresolved LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.skeleton to_D_ff808181927b2d1a019289f0860a0405 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b2d1a019289f0860a0405_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413251961c66.articles to_D_ff808181927b2d1a019289f0860a0405 = true := by decide +kernel

/-- 引用《中华人民共和国统计法》（`LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405`，2024-09-13 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181927b2d1a019289f0860a0405_missing : List Ref :=
  [{ fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条第四项", target := .itemOfArticle 37 4 }]

/-- 《中华人民共和国统计法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808181927b2d1a019289f0860a0405_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.skeleton to_D_ff808181927b2d1a019289f0860a0405_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b2d1a019289f0860a0405_missing_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413251961c66.articles to_D_ff808181927b2d1a019289f0860a0405_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f413251961c66
