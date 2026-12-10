-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Amendment.D_2c909fdd678bf17901678bf6887d0465

/-! # 中华人民共和国刑法修正案（二）

修正案。全国人民代表大会常务委员会，2001-08-31 公布，2001-08-31 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf6887d0465` 的官方 docx，SHA-256 `f86e02818f993dbac80f77bc0e5c00036b6aa269a6846b6416333d5d2ff4d57d`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为了惩治毁林开垦和乱占滥用林地的犯罪，切实保护森林资源，将刑法第三百四十二条修改为：",
   "“违反土地管理法规，非法占用耕地、林地等农用地，改变被占用土地用途，数量较大，造成耕地、林地等农用地大量毁坏的，处五年以下有期徒刑或者拘役，并处或者单处罚金。”",
   "本修正案自公布之日起施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "中华人民共和国刑法修正案（二）", category := "修正案",
    published := "2001-08-31", effective := "2001-08-31", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Amendment.D_2c909fdd678bf17901678bf6887d0465
