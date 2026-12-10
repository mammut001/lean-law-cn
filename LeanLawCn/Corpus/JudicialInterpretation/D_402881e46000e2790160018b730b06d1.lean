-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160018b730b06d1

/-! # 最高人民法院关于如何处理人民检察院提出的暂缓执行建议问题的批复

司法解释。最高人民法院，2000-07-10 公布，2000-07-15 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46000e2790160018b730b06d1` 的官方 docx，SHA-256 `c0e96a1c60f603f070aaa9b0c452fef0d0d33c2e7cc91c150cc0e134aa7fbf2d`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2000〕16号",
   "（2000年6月30日最高人民法院审判委员会第1121次会议通过　2000年7月10日最高人民法院公告公布　自2000年7月15日起施行）",
   "广东省高级人民法院：",
   "你院粤高法民〔1998〕186号《关于检察机关对法院生效民事判决建议暂缓执行是否采纳的请示》收悉。经研究，答复如下：",
   "根据《中华人民共和国民事诉讼法》的规定，人民检察院对人民法院生效民事判决提出暂缓执行的建议没有法律依据。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于如何处理人民检察院提出的暂缓执行建议问题的批复", category := "司法解释",
    published := "2000-07-10", effective := "2000-07-15", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160018b730b06d1
