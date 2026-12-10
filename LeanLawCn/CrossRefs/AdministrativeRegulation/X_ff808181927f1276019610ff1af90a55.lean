-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181927f1276019610ff1af90a55
import LeanLawCn.Corpus.Law.D_ff80818179f5dd9f0179f89e7a1d05d3

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181927f1276019610ff1af90a55

/-! # 实施《中华人民共和国反外国制裁法》的规定：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国反外国制裁法》（`LeanLawCn.Corpus.Law.D_ff80818179f5dd9f0179f89e7a1d05d3`，2021-06-10 施行的现行文本）5 处，都找得到。 -/
def to_D_ff80818179f5dd9f0179f89e7a1d05d3 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一项", target := .itemOfArticle 6 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二项", target := .itemOfArticle 6 2 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第六条第二项", target := .itemOfArticle 6 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第三项", target := .itemOfArticle 6 3 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第四项", target := .itemOfArticle 6 4 }]

/-- 《中华人民共和国反外国制裁法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818179f5dd9f0179f89e7a1d05d3_found : unresolved LeanLawCn.Corpus.Law.D_ff80818179f5dd9f0179f89e7a1d05d3.skeleton to_D_ff80818179f5dd9f0179f89e7a1d05d3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818179f5dd9f0179f89e7a1d05d3_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181927f1276019610ff1af90a55.articles to_D_ff80818179f5dd9f0179f89e7a1d05d3 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181927f1276019610ff1af90a55
