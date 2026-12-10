-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7bd9a46035fc
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf65fce03d9

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081817b63b935017b7bd9a46035fc

/-! # 建设工程抗震管理条例：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国防震减灾法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf65fce03d9`，2009-05-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf65fce03d9 : List Ref :=
  [{ fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国防震减灾法》第三十九条", target := .article 39 }]

/-- 《中华人民共和国防震减灾法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf65fce03d9_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf65fce03d9.skeleton to_D_2c909fdd678bf17901678bf65fce03d9 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf65fce03d9_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7bd9a46035fc.articles to_D_2c909fdd678bf17901678bf65fce03d9 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081817b63b935017b7bd9a46035fc
