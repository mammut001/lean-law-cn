-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.History.Law.H_xingfa20210301
import LeanLawCn.History.Law.H_xingfa20240301
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.History.CriminalLaw

/-! # 推出来的刑法和数据库现行文本

数据库里的刑法只有 2009 年版本（1997 年文本加上 2009 年决定改的用词，没有并入修正案）和现行版本。由 2009 年版本依次用上 1998 年的决定、刑法修正案（一）至（十一）和 2009 年的决定，推出 2021 年 3 月 1 日起施行的文本（`LeanLawCn.History.Law.H_xingfa20210301`），与数据库现行文本（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`）逐条对照。 -/

/-- 一条的条号和各款各项（切片相同才相等）。 -/
def shape (a : Article) : ArtId × List (List String × List (List String)) :=
  (a.id, a.paras.map (fun p => (p.pieces, p.items)))

/-- 除了第190条，推出来的每一条都与数据库现行文本一字不差。 -/
theorem same_as_current : (LeanLawCn.History.Law.H_xingfa20210301.articles.filter (fun a => a.id != 190)).map shape =
    (LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles.filter (fun a => a.id != 190)).map shape := by decide +kernel

/-- 两个版本逐条对照（条的顺序相同时），条号或全文不同的条。 -/
def diffIds (old new : List Article) : List ArtId :=
  ((old.zip new).filter (fun p => p.1.id != p.2.id || p.1.full != p.2.full)).map (·.1.id)

/-- 再用上刑法修正案（十二），2024 年 3 月 1 日起施行的文本（`LeanLawCn.History.Law.H_xingfa20240301`）和数据库现行文本比，不同的是这几条：除了第190条，都是修正案（十二）改的。数据库的现行文本没有并入修正案（十二）。 -/
theorem amendment12 : diffIds LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles LeanLawCn.History.Law.H_xingfa20240301.articles = [165, 166, 169, 190, 387, 390, 391, 393] := by decide +kernel

/-- 第190条：推出来的和数据库现行文本不同。 -/
theorem differs_190 : changedText LeanLawCn.History.Law.H_xingfa20210301.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 190 = true := by decide +kernel

end LeanLawCn.History.CriminalLaw
