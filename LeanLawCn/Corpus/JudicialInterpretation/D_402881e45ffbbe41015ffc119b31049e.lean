-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc119b31049e

/-! # 最高人民法院、最高人民检察院关于不再追诉去台人员在中华人民共和国成立前的犯罪行为的公告

司法解释。最高人民法院、最高人民检察院，1988-03-14 公布，1988-03-14 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc119b31049e` 的官方 docx，SHA-256 `daf499c8a70be6377f67f5e10cd615d01220d4f1c3bff71312c740600f06745c`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["关于不再追诉去台人员在中华人民共和国",
   "成立前的犯罪行为的公告",
   "（1988年3月14日）",
   "台湾同胞来祖国大陆探亲旅游的日益增多，这对于促进海峡两岸的“三通”和实现祖国和平统一大业将起到积极的作用。为此，对去台人员中在中华人民共和国成立前在大陆犯有罪行的，根据《中华人民共和国刑法》第七十六条关于对犯罪追诉时效的规定的精神，决定对其当时所犯罪行不再追诉。",
   "来祖国大陆的台湾同胞应遵守国家的法律，其探亲、旅游、贸易、投资等正当活动，均受法律保护。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院、最高人民检察院关于不再追诉去台人员在中华人民共和国成立前的犯罪行为的公告", category := "司法解释",
    published := "1988-03-14", effective := "1988-03-14", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc119b31049e
