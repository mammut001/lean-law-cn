-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CivilCode

/-! 民法典的全部内部引用：152 处。生成器不做过滤，找不到目标的引用会让下面的 `…_unresolved` 定理编译失败。 -/

/-- 第一编 总则中的引用（8 处） -/
def refsBook1General : List Ref :=
  [{ fromArticle := 21, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 21 1 },
   { fromArticle := 31, fromPara := 3, fromItem := 0, piece := 1, text := "本条第一款", target := .para 31 1 },
   { fromArticle := 36, fromPara := 3, fromItem := 0, piece := 0, text := "前款", target := .para 36 2 },
   { fromArticle := 42, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 42 1 },
   { fromArticle := 42, fromPara := 2, fromItem := 0, piece := 3, text := "前款", target := .para 42 1 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "本法第六编", target := .book 6 },
   { fromArticle := 108, fromPara := 1, fromItem := 0, piece := 1, text := "本编第三章第一节", target := .chapterSection 1 3 1 },
   { fromArticle := 174, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 174 1 }]

/-- 第一编 总则的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook1General_unresolved : unresolved skeleton refsBook1General = [] := by decide +kernel

/-- 第一编 总则的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook1General_quoted : allQuoted articles refsBook1General = true := by decide +kernel

/-- 第二编 物权中的引用（31 处） -/
def refsBook2Property : List Ref :=
  [{ fromArticle := 278, fromPara := 2, fromItem := 0, piece := 1, text := "前款第六项至第八项", target := .item 278 1 6 },
   { fromArticle := 278, fromPara := 2, fromItem := 0, piece := 1, text := "前款第六项至第八项", target := .item 278 1 7 },
   { fromArticle := 278, fromPara := 2, fromItem := 0, piece := 1, text := "前款第六项至第八项", target := .item 278 1 8 },
   { fromArticle := 278, fromPara := 2, fromItem := 0, piece := 3, text := "前款", target := .para 278 1 },
   { fromArticle := 285, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三编", target := .book 3 },
   { fromArticle := 311, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 311 1 },
   { fromArticle := 311, fromPara := 3, fromItem := 0, piece := 1, text := "前两款", target := .para 311 1 },
   { fromArticle := 311, fromPara := 3, fromItem := 0, piece := 1, text := "前两款", target := .para 311 2 },
   { fromArticle := 327, fromPara := 1, fromItem := 0, piece := 1, text := "本法第二百四十三条", target := .article 243 },
   { fromArticle := 327, fromPara := 1, fromItem := 0, piece := 3, text := "第二百四十五条", target := .article 245 },
   { fromArticle := 332, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 332 1 },
   { fromArticle := 338, fromPara := 1, fromItem := 0, piece := 1, text := "本法第二百四十三条", target := .article 243 },
   { fromArticle := 358, fromPara := 1, fromItem := 0, piece := 1, text := "本法第二百四十三条", target := .article 243 },
   { fromArticle := 372, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 372 1 },
   { fromArticle := 394, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 394 1 },
   { fromArticle := 395, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 395 1 },
   { fromArticle := 397, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 397 1 },
   { fromArticle := 402, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三百九十五条第一款第一项至第三项", target := .item 395 1 1 },
   { fromArticle := 402, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三百九十五条第一款第一项至第三项", target := .item 395 1 2 },
   { fromArticle := 402, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三百九十五条第一款第一项至第三项", target := .item 395 1 3 },
   { fromArticle := 402, fromPara := 1, fromItem := 0, piece := 3, text := "第五项", target := .item 395 1 5 },
   { fromArticle := 411, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三百九十六条", target := .article 396 },
   { fromArticle := 412, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 412 1 },
   { fromArticle := 414, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 414 1 },
   { fromArticle := 424, fromPara := 1, fromItem := 0, piece := 1, text := "本章第一节", target := .chapterSection 2 17 1 },
   { fromArticle := 425, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 425 1 },
   { fromArticle := 430, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 430 1 },
   { fromArticle := 439, fromPara := 2, fromItem := 0, piece := 1, text := "本编第十七章第二节", target := .chapterSection 2 17 2 },
   { fromArticle := 446, fromPara := 1, fromItem := 0, piece := 1, text := "本章第一节", target := .chapterSection 2 18 1 },
   { fromArticle := 447, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 447 1 },
   { fromArticle := 452, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 452 1 }]

/-- 第二编 物权的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook2Property_unresolved : unresolved skeleton refsBook2Property = [] := by decide +kernel

/-- 第二编 物权的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook2Property_quoted : allQuoted articles refsBook2Property = true := by decide +kernel

/-- 第三编 合同中的引用（76 处） -/
def refsBook3Contract : List Ref :=
  [{ fromArticle := 466, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一百四十二条第一款", target := .para 142 1 },
   { fromArticle := 474, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一百三十七条", target := .article 137 },
   { fromArticle := 475, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一百四十一条", target := .article 141 },
   { fromArticle := 484, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一百三十七条", target := .article 137 },
   { fromArticle := 485, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一百四十一条", target := .article 141 },
   { fromArticle := 497, fromPara := 1, fromItem := 1, piece := 1, text := "本法第一编第六章第三节", target := .chapterSection 1 6 3 },
   { fromArticle := 497, fromPara := 1, fromItem := 1, piece := 3, text := "本法第五百零六条", target := .article 506 },
   { fromArticle := 502, fromPara := 3, fromItem := 0, piece := 1, text := "前款", target := .para 502 2 },
   { fromArticle := 505, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一编第六章第三节", target := .chapterSection 1 6 3 },
   { fromArticle := 508, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一编第六章", target := .chapter 1 6 },
   { fromArticle := 511, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 510 },
   { fromArticle := 520, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 519 },
   { fromArticle := 528, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 527 },
   { fromArticle := 580, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 580 1 },
   { fromArticle := 582, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 602, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 602, fromPara := 1, fromItem := 0, piece := 3, text := "第五百一十一条第四项", target := .itemOfArticle 511 4 },
   { fromArticle := 603, fromPara := 2, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 607, fromPara := 2, fromItem := 0, piece := 1, text := "本法第六百零三条第二款第一项", target := .item 603 2 1 },
   { fromArticle := 608, fromPara := 1, fromItem := 0, piece := 1, text := "本法第六百零三条第二款第二项", target := .item 603 2 2 },
   { fromArticle := 613, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 612 },
   { fromArticle := 616, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 616, fromPara := 1, fromItem := 0, piece := 3, text := "本法第五百一十一条第一项", target := .itemOfArticle 511 1 },
   { fromArticle := 617, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百八十二条至第五百八十四条", target := .articleRange 582 584 },
   { fromArticle := 619, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 621, fromPara := 3, fromItem := 0, piece := 1, text := "前两款", target := .para 621 1 },
   { fromArticle := 621, fromPara := 3, fromItem := 0, piece := 1, text := "前两款", target := .para 621 2 },
   { fromArticle := 626, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 626, fromPara := 1, fromItem := 0, piece := 3, text := "第五百一十一条第二项和第五项", target := .itemOfArticle 511 2 },
   { fromArticle := 626, fromPara := 1, fromItem := 0, piece := 3, text := "第五百一十一条第二项和第五项", target := .itemOfArticle 511 5 },
   { fromArticle := 627, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 628, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 637, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 643, fromPara := 1, fromItem := 0, piece := 1, text := "前条第一款", target := .para 642 1 },
   { fromArticle := 654, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 654 1 },
   { fromArticle := 658, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 658 1 },
   { fromArticle := 660, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 660 1 },
   { fromArticle := 674, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 675, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 690, fromPara := 2, fromItem := 0, piece := 1, text := "本法第二编", target := .book 2 },
   { fromArticle := 709, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 713, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 713 1 },
   { fromArticle := 721, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 730, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 757, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 769, fromPara := 1, fromItem := 0, piece := 1, text := "本编第六章", target := .chapter 3 6 },
   { fromArticle := 782, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 806, fromPara := 3, fromItem := 0, piece := 1, text := "本法第七百九十三条", target := .article 793 },
   { fromArticle := 818, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 818 1 },
   { fromArticle := 823, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 823 1 },
   { fromArticle := 827, fromPara := 1, fromItem := 0, piece := 1, text := "本法第六百一十九条", target := .article 619 },
   { fromArticle := 827, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 827 1 },
   { fromArticle := 828, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 828 1 },
   { fromArticle := 831, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 833, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 858, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 858, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 858 1 },
   { fromArticle := 861, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 868, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 868 1 },
   { fromArticle := 872, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 872 1 },
   { fromArticle := 873, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 873 1 },
   { fromArticle := 875, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 889, fromPara := 2, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 894, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 894 1 },
   { fromArticle := 902, fromPara := 2, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 906, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 906 1 },
   { fromArticle := 946, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 946 1 },
   { fromArticle := 949, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 949 1 },
   { fromArticle := 955, fromPara := 2, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 956, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 956 1 },
   { fromArticle := 963, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 976, fromPara := 1, fromItem := 0, piece := 1, text := "本法第五百一十条", target := .article 510 },
   { fromArticle := 978, fromPara := 1, fromItem := 0, piece := 1, text := "本法第九百七十二条", target := .article 972 },
   { fromArticle := 979, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 979 1 },
   { fromArticle := 980, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 979 },
   { fromArticle := 980, fromPara := 1, fromItem := 0, piece := 3, text := "前条第一款", target := .para 979 1 }]

/-- 第三编 合同的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook3Contract_unresolved : unresolved skeleton refsBook3Contract = [] := by decide +kernel

/-- 第三编 合同的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook3Contract_quoted : allQuoted articles refsBook3Contract = true := by decide +kernel

/-- 第四编 人格权中的引用（7 处） -/
def refsBook4Personality : List Ref :=
  [{ fromArticle := 990, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 990 1 },
   { fromArticle := 1000, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1000 1 },
   { fromArticle := 1001, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一编、第五编", target := .book 1 },
   { fromArticle := 1001, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一编、第五编", target := .book 5 },
   { fromArticle := 1006, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1006 1 },
   { fromArticle := 1007, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1007 1 },
   { fromArticle := 1026, fromPara := 1, fromItem := 0, piece := 1, text := "前条第二项", target := .itemOfArticle 1025 2 }]

/-- 第四编 人格权的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook4Personality_unresolved : unresolved skeleton refsBook4Personality = [] := by decide +kernel

/-- 第四编 人格权的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook4Personality_quoted : allQuoted articles refsBook4Personality = true := by decide +kernel

/-- 第五编 婚姻家庭中的引用（18 处） -/
def refsBook5Family : List Ref :=
  [{ fromArticle := 1062, fromPara := 1, fromItem := 4, piece := 1, text := "本法第一千零六十三条第三项", target := .itemOfArticle 1063 3 },
   { fromArticle := 1065, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一千零六十二条", target := .article 1062 },
   { fromArticle := 1065, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零六十三条", target := .article 1063 },
   { fromArticle := 1077, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 1077 1 },
   { fromArticle := 1085, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 1085 1 },
   { fromArticle := 1096, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一编", target := .book 1 },
   { fromArticle := 1099, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一千零九十三条第三项", target := .itemOfArticle 1093 3 },
   { fromArticle := 1099, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零九十四条第三项", target := .itemOfArticle 1094 3 },
   { fromArticle := 1099, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百零二条", target := .article 1102 },
   { fromArticle := 1099, fromPara := 2, fromItem := 0, piece := 1, text := "本法第一千零九十八条第一项", target := .itemOfArticle 1098 1 },
   { fromArticle := 1100, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1100 1 },
   { fromArticle := 1100, fromPara := 2, fromItem := 0, piece := 3, text := "本法第一千零九十八条第一项", target := .itemOfArticle 1098 1 },
   { fromArticle := 1103, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一千零九十三条第三项", target := .itemOfArticle 1093 3 },
   { fromArticle := 1103, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零九十四条第三项", target := .itemOfArticle 1094 3 },
   { fromArticle := 1103, fromPara := 1, fromItem := 0, piece := 5, text := "第一千零九十八条", target := .article 1098 },
   { fromArticle := 1103, fromPara := 1, fromItem := 0, piece := 7, text := "第一千一百条第一款", target := .para 1100 1 },
   { fromArticle := 1109, fromPara := 3, fromItem := 0, piece := 0, text := "前款", target := .para 1109 2 },
   { fromArticle := 1113, fromPara := 1, fromItem := 0, piece := 1, text := "本法第一编", target := .book 1 }]

/-- 第五编 婚姻家庭的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook5Family_unresolved : unresolved skeleton refsBook5Family = [] := by decide +kernel

/-- 第五编 婚姻家庭的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook5Family_quoted : allQuoted articles refsBook5Family = true := by decide +kernel

/-- 第六编 继承中的引用（4 处） -/
def refsBook6Succession : List Ref :=
  [{ fromArticle := 1125, fromPara := 2, fromItem := 0, piece := 1, text := "前款第三项至第五项", target := .item 1125 1 3 },
   { fromArticle := 1125, fromPara := 2, fromItem := 0, piece := 1, text := "前款第三项至第五项", target := .item 1125 1 4 },
   { fromArticle := 1125, fromPara := 2, fromItem := 0, piece := 1, text := "前款第三项至第五项", target := .item 1125 1 5 },
   { fromArticle := 1125, fromPara := 3, fromItem := 0, piece := 1, text := "本条第一款", target := .para 1125 1 }]

/-- 第六编 继承的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook6Succession_unresolved : unresolved skeleton refsBook6Succession = [] := by decide +kernel

/-- 第六编 继承的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook6Succession_quoted : allQuoted articles refsBook6Succession = true := by decide +kernel

/-- 第七编 侵权责任中的引用（8 处） -/
def refsBook7Tort : List Ref :=
  [{ fromArticle := 1176, fromPara := 2, fromItem := 0, piece := 1, text := "本法第一千一百九十八条至第一千二百零一条", target := .articleRange 1198 1201 },
   { fromArticle := 1206, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1206 1 },
   { fromArticle := 1207, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 1206 },
   { fromArticle := 1219, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1219 1 },
   { fromArticle := 1224, fromPara := 2, fromItem := 0, piece := 0, text := "前款第一项", target := .item 1224 1 1 },
   { fromArticle := 1225, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1225 1 },
   { fromArticle := 1254, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1254 1 },
   { fromArticle := 1254, fromPara := 3, fromItem := 0, piece := 1, text := "本条第一款", target := .para 1254 1 }]

/-- 第七编 侵权责任的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/
theorem refsBook7Tort_unresolved : unresolved skeleton refsBook7Tort = [] := by decide +kernel

/-- 第七编 侵权责任的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsBook7Tort_quoted : allQuoted articles refsBook7Tort = true := by decide +kernel

end LeanLawCn.CivilCode
