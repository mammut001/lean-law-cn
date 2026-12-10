-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.ProbeDefs
import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3ed60e07e0
import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d016005be3fb70853
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

set_option trace.profiler true
set_option trace.profiler.threshold 20

namespace LeanLawCn.ProbeH
open LeanLawCn.ProbeDefs

/-- 第 24 组制定依据（2 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d016005be3fb70853.doc, loc := .preamble 2,
      pre := "为了进一步规范合议庭的工作程序，充分发挥合议庭的职能作用，根据《中华人民共和国人民法院组织法》、《中华人民共和国刑事诉讼法》、《中华人民共和国民事诉讼法》、", name := "《中华人民共和国行政诉讼法》",
      post := "等法律的有关规定，结合人民法院审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3ed60e07e0.doc, loc := .preamble 2,
      pre := "为准确认定案件事实，公正、及时地审理行政案件，根据", name := "《中华人民共和国行政诉讼法》",
      post := "（以下简称行政诉讼法）等有关法律规定，结合行政审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel



abbrev L1 := LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d016005be3fb70853.doc
abbrev U1 := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc

theorem c1 : L1.category = "司法解释" := by decide +kernel
theorem c2 : rank L1.category = 1 := by decide +kernel
theorem c3 : rank U1.category = 3 := by decide +kernel
theorem c4 : (bases.map (·.lower.category)) = ["司法解释", "司法解释"] := by decide +kernel
theorem c5 : (bases.map (·.upper.title)) = ["中华人民共和国行政诉讼法", "中华人民共和国行政诉讼法"] := by decide +kernel
theorem c6 : bases.length = 2 := by decide +kernel
theorem c7 : (bases.map (fun b => rank b.lower.category)) = [1, 1] := by decide +kernel
theorem c8 : textAt L1 (.preamble 2) = textAt L1 (.preamble 2) := by decide +kernel

end LeanLawCn.ProbeH
