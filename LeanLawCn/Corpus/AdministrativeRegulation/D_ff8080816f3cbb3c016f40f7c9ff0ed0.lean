-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f7c9ff0ed0

/-! # 外国在华常住人员携带进境物品进口税收暂行规定

行政法规。国务院，1999-03-10 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f40f7c9ff0ed0` 的官方 docx，SHA-256 `86543bc5ec0f12824c740555adfee8a0046f293964857b1279686530d64c6248`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了贯彻对外开放政策、加强对外交流、促进对外经济贸易的发展，特制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["经中华人民共和国主管部门批准的境外企业、新闻、经贸机构、文化团体及境外法人在我国境内设立的常驻机构(以下简称“常驻机构”)，其获准进境并在我国境内居留一年以上的外国公民、华侨和港、澳、台居民(包括与其共同生活的配偶及未成年子女)等常驻人员(以下简称“常住人员”)，进口的自用物品，适用于本规定。这些人员具体是指："], [["(一)外国企业和其他经济贸易及文化等组织在华常驻机构的常住人员；"], ["(二)外国民间经济贸易和文化团体在华常驻机构的常住人员；"], ["(三)外国在华常驻新闻机构的常驻记者；"], ["(四)在华的中外合资、合作企业及外方独资企业的外方常住人员；"], ["(五)长期来华工作的外籍专家(含港、澳、台地区专家)和华侨专家；"], ["(六)长期来华学习的外国留学生和华侨留学生。"]]⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["上述六类常住人员在华居住一年以上者(即：工作或留学签证有效期超过一年的)，在签证有效期内初次来华携带进境的个人自用的家用摄像机、照相机、便携式收录机、便携式激光唱机、便携式计算机，报经所在地主管海关审核，在每个品种一台的数量限制内，予以免征进口税，超出部分照章征税。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["对符合", "第二条", "规定的外籍专家(含港、澳、台地区专家)或华侨专家携运进境的图书资料、科研仪器、工具、样品、试剂等教学、科研物品，在自用合理数量范围内，免征进口税。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["以上外国人员在华生活、学习、工作期间携带进境的", "第三条", "、", "第四条", "规定以外的行李物品，按《中华人民共和国海关对进出境旅客行李物品监管办法》执行。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["以上规定进口的免税物品，按海关对免税进口物品的有关规定接受海关监管。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["外国(包括地区)驻华使(领)馆、联合国专门机构及国际组织常驻(代表)机构的常驻人员(包括与其同行来华居驻的配偶及未成年子女)携带进境的物品，仍按现行有关规定执行。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["此前的有关政策、规定，凡与本规定不符的，按本规定执行。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["中华人民共和国海关总署依据本规定，制定实施细则。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["本规定自1999年4月1日起执行。"], []⟩] }

/-- 全部 10 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [6]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第10条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 10).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（3 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三条", target := .article 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第四条", target := .article 4 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1999年1月3日经国务院批准　1999年3月10日海关总署发布 自1999年4月1日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "外国在华常住人员携带进境物品进口税收暂行规定", category := "行政法规",
    published := "1999-03-10", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f7c9ff0ed0
