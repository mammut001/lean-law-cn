-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.Hierarchy.Part0
import LeanLawCn.Hierarchy.Part1
import LeanLawCn.Hierarchy.Part2
import LeanLawCn.Hierarchy.Part3
import LeanLawCn.Hierarchy.Part4
import LeanLawCn.Hierarchy.Part5
import LeanLawCn.Hierarchy.Part6
import LeanLawCn.Hierarchy.Part7
import LeanLawCn.Hierarchy.Part8
import LeanLawCn.Hierarchy.Part9
import LeanLawCn.Hierarchy.Part10
import LeanLawCn.Hierarchy.Part11
import LeanLawCn.Hierarchy.Part12
import LeanLawCn.Hierarchy.Part13
import LeanLawCn.Hierarchy.Part14
import LeanLawCn.Hierarchy.Part15
import LeanLawCn.Hierarchy.Part16
import LeanLawCn.Hierarchy.Part17
import LeanLawCn.Hierarchy.Part18
import LeanLawCn.Hierarchy.Part19
import LeanLawCn.Hierarchy.Part20
import LeanLawCn.Hierarchy.Part21
import LeanLawCn.Hierarchy.Part22
import LeanLawCn.Hierarchy.Part23
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40dd0536080e
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40dea19f087a
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40df32460884
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e063d508c7
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e3cfa70969
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f31d430d8b
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f93dba0f16
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40fe730c106d
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41099ee712ca
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41168ef4165f
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41d53efd00b7
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f424f1b4a04d9
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d07c50177b8ffc4f43a66
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7af032287969
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7bcc49877e0b
import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc53ea7e0a15
import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc58bde10a99
import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6e05940d12
import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160056c65c103a0
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b091a01b62
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abf4798310d4
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac01d01610f3
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad144759213e

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy

/-! # 上位法和下位法

按《立法法》，宪法 > 法律 > 行政法规（监察法规）；司法解释是对法律的解释。这里检查能机械检查的部分：

1. 制定依据。599 份文件写了“根据……制定本……”，认出 946 处依据：889 处是上位法，33 处同一位阶，0 处位阶更低，18 处已经整部废止，6 处不在数据库里。
2. 上位法修改以后：353 处依据（不算宪法）的现行版本比本文件晚公布；其中 88 处，本文件引用上位法的条在上位法现行版本里已经挪了或者改了。
3. 设定权：行政法规、监察法规里写明拘留天数的 6 处，3 处同一句里拘留之前没有提到哪部法律（《行政处罚法》第十条：限制人身自由的行政处罚只能由法律设定），要人判断。

依据废止、不在数据库里，是按国家法律法规数据库的目录认定的。认出了的依据分成 24 组（`Part0` 至 `Part23`），每组证明写法出自原文（`quoted`）、位阶不低于本文件（`not_lower`）。 -/

/-- 认出了的制定依据，一共 922 处。 -/
def bases : List Basis :=
  Part0.bases ++
  Part1.bases ++
  Part2.bases ++
  Part3.bases ++
  Part4.bases ++
  Part5.bases ++
  Part6.bases ++
  Part7.bases ++
  Part8.bases ++
  Part9.bases ++
  Part10.bases ++
  Part11.bases ++
  Part12.bases ++
  Part13.bases ++
  Part14.bases ++
  Part15.bases ++
  Part16.bases ++
  Part17.bases ++
  Part18.bases ++
  Part19.bases ++
  Part20.bases ++
  Part21.bases ++
  Part22.bases ++
  Part23.bases

