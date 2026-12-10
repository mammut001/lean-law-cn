-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0cd86739c573a

/-! # 最高人民法院关于审理生态环境民事公益诉讼案件适用法律若干问题的解释：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）9 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第一百二十二条第二项、第三项、第四项", target := .itemOfArticle 122 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第一百二十二条第二项、第三项、第四项", target := .itemOfArticle 122 3 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第一百二十二条第二项、第三项、第四项", target := .itemOfArticle 122 4 },
   { fromArticle := 8, fromPara := 1, fromItem := 1, piece := 1, text := "第一百二十四条", target := .article 124 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 30, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国生态环境法典》（`LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa`，2026-08-15 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_96630961659b4d87a65b7b1c595097fa : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 }]

/-- 《中华人民共和国生态环境法典》现行文本里，这些目标都找得到。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_found : unresolved LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.skeleton to_D_96630961659b4d87a65b7b1c595097fa = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a.articles to_D_96630961659b4d87a65b7b1c595097fa = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0cd86739c573a
