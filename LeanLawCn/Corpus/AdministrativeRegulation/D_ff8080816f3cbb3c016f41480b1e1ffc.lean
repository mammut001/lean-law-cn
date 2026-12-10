-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41480b1e1ffc

/-! # 仲裁委员会登记暂行办法

行政法规。国务院，1995-07-28 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f41480b1e1ffc` 的官方 docx，SHA-256 `ae4d647b3f21f725cd19eb2cea1d5850bb78622d08a0c0f4ad5e84f94c3b6d3e`。

内部引用一共 4 处，按能否找到目标分成 `refs`（4 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["根据《中华人民共和国仲裁法》(以下简称仲裁法)，制定本办法。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["仲裁委员会的登记机关是省、自治区、直辖市的司法行政部门。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["仲裁委员会可以在直辖市和省、自治区人民政府所在地的市设立，也可以根据需要在其他设区的市设立，不按行政区划层层设立。"], []⟩,
    ⟨["设立仲裁委员会，应当向登记机关办理设立登记；未经设立登记的，仲裁裁决不具有法律效力。"], []⟩,
    ⟨["办理设立登记，应当向登记机关提交下列文件："], [["(一)设立仲裁委员会申请书；"], ["(二)组建仲裁委员会的市的人民政府设立仲裁委员会的文件；"], ["(三)仲裁委员会章程；"], ["(四)必要的经费证明；"], ["(五)仲裁委员会住所证明；"], ["(六)聘任的仲裁委员会组成人员的聘书副本；"], ["(七)拟聘任的仲裁员名册。"]]⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["登记机关应当在收到", "本办法第三条第三款", "规定的文件之日起10日内，对符合设立条件的仲裁委员会予以设立登记，并发给登记证书；对符合设立条件，但所提供的文件不符合", "本办法第三条第三款", "规定的，在要求补正后予以登记；对不符合", "本办法第三条第一款", "规定的，不予登记。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["仲裁委员会变更住所、组成人员，应当在变更后的10日内向登记机关备案，并向登记机关提交与变更事项有关的文件。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["仲裁委员会决议终止的，应当向登记机关办理注销登记。"], []⟩,
    ⟨["仲裁委员会办理注销登记，应当向登记机关提交下列文件或者证书："], [["(一)注销登记申请书；"], ["(二)组建仲裁委员会的市的人民政府同意注销该仲裁委员会的文件；"], ["(三)有关机关确认的清算报告；"], ["(四)仲裁委员会登记证书。"]]⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["登记机关应当自收到", "本办法第六条第二款", "规定的文件、证书之日起10日内，对符合终止条件的仲裁委员会予以注销登记，收回仲裁委员会登记证书。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["登记机关对仲裁委员会的设立登记、注销登记，自作出登记之日起生效，予以公告，并报国务院司法行政部门备案。"], []⟩,
    ⟨["仲裁委员会登记证书，由国务院司法行政部门负责印制。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["仲裁法施行前在直辖市和省、自治区人民政府所在地的市以及其他设区的市设立的仲裁机构，应当依照仲裁法和国务院的有关规定重新组建，并依照本办法申请设立登记；未重新组建的，自仲裁法施行之日起届满1年时终止。"], []⟩,
    ⟨["仲裁法施行前设立的不符合仲裁法规定的其他仲裁机构，自仲裁法施行之日起终止。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["本办法自1995年9月1日起施行。"], []⟩] }

/-- 全部 10 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0,0,7]), (4, [0]), (5, [0]), (6, [0,4]), (7, [0]), (8, [0,0]), (9, [0,0]), (10, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第10条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 10).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（4 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本办法第三条第三款", target := .para 3 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "本办法第三条第三款", target := .para 3 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 5, text := "本办法第三条第一款", target := .para 3 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "本办法第六条第二款", target := .para 6 2 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1995年7月28日国务院发布　自1995年9月1日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "仲裁委员会登记暂行办法", category := "行政法规",
    published := "1995-07-28", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41480b1e1ffc
