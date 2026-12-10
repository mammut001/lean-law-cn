-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8cd440bef

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》有关文物的规定适用于具有科学价值的古脊椎动物化石、古人类化石的解释

法律解释。全国人民代表大会常务委员会，2005-12-29 公布，2005-12-29 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8cd440bef` 的官方 docx，SHA-256 `9d8ccd78d98f3deeff2929d31ea66039278ccdfe63bdc046c40119c5434a3b71`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了关于走私、盗窃、损毁、倒卖或者非法转让具有科学价值的古脊椎动物化石、古人类化石的行为适用刑法有关规定的问题，解释如下：",
   "刑法有关文物的规定，适用于具有科学价值的古脊椎动物化石、古人类化石。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》有关文物的规定适用于具有科学价值的古脊椎动物化石、古人类化石的解释", category := "法律解释",
    published := "2005-12-29", effective := "2005-12-29", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8cd440bef
