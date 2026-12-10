-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff8080817703add20177194676dd2003

/-! # 全国人民代表大会常务委员会关于推迟召开第十三届全国人民代表大会第三次会议的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2020-02-24 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080817703add20177194676dd2003` 的官方 docx，SHA-256 `9a77ea634ee9d65682c837a65cf88e74c2d86bcebf70d7cb8e86930097183cb4`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["2019年12月28日，第十三届全国人民代表大会常务委员会第十五次会议决定，第十三届全国人民代表大会第三次会议于2020年3月5日在北京召开。鉴于近期以来发生新冠肺炎的重大疫情，为了贯彻落实党中央统筹推进疫情防控和经济社会发展工作重大决策部署，继续做好疫情防控工作，切实保障人民群众生命健康安全，第十三届全国人民代表大会常务委员会第十六次会议决定：适当推迟召开第十三届全国人民代表大会第三次会议，具体开会时间由全国人民代表大会常务委员会另行决定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于推迟召开第十三届全国人民代表大会第三次会议的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2020-02-24", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff8080817703add20177194676dd2003
