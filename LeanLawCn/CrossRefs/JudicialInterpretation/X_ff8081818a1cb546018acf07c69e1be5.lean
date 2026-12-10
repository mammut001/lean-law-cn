-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf89dfc0b4f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818a1cb546018acf07c69e1be5

/-! # 最高人民法院关于具有专门知识的人民陪审员参加环境资源案件审理的若干规定：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国人民陪审员法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf89dfc0b4f`，2018-04-27 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf89dfc0b4f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条", target := .article 20 }]

/-- 《中华人民共和国人民陪审员法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf89dfc0b4f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf89dfc0b4f.skeleton to_D_2c909fdd678bf17901678bf89dfc0b4f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf89dfc0b4f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5.articles to_D_2c909fdd678bf17901678bf89dfc0b4f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818a1cb546018acf07c69e1be5
