-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d4940c5d

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑事诉讼法》第七十九条第三款的解释

法律解释。全国人民代表大会常务委员会，2014-04-24 公布，2014-04-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d4940c5d` 的官方 docx，SHA-256 `c64241115af023cb91564124878370d322fc1fba14fb4bb5b871e0b5c02bf196`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了刑事诉讼法第七十九条第三款关于违反取保候审、监视居住规定情节严重可以逮捕的规定，是否适用于可能判处徒刑以下刑罚的犯罪嫌疑人、被告人的问题，解释如下：",
   "根据刑事诉讼法第七十九条第三款的规定，对于被取保候审、监视居住的可能判处徒刑以下刑罚的犯罪嫌疑人、被告人，违反取保候审、监视居住规定，严重影响诉讼活动正常进行的，可以予以逮捕。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑事诉讼法》第七十九条第三款的解释", category := "法律解释",
    published := "2014-04-24", effective := "2014-04-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d4940c5d
