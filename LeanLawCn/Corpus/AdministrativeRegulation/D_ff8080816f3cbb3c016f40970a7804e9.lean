-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40970a7804e9

/-! # 国务院关于在香港特别行政区同时升挂使用国旗区旗的规定

行政法规。国务院，1997-06-05 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f40970a7804e9` 的官方 docx，SHA-256 `cf9d1c5f336c6ae99157fec21741fce7bffd070b4874bd4513f2908f354443a4`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1997年6月5日国务院第58次常务会议通过　1997年6月5日中华人民共和国国务院令第219号发布　自1997年7月1日起施行)",
   "根据《中华人民共和国国旗法》的有关规定，自1997年7月1日起，在香港特别行政区同时升挂、使用国旗和区旗时，按照下列规定执行：",
   "一、凡国旗和区旗同时升挂、使用时，应当将国旗置于中心、较高或者突出的位置。",
   "二、凡国旗和区旗同时或者并列升挂、使用时，国旗应当大于区旗，国旗在右，区旗在左。",
   "三、列队举持国旗和区旗行进时，国旗应当在区旗之前。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "国务院关于在香港特别行政区同时升挂使用国旗区旗的规定", category := "行政法规",
    published := "1997-06-05", effective := "", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40970a7804e9
