-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus

/-! 全语料（国家法律法规数据库现行文本）中目标不存在的引用。每条定理证明：按官方文本，这些引用**找不到**。
  这说明文本本身有问题（多半是起草或修改时的疏漏），或者是抽取器理解错了写法；逐条判断见 README。 -/

/-- 中华人民共和国外国籍船舶航行长江水域管理规定（行政法规，2019-03-02）的骨架 -/
def doc0 : Skeleton :=
  { entries := [(1, [0]), (2, [0]), (3, [0,0]), (4, [0]), (5, [0,0]), (6, [0]), (7, [3]), (8, [0]), (9, [0]), (10, [0]), (11, [0]), (12, [0,0]), (13, [3]), (14, [0]), (15, [0]), (16, [0]), (17, [0]), (18, [0]), (19, [0]), (20, [0])], books := 0, chapters := [] }

def doc0Faults : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 3, piece := 0, text := "前款", target := .para 7 0 }]

/-- 中华人民共和国外国籍船舶航行长江水域管理规定：这些引用指向的条款在官方文本中不存在。 -/
theorem doc0_faults : noneResolve doc0 doc0Faults = true := by decide +kernel

end LeanLawCn.Corpus
