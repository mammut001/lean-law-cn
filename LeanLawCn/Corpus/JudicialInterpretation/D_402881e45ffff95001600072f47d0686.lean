-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff95001600072f47d0686

/-! # 最高人民法院关于人民法院审理事业单位人事争议案件若干问题的规定

司法解释。最高人民法院，2003-08-27 公布，2003-09-05 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff95001600072f47d0686` 的官方 docx，SHA-256 `b5d6d14a56893b71b8981532ba2b4a7173333e3924d1a54ea05d4af641032b5b`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["事业单位与其工作人员之间因辞职、辞退及履行聘用合同所发生的争议，适用《中华人民共和国劳动法》的规定处理。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["当事人对依照国家有关规定设立的人事争议仲裁机构所作的人事争议仲裁裁决不服，自收到仲裁裁决之日起十五日内向人民法院提起诉讼的，人民法院应当依法受理。一方当事人在法定期间内不起诉又不履行仲裁裁决，另一方当事人向人民法院申请执行的，人民法院应当依法执行。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["本规定所称人事争议是指事业单位与其工作人员之间因辞职、辞退及履行聘用合同所发生的争议。"], []⟩] }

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
  ["法释〔2003〕13号",
   "（2003年6月17日最高人民法院审判委员会第1278次会议通过　2003年8月27日最高人民法院公告公布　自2003年9月5日起施行）",
   "为了正确审理事业单位与其工作人员之间的人事争议案件，根据《中华人民共和国劳动法》的规定，现对有关问题规定如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于人民法院审理事业单位人事争议案件若干问题的规定", category := "司法解释",
    published := "2003-08-27", effective := "2003-09-05", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff95001600072f47d0686
