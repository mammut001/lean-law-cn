-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb936cb004d1

/-! # 最高人民检察院关于非法经营国际或港澳台地区电信业务行为法律适用问题的批复

司法解释。最高人民检察院，2002-02-06 公布，2002-02-11 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb5c4c015ffb936cb004d1` 的官方 docx，SHA-256 `b552b23475eb6ae033be15cd0a8e5f360f5260b427ccb30ed33f2d598f9671b4`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第一百零二次会议通过）",
   "高检发释字〔2002〕1号",
   "福建省人民检察院：",
   "你院《关于如何适用刑法第二百二十五条第（四）项规定的请示》（闽检〔2000〕65号）收悉。经研究，批复如下：",
   "违反《中华人民共和国电信条例》规定，采取租用电信国际专线、私设转接设备或者其他方法，擅自经营国际或者香港特别行政区、澳门特别行政区和台湾地区电信业务进行营利活动，扰乱电信市场管理秩序，情节严重的，应当依照《刑法》第二百二十五条第（四）项的规定，以非法经营罪追究刑事责任。",
   "此复。",
   "最高人民检察院",
   "2002年2月6日"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民检察院关于非法经营国际或港澳台地区电信业务行为法律适用问题的批复", category := "司法解释",
    published := "2002-02-06", effective := "2002-02-11", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb936cb004d1