/-- 依据已经整部废止（按数据库目录）。 -/
def repealedBases : List Quote :=
  [{ doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d07c50177b8ffc4f43a66.doc, loc := .para 1 0,
      pre := "为了加强排污许可管理，规范企业事业单位和其他生产经营者排污行为，控制污染物排放，保护和改善生态环境，根据", name := "《中华人民共和国环境保护法》",
      post := "等有关法律，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f424f1b4a04d9.doc, loc := .para 1 0,
      pre := "为了规范废弃电器电子产品的回收处理活动，促进资源综合利用和循环经济发展，保护环境，保障人体健康，根据", name := "《中华人民共和国清洁生产促进法》",
      post := "和《中华人民共和国固体废物污染环境防治法》的有关规定，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f424f1b4a04d9.doc, loc := .para 1 0,
      pre := "为了规范废弃电器电子产品的回收处理活动，促进资源综合利用和循环经济发展，保护环境，保障人体健康，根据《中华人民共和国清洁生产促进法》和", name := "《中华人民共和国固体废物污染环境防治法》",
      post := "的有关规定，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41d53efd00b7.doc, loc := .para 1 0,
      pre := "为了防治和减轻海洋工程建设项目(以下简称海洋工程)污染损害海洋环境，维护海洋生态平衡，保护海洋资源，根据", name := "《中华人民共和国海洋环境保护法》",
      post := "，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40df32460884.doc, loc := .para 1 0,
      pre := "为了防治船舶及其有关作业活动污染海洋环境，根据", name := "《中华人民共和国海洋环境保护法》",
      post := "，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40fe730c106d.doc, loc := .para 1 0,
      pre := "为实施", name := "《中华人民共和国海洋环境保护法》",
      post := "，严格控制向海洋倾倒废弃物，防止对海洋环境的污染损害，保持生态平衡，保护海洋资源，促进海洋事业的发展，特制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f93dba0f16.doc, loc := .para 1 0,
      pre := "为了加强对危险废物收集、贮存和处置经营活动的监督管理，防治危险废物污染环境，根据", name := "《中华人民共和国固体废物污染环境防治法》",
      post := "，制定本办法。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41099ee712ca.doc, loc := .para 1 0,
      pre := "为了加强对放射性废物的安全管理，保护环境，保障人体健康，根据", name := "《中华人民共和国放射性污染防治法》",
      post := "，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40dea19f087a.doc, loc := .para 1 0,
      pre := "为了加强医疗废物的安全管理，防止疾病传播，保护环境，保障人体健康，根据《中华人民共和国传染病防治法》和", name := "《中华人民共和国固体废物污染环境防治法》",
      post := "，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e063d508c7.doc, loc := .para 1 0,
      pre := "为了加强对放射性物品运输的安全管理，保障人体健康，保护环境，促进核能、核技术的开发与和平利用，根据", name := "《中华人民共和国放射性污染防治法》",
      post := "，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40dd0536080e.doc, loc := .para 1 0,
      pre := "为了加强对规划的环境影响评价工作，提高规划的科学性，从源头预防环境污染和生态破坏，促进经济、社会和环境的全面协调可持续发展，根据", name := "《中华人民共和国环境影响评价法》",
      post := "，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e3cfa70969.doc, loc := .para 1 0,
      pre := "为了提高乡村医生的职业道德和业务素质，加强乡村医生从业管理，保护乡村医生的合法权益，保障村民获得初级卫生保健服务，根据", name := "《中华人民共和国执业医师法》",
      post := "(以下称执业医师法)的规定，制定本条例。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41168ef4165f.doc, loc := .para 1 0,
      pre := "根据", name := "《中华人民共和国执业医师法》",
      post := "(以下简称《执业医师法》)的规定，制定本办法。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f31d430d8b.doc, loc := .para 1 0,
      pre := "为实施", name := "《中华人民共和国海洋环境保护法》",
      post := "，防止海洋石油勘探开发对海洋环境的污染损害，特制定本条例。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac01d01610f3.doc, loc := .preamble 3,
      pre := "为了正确审理与企业改制相关的民事纠纷案件，根据《中华人民共和国民法典》《中华人民共和国公司法》", name := "《中华人民共和国全民所有制工业企业法》",
      post := "《中华人民共和国民事诉讼法》等法律、法规的规定，结合审判实践，制定本规定。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc58bde10a99.doc, loc := .preamble 2,
      pre := "为正确审理涉及农村集体土地的行政案件，根据", name := "《中华人民共和国物权法》",
      post := "、《中华人民共和国土地管理法》和《中华人民共和国行政诉讼法》等有关法律规定，结合行政审判实际，制定本规定。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc53ea7e0a15.doc, loc := .preamble 2,
      pre := "为正确审理房屋登记案件，根据", name := "《中华人民共和国物权法》",
      post := "、《中华人民共和国城市房地产管理法》、《中华人民共和国行政诉讼法》等有关法律规定，结合行政审判实际，制定本规定。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6e05940d12.doc, loc := .preamble 2,
      pre := "为正确审理涉及会计师事务所在审计业务活动中民事侵权赔偿案件，维护社会公共利益和相关当事人的合法权益，根据", name := "《中华人民共和国民法通则》",
      post := "、《中华人民共和国注册会计师法》、《中华人民共和国公司法》、《中华人民共和国证券法》等法律，结合审判实践，制定本规定。" }]

