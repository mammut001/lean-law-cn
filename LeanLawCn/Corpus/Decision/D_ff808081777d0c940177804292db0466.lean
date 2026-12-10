-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d0c940177804292db0466

/-! # 全国人民代表大会关于国务院提请审议授权深圳市制定深圳经济特区法规和规章的议案的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1989-04-04 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d0c940177804292db0466` 的官方 docx，SHA-256 `4d6b2326ba09a14352bde4d748376c6bacbac4bb5c208812163ea7f313991d2b`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会第二次会议审议了国务院提请授权深圳市人民代表大会及其常务委员会和深圳市人民政府分别制定深圳经济特区法规和深圳经济特区规章的议案，决定：授权全国人民代表大会常务委员会在深圳市依法选举产生市人民代表大会及其常务委员会后，对国务院提出的上述议案进行审议，作出相应决定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于国务院提请审议授权深圳市制定深圳经济特区法规和规章的议案的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1989-04-04", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d0c940177804292db0466
