-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdceb30181d801c31c4070

/-! # 最高人民法院关于适用《中华人民共和国民事诉讼法》的解释：引用其他法律

按目标计一共 228 处。228 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）188 处，都找得到。其中 188 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条第一项", target := .itemOfArticle 19 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第一项", target := .itemOfArticle 34 1 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第二款", target := .para 38 2 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第二款", target := .para 38 2 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条第一款", target := .para 39 1 },
   { fromArticle := 48, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "第五十一条", target := .article 51 },
   { fromArticle := 73, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十五条", target := .article 135 },
   { fromArticle := 75, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 75, fromPara := 1, fromItem := 0, piece := 3, text := "第五十七条", target := .article 57 },
   { fromArticle := 75, fromPara := 1, fromItem := 0, piece := 5, text := "第二百零六条", target := .article 206 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 3, text := "第五十七条", target := .article 57 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 80, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 81, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条", target := .article 59 },
   { fromArticle := 85, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第二款第二项", target := .item 61 2 2 },
   { fromArticle := 86, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第二款第二项", target := .item 61 2 2 },
   { fromArticle := 87, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第二款第三项", target := .item 61 2 3 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 94, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条第二款", target := .para 67 2 },
   { fromArticle := 96, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条第二款", target := .para 67 2 },
   { fromArticle := 96, fromPara := 1, fromItem := 3, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 98, fromPara := 1, fromItem := 0, piece := 1, text := "第八十四条第一款", target := .para 84 1 },
   { fromArticle := 102, fromPara := 1, fromItem := 0, piece := 1, text := "第六十八条", target := .article 68 },
   { fromArticle := 102, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十八条第一款", target := .para 118 1 },
   { fromArticle := 111, fromPara := 1, fromItem := 0, piece := 1, text := "第七十三条", target := .article 73 },
   { fromArticle := 113, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 118, fromPara := 1, fromItem := 0, piece := 1, text := "第七十七条", target := .article 77 },
   { fromArticle := 122, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条", target := .article 82 },
   { fromArticle := 125, fromPara := 1, fromItem := 0, piece := 1, text := "第八十五条第二款", target := .para 85 2 },
   { fromArticle := 126, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十六条", target := .article 126 },
   { fromArticle := 127, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第三款", target := .para 59 3 },
   { fromArticle := 127, fromPara := 1, fromItem := 0, piece := 3, text := "第二百一十二条", target := .article 212 },
   { fromArticle := 127, fromPara := 1, fromItem := 0, piece := 15, text := "第二百三十条", target := .article 230 },
   { fromArticle := 128, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十二条", target := .article 152 },
   { fromArticle := 128, fromPara := 1, fromItem := 0, piece := 3, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 130, fromPara := 2, fromItem := 0, piece := 1, text := "第八十九条", target := .article 89 },
   { fromArticle := 134, fromPara := 1, fromItem := 0, piece := 1, text := "第九十一条", target := .article 91 },
   { fromArticle := 135, fromPara := 2, fromItem := 0, piece := 1, text := "第九十条第二款", target := .para 90 2 },
   { fromArticle := 144, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十五条", target := .article 115 },
   { fromArticle := 151, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零一条第一款第四项", target := .item 101 1 4 },
   { fromArticle := 152, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零三条", target := .article 103 },
   { fromArticle := 152, fromPara := 1, fromItem := 0, piece := 3, text := "第一百零四条", target := .article 104 },
   { fromArticle := 170, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零九条第三项", target := .itemOfArticle 109 3 },
   { fromArticle := 172, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 173, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十条", target := .article 240 },
   { fromArticle := 174, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十二条", target := .article 112 },
   { fromArticle := 176, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十三条", target := .article 113 },
   { fromArticle := 178, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十三条至第一百一十七条", target := .articleRange 113 117 },
   { fromArticle := 183, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十三条至第一百一十六条", target := .articleRange 113 116 },
   { fromArticle := 187, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条第一款第五项", target := .item 114 1 5 },
   { fromArticle := 188, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条第一款第六项", target := .item 114 1 6 },
   { fromArticle := 189, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 190, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十五条", target := .article 115 },
   { fromArticle := 190, fromPara := 2, fromItem := 0, piece := 1, text := "第五十九条第三款", target := .para 59 3 },
   { fromArticle := 190, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十五条", target := .article 115 },
   { fromArticle := 191, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十五条", target := .article 115 },
   { fromArticle := 191, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十六条", target := .article 116 },
   { fromArticle := 192, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 193, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十八条第一款", target := .para 118 1 },
   { fromArticle := 194, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 208, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 208, fromPara := 3, fromItem := 0, piece := 1, text := "第一百二十七条", target := .article 127 },
   { fromArticle := 212, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十七条", target := .article 127 },
   { fromArticle := 214, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十七条第七项", target := .itemOfArticle 127 7 },
   { fromArticle := 215, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十七条第二项", target := .itemOfArticle 127 2 },
   { fromArticle := 220, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 220, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十七条", target := .article 137 },
   { fromArticle := 220, fromPara := 1, fromItem := 0, piece := 5, text := "第一百五十九条", target := .article 159 },
   { fromArticle := 223, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十条第一款", target := .para 130 1 },
   { fromArticle := 223, fromPara := 2, fromItem := 0, piece := 1, text := "第一百三十条第二款", target := .para 130 2 },
   { fromArticle := 224, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十六条第四项", target := .itemOfArticle 136 4 },
   { fromArticle := 231, fromPara := 1, fromItem := 0, piece := 1, text := "第六十八条第二款", target := .para 68 2 },
   { fromArticle := 235, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十六条", target := .article 146 },
   { fromArticle := 235, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 236, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十六条", target := .article 146 },
   { fromArticle := 243, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十二条", target := .article 152 },
   { fromArticle := 245, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十七条第一款第七项", target := .item 157 1 7 },
   { fromArticle := 251, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十三条", target := .article 143 },
   { fromArticle := 256, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十条", target := .article 160 },
   { fromArticle := 261, fromPara := 1, fromItem := 0, piece := 1, text := "第九十条", target := .article 90 },
   { fromArticle := 261, fromPara := 1, fromItem := 0, piece := 3, text := "第一百六十二条", target := .article 162 },
   { fromArticle := 263, fromPara := 1, fromItem := 12, piece := 1, text := "第一百六十五条", target := .article 165 },
   { fromArticle := 264, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十条第二款", target := .para 160 2 },
   { fromArticle := 271, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十五条", target := .article 165 },
   { fromArticle := 272, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十五条", target := .article 165 },
   { fromArticle := 277, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 282, fromPara := 1, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 286, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 293, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第三款", target := .para 59 3 },
   { fromArticle := 294, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第三款", target := .para 59 3 },
   { fromArticle := 295, fromPara := 1, fromItem := 3, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 295, fromPara := 1, fromItem := 4, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 301, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 301, fromPara := 2, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 302, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 303, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 304, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 313, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十六条", target := .article 116 },
   { fromArticle := 316, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十三条", target := .article 173 },
   { fromArticle := 316, fromPara := 1, fromItem := 0, piece := 3, text := "第一百七十四条", target := .article 174 },
   { fromArticle := 320, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十四条", target := .article 154 },
   { fromArticle := 322, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十六条第四项", target := .itemOfArticle 136 4 },
   { fromArticle := 323, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十七条第一款第四项", target := .item 177 1 4 },
   { fromArticle := 331, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十六条", target := .article 176 },
   { fromArticle := 332, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十七条第一款第一项", target := .item 177 1 1 },
   { fromArticle := 333, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十七条第一款第三项", target := .item 177 1 3 },
   { fromArticle := 343, fromPara := 1, fromItem := 0, piece := 1, text := "第一百九十二条", target := .article 192 },
   { fromArticle := 351, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 351, fromPara := 1, fromItem := 0, piece := 3, text := "第二百零一条", target := .article 201 },
   { fromArticle := 352, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零一条", target := .article 201 },
   { fromArticle := 352, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零一条", target := .article 201 },
   { fromArticle := 359, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零三条", target := .article 203 },
   { fromArticle := 373, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零六条", target := .article 206 },
   { fromArticle := 373, fromPara := 1, fromItem := 0, piece := 3, text := "第二百零八条", target := .article 208 },
   { fromArticle := 374, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零六条", target := .article 206 },
   { fromArticle := 374, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零六条", target := .article 206 },
   { fromArticle := 380, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 384, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 384, fromPara := 1, fromItem := 0, piece := 3, text := "第二百零八条", target := .article 208 },
   { fromArticle := 384, fromPara := 1, fromItem := 0, piece := 5, text := "第二百一十一条", target := .article 211 },
   { fromArticle := 385, fromPara := 2, fromItem := 0, piece := 3, text := "第六十八条第二款", target := .para 68 2 },
   { fromArticle := 386, fromPara := 2, fromItem := 0, piece := 1, text := "第六十八条", target := .article 68 },
   { fromArticle := 394, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十三条", target := .article 213 },
   { fromArticle := 403, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十二条", target := .article 212 },
   { fromArticle := 406, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十七条", target := .article 127 },
   { fromArticle := 414, fromPara := 1, fromItem := 3, piece := 1, text := "第二百一十五条第二款", target := .para 215 2 },
   { fromArticle := 415, fromPara := 1, fromItem := 3, piece := 1, text := "第二百一十五条第一款", target := .para 215 1 },
   { fromArticle := 417, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 421, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 422, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 424, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 440, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 442, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 445, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十六条", target := .article 226 },
   { fromArticle := 448, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十八条第二款", target := .para 228 2 },
   { fromArticle := 451, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 454, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 454, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 454, fromPara := 1, fromItem := 0, piece := 5, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 455, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十八条", target := .article 228 },
   { fromArticle := 456, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十八条", target := .article 228 },
   { fromArticle := 457, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十条", target := .article 230 },
   { fromArticle := 458, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十条", target := .article 230 },
   { fromArticle := 459, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十条", target := .article 230 },
   { fromArticle := 462, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 466, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 467, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 468, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 470, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十九条", target := .article 239 },
   { fromArticle := 474, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十条", target := .article 240 },
   { fromArticle := 477, fromPara := 2, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 480, fromPara := 2, fromItem := 0, piece := 1, text := "第二百六十条", target := .article 260 },
   { fromArticle := 486, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十四条", target := .article 254 },
   { fromArticle := 493, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十六条第二款", target := .para 256 2 },
   { fromArticle := 493, fromPara := 1, fromItem := 0, piece := 5, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 493, fromPara := 1, fromItem := 0, piece := 7, text := "第一百一十八条", target := .article 118 },
   { fromArticle := 493, fromPara := 3, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 494, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条第一款第六项", target := .item 114 1 6 },
   { fromArticle := 497, fromPara := 1, fromItem := 0, piece := 3, text := "第二百五十四条", target := .article 254 },
   { fromArticle := 499, fromPara := 2, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 500, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十八条", target := .article 258 },
   { fromArticle := 503, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条第一款第六项", target := .item 114 1 6 },
   { fromArticle := 503, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十四条第一款第六项", target := .item 114 1 6 },
   { fromArticle := 515, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十一条", target := .article 261 },
   { fromArticle := 515, fromPara := 1, fromItem := 0, piece := 3, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 518, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 519, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 522, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十一条", target := .article 271 },
   { fromArticle := 529, fromPara := 2, fromItem := 0, piece := 1, text := "第三十四条", target := .article 34 },
   { fromArticle := 529, fromPara := 2, fromItem := 0, piece := 3, text := "第二百七十三条", target := .article 273 },
   { fromArticle := 536, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十一条", target := .article 171 },
   { fromArticle := 536, fromPara := 1, fromItem := 0, piece := 3, text := "第二百七十六条", target := .article 276 },
   { fromArticle := 537, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十一条", target := .article 211 },
   { fromArticle := 539, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十一条第一款", target := .para 281 1 },
   { fromArticle := 540, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十九条", target := .article 279 },
   { fromArticle := 543, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十条", target := .article 290 },
   { fromArticle := 544, fromPara := 1, fromItem := 0, piece := 1, text := "第三编", target := .book 3 },
   { fromArticle := 545, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十六条", target := .article 246 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）31 处，都找不到。其中 31 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 385, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项", target := .itemOfArticle 207 1 },
   { fromArticle := 387, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第四项", target := .itemOfArticle 207 4 },
   { fromArticle := 388, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第六项", target := .itemOfArticle 207 6 },
   { fromArticle := 389, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第九项", target := .itemOfArticle 207 9 },
   { fromArticle := 390, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第十一项", target := .itemOfArticle 207 11 },
   { fromArticle := 391, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第十二项", target := .itemOfArticle 207 12 },
   { fromArticle := 392, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第十三项", target := .itemOfArticle 207 13 },
   { fromArticle := 399, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项、第三项、第十二项、第十三项", target := .itemOfArticle 207 1 },
   { fromArticle := 399, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项、第三项、第十二项、第十三项", target := .itemOfArticle 207 3 },
   { fromArticle := 399, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项、第三项、第十二项、第十三项", target := .itemOfArticle 207 12 },
   { fromArticle := 399, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项、第三项、第十二项、第十三项", target := .itemOfArticle 207 13 },
   { fromArticle := 413, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十六条第一款第三项", target := .item 216 1 3 },
   { fromArticle := 414, fromPara := 1, fromItem := 4, piece := 1, text := "第二百一十六条第一款第一项、第二项", target := .item 216 1 1 },
   { fromArticle := 414, fromPara := 1, fromItem := 4, piece := 1, text := "第二百一十六条第一款第一项、第二项", target := .item 216 1 2 },
   { fromArticle := 415, fromPara := 1, fromItem := 4, piece := 1, text := "第二百一十六条第一款第一项、第二项", target := .item 216 1 1 },
   { fromArticle := 415, fromPara := 1, fromItem := 4, piece := 1, text := "第二百一十六条第一款第一项、第二项", target := .item 216 1 2 },
   { fromArticle := 416, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项至第五项", target := .itemOfArticle 207 1 },
   { fromArticle := 416, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项至第五项", target := .itemOfArticle 207 2 },
   { fromArticle := 416, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项至第五项", target := .itemOfArticle 207 3 },
   { fromArticle := 416, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项至第五项", target := .itemOfArticle 207 4 },
   { fromArticle := 416, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第一项至第五项", target := .itemOfArticle 207 5 },
   { fromArticle := 420, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条第八项", target := .itemOfArticle 207 8 },
   { fromArticle := 448, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 228 3 },
   { fromArticle := 475, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十四条第二款", target := .para 244 2 },
   { fromArticle := 475, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 244 3 },
   { fromArticle := 476, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十四条第二款", target := .para 244 2 },
   { fromArticle := 476, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 244 3 },
   { fromArticle := 478, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十五条第二款", target := .para 245 2 },
   { fromArticle := 493, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 256 3 },
   { fromArticle := 497, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十二条第二款", target := .para 252 2 },
   { fromArticle := 532, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十四条第八项", target := .itemOfArticle 274 8 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）6 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 3, text := "第二十八条", target := .article 28 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 5, text := "第三十二条", target := .article 32 },
   { fromArticle := 341, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条", target := .article 42 },
   { fromArticle := 349, fromPara := 2, fromItem := 0, piece := 1, text := "第三十一条第一款", target := .para 31 1 },
   { fromArticle := 363, fromPara := 1, fromItem := 0, piece := 1, text := "第三百九十二条", target := .article 392 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国仲裁法》（`LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f`，2026-03-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_58d7569a322b4eca9b22feaa4f5d7d4f : List Ref :=
  [{ fromArticle := 216, fromPara := 2, fromItem := 3, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 216, fromPara := 2, fromItem := 3, piece := 3, text := "第十七条", target := .article 17 }]

/-- 《中华人民共和国仲裁法》现行文本里，这些目标都找得到。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_found : unresolved LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.skeleton to_D_58d7569a322b4eca9b22feaa4f5d7d4f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles to_D_58d7569a322b4eca9b22feaa4f5d7d4f = true := by decide +kernel

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 511, fromPara := 1, fromItem := 0, piece := 1, text := "第二条第一款", target := .para 2 1 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdceb30181d801c31c4070
