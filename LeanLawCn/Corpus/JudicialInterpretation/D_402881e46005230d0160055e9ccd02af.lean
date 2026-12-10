-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160055e9ccd02af

/-! # 最高人民法院予以废止的2000年底以前发布的有关司法解释目录（第六批）

司法解释。最高人民法院，2002-05-23 公布，2002-05-29 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46005230d0160055e9ccd02af` 的官方 docx，SHA-256 `6f655ff4643bb753de34318cc9b985515e3af1c919e23d48145e5aed1bb9315d`。

全文不分条，放在 `preamble` 里。

原文有 1 个表格，没有收入。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2002〕13号",
   "（2002年2月22日最高人民法院审判委员会第1214次会议",
   "通过　2002年5月23日最高人民法院公告公布",
   "自2002年5月29日起不再适用）"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院予以废止的2000年底以前发布的有关司法解释目录（第六批）", category := "司法解释",
    published := "2002-05-23", effective := "2002-05-29", status := "有效",
    preamble := preamble, articles := [], appendix := appendix }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160055e9ccd02af
