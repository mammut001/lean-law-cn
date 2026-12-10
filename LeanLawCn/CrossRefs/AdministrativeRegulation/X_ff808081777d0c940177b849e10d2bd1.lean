-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d0c940177b849e10d2bd1
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f462c6cc8280c

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808081777d0c940177b849e10d2bd1

/-! # 城市房地产开发经营管理条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国城市房地产管理法》（`LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f462c6cc8280c`，2020-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f462c6cc8280c : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国城市房地产管理法》第三十九条", target := .article 39 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条", target := .article 40 }]

/-- 《中华人民共和国城市房地产管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f462c6cc8280c_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f462c6cc8280c.skeleton to_D_ff8080816f3cbb3c016f462c6cc8280c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f462c6cc8280c_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d0c940177b849e10d2bd1.articles to_D_ff8080816f3cbb3c016f462c6cc8280c = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808081777d0c940177b849e10d2bd1
