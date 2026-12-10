/-!
# 内核：条、款、项与引用

这是整个项目里唯一手写的"结构"部分，其余结构层都由 `tools/` 从法律文本生成。

一条的**形状**（`Shape`）是一个列表：第 k 个元素是第 k 款下面有几项。
例如民法典第一千一百二十七条有五款，第一款下有两项，形状就是 `[2, 0, 0, 0, 0]`。

引用检查只看结构：被引用的条、款、项、编、章、节是否存在。
它不判断引用在法律上用得对不对。
-/

namespace LeanLawCn

/-- 款：正文和它下面的项。 -/
structure Para where
  text : String
  items : List String
  deriving Repr

/-- 条：条号、所在的编章节、各款。 -/
structure Article where
  num : Nat
  path : String
  paras : List Para
  deriving Repr

/-- 一条的形状：每一款下各有几项（没有项的款记 0）。 -/
abbrev Shape := List Nat

def Article.shape (a : Article) : Shape :=
  a.paras.map (fun p => p.items.length)

/-- 引用指向的目标。 -/
inductive Target where
  /-- 第a条 -/
  | article (a : Nat)
  /-- 第a条第p款 -/
  | para (a p : Nat)
  /-- 第a条第p款第i项 -/
  | item (a p i : Nat)
  /-- 第a条第i项（该条只有一款带项时的写法） -/
  | itemOfArticle (a i : Nat)
  /-- 第a条至第b条 -/
  | articleRange (a b : Nat)
  /-- 第b编 -/
  | book (b : Nat)
  /-- 第b编第c章 -/
  | chapter (b c : Nat)
  /-- 第b编第c章第s节 -/
  | chapterSection (b c s : Nat)
  deriving Repr, DecidableEq

/-- 一处引用：出现在第几条第几款，原文怎么写，指向哪里。 -/
structure Ref where
  fromArticle : Nat
  fromPara : Nat
  text : String
  target : Target
  deriving Repr

/-- 一部法律的骨架：按条号 1, 2, 3 … 排列的各条形状、编数、各章的节数。 -/
structure Skeleton where
  shapes : List Shape
  books : Nat
  /-- (编, 章, 该章的节数) -/
  chapters : List (Nat × Nat × Nat)

def nth? {α : Type} : List α → Nat → Option α
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth? xs n

/-- 第 a 条的形状（条号从 1 开始）。 -/
def Skeleton.shape? (k : Skeleton) (a : Nat) : Option Shape :=
  if a = 0 then none else nth? k.shapes (a - 1)

/-- 第 b 编第 c 章有几节；没有这一章则为 `none`。 -/
def Skeleton.sections? (k : Skeleton) (b c : Nat) : Option Nat :=
  (k.chapters.find? (fun x => x.1 == b && x.2.1 == c)).map (fun x => x.2.2)

/-- 引用目标在骨架里存在。 -/
def Target.resolves (k : Skeleton) : Target → Bool
  | .article a => (k.shape? a).isSome
  | .para a p =>
      match k.shape? a with
      | some s => decide (0 < p) && decide (p ≤ s.length)
      | none => false
  | .item a p i =>
      match k.shape? a with
      | some s =>
          match nth? s (p - 1) with
          | some n => decide (0 < p) && decide (0 < i) && decide (i ≤ n)
          | none => false
      | none => false
  | .itemOfArticle a i =>
      match k.shape? a with
      | some s =>
          match s.filter (fun n => n != 0) with
          | [n] => decide (0 < i) && decide (i ≤ n)
          | _ => false
      | none => false
  | .articleRange a b => decide (a ≤ b) && (k.shape? a).isSome && (k.shape? b).isSome
  | .book b => decide (0 < b) && decide (b ≤ k.books)
  | .chapter b c => (k.sections? b c).isSome
  | .chapterSection b c s =>
      match k.sections? b c with
      | some n => decide (0 < s) && decide (s ≤ n)
      | none => false

/-- 一组引用全部能在骨架里找到。 -/
def allResolve (k : Skeleton) (refs : List Ref) : Bool :=
  refs.all (fun r => r.target.resolves k)

/-- 一组引用全部**找不到**（用来把"问题"也写成定理）。 -/
def noneResolve (k : Skeleton) (refs : List Ref) : Bool :=
  refs.all (fun r => !r.target.resolves k)

end LeanLawCn
