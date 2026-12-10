-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5acd40087

/-! # 第五届全国人民代表大会常务委员会关于批准《国务院关于职工探亲待遇的规定》的决议

法律。全国人民代表大会常务委员会，1981-03-06 公布，1981-03-06 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf5acd40087` 的官方 docx，SHA-256 `473532b9f51373e1abdc1317f93f3320368f6f1e3e5f5eaee3257ac189a5c248`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第五届全国人民代表大会常务委员会第十七次会议决定：批准《国务院关于职工探亲待遇的规定》，由国务院公布施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "第五届全国人民代表大会常务委员会关于批准《国务院关于职工探亲待遇的规定》的决议", category := "法律",
    published := "1981-03-06", effective := "1981-03-06", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5acd40087
