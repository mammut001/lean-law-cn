-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160055a9a340211

/-! # 最高人民法院予以废止的2000年底以前发布的有关司法解释目录（第五批）

司法解释。最高人民法院，2002-03-06 公布，2002-03-10 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46005230d0160055a9a340211` 的官方 docx，SHA-256 `725a46e57a1fe93887580bfb0ba77de07b84751206849c38bcd897960781b247`。

全文不分条，放在 `preamble` 里。

原文有 1 个表格，没有收入。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2002〕6号",
   "（2002年2月22日最高人民法院审判委员会第1214次会议",
   "通过　2002年3月6日最高人民法院公告公布",
   "自2002年3月10日起不再适用）"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院予以废止的2000年底以前发布的有关司法解释目录（第五批）", category := "司法解释",
    published := "2002-03-06", effective := "2002-03-10", status := "有效",
    preamble := preamble, articles := [], appendix := appendix }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160055a9a340211
