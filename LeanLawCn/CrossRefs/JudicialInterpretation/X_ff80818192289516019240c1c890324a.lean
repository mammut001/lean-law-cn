-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818192289516019240c1c890324a

/-! # 最高人民法院关于审理食品药品惩罚性赔偿纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 19 处。19 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国食品安全法》（`LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3`，2025-12-01 施行的现行文本）11 处，都找得到。其中 11 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 1, piece := 1, text := "第一百五十条", target := .article 150 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 }]

/-- 《中华人民共和国食品安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.skeleton to_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.articles to_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

/-- 引用《中华人民共和国药品管理法》（`LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed`，2019-12-01 施行的现行文本）6 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f46242d6127ed : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十四条第三款", target := .para 144 3 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十四条第三款", target := .para 144 3 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 3, text := "第一百四十四条第三款", target := .para 144 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十四条第三款", target := .para 144 3 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十四条第三款", target := .para 144 3 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十四条第三款", target := .para 144 3 }]

/-- 《中华人民共和国药品管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f46242d6127ed_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed.skeleton to_D_ff8080816f3cbb3c016f46242d6127ed = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f46242d6127ed_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.articles to_D_ff8080816f3cbb3c016f46242d6127ed = true := by decide +kernel

/-- 引用《中华人民共和国消费者权益保护法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef`，2014-03-15 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7670606ef : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 5, text := "第五十五条第一款", target := .para 55 1 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 5, text := "第五十五条第一款", target := .para 55 1 }]

/-- 《中华人民共和国消费者权益保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.skeleton to_D_2c909fdd678bf17901678bf7670606ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.articles to_D_2c909fdd678bf17901678bf7670606ef = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818192289516019240c1c890324a
