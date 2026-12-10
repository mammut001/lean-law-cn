import LeanLawCn.Kernel

/-!
# 个人所得税：超额累进税率、速算扣除数、全年一次性奖金

手写。依据：

* 《中华人民共和国个人所得税法》第三条、第六条和所附的两张税率表（国家法律法规数据库，2018 年修正）。
  `IncomeTaxText.lean` 检查这里的两张表就是官方文本里的表格。
* 全年一次性奖金单独计税：财政部、税务总局公告 2023 年第 30 号（执行至 2027 年 12 月 31 日）。
  它不在国家法律法规数据库里（部门公告）；所附“按月换算后的综合所得税率表”就是税率表一按月换算，
  `monthly_from_table1` 检查这一点。

金额一律用"分"（自然数），税额用"分 × 100"，因此没有舍入：税率是百分数，分乘以百分数正好是"分 × 100"。
-/

namespace LeanLawCn.IncomeTax

/-- 税率表的一档：上限（元；最后一档没有上限）和税率（%）。 -/
structure Bracket where
  upTo : Option Nat
  rate : Nat
  deriving Repr, DecidableEq

/-- 个人所得税税率表一（综合所得适用）。 -/
def table1 : List Bracket :=
  [⟨some 36000, 3⟩, ⟨some 144000, 10⟩, ⟨some 300000, 20⟩, ⟨some 420000, 25⟩,
   ⟨some 660000, 30⟩, ⟨some 960000, 35⟩, ⟨none, 45⟩]

/-- 个人所得税税率表二（经营所得适用）。 -/
def table2 : List Bracket :=
  [⟨some 30000, 5⟩, ⟨some 90000, 10⟩, ⟨some 300000, 20⟩, ⟨some 500000, 30⟩, ⟨none, 35⟩]

/-- 超额累进：应纳税所得额 x（分），从 lo（分）起逐档分段计税，结果是"税额（分）× 100"。 -/
def progressive : List Bracket → Nat → Nat → Nat
  | [], _, _ => 0
  | ⟨none, r⟩ :: _, lo, x => (x - lo) * r
  | ⟨some hi, r⟩ :: bs, lo, x => (min x (hi * 100) - lo) * r + progressive bs (hi * 100) x

/-- 综合所得的应纳税额（分 × 100）。 -/
def tax1 (x : Nat) : Nat := progressive table1 0 x

/-- 经营所得的应纳税额（分 × 100）。 -/
def tax2 (x : Nat) : Nat := progressive table2 0 x

/-- 速算扣除数算法：应纳税所得额 × 所在一档的税率 − 速算扣除数（元：0、2520、16920、31920、52920、85920、181920）。 -/
def quick1 (x : Nat) : Nat :=
  if x ≤ 3600000 then x * 3
  else if x ≤ 14400000 then x * 10 - 25200000
  else if x ≤ 30000000 then x * 20 - 169200000
  else if x ≤ 42000000 then x * 25 - 319200000
  else if x ≤ 66000000 then x * 30 - 529200000
  else if x ≤ 96000000 then x * 35 - 859200000
  else x * 45 - 1819200000

/-- 经营所得的速算扣除数算法（元：0、1500、10500、40500、65500）。 -/
def quick2 (x : Nat) : Nat :=
  if x ≤ 3000000 then x * 5
  else if x ≤ 9000000 then x * 10 - 15000000
  else if x ≤ 30000000 then x * 20 - 105000000
  else if x ≤ 50000000 then x * 30 - 405000000
  else x * 35 - 655000000

/-- 速算扣除数算法和逐档分段计算的结果，对任何收入都相同（综合所得）。 -/
theorem quick_deduction (x : Nat) : tax1 x = quick1 x := by
  simp only [tax1, progressive, table1, quick1, Nat.min_def]
  repeat' split
  all_goals omega

/-- 同上（经营所得）。 -/
theorem quick_deduction2 (x : Nat) : tax2 x = quick2 x := by
  simp only [tax2, progressive, table2, quick2, Nat.min_def]
  repeat' split
  all_goals omega

/-- 收入多，税不会少。 -/
theorem tax1_mono {x y : Nat} (h : x ≤ y) : tax1 x ≤ tax1 y := by
  rw [quick_deduction, quick_deduction]
  simp only [quick1]
  repeat' split
  all_goals omega

/-- 收入多，税后也不会少：综合所得没有"多挣一元、到手反而少"的区间。 -/
theorem after1_mono {x y : Nat} (h : x ≤ y) : x * 100 - tax1 x ≤ y * 100 - tax1 y := by
  rw [quick_deduction, quick_deduction]
  simp only [quick1]
  repeat' split
  all_goals omega

/-- 例：应纳税所得额 10 万元，税 7480 元（100000 × 10% − 2520）。 -/
theorem example_100k : tax1 10000000 = 7480 * 10000 := by decide

/-! ## 全年一次性奖金 -/

