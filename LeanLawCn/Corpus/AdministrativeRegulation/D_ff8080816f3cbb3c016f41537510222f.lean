-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41537510222f

/-! # 国家行政机关及其工作人员在国内公务活动中不得赠送和接受礼品的规定

行政法规。国务院，1988-12-01 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f41537510222f` 的官方 docx，SHA-256 `307f447e4f91d16cedb231d6e4aa760d39a8a15c26180fa32ed4ad23926f771a`。

内部引用一共 2 处，按能否找到目标分成 `refs`（2 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了严肃政纪，保持国家行政机关及其工作人员廉洁，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["国家行政机关及其工作人员在国内公务活动中，不得赠送和接受礼品。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["国家行政机关及其工作人员不得假借名义或者以变相形式赠送和接受礼品："], [["(一)以鉴定会、评比会、业务会、订货会、展销会、招待会、茶话会、新闻发布会、座谈会、研讨会以及其他会议的形式；"], ["(二)以祝贺春节、元旦、国庆节、中秋节和其他节假日的名义；"], ["(三)以试用、借用、品尝、鉴定的名义；"], ["(四)以祝寿、生日、婚丧嫁娶的名义；"], ["(五)以其他形式和名义。"]]⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["本规定所称的礼品，是指礼物、礼金、礼券以及以象征性低价收款的物品。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["国家行政机关违反本规定第二、三条的规定，对负直接责任的机关有关领导人和直接责任者，根据数额多少，情节轻重，分别给予警告、记过、记大过、降级直至撤职处分。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["国家行政机关工作人员，违反本规定第二、三条的规定，接受礼品的，根据数额多少，情节轻重，分别给予警告、记过、记大过、降级直至撤职处分。"], []⟩,
    ⟨["国家行政机关工作人员，违反本规定第二、三条的规定，赠送礼品的，应当给予批评教育；影响很坏的，给予警告或者记过处分。"], []⟩,
    ⟨["各级国家行政机关的领导人违反", "前两款", "规定的，从重处分。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["国家行政机关及其工作人员违反本规定第二、三条的规定，数额较少、情节轻微，经批评教育表示悔改的，可以免予行政处分。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["国家行政机关及其工作人员为谋取不正当利益而赠送、接受或者索取礼品的，按照国家有关惩治行贿、受贿的法律、法规处理。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["对接收的礼品必须在一个月内交出并上交国库。所收礼品不按期交出的，按贪污论处。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["对国家行政机关工作人员赠送和接受礼品的行政处分，依照国家行政机关工作人员的管理权限和行政处分程序的规定办理。"], []⟩] }

/-- 第11条 -/
def a11 : Article :=
  { num := 11, path := "",
    paras := [
    ⟨["本规定由各级国家行政机关执行，各级监察部门负责监督、检查。"], []⟩] }

/-- 第12条 -/
def a12 : Article :=
  { num := 12, path := "",
    paras := [
    ⟨["各省、自治区、直辖市人民政府可以根据本规定制定实施办法。"], []⟩] }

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
  [(1, [0]), (2, [0]), (3, [5]), (4, [0]), (5, [0]), (6, [0,0,0]), (7, [0]), (8, [0]), (9, [0]), (10, [0]), (11, [0]), (12, [0]),
   (13, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第13条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 13).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（2 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 6, fromPara := 3, fromItem := 0, piece := 1, text := "前两款", target := .para 6 1 },
   { fromArticle := 6, fromPara := 3, fromItem := 0, piece := 1, text := "前两款", target := .para 6 2 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1988年11月22日国务院第26次常务会议通过　1988年12月1日中华人民共和国国务院令第20号发布　自发布之日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "国家行政机关及其工作人员在国内公务活动中不得赠送和接受礼品的规定", category := "行政法规",
    published := "1988-12-01", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41537510222f
