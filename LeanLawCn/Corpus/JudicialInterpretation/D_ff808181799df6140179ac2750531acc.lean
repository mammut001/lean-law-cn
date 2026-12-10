-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac2750531acc

/-! # 最高人民法院关于北京、上海、广州知识产权法院案件管辖的规定

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181799df6140179ac2750531acc` 的官方 docx，SHA-256 `1a6fa5e3f8f74c8a462ca0b0b24839b8f3b9115fa228d2f1fca95b24982ddf54`。

内部引用一共 14 处，按能否找到目标分成 `refs`（14 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["知识产权法院管辖所在市辖区内的下列第一审案件："], [["（一）专利、植物新品种、集成电路布图设计、技术秘密、计算机软件民事和行政案件；"], ["（二）对国务院部门或者县级以上地方人民政府所作的涉及著作权、商标、不正当竞争等行政行为提起诉讼的行政案件；"], ["（三）涉及驰名商标认定的民事案件。"]]⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["广州知识产权法院对广东省内", "本规定第一条第（一）项和第（三）项", "规定的案件实行跨区域管辖。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["北京市、上海市各中级人民法院和广州市中级人民法院不再受理知识产权民事和行政案件。"], []⟩,
    ⟨["广东省其他中级人民法院不再受理", "本规定第一条第（一）项和第（三）项", "规定的案件。"], []⟩,
    ⟨["北京市、上海市、广东省各基层人民法院不再受理", "本规定第一条第（一）项和第（三）项", "规定的案件。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["案件标的既包含", "本规定第一条第（一）项和第（三）项", "规定的内容，又包含其他内容的，按", "本规定第一条", "和", "第二条", "的规定确定管辖。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["下列第一审行政案件由北京知识产权法院管辖："], [["（一）不服国务院部门作出的有关专利、商标、植物新品种、集成电路布图设计等知识产权的授权确权裁定或者决定的；"], ["（二）不服国务院部门作出的有关专利、植物新品种、集成电路布图设计的强制许可决定以及强制许可使用费或者报酬的裁决的；"], ["（三）不服国务院部门作出的涉及知识产权授权确权的其他行政行为的。"]]⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["当事人对知识产权法院所在市的基层人民法院作出的第一审著作权、商标、技术合同、不正当竞争等知识产权民事和行政判决、裁定提起的上诉案件，由知识产权法院审理。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["当事人对知识产权法院作出的第一审判决、裁定提起的上诉案件和依法申请上一级法院复议的案件，由知识产权法院所在地的高级人民法院知识产权审判庭审理，但依法应由最高人民法院审理的除外。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["知识产权法院所在省（直辖市）的基层人民法院在知识产权法院成立前已经受理但尚未审结的", "本规定第一条第（一）项和第（三）项", "规定的案件，由该基层人民法院继续审理。"], []⟩,
    ⟨["除广州市中级人民法院以外，广东省其他中级人民法院在广州知识产权法院成立前已经受理但尚未审结的", "本规定第一条第（一）项和第（三）项", "规定的案件，由该中级人民法院继续审理。"], []⟩] }

/-- 全部 8 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [3]), (2, [0]), (3, [0,0,0]), (4, [0]), (5, [3]), (6, [0]), (7, [0]), (8, [0,0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第8条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 8).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（14 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 3 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 3 },
   { fromArticle := 3, fromPara := 3, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 1 },
   { fromArticle := 3, fromPara := 3, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "本规定第一条", target := .article 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 5, text := "第二条", target := .article 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 3 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 1 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "本规定第一条第（一）项和第（三）项", target := .itemOfArticle 1 3 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第1628次会议通过，根据2020年12月23日最高人民法院",
   "审判委员会第1823次会议通过的《最高人民法院关于修改",
   "〈最高人民法院关于审理侵犯专利权纠纷案件应用法律若干",
   "问题的解释（二）〉等十八件知识产权类司法解释的决定》修正）",
   "为进一步明确北京、上海、广州知识产权法院的案件管辖，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》《全国人民代表大会常务委员会关于在北京、上海、广州设立知识产权法院的决定》等规定，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于北京、上海、广州知识产权法院案件管辖的规定", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac2750531acc
