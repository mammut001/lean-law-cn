-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818179f5d2480179fa3b2d930427

/-! # 最高人民法院关于人民法院办理执行异议和复议案件若干问题的规定：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）14 处，都找得到。其中 14 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 3, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 23, fromPara := 1, fromItem := 5, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 23, fromPara := 1, fromItem := 5, piece := 3, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 26, fromPara := 4, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818179f5d2480179fa3b2d930427
