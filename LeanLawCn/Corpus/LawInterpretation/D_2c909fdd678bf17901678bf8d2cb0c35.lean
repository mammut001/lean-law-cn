-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d2cb0c35

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第三十条的解释

法律解释。全国人民代表大会常务委员会，2014-04-24 公布，2014-04-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d2cb0c35` 的官方 docx，SHA-256 `a8b197154780f5e51b973341b2d74c9ac063ec413191c40505ce6a2e247f78ac`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了刑法第三十条的含义及公司、企业、事业单位、机关、团体等单位实施刑法规定的危害社会的行为，法律未规定追究单位的刑事责任的，如何适用刑法有关规定的问题，解释如下：",
   "公司、企业、事业单位、机关、团体等单位实施刑法规定的危害社会的行为，刑法分则和其他法律未规定追究单位的刑事责任的，对组织、策划、实施该危害社会行为的人依法追究刑事责任。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第三十条的解释", category := "法律解释",
    published := "2014-04-24", effective := "2014-04-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d2cb0c35
