-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8cb2f0bb3

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第二百九十四条第一款的解释

法律解释。全国人民代表大会常务委员会，2002-04-28 公布，2002-04-28 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8cb2f0bb3` 的官方 docx，SHA-256 `4d6223b6335d80ec0303a2c3f95560c7f75200c9a61e5e4cff0559b799cf1da1`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会讨论了刑法第二百九十四条第一款规定的“黑社会性质的组织”的含义问题，解释如下：",
   "刑法第二百九十四条第一款规定的“黑社会性质的组织”应当同时具备以下特征：",
   "（一）形成较稳定的犯罪组织，人数较多，有明确的组织者、领导者，骨干成员基本固定；",
   "（二）有组织地通过违法犯罪活动或者其他手段获取经济利益，具有一定的经济实力，以支持该组织的活动；",
   "（三）以暴力、威胁或者其他手段，有组织地多次进行违法犯罪活动，为非作恶，欺压、残害群众；",
   "（四）通过实施违法犯罪活动，或者利用国家工作人员的包庇或者纵容，称霸一方，在一定区域或者行业内，形成非法控制或者重大影响，严重破坏经济、社会生活秩序。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第二百九十四条第一款的解释", category := "法律解释",
    published := "2002-04-28", effective := "2002-04-28", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8cb2f0bb3
