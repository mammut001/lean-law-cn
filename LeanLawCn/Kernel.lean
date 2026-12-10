/-!
# 内核：条、款、项与引用

这是整个项目里唯一手写的"结构"部分，其余结构层都由 `tools/` 从法律文本生成。

* 条的编号是 `ArtId`：第 `num` 条之 `sfx`（没有"之几"时 `sfx = 0`，数字字面量直接就是 `ArtId`）。
* 款和项的文字按引用所在的位置切成若干片（`Text`），连起来就是原文。
  这样"引用的文字确实出现在出处"就可以由内核检查：那一片就等于引用文字。
* 一条的**形状**（`Shape`）是一个列表：第 k 个元素是第 k 款下面有几项。
  例如民法典第一千一百二十七条有五款，第一款下有两项，形状就是 `[2, 0, 0, 0, 0]`。

引用检查只看结构：被引用的条、款、项、编、章、节是否存在。
它不判断引用在法律上用得对不对。
-/

namespace LeanLawCn

/-- 条的编号：第 `num` 条之 `sfx`。`sfx = 0` 表示没有"之几"。 -/
structure ArtId where
  num : Nat
  sfx : Nat := 0
  deriving Repr, DecidableEq

/-- 数字字面量就是没有"之几"的条号：`(1127 : ArtId) = ⟨1127, 0⟩`。 -/
instance {n : Nat} : OfNat ArtId n := ⟨{ num := n }⟩

/-- 一段文字，按引用所在位置切成若干片，连起来就是原文。 -/
abbrev Text := List String

/-- 款：正文和它下面的项。 -/
structure Para where
  pieces : Text
  items : List Text
  deriving Repr

/-- 条：条号、所在的编章节、各款。 -/
structure Article where
  num : Nat
  sfx : Nat := 0
  path : String
  paras : List Para
  deriving Repr

def Article.id (a : Article) : ArtId := ⟨a.num, a.sfx⟩

/-- 一条的形状：每一款下各有几项（没有项的款记 0）。 -/
abbrev Shape := List Nat

def Article.shape (a : Article) : Shape :=
  a.paras.map (fun p => p.items.length)

/-- 引用指向的目标。 -/
inductive Target where
  /-- 第a条 -/
  | article (a : ArtId)
  /-- 第a条第p款 -/
  | para (a : ArtId) (p : Nat)
  /-- 第a条第p款第i项 -/
  | item (a : ArtId) (p i : Nat)
  /-- 第a条第i项（该条只有一款带项时的写法） -/
  | itemOfArticle (a : ArtId) (i : Nat)
  /-- 第a条至第b条 -/
  | articleRange (a b : ArtId)
  /-- 第b编 -/
  | book (b : Nat)
  /-- 第b编第c章 -/
  | chapter (b c : Nat)
  /-- 第b编第c章第s节 -/
  | chapterSection (b c s : Nat)
  deriving Repr, DecidableEq

/-- 一处引用：出现在哪一条、哪一款、哪一项（0 表示款的正文）的第几片，原文怎么写，指向哪里。 -/
structure Ref where
  fromArticle : ArtId
  fromPara : Nat
  fromItem : Nat
  piece : Nat
  text : String
  target : Target
  deriving Repr, DecidableEq

/-- 一部法律的骨架：每一条的编号和形状、编数、各章的节数。缺的条就是不在 `entries` 里。 -/
structure Skeleton where
  entries : List (ArtId × Shape)
  books : Nat
  /-- (编, 章, 该章的节数) -/
  chapters : List (Nat × Nat × Nat)

def nth? {α : Type} : List α → Nat → Option α
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth? xs n

/-- 第 a 条的形状；没有这一条则为 `none`。 -/
def Skeleton.shape? (k : Skeleton) (a : ArtId) : Option Shape :=
  (k.entries.find? (fun e => e.1 == a)).map (fun e => e.2)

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
  | .articleRange a b =>
      decide (a.num ≤ b.num) && (k.shape? a).isSome && (k.shape? b).isSome
  | .book b => decide (0 < b) && decide (b ≤ k.books)
  | .chapter b c => (k.sections? b c).isSome
  | .chapterSection b c s =>
      match k.sections? b c with
      | some n => decide (0 < s) && decide (s ≤ n)
      | none => false

/-- 找不到目标的引用。生成器不做过滤：每部法律都有一条定理说这个列表为空。 -/
def unresolved (k : Skeleton) (refs : List Ref) : List Ref :=
  refs.filter (fun r => !r.target.resolves k)

/-- 第 p 款（i = 0 时是款的正文，否则是第 i 项）的文字。 -/
def Article.segment? (a : Article) (p i : Nat) : Option Text :=
  if p = 0 then none
  else
    match nth? a.paras (p - 1) with
    | none => none
    | some para => if i = 0 then some para.pieces else nth? para.items (i - 1)

/-- 引用的文字确实就是出处那段文字里的一片。 -/
def quotedIn (arts : List Article) (r : Ref) : Bool :=
  match arts.find? (fun a => a.id == r.fromArticle) with
  | none => false
  | some a =>
      match a.segment? r.fromPara r.fromItem with
      | none => false
      | some t => nth? t r.piece == some r.text

def allQuoted (arts : List Article) (refs : List Ref) : Bool :=
  refs.all (quotedIn arts)

/-- 一组引用全部**找不到**（用来把"问题"也写成定理）。 -/
def noneResolve (k : Skeleton) (refs : List Ref) : Bool :=
  refs.all (fun r => !r.target.resolves k)

/-! ## 对照两个版本 -/

/-- 一款的全文：切开的片连起来；各项同样。 -/
def Para.full (p : Para) : String × List String := (String.join p.pieces, p.items.map String.join)

/-- 一条的全文（不含所在的编章节），用来比较两个版本。 -/
def Article.full (a : Article) : List (String × List String) := a.paras.map Para.full

/-- 按条号找一条。 -/
def findArticle (arts : List Article) (a : ArtId) : Option Article := arts.find? (·.id == a)

/-- 旧版本的第 a 条和新版本的第 b 条都在，而且全文一字不差。 -/
def sameText (old new : List Article) (a b : ArtId) : Bool :=
  match findArticle old a, findArticle new b with
  | some x, some y => x.full == y.full
  | _, _ => false

/-- 两个版本都有第 a 条，但全文不同。 -/
def changedText (old new : List Article) (a : ArtId) : Bool :=
  match findArticle old a, findArticle new a with
  | some x, some y => x.full != y.full
  | _, _ => false

/-- 一份文件：题目、类别、日期、时效性和正文。
`preamble` 是第一条之前的文字（序言、公告，或者不分条的决定全文），`appendix` 是附件。
`tables` 是原文里的表格（每个表格是若干行，每行若干格）；在 `preamble`、`appendix` 里，表格的位置写作“〔表N〕”。
日期写成 `YYYY-MM-DD`，与国家法律法规数据库一致。 -/
structure Doc where
  title : String
  category : String
  published : String
  effective : String
  status : String
  preamble : List String
  articles : List Article
  appendix : List String
  tables : List (List (List String)) := []

end LeanLawCn