/-- 依据不在数据库里。 -/
def unknownBases : List Quote :=
  [{ doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 1 0,
      pre := "根据", name := "《中华人民共和国公民出境入境管理法》",
      post := "第十七条的规定，制定本办法。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad144759213e.doc, loc := .preamble 4,
      pre := "为正确审理商标案件，根据2013年8月30日第十二届全国人民代表大会常务委员会第四次会议", name := "《关于修改〈中华人民共和国商标法〉的决定》",
      post := "和重新公布的《中华人民共和国商标法》《中华人民共和国民事诉讼法》和《中华人民共和国行政诉讼法》等法律的规定，就人民法院审理商标案件有关管辖和法律适用等问题，制定本解释。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abf4798310d4.doc, loc := .preamble 3,
      pre := "根据《中华人民共和国民法典》《中华人民共和国涉外民事关系法律适用法》《中华人民共和国民事诉讼法》等法律，参照国际商会", name := "《跟单信用证统一惯例》",
      post := "等相关国际惯例，结合审判实践，就审理信用证纠纷案件的有关问题，制定本规定。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b091a01b62.doc, loc := .preamble 4,
      pre := "为正确适用有关国际公约和双边司法协助条约，依法办理民商事案件司法文书送达和调查取证请求，根据《中华人民共和国民事诉讼法》", name := "《关于向国外送达民事或商事司法文书和司法外文书的公约》",
      post := "（海牙送达公约）、《关于从国外调取民事或商事证据的公约》（海牙取证公约）和双边民事司法协助条约的规定，结合我国的司法实践，制定本规定。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1b091a01b62.doc, loc := .preamble 4,
      pre := "为正确适用有关国际公约和双边司法协助条约，依法办理民商事案件司法文书送达和调查取证请求，根据《中华人民共和国民事诉讼法》《关于向国外送达民事或商事司法文书和司法外文书的公约》（海牙送达公约）、", name := "《关于从国外调取民事或商事证据的公约》",
      post := "（海牙取证公约）和双边民事司法协助条约的规定，结合我国的司法实践，制定本规定。" },
   { doc := LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d0160056c65c103a0.doc, loc := .para 1 0,
      pre := "为规范人民法院对外委托和组织司法鉴定工作，根据", name := "《人民法院司法鉴定工作暂行规定》",
      post := "，制定本办法。" }]

