import LeanLawCn.CivilCode.Text.Book6Succession

/-!
# 法定继承顺序（《民法典》第一千一百二十七条、第一千一百二十九条）

> 第一千一百二十七条 遗产按照下列顺序继承：
> （一）第一顺序：配偶、子女、父母；
> （二）第二顺序：兄弟姐妹、祖父母、外祖父母。
>
> 继承开始后，由第一顺序继承人继承，第二顺序继承人不继承；没有第一顺序继承人继承的，
> 由第二顺序继承人继承。
>
> 第一千一百二十九条 丧偶儿媳对公婆，丧偶女婿对岳父母，尽了主要赡养义务的，作为第一顺序继承人。

条文原文在 `LeanLawCn.CivilCode.a1127`、`a1129`；`text_1127`、`text_1129` 把模型和原文绑在一起：
原文一改，这里就编译不过。

没有建模的：遗嘱和遗赠（第一千一百二十三条）、代位继承（第一千一百二十八条）、
份额的分配（第一千一百三十条"一般应当均等"含有裁量）、丧失继承权后被宽恕（第一千一百二十五条第二款）。
-/

namespace LeanLawCn.Succession

/-- 模型依据的原文：第一千一百二十七条第一款（含两项）和第二款。 -/
theorem text_1127 :
    (LeanLawCn.CivilCode.a1127.paras.map (fun p => (p.pieces, p.items))).take 2 =
      [(["遗产按照下列顺序继承："],
          [["（一）第一顺序：配偶、子女、父母；"], ["（二）第二顺序：兄弟姐妹、祖父母、外祖父母。"]]),
       (["继承开始后，由第一顺序继承人继承，第二顺序继承人不继承；没有第一顺序继承人继承的，由第二顺序继承人继承。"],
          [])] := by
  decide +kernel

/-- 模型依据的原文：第一千一百二十九条。 -/
theorem text_1129 :
    LeanLawCn.CivilCode.a1129.paras.map (fun p => p.pieces) =
      [["丧偶儿媳对公婆，丧偶女婿对岳父母，尽了主要赡养义务的，作为第一顺序继承人。"]] := by
  decide +kernel

/-- 与被继承人的关系。 -/
inductive Relation where
  | spouse
  | child
  | parent
  | sibling
  | grandparent
  | maternalGrandparent
  /-- 丧偶儿媳（对公婆）、丧偶女婿（对岳父母）；参数表示是否尽了主要赡养义务 -/
  | widowedChildInLaw (mainSupport : Bool)
  deriving Repr, DecidableEq

/-- 继承顺序：第一顺序为 1，第二顺序为 2，不是法定继承人为 0。 -/
def order : Relation → Nat
  | .spouse | .child | .parent => 1
  | .sibling | .grandparent | .maternalGrandparent => 2
  | .widowedChildInLaw true => 1
  | .widowedChildInLaw false => 0

/-- 一位可能的继承人。放弃继承和丧失继承权是两回事，分开记。 -/
structure Heir where
  rel : Relation
  /-- 在遗产处理前以书面形式放弃继承（第一千一百二十四条第一款） -/
  renounced : Bool := false
  /-- 因第一千一百二十五条第一款所列行为丧失继承权 -/
  disqualified : Bool := false
  deriving Repr

/-- 既没有放弃继承，也没有丧失继承权。 -/
def Heir.eligible (h : Heir) : Bool := !h.renounced && !h.disqualified

/-- 这些人中有没有第 k 顺序、实际能继承的人。 -/
def hasOrder (hs : List Heir) (k : Nat) : Bool :=
  hs.any (fun x => x.eligible && order x.rel == k)

/-- 实际继承的顺序（第一千一百二十七条第二款）：有第一顺序继承人继承的由第一顺序继承，
没有的由第二顺序继承；都没有为 0。 -/
def activeOrder (hs : List Heir) : Nat :=
  if hasOrder hs 1 then 1 else if hasOrder hs 2 then 2 else 0

/-- 某人是否实际参与继承。 -/
def inherits (hs : List Heir) (h : Heir) : Bool :=
  h.eligible && order h.rel != 0 && activeOrder hs == order h.rel

-- 有配偶在，兄弟姐妹不继承
example : inherits [{ rel := .spouse }, { rel := .sibling }] { rel := .sibling } = false := by decide
-- 配偶放弃继承、又没有其他第一顺序继承人的，兄弟姐妹继承
example : inherits [{ rel := .spouse, renounced := true }, { rel := .sibling }] { rel := .sibling } = true := by
  decide
-- 唯一的子女丧失继承权的，同样轮到第二顺序
example : inherits [{ rel := .child, disqualified := true }, { rel := .grandparent }] { rel := .grandparent } = true := by
  decide
-- 尽了主要赡养义务的丧偶儿媳是第一顺序继承人，排在兄弟姐妹之前
example : inherits [{ rel := .widowedChildInLaw true }, { rel := .sibling }] { rel := .sibling } = false := by
  decide

/-- 只要有第一顺序继承人继承，任何第二顺序继承人都不继承。 -/
theorem second_excluded (hs : List Heir) (h1 : hasOrder hs 1 = true)
    (h : Heir) (h2 : order h.rel = 2) : inherits hs h = false := by
  simp [inherits, activeOrder, h1, h2]

/-- 没有第一顺序继承人继承时，能继承的第二顺序继承人都参与继承。 -/
theorem second_inherits (hs : List Heir) (h1 : hasOrder hs 1 = false)
    (h : Heir) (hmem : h ∈ hs) (he : h.eligible = true) (h2 : order h.rel = 2) :
    inherits hs h = true := by
  have h2' : hasOrder hs 2 = true := by
    unfold hasOrder
    exact List.any_eq_true.mpr ⟨h, hmem, by simp [he, h2]⟩
  simp [inherits, activeOrder, h1, h2', he, h2]

/-- 第一顺序继承人只要能继承，就一定参与继承。 -/
theorem first_inherits (hs : List Heir) (h : Heir) (hmem : h ∈ hs)
    (he : h.eligible = true) (h1 : order h.rel = 1) : inherits hs h = true := by
  have h1' : hasOrder hs 1 = true := by
    unfold hasOrder
    exact List.any_eq_true.mpr ⟨h, hmem, by simp [he, h1]⟩
  simp [inherits, activeOrder, h1', he, h1]

/-- 放弃继承的人不参与继承（不论其他人如何）。 -/
theorem renounced_not_inherit (hs : List Heir) (h : Heir) (hr : h.renounced = true) :
    inherits hs h = false := by
  simp [inherits, Heir.eligible, hr]

end LeanLawCn.Succession
