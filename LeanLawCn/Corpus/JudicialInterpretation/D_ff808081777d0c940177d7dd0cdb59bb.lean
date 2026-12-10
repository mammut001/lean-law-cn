-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177d7dd0cdb59bb

/-! # 最高人民法院关于适用《中华人民共和国外商投资法》若干问题的解释

司法解释。最高人民法院，2019-12-26 公布，2020-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d0c940177d7dd0cdb59bb` 的官方 docx，SHA-256 `56089af9bfd3c5440d6b8dd7b9f8c2a4d72479545bb66d09715f3548fa3ae081`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["本解释所称投资合同，是指外国投资者即外国的自然人、企业或者其他组织因直接或者间接在中国境内进行投资而形成的相关协议，包括设立外商投资企业合同、股份转让合同、股权转让合同、财产份额或者其他类似权益转让合同、新建项目合同等协议。"], []⟩,
    ⟨["外国投资者因赠与、财产分割、企业合并、企业分立等方式取得相应权益所产生的合同纠纷，适用本解释。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["对外商投资法", "第四条", "所指的外商投资准入负面清单之外的领域形成的投资合同，当事人以合同未经有关行政主管部门批准、登记为由主张合同无效或者未生效的，人民法院不予支持。"], []⟩,
    ⟨["前款", "规定的投资合同签订于外商投资法施行前，但人民法院在外商投资法施行时尚未作出生效裁判的，适用", "前款", "规定认定合同的效力。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["外国投资者投资外商投资准入负面清单规定禁止投资的领域，当事人主张投资合同无效的，人民法院应予支持。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["外国投资者投资外商投资准入负面清单规定限制投资的领域，当事人以违反限制性准入特别管理措施为由，主张投资合同无效的，人民法院应予支持。"], []⟩,
    ⟨["人民法院作出生效裁判前，当事人采取必要措施满足准入特别管理措施的要求，当事人主张", "前款", "规定的投资合同有效的，应予支持。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["在生效裁判作出前，因外商投资准入负面清单调整，外国投资者投资不再属于禁止或者限制投资的领域，当事人主张投资合同有效的，人民法院应予支持。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["人民法院审理香港特别行政区、澳门特别行政区投资者、定居在国外的中国公民在内地、台湾地区投资者在大陆投资产生的相关纠纷案件，可以参照适用本解释。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["本解释自2020年1月1日起施行。"], []⟩,
    ⟨["本解释施行前本院作出的有关司法解释与本解释不一致的，以本解释为准。"], []⟩] }

/-- 全部 7 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0,0]), (2, [0,0]), (3, [0]), (4, [0,0]), (5, [0]), (6, [0]), (7, [0,0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第7条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 7).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（3 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 2 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 2, text := "前款", target := .para 2 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 4 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2019〕20号",
   "（2019年12月16日最高人民法院审判委员会第1787次会议通过，自2020年1月1日起施行）",
   "为正确适用《中华人民共和国外商投资法》，依法平等保护中外投资者合法权益，营造稳定、公平、透明的法治化营商环境，结合审判实践，就人民法院审理平等主体之间的投资合同纠纷案件适用法律问题作出如下解释。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于适用《中华人民共和国外商投资法》若干问题的解释", category := "司法解释",
    published := "2019-12-26", effective := "2020-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177d7dd0cdb59bb
