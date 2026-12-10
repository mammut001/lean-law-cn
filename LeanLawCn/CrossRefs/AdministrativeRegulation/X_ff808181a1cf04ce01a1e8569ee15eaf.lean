-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a1cf04ce01a1e8569ee15eaf
import LeanLawCn.Corpus.Law.D_ff8081818d6a4639018df3f1fc7e122d

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181a1cf04ce01a1e8569ee15eaf

/-! # 基金会管理条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国慈善法》（`LeanLawCn.Corpus.Law.D_ff8081818d6a4639018df3f1fc7e122d`，2024-09-05 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8081818d6a4639018df3f1fc7e122d : List Ref :=
  [{ fromArticle := 70, fromPara := 2, fromItem := 0, piece := 7, text := "《中华人民共和国慈善法》第一百一十一条", target := .article 111 },
   { fromArticle := 70, fromPara := 2, fromItem := 0, piece := 9, text := "第一百一十二条", target := .article 112 }]

/-- 《中华人民共和国慈善法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818d6a4639018df3f1fc7e122d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818d6a4639018df3f1fc7e122d.skeleton to_D_ff8081818d6a4639018df3f1fc7e122d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818d6a4639018df3f1fc7e122d_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a1cf04ce01a1e8569ee15eaf.articles to_D_ff8081818d6a4639018df3f1fc7e122d = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181a1cf04ce01a1e8569ee15eaf
