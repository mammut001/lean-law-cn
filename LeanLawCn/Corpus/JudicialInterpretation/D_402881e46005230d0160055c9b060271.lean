-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160055c9b060271

/-! # 最高人民法院予以废止的2000年底以前发布的有关司法解释目录（第四批）

司法解释。最高人民法院，2001-12-27 公布，2001-12-28 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46005230d0160055c9b060271` 的官方 docx，SHA-256 `8409190b4ce24adb595f5857035efab471be0d52f53f6ae779e5d2aadbd51230`。

全文不分条，放在 `preamble` 里。

原文有 1 个表格，没有收入。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2001〕32号",
   "（2001年12月24日最高人民法院审判委员会第1202次会议",
   "通过　2001年12月27日最高人民法院公告公布",
   "自2001年12月28日起不再适用）"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院予以废止的2000年底以前发布的有关司法解释目录（第四批）", category := "司法解释",
    published := "2001-12-27", effective := "2001-12-28", status := "有效",
    preamble := preamble, articles := [], appendix := appendix }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160055c9b060271
