-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb709018acf819b8f452f

/-! # 最高人民法院关于适用《中华人民共和国公司法》若干问题的规定（一）

司法解释。最高人民法院，2014-02-20 公布，2014-03-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081818a1cb709018acf819b8f452f` 的官方 docx，SHA-256 `97392968f17d7e394f29ce3fc27a90c27480dce65cfcd599a1456a1e61f1db89`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["公司法实施后，人民法院尚未审结的和新受理的民事案件，其民事行为或事件发生在公司法实施以前的，适用当时的法律法规和司法解释。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["因公司法实施前有关民事行为或者事件发生纠纷起诉到人民法院的，如当时的法律法规和司法解释没有明确规定时，可参照适用公司法的有关规定。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["原告以公司法", "第二十二条第二款", "、", "第七十四条第二款", "规定事由，向人民法院提起诉讼时，超过公司法规定期限的，人民法院不予受理。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["公司法", "第一百五十一条", "规定的180日以上连续持股期间，应为股东向人民法院提起诉讼时，已期满的持股时间；规定的合计持有公司百分之一以上股份，是指两个以上股东持股份额的合计。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["人民法院对公司法实施前已经终审的案件依法进行再审时，不适用公司法的规定。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["本规定自公布之日起实施。"], []⟩] }

/-- 全部 6 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第6条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 6).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为正确适用2005年10月27日十届全国人大常委会第十八次会议修订的《中华人民共和国公司法》，对人民法院在审理相关的民事纠纷案件中，具体适用公司法的有关问题规定如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于适用《中华人民共和国公司法》若干问题的规定（一）", category := "司法解释",
    published := "2014-02-20", effective := "2014-03-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb709018acf819b8f452f
