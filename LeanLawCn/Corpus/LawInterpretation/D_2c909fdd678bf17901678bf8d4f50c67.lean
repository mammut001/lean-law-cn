-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d4f50c67

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑事诉讼法》第二百七十一条第二款的解释

法律解释。全国人民代表大会常务委员会，2014-04-24 公布，2014-04-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d4f50c67` 的官方 docx，SHA-256 `caebc346a3562a5386d8b9affb1914993fc9c26d89003a7fee44ea0f35565e70`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了刑事诉讼法第二百七十一条第二款的含义及被害人对附条件不起诉的案件能否依照第一百七十六条的规定向人民法院起诉的问题，解释如下：",
   "人民检察院办理未成年人刑事案件，在作出附条件不起诉的决定以及考验期满作出不起诉的决定以前，应当听取被害人的意见。被害人对人民检察院对未成年犯罪嫌疑人作出的附条件不起诉的决定和不起诉的决定，可以向上一级人民检察院申诉，不适用刑事诉讼法第一百七十六条关于被害人可以向人民法院起诉的规定。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑事诉讼法》第二百七十一条第二款的解释", category := "法律解释",
    published := "2014-04-24", effective := "2014-04-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d4f50c67
