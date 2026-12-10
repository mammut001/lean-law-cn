-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160003b310a026e

/-! # 最高人民法院关于适用刑法第十二条几个问题的解释

司法解释。最高人民法院，1997-12-31 公布，1998-01-13 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff9500160003b310a026e` 的官方 docx，SHA-256 `704fba44fb320b1b8d85d19a3270fa36fa29726999b0276f13311da9ccc0dfab`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["刑法", "第十二条", "规定的“处刑较轻”，是指刑法对某种犯罪规定的刑罚即法定刑比修订前刑法轻。法定刑较轻是指法定最高刑较轻；如果法定最高刑相同，则指法定最低刑较轻。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["如果刑法规定的某一犯罪只有一个法定刑幅度，法定最高刑或者最低刑是指该法定刑幅度的最高刑或者最低刑；如果刑法规定的某一犯罪有两个以上的法定刑幅度，法定最高刑或者最低刑是指具体犯罪行为应当适用的法定刑幅度的最高刑或者最低刑。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["1997年10月1日以后审理1997年9月30日以前发生的刑事案件，如果刑法规定的定罪处刑标准、法定刑与修订前刑法相同的，应当适用修订前的刑法。"], []⟩] }

/-- 全部 3 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第3条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 3).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔1997〕12号",
   "（1997年12月23日最高人民法院审判委员会第952次会议通过　1997年12月31日最高人民法院公告公布　自1998年1月13日起施行）",
   "修订后的《中华人民共和国刑法》1997年10月1日施行以来，一些地方法院就刑法第十二条适用中的几个具体问题向我院请示。现解释如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于适用刑法第十二条几个问题的解释", category := "司法解释",
    published := "1997-12-31", effective := "1998-01-13", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160003b310a026e
