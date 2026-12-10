-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d3b60c49

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第二百六十六条的解释

法律解释。全国人民代表大会常务委员会，2014-04-24 公布，2014-04-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d3b60c49` 的官方 docx，SHA-256 `4068503766ba5d013ea94a988aefc3eec3c154b6ab78cbc634d695a2d03537b0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了刑法第二百六十六条的含义及骗取养老、医疗、工伤、失业、生育等社会保险金或者其他社会保障待遇的行为如何适用刑法有关规定的问题，解释如下：",
   "以欺诈、伪造证明材料或者其他手段骗取养老、医疗、工伤、失业、生育等社会保险金或者其他社会保障待遇的，属于刑法第二百六十六条规定的诈骗公私财物的行为。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第二百六十六条的解释", category := "法律解释",
    published := "2014-04-24", effective := "2014-04-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d3b60c49