/-- 行政法规、监察法规里写明拘留天数的地方。 -/
def detentions : List Quote :=
  [{ doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7bcc49877e0b.doc, loc := .para 43 0,
      pre := "实施非法侵入、干扰、破坏关键信息基础设施，危害其安全的活动尚不构成犯罪的，依照《中华人民共和国网络安全法》有关规定，由公安机关没收违法所得，", name := "处5日以下拘留",
      post := "，可以并处5万元以上50万元以下罚款；情节较重的，处5日以上15日以下拘留，可以并处10万元以上100万元以下罚款。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7af032287969.doc, loc := .para 33 0,
      pre := "违反本条例规定，生猪定点屠宰厂（场）出厂（场）未经肉品品质检验或者经肉品品质检验不合格的生猪产品的，由农业农村主管部门责令停业整顿，没收生猪产品和违法所得；货值金额不足1万元的，并处10万元以上15万元以下的罚款；货值金额1万元以上的，并处货值金额15倍以上30倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处5万元以上10万元以下的罚款；情节严重的，由设区的市级人民政府吊销生猪定点屠宰证书，收回生猪定点屠宰标志牌，并可以由公安机关依照《中华人民共和国食品安全法》的规定，对其直接负责的主管人员和其他直接责任人员", name := "处5日以上15日以下拘留",
      post := "。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7af032287969.doc, loc := .para 35 0,
      pre := "违反本条例规定，生猪定点屠宰厂（场）、其他单位和个人对生猪、生猪产品注水或者注入其他物质的，由农业农村主管部门没收注水或者注入其他物质的生猪、生猪产品、注水工具和设备以及违法所得；货值金额不足1万元的，并处5万元以上10万元以下的罚款；货值金额1万元以上的，并处货值金额10倍以上20倍以下的罚款；对生猪定点屠宰厂（场）或者其他单位的直接负责的主管人员和其他直接责任人员处5万元以上10万元以下的罚款。注入其他物质的，还可以由公安机关依照《中华人民共和国食品安全法》的规定，对其直接负责的主管人员和其他直接责任人员", name := "处5日以上15日以下拘留",
      post := "。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 26 0,
      pre := "持用伪造、涂改等无效的或者冒用他人的前往港澳通行证、往来港澳通行证、港澳同胞回乡证、入出境通行证的，除可以没收证件外，并视情节轻重，", name := "处以警告或五日以下拘留",
      post := "。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 27 0,
      pre := "伪造、涂改、转让前往港澳通行证、往来港澳通行证、港澳同胞回乡证、入出境通行证的，", name := "处十日以下拘留",
      post := "；情节严重，构成犯罪的，依照《中华人民共和国刑法》的有关条款的规定追究刑事责任。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 28 0,
      pre := "编造情况，提供假证明，或者以行贿等手段，获取前往港澳通行证、往来港澳通行证、港澳同胞回乡证、入出境通行证，情节较轻的，", name := "处以警告或五日以下拘留",
      post := "；情节严重，构成犯罪的，依照《中华人民共和国刑法》的有关条款的规定追究刑事责任。" }]

/-- 其中同一句里拘留之前没有提到法律的。 -/
def detentionsOwn : List Quote :=
  [{ doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 26 0,
      pre := "持用伪造、涂改等无效的或者冒用他人的前往港澳通行证、往来港澳通行证、港澳同胞回乡证、入出境通行证的，除可以没收证件外，并视情节轻重，", name := "处以警告或五日以下拘留",
      post := "。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 27 0,
      pre := "伪造、涂改、转让前往港澳通行证、往来港澳通行证、港澳同胞回乡证、入出境通行证的，", name := "处十日以下拘留",
      post := "；情节严重，构成犯罪的，依照《中华人民共和国刑法》的有关条款的规定追究刑事责任。" },
   { doc := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414169611f09.doc, loc := .para 28 0,
      pre := "编造情况，提供假证明，或者以行贿等手段，获取前往港澳通行证、往来港澳通行证、港澳同胞回乡证、入出境通行证，情节较轻的，", name := "处以警告或五日以下拘留",
      post := "；情节严重，构成犯罪的，依照《中华人民共和国刑法》的有关条款的规定追究刑事责任。" }]

theorem count : bases.length = 922 := by decide +kernel

theorem higher_count : (bases.filter Basis.higher).length = 889 := by decide +kernel

/-- 922 处里 735 处用书名号写了完整标题，其余是简称、“宪法”这样的写法。 -/
theorem full_titles : (bases.filter Basis.fullTitle).length = 735 := by decide +kernel

/-- 上位文件的现行版本比本文件晚公布的依据（宪法除外）。 -/
theorem stale_count : (bases.filter Basis.stale).length = 353 := by decide +kernel

/-- 废止的、不在数据库里的依据，写法也都出自原文。 -/
theorem missing_quoted : (repealedBases ++ unknownBases).all Quote.ok = true := by decide +kernel

theorem repealed_count : repealedBases.length = 18 := by decide

/-- 拘留的写法都出自原文。 -/
theorem detentions_quoted : detentions.all Quote.ok = true := by decide +kernel

end LeanLawCn.Hierarchy
