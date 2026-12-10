import LeanLawCn.LaborContractLaw.Text.AllArticles

/-!
# 经济补偿（《劳动合同法》第四十七条）

条文原文在 `LeanLawCn.LaborContractLaw.a47`（劳动合同法 2012 年修正版，国家法律法规数据库中的现行版本）；
下面的 `text_47` 把模型和原文绑在一起：原文一改，这里就编译不过。

> 第四十七条 经济补偿按劳动者在本单位工作的年限，每满一年支付一个月工资的标准向劳动者支付。
> 六个月以上不满一年的，按一年计算；不满六个月的，向劳动者支付半个月工资的经济补偿。
>
> 劳动者月工资高于用人单位所在直辖市、设区的市级人民政府公布的本地区上年度职工月平均工资三倍的，
> 向其支付经济补偿的标准按职工月平均工资三倍的数额支付，向其支付经济补偿的年限最高不超过十二年。
>
> 本条所称月工资是指劳动者在劳动合同解除或者终止前十二个月的平均工资。

为避免"半个月工资"出现小数，这里一律以"半个月"为单位计数，金额算的是补偿额的**两倍**。

没有建模的：何时应当支付经济补偿（第四十六条）、2008 年前后工作年限的分段计算（第九十七条）、
月工资的具体构成。
-/

namespace LeanLawCn.Severance

/-- 模型依据的原文：劳动合同法第四十七条第一、二款。 -/
theorem text_47 :
    (LeanLawCn.LaborContractLaw.a47.paras.map (fun p => p.pieces)).take 2 =
      [["经济补偿按劳动者在本单位工作的年限，每满一年支付一个月工资的标准向劳动者支付。六个月以上不满一年的，按一年计算；不满六个月的，向劳动者支付半个月工资的经济补偿。"],
       ["劳动者月工资高于用人单位所在直辖市、设区的市级人民政府公布的本地区上年度职工月平均工资三倍的，向其支付经济补偿的标准按职工月平均工资三倍的数额支付，向其支付经济补偿的年限最高不超过十二年。"]] := by
  decide +kernel

/-- 工作月数折算成"半个月工资"的份数（第一款）：
每满一年两份；剩余部分六个月以上的按一年（两份），不满六个月的一份，正好满整年则不另加。 -/
def halfMonths (months : Nat) : Nat :=
  2 * (months / 12) + (months % 12 + 11) / 12 + (months % 12) / 6

example : halfMonths 5 = 1 := by decide    -- 不满六个月：半个月
example : halfMonths 6 = 2 := by decide    -- 六个月以上不满一年：按一年
example : halfMonths 12 = 2 := by decide   -- 满一年：一个月
example : halfMonths 43 = 8 := by decide   -- 三年零七个月：四个月

/-- 计算基数（第二款）：月工资高于当地上年度职工月平均工资三倍的，按三倍计。 -/
def base (wage avg : Nat) : Nat :=
  if 3 * avg < wage then 3 * avg else wage

/-- 计入的份数（第二款）：高收入者年限最高十二年，即最多 24 个"半个月"。 -/
def units (wage avg months : Nat) : Nat :=
  if 3 * avg < wage then min (halfMonths months) 24 else halfMonths months

/-- 经济补偿额的两倍（元）。 -/
def twiceSeverance (wage avg months : Nat) : Nat :=
  base wage avg * units wage avg months

-- 月薪 1 万元、当地月平均工资 8000 元，工作三年零七个月：补偿 4 个月工资，即 4 万元
example : twiceSeverance 10000 8000 43 = 2 * 40000 := by decide
-- 月薪 5 万元、当地月平均工资 1 万元，工作十五年：按 3 万元 × 12 年封顶，即 36 万元
example : twiceSeverance 50000 10000 180 = 2 * 360000 := by decide

/-- 折算份数随工作时间单调不减。 -/
theorem halfMonths_mono {m n : Nat} (h : m ≤ n) : halfMonths m ≤ halfMonths n := by
  unfold halfMonths
  omega

/-- 工作时间越长，经济补偿不会越少。 -/
theorem twiceSeverance_mono (wage avg : Nat) {m n : Nat} (h : m ≤ n) :
    twiceSeverance wage avg m ≤ twiceSeverance wage avg n := by
  unfold twiceSeverance units
  apply Nat.mul_le_mul (Nat.le_refl _)
  have hm := halfMonths_mono h
  by_cases hc : 3 * avg < wage
  · simp only [hc, ↓reduceIte, Nat.min_def]
    split <;> split <;> omega
  · simp only [hc, ↓reduceIte]
    exact hm

/-- 封顶：高收入者的经济补偿最多是当地月平均工资的 36 倍（三倍 × 十二年）。 -/
theorem severance_cap (wage avg months : Nat) (hc : 3 * avg < wage) :
    twiceSeverance wage avg months ≤ 2 * (36 * avg) := by
  unfold twiceSeverance base units
  simp only [hc, ↓reduceIte]
  exact Nat.le_trans (Nat.mul_le_mul (Nat.le_refl _) (Nat.min_le_right _ _)) (by omega)

/-- 不超过三倍的，就是"月工资 × 折算份数"，与当地平均工资无关。 -/
theorem severance_regular (wage avg months : Nat) (hc : ¬ 3 * avg < wage) :
    twiceSeverance wage avg months = wage * halfMonths months := by
  unfold twiceSeverance base units
  simp only [hc, ↓reduceIte]

end LeanLawCn.Severance
