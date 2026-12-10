-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff80808176f4df3701771958f5af365c

/-! # 全国人民代表大会常务委员会关于增加《中华人民共和国香港特别行政区基本法》附件三所列全国性法律的决定（2020）

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2020-06-30 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80808176f4df3701771958f5af365c` 的官方 docx，SHA-256 `b272976acf5d877d469a857ce4c51e095843308b53244e72c0bf61e12a370a58`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["根据《全国人民代表大会关于建立健全香港特别行政区维护国家安全的法律制度和执行机制的决定》，第十三届全国人民代表大会常务委员会第二十次会议决定：在《中华人民共和国香港特别行政区基本法》附件三中增加全国性法律《中华人民共和国香港特别行政区维护国家安全法》，并由香港特别行政区在当地公布实施。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于增加《中华人民共和国香港特别行政区基本法》附件三所列全国性法律的决定（2020）", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2020-06-30", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff80808176f4df3701771958f5af365c
