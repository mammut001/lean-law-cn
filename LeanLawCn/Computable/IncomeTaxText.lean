import LeanLawCn.Computable.IncomeTax
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609

/-!
# 个人所得税：模型和法律原文对上

手写。`IncomeTax` 里的两张税率表，逐格就是《中华人民共和国个人所得税法》（2018 年修正）所附的两张表格；
综合所得的费用减除、税率范围，就是第六条、第三条的原文。
-/

namespace LeanLawCn.IncomeTax

/-- 数据库里的个人所得税法（全语料模块）。 -/
abbrev law := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609.doc

/-- 税率表的一行在官方表格里的写法：级数、"不超过…元的"或"超过…元至…元的部分"、税率。 -/
def rowText (k lo : Nat) (b : Bracket) : List String :=
  let range := match lo, b.upTo with
    | 0, some hi => s!"不超过{hi}元的"
    | lo, some hi => s!"超过{lo}元至{hi}元的部分"
    | lo, none => s!"超过{lo}元的部分"
  [toString k, range, toString b.rate]

/-- 整张表的各行（不含表头）。 -/
def render : Nat → Nat → List Bracket → List (List String)
  | _, _, [] => []
  | k, lo, b :: bs => rowText k lo b :: render (k + 1) (b.upTo.getD 0) bs

def header : List String := ["级数", "全年应纳税所得额", "税率（%）"]

/-- 税率表一逐格就是法律所附的第一张表格。 -/
theorem table1_text : law.tables[0]? = some (header :: render 1 0 table1) := by decide +kernel

/-- 税率表二逐格就是法律所附的第二张表格。 -/
theorem table2_text : law.tables[1]? = some (header :: render 1 0 table2) := by decide +kernel

/-- 第三条第一项：综合所得适用百分之三至百分之四十五的超额累进税率；表一的税率正好从 3 到 45。 -/
theorem text_3 :
    (LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609.a3.paras.head?.bind (·.items.head?)).map String.join
      = some "（一）综合所得，适用百分之三至百分之四十五的超额累进税率（税率表附后）；" ∧
    (table1.map (·.rate)).head? = some 3 ∧ (table1.map (·.rate)).getLast? = some 45 := by
  decide +kernel

/-- 第六条第一款第一项：综合所得减除费用六万元。 -/
theorem text_6 :
    (LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609.a6.paras.head?.bind (·.items.head?)).map String.join
      = some "（一）居民个人的综合所得，以每一纳税年度的收入额减除费用六万元以及专项扣除、专项附加扣除和依法确定的其他扣除后的余额，为应纳税所得额。" := by
  decide +kernel

/-- 综合所得的应纳税所得额（分）：收入额减除费用六万元和各项扣除，不足的为零。 -/
def taxable (income deductions : Nat) : Nat := income - 6000000 - deductions

end LeanLawCn.IncomeTax
