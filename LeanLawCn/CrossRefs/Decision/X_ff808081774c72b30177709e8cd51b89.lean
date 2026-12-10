-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Decision.D_ff808081774c72b30177709e8cd51b89
import LeanLawCn.Corpus.Law.D_ff80808175265dd40175e47c7c140ecb

namespace LeanLawCn.CrossRefs.Decision.X_ff808081774c72b30177709e8cd51b89

/-! # 中华人民共和国澳门特别行政区选举第十三届全国人民代表大会代表的办法：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（`LeanLawCn.Corpus.Law.D_ff80808175265dd40175e47c7c140ecb`，2020-10-18 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80808175265dd40175e47c7c140ecb_missing : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》第十五条第三款", target := .para 15 3 }]

/-- 《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff80808175265dd40175e47c7c140ecb_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff80808175265dd40175e47c7c140ecb.skeleton to_D_ff80808175265dd40175e47c7c140ecb_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808175265dd40175e47c7c140ecb_missing_quoted : allQuoted LeanLawCn.Corpus.Decision.D_ff808081774c72b30177709e8cd51b89.articles to_D_ff80808175265dd40175e47c7c140ecb_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.Decision.X_ff808081774c72b30177709e8cd51b89
