-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4124064b198f

/-! # 中华人民共和国境内外国人宗教活动管理规定

行政法规。国务院，1994-01-31 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f4124064b198f` 的官方 docx，SHA-256 `d7e7510875274dc167c0ed39df00fbda6be1d42b97ca936866d75b9b21778fe2`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了保障中华人民共和国境内外国人的宗教信仰自由，维护社会公共利益，根据宪法，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["中华人民共和国尊重在中国境内的外国人的宗教信仰自由，保护外国人在宗教方面同中国宗教界进行的友好往来和文化学术交流活动。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["外国人可以在中国境内的寺院、宫观、清真寺、教堂等宗教活动场所参加宗教活动。经省、自治区、直辖市以上宗教团体的邀请，外国人可以在中国宗教活动场所讲经、讲道。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["外国人可以在县级以上人民政府宗教事务部门认可的场所举行外国人参加的宗教活动。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["外国人在中国境内，可以邀请中国宗教教职人员为其举行洗礼、婚礼、葬礼和道场法会等宗教仪式。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["外国人进入中国国境，可以携带本人自用的宗教印刷品、宗教音像制品和其他宗教用品；携带超出本人自用的宗教印刷品、宗教音像制品和其他宗教用品入境，按照中国海关的有关规定办理。"], []⟩,
    ⟨["禁止携带有危害中国社会公共利益内容的宗教印刷品和宗教音像制品入境。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["外国人在中国境内招收为培养宗教教职人员的留学人员或者到中国宗教院校留学和讲学，按照中国的有关规定办理。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["外国人在中国境内进行宗教活动，应当遵守中国的法律、法规，不得在中国境内成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校，不得在中国公民中发展教徒、委任宗教教职人员和进行其他传教活动。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["外国人违反本规定进行宗教活动的，县级以上人民政府宗教事务部门和其他有关部门应当予以劝阻、制止；构成违反外国人入境出境管理行为或者治安管理行为的，由公安机关依法进行处罚；构成犯罪的，由司法机关依法追究刑事责任。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["外国组织在中华人民共和国境内的宗教活动适用本规定。"], []⟩] }

/-- 第11条 -/
def a11 : Article :=
  { num := 11, path := "",
    paras := [
    ⟨["侨居国外的中国公民在中国境内，台湾居民在大陆，香港、澳门居民在内地进行宗教活动，参照本规定执行。"], []⟩] }

/-- 第12条 -/
def a12 : Article :=
  { num := 12, path := "",
    paras := [
    ⟨["本规定由国务院宗教事务部门负责解释。"], []⟩] }

/-- 第13条 -/
def a13 : Article :=
  { num := 13, path := "",
    paras := [
    ⟨["本规定自发布之日起施行。"], []⟩] }

/-- 全部 13 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0,0]), (7, [0]), (8, [0]), (9, [0]), (10, [0]), (11, [0]), (12, [0]),
   (13, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第13条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 13).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1994年1月31日中华人民共和国国务院令第144号发布　自发布之日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "中华人民共和国境内外国人宗教活动管理规定", category := "行政法规",
    published := "1994-01-31", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4124064b198f
