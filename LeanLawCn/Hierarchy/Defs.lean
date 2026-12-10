-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Hierarchy

/-! # 上位法和下位法：定义

见 `LeanLawCn.Hierarchy`。 -/

/-- 位阶：数越大越高。 -/
def rank : String → Nat
  | "宪法" => 4
  | "法律" | "法律解释" | "修正案" | "有关法律问题和重大问题的决定（部分）" => 3
  | "行政法规" | "监察法规" => 2
  | "司法解释" => 1
  | _ => 0

/-- 在文件里的位置：某一条的某一款（从 0 数），或者序言的某一段。 -/
inductive Loc where
  | para (a : ArtId) (p : Nat)
  | preamble (i : Nat)

/-- 那一款（不含项）或者序言那一段的原文。 -/
def textAt (d : Doc) : Loc → Option String
  | .para a p => (findArticle d.articles a).bind fun x => (nth? x.paras p).map fun q => String.join q.pieces
  | .preamble i => nth? d.preamble i

/-- 一处写法：`doc` 在 `loc` 那一款写着 `pre ++ name ++ post`。 -/
structure Quote where
  doc : Doc
  loc : Loc
  pre : String
  name : String
  post : String

def Quote.ok (q : Quote) : Bool := textAt q.doc q.loc == some (q.pre ++ q.name ++ q.post)

/-- 一处认出了的制定依据：`lower` 在 `loc` 写着 `pre ++ name ++ post`，`name` 指的是 `upper`。 -/
structure Basis where
  lower : Doc
  loc : Loc
  pre : String
  name : String
  post : String
  upper : Doc

def Basis.quoted (b : Basis) : Bool := textAt b.lower b.loc == some (b.pre ++ b.name ++ b.post)

/-- 用书名号写了上位文件的完整标题。 -/
def Basis.fullTitle (b : Basis) : Bool := b.name == "《" ++ b.upper.title ++ "》"

def Basis.higher (b : Basis) : Bool := rank b.lower.category < rank b.upper.category

def Basis.same (b : Basis) : Bool := rank b.lower.category == rank b.upper.category

/-- 上位文件的现行版本比本文件晚公布（宪法除外）。 -/
def Basis.stale (b : Basis) : Bool := b.upper.category != "宪法" && decide (b.lower.published < b.upper.published)

end LeanLawCn.Hierarchy
