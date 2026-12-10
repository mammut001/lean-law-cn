-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4030eb5e014c

/-! # 海关工作人员使用武器和警械的规定

行政法规。国务院，2011-01-08 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f4030eb5e014c` 的官方 docx，SHA-256 `398fcb1204f878cf5ae51d8e320442690e30050b61a9b97163c6393988e421d2`。

内部引用一共 1 处，按能否找到目标分成 `refs`（1 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为保证海关工作人员依法使用武器和警械，履行职责，根据", "《中华人民共和国海关法》第六条", "的规定，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["海关工作人员使用的武器和警械，经当地公安机关同意后由海关总署统一配发。海关工作人员执行缉私任务时，应当依照本规定使用武器和警械。"], []⟩,
    ⟨["海关工作人员使用的武器和警械包括：轻型枪支、电警棍、手铐及其他经批准列装的武器和警械。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["配发给海关的武器和警械一律公用，不配发个人专用的武器和警械。"], []⟩,
    ⟨["海关工作人员持枪执行缉私任务时，应当随身携带当地公安机关核发的持枪证或者持枪通行证。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["海关工作人员执行缉私任务，遇有下列情形之一的，可以开枪射击："], [["(一)追缉逃跑的走私团伙或者遭遇武装掩护走私，非开枪不足以制服时；"], ["(二)走私分子或者走私嫌疑人以暴力抗拒检查，抢夺武器或者警械，威胁海关工作人员生命安全，非开枪不能自卫时；"], ["(三)走私分子或者走私嫌疑人以暴力劫夺查扣的走私货物、物品和其他证据，非开枪不能制止时。"]]⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["海关工作人员执行缉私任务，遇有下列情形之一的，可以使用警械："], [["(一)走私分子或者走私嫌疑人以暴力抗拒检查或者逃跑时；"], ["(二)走私分子或者走私嫌疑人以暴力抗拒查扣走私货物、物品和其他证据时；"], ["(三)执行缉私任务受到袭击需要自卫时；"], ["(四)遇有其他需要使用警械的情形时。"]]⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["海关工作人员使用武器或者警械时，应当以制服对方为限度。海关工作人员依照", "本规定第四条", "的规定开枪射击时，除特别紧迫的情况外，应当先口头警告或者鸣枪警告，对方一有畏服表现，应当立即停止射击。开枪射击造成人员伤亡的，应当保护现场，并立即向上级海关和当地公安机关报告。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["海关工作人员违反本规定，滥用武器或者警械的，应当根据情节，依法追究有关人员的责任。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["本规定自发布之日起施行。"], []⟩] }

/-- 全部 8 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0,0]), (3, [0,0]), (4, [3]), (5, [4]), (6, [0]), (7, [0]), (8, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第8条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 8).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（1 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第四条", target := .article 4 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1989年5月11日国务院批准　1989年6月19日海关总署、公安部令第7号发布　根据2011年1月8日《国务院关于废止和修改部分行政法规的决定》修订)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "海关工作人员使用武器和警械的规定", category := "行政法规",
    published := "2011-01-08", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4030eb5e014c
