-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808181865ee3360186d8ed2d79256b

/-! # 第十四届全国人民代表大会第一次会议关于设立第十四届全国人民代表大会专门委员会的决定

有关法律问题和重大问题的决定。全国人民代表大会，2023-03-05 公布，2023-03-05 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181865ee3360186d8ed2d79256b` 的官方 docx，SHA-256 `059dc9cb440086ede3c80289b72d4f69b553f5262f22a8f1b1ffadc6d686ed5c`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["根据《中华人民共和国宪法》和有关法律的规定，第十四届全国人民代表大会第一次会议决定：第十四届全国人民代表大会设立民族委员会、宪法和法律委员会、监察和司法委员会、财政经济委员会、教育科学文化卫生委员会、外事委员会、华侨委员会、环境与资源保护委员会、农业与农村委员会、社会建设委员会。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "第十四届全国人民代表大会第一次会议关于设立第十四届全国人民代表大会专门委员会的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "2023-03-05", effective := "2023-03-05", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808181865ee3360186d8ed2d79256b
