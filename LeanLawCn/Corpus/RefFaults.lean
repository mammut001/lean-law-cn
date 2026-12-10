-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus

/-! 全语料中目标不存在的引用。每条定理证明：按语料里的文本，这些引用**找不到**。
  这只说明语料文本里有问题：可能是法律本身的笔误，也可能是语料转录错误；核实结果见 README。 -/

/-- 外国籍船舶航行长江水域管理规定（行政法规，2019-03-02）的骨架 -/
def doc0 : Skeleton :=
  { entries := [(1, [0]), (2, [0]), (3, [0,0]), (4, [0]), (5, [0,0]), (6, [0]), (7, [3]), (8, [0]), (9, [0]), (10, [0]), (11, [0]), (12, [0,0]), (13, [3]), (14, [0]), (15, [0]), (16, [0]), (17, [0]), (18, [0]), (19, [0]), (20, [0])], books := 0, chapters := [] }

def doc0Faults : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 3, piece := 0, text := "前款", target := .para 7 0 }]

/-- 外国籍船舶航行长江水域管理规定：这些引用指向的条款在语料文本中不存在。 -/
theorem doc0_faults : noneResolve doc0 doc0Faults = true := by decide +kernel

/-- 计算机信息网络国际联网管理暂行规定实施办法（行政法规，1998-02-13）的骨架 -/
def doc1 : Skeleton :=
  { entries := [(1, [0]), (2, [0]), (3, [6]), (4, [0]), (5, [0]), (6, [0]), (7, [0,0]), (8, [0,0,0,0]), (9, [0,0]), (10, [0,0,0]), (11, [0,0,0,0]), (12, [0]), (13, [0,0]), (14, [0,0]), (15, [0]), (16, [0,0,0]), (17, [0,0,0]), (18, [0,0]), (19, [0,0]), (20, [0]), (21, [0]), (22, [0,0,0,0,0]), (23, [0]), (24, [0]), (25, [0])], books := 0, chapters := [] }

def doc1Faults : List Ref :=
  [{ fromArticle := 22, fromPara := 5, fromItem := 0, piece := 0, text := "本办法第二十一条第二款", target := .para 21 2 }]

/-- 计算机信息网络国际联网管理暂行规定实施办法：这些引用指向的条款在语料文本中不存在。 -/
theorem doc1_faults : noneResolve doc1 doc1Faults = true := by decide +kernel

end LeanLawCn.Corpus
