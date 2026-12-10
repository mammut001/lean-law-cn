-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_f5c0f45b8612471888602e357e67b407

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑事诉讼法》第二百九十二条的解释

法律解释。全国人民代表大会常务委员会，2025-12-27 公布，2025-12-27 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `f5c0f45b8612471888602e357e67b407` 的官方 docx，SHA-256 `ba61c8c78fb4064ea9a26e7090989323146335b484f4d56f72bd89a7226719ce`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据《中华人民共和国立法法》有关规定和司法实践需要，讨论了《中华人民共和国刑事诉讼法》第二百九十二条关于缺席审判程序中有关法律文书送达方式规定的含义问题，解释如下：",
   "《中华人民共和国刑事诉讼法》第二百九十二条中规定的“被告人所在地法律允许的其他方式”，是指被告人所在地的法律、判例、惯例、司法实践等所规定、承认、认可、接受的各种送达方式，包括但不限于邮寄、公告、公示、电子等送达方式。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑事诉讼法》第二百九十二条的解释", category := "法律解释",
    published := "2025-12-27", effective := "2025-12-27", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_f5c0f45b8612471888602e357e67b407
