-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff8080817703add20177194a9086201b

/-! # 全国人民代表大会常务委员会关于第十三届全国人民代表大会第三次会议召开时间的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2020-04-29 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080817703add20177194a9086201b` 的官方 docx，SHA-256 `b6f7669fdd0c1a245875bd0fd154207ea3172a4c7f7daf86b3c94249cb0e3f05`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["2020年2月24日，第十三届全国人民代表大会常务委员会第十六次会议决定，适当推迟召开第十三届全国人民代表大会第三次会议，具体开会时间由全国人民代表大会常务委员会另行决定。综合考虑各方面因素，第十三届全国人民代表大会常务委员会第十七次会议决定：中华人民共和国第十三届全国人民代表大会第三次会议于2020年5月22日在北京召开。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于第十三届全国人民代表大会第三次会议召开时间的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2020-04-29", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff8080817703add20177194a9086201b
