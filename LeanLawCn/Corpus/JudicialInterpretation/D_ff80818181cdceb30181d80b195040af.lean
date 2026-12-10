-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af

/-! # 最高人民法院关于第一审知识产权民事、行政案件管辖的若干规定

司法解释。最高人民法院，2022-04-20 公布，2022-05-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80818181cdceb30181d80b195040af` 的官方 docx，SHA-256 `207abb4847103bde66561f728236c326375fa4ba9f4a2f4f3ac3e775fe775d87`。

内部引用一共 4 处，按能否找到目标分成 `refs`（4 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["发明专利、实用新型专利、植物新品种、集成电路布图设计、技术秘密、计算机软件的权属、侵权纠纷以及垄断纠纷第一审民事、行政案件由知识产权法院，省、自治区、直辖市人民政府所在地的中级人民法院和最高人民法院确定的中级人民法院管辖。"], []⟩,
    ⟨["法律对知识产权法院的管辖有规定的，依照其规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["外观设计专利的权属、侵权纠纷以及涉驰名商标认定第一审民事、行政案件由知识产权法院和中级人民法院管辖；经最高人民法院批准，也可以由基层人民法院管辖，但外观设计专利行政案件除外。"], []⟩,
    ⟨["本规定第一条", "及", "本条第一款", "规定之外的第一审知识产权案件诉讼标的额在最高人民法院确定的数额以上的，以及涉及国务院部门、县级以上地方人民政府或者海关行政行为的，由中级人民法院管辖。"], []⟩,
    ⟨["法律对知识产权法院的管辖有规定的，依照其规定。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["本规定第一条", "、", "第二条", "规定之外的第一审知识产权民事、行政案件，由最高人民法院确定的基层人民法院管辖。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["对新类型、疑难复杂或者具有法律适用指导意义等知识产权民事、行政案件，上级人民法院可以依照诉讼法有关规定，根据下级人民法院报请或者自行决定提级审理。"], []⟩,
    ⟨["确有必要将本院管辖的第一审知识产权民事案件交下级人民法院审理的，应当依照民事诉讼法", "第三十九条第一款", "的规定，逐案报请其上级人民法院批准。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["依照本规定需要最高人民法院确定管辖或者调整管辖的诉讼标的额标准、区域范围的，应当层报最高人民法院批准。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["本规定自2022年5月1日起施行。"], []⟩,
    ⟨["最高人民法院此前发布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 6 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0,0]), (2, [0,0,0]), (3, [0]), (4, [0,0]), (5, [0]), (6, [0,0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第6条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 6).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（4 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 0, text := "本规定第一条", target := .article 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 2, text := "本条第一款", target := .para 2 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 0, text := "本规定第一条", target := .article 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 2, text := "第二条", target := .article 2 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2022〕13号",
   "（2021年12月27日最高人民法院审判委员会第1858次会议通过，自2022年5月1日起施行）",
   "为进一步完善知识产权案件管辖制度，合理定位四级法院审判职能，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》等法律规定，结合知识产权审判实践，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于第一审知识产权民事、行政案件管辖的若干规定", category := "司法解释",
    published := "2022-04-20", effective := "2022-05-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af
