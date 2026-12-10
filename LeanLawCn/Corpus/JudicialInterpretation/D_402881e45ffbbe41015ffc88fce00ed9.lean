-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc88fce00ed9

/-! # 最高人民法院关于审理倒卖车票刑事案件有关问题的解释

司法解释。最高人民法院，1999-09-06 公布，1999-09-14 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc88fce00ed9` 的官方 docx，SHA-256 `c16e1a545b507322e415ac5762d179054c2642cf53260d1dde0e01f5d405ebee`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["高价、变相加价倒卖车票或者倒卖坐席、卧铺签字号及订购车票凭证，票面数额在5000元以上，或者非法获利数额在2000元以上的，构成刑法", "第二百二十七条第二款", "规定的“倒卖车票情节严重”。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["对于铁路职工倒卖车票或者与其他人员勾结倒卖车票；组织倒卖车票的首要分子；曾因倒卖车票受过治安处罚两次以上或者被劳动教养一次以上，两年内又倒卖车票，构成倒卖车票罪的，依法从重处罚。"], []⟩] }

/-- 全部 2 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第2条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 2).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔1999〕17号",
   "（1999年9月2日最高人民法院审判委员会第1074次会议通过　1999年9月6日最高人民法院公告公布　自1999年9月14日起施行）",
   "为依法惩处倒卖车票的犯罪活动，根据刑法的有关规定，现就审理倒卖车票刑事案件的有关问题解释如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理倒卖车票刑事案件有关问题的解释", category := "司法解释",
    published := "1999-09-06", effective := "1999-09-14", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc88fce00ed9