/-- 按月换算后的综合所得税率表（公告 2023 年第 30 号附件）：(上限元, 税率%, 速算扣除数元)。 -/
def monthly : List (Option Nat × Nat × Nat) :=
  [(some 3000, 3, 0), (some 12000, 10, 210), (some 25000, 20, 1410), (some 35000, 25, 2660),
   (some 55000, 30, 4410), (some 80000, 35, 7160), (none, 45, 15160)]

/-- 按月换算后的表就是税率表一按月换算：各档上限乘以 12 就是表一的上限，税率相同；
速算扣除数乘以 12 就是表一的速算扣除数。 -/
theorem monthly_from_table1 :
    monthly.map (fun (u, r, _) => (u.map (· * 12), r)) = table1.map (fun b => (b.upTo, b.rate)) ∧
    monthly.map (fun (_, _, q) => q * 12) = [0, 2520, 16920, 31920, 52920, 85920, 181920] := by
  decide

/-- 全年一次性奖金单独计税（分 × 100）：奖金除以 12 后在按月换算的表里找税率和速算扣除数，
应纳税额 = 奖金 × 税率 − 速算扣除数。"奖金 ÷ 12 不超过 3000 元"就是"奖金不超过 36000 元"。 -/
def bonusTax (b : Nat) : Nat :=
  if b ≤ 3600000 then b * 3
  else if b ≤ 14400000 then b * 10 - 2100000
  else if b ≤ 30000000 then b * 20 - 14100000
  else if b ≤ 42000000 then b * 25 - 26600000
  else if b ≤ 66000000 then b * 30 - 44100000
  else if b ≤ 96000000 then b * 35 - 71600000
  else b * 45 - 151600000

/-- 奖金到手（分 × 100）。 -/
def afterBonus (b : Nat) : Nat := b * 100 - bonusTax b

/-- 例：奖金 24000 元，税 720 元。 -/
theorem bonus_24000 : bonusTax 2400000 = 720 * 10000 := by decide

/-! 临界点：奖金刚过一档的上限一元，税一下子多出许多。 -/

theorem jump_36000 : bonusTax 3600100 - bonusTax 3600000 = 23101000 := by decide      -- 多 2310.10 元
theorem jump_144000 : bonusTax 14400100 - bonusTax 14400000 = 132002000 := by decide   -- 多 13200.20 元
theorem jump_300000 : bonusTax 30000100 - bonusTax 30000000 = 137502500 := by decide   -- 多 13750.25 元
theorem jump_420000 : bonusTax 42000100 - bonusTax 42000000 = 192503000 := by decide   -- 多 19250.30 元
theorem jump_660000 : bonusTax 66000100 - bonusTax 66000000 = 302503500 := by decide   -- 多 30250.35 元
theorem jump_960000 : bonusTax 96000100 - bonusTax 96000000 = 880004500 := by decide   -- 多 88000.45 元

/-! 无效区间：奖金比上限多出的这一段，到手的钱不会比正好发到上限时多；区间右端再多一分钱就多了。 -/

theorem dead_36000 (b : Nat) (h1 : 3600000 < b) (h2 : b ≤ 3856666) :
    afterBonus b ≤ afterBonus 3600000 := by
  simp only [afterBonus, bonusTax]
  repeat' split
  all_goals omega

theorem dead_144000 (b : Nat) (h1 : 14400000 < b) (h2 : b ≤ 16050000) :
    afterBonus b ≤ afterBonus 14400000 := by
  simp only [afterBonus, bonusTax]
  repeat' split
  all_goals omega

theorem dead_300000 (b : Nat) (h1 : 30000000 < b) (h2 : b ≤ 31833333) :
    afterBonus b ≤ afterBonus 30000000 := by
  simp only [afterBonus, bonusTax]
  repeat' split
  all_goals omega

theorem dead_420000 (b : Nat) (h1 : 42000000 < b) (h2 : b ≤ 44750000) :
    afterBonus b ≤ afterBonus 42000000 := by
  simp only [afterBonus, bonusTax]
  repeat' split
  all_goals omega

theorem dead_660000 (b : Nat) (h1 : 66000000 < b) (h2 : b ≤ 70653846) :
    afterBonus b ≤ afterBonus 66000000 := by
  simp only [afterBonus, bonusTax]
  repeat' split
  all_goals omega

theorem dead_960000 (b : Nat) (h1 : 96000000 < b) (h2 : b ≤ 112000000) :
    afterBonus b ≤ afterBonus 96000000 := by
  simp only [afterBonus, bonusTax]
  repeat' split
  all_goals omega

/-- 无效区间的右端是紧的：再多一分钱，到手就比上限时多。 -/
theorem dead_ends_tight :
    afterBonus 3856667 > afterBonus 3600000 ∧ afterBonus 16050001 > afterBonus 14400000 ∧
    afterBonus 31833334 > afterBonus 30000000 ∧ afterBonus 44750001 > afterBonus 42000000 ∧
    afterBonus 70653847 > afterBonus 66000000 ∧ afterBonus 112000001 > afterBonus 96000000 := by
  decide

end LeanLawCn.IncomeTax
