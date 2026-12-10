-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5bfbf00d7

/-! # 全国人民代表大会常务委员会关于批准中央军事委员会《关于授予军队离休干部中国人民解放军功勋荣誉章的规定》的决定

法律。全国人民代表大会常务委员会，1988-07-01 公布，1988-07-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf5bfbf00d7` 的官方 docx，SHA-256 `8b90b6e54565842691556286ac3e510d9c7d4543b60b447059850ecbdab8bd1a`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会常务委员会第二次会议决定：批准中央军事委员会《关于授予军队离休干部中国人民解放军功勋荣誉章的规定》，由中央军事委员会公布施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于批准中央军事委员会《关于授予军队离休干部中国人民解放军功勋荣誉章的规定》的决定", category := "法律",
    published := "1988-07-01", effective := "1988-07-01", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5bfbf00d7
