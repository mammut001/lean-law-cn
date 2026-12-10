-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019ebaf6aea006f4
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0e72ebef03ce9
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd1b5f0a532d
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cda1104c57df
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a22bc96801a2404dac094ace
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy.Part12
open LeanLawCn.Hierarchy

/-- 第 13 组制定依据（40 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a22bc96801a2404dac094ace.doc, loc := .preamble 1,
      pre := "为正确审理涉及刑事犯罪的民事纠纷案件，维护当事人合法权益，根据《中华人民共和国民法典》", name := "《中华人民共和国刑法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国刑事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a22bc96801a2404dac094ace.doc, loc := .preamble 1,
      pre := "为正确审理涉及刑事犯罪的民事纠纷案件，维护当事人合法权益，根据《中华人民共和国民法典》《中华人民共和国刑法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国刑事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a22bc96801a2404dac094ace.doc, loc := .preamble 1,
      pre := "为正确审理涉及刑事犯罪的民事纠纷案件，维护当事人合法权益，根据《中华人民共和国民法典》《中华人民共和国刑法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国刑事诉讼法》",
      post := "等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.doc, loc := .preamble 0,
      pre := "为正确审理船舶油污损害赔偿纠纷案件，依照", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国海商法》《中华人民共和国民事诉讼法》《中华人民共和国海事诉讼特别程序法》等法律法规以及中华人民共和国缔结或者参加的有关国际条约，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.doc, loc := .preamble 0,
      pre := "为正确审理船舶油污损害赔偿纠纷案件，依照《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国海商法》《中华人民共和国民事诉讼法》《中华人民共和国海事诉讼特别程序法》等法律法规以及中华人民共和国缔结或者参加的有关国际条约，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.doc, loc := .preamble 0,
      pre := "为正确审理船舶油污损害赔偿纠纷案件，依照《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国海商法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国海事诉讼特别程序法》等法律法规以及中华人民共和国缔结或者参加的有关国际条约，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.doc, loc := .preamble 0,
      pre := "为正确审理船舶油污损害赔偿纠纷案件，依照《中华人民共和国生态环境法典》《中华人民共和国民法典》《中华人民共和国海商法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国海事诉讼特别程序法》等法律法规以及中华人民共和国缔结或者参加的有关国际条约，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.doc, loc := .preamble 0,
      pre := "为正确审理船舶油污损害赔偿纠纷案件，依照《中华人民共和国生态环境法典》《中华人民共和国民法典》《中华人民共和国海商法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国海事诉讼特别程序法》",
      post := "等法律法规以及中华人民共和国缔结或者参加的有关国际条约，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.doc, loc := .preamble 0,
      pre := "为妥善审理森林资源民事纠纷案件，依法保护生态环境和当事人合法权益，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国森林法》《中华人民共和国农村土地承包法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.doc, loc := .preamble 0,
      pre := "为妥善审理森林资源民事纠纷案件，依法保护生态环境和当事人合法权益，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国森林法》《中华人民共和国农村土地承包法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.doc, loc := .preamble 0,
      pre := "为妥善审理森林资源民事纠纷案件，依法保护生态环境和当事人合法权益，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国森林法》",
      post := "《中华人民共和国农村土地承包法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.doc, loc := .preamble 0,
      pre := "为妥善审理森林资源民事纠纷案件，依法保护生态环境和当事人合法权益，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》《中华人民共和国森林法》", name := "《中华人民共和国农村土地承包法》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.doc, loc := .preamble 0,
      pre := "为妥善审理森林资源民事纠纷案件，依法保护生态环境和当事人合法权益，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》《中华人民共和国森林法》《中华人民共和国农村土地承包法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.doc, loc := .preamble 0,
      pre := "为正确审理生态环境侵权责任纠纷案件，依法保护当事人合法权益，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.doc, loc := .preamble 0,
      pre := "为正确审理生态环境侵权责任纠纷案件，依法保护当事人合法权益，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.doc, loc := .preamble 0,
      pre := "为正确审理生态环境侵权责任纠纷案件，依法保护当事人合法权益，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0e72ebef03ce9.doc, loc := .preamble 0,
      pre := "为妥善审理生态环境侵权纠纷案件，全面加强生态环境保护，正确适用惩罚性赔偿，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0e72ebef03ce9.doc, loc := .preamble 0,
      pre := "为妥善审理生态环境侵权纠纷案件，全面加强生态环境保护，正确适用惩罚性赔偿，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0e72ebef03ce9.doc, loc := .preamble 0,
      pre := "为妥善审理生态环境侵权纠纷案件，全面加强生态环境保护，正确适用惩罚性赔偿，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4.doc, loc := .preamble 0,
      pre := "为正确审理海洋生态环境损害赔偿案件，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国海事诉讼特别程序法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4.doc, loc := .preamble 0,
      pre := "为正确审理海洋生态环境损害赔偿案件，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国海事诉讼特别程序法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4.doc, loc := .preamble 0,
      pre := "为正确审理海洋生态环境损害赔偿案件，根据《中华人民共和国生态环境法典》《中华人民共和国民事诉讼法》", name := "《中华人民共和国海事诉讼特别程序法》",
      post := "等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a.doc, loc := .preamble 0,
      pre := "为正确审理生态环境民事公益诉讼案件，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a.doc, loc := .preamble 0,
      pre := "为正确审理生态环境民事公益诉讼案件，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a.doc, loc := .preamble 0,
      pre := "为正确审理生态环境民事公益诉讼案件，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cda1104c57df.doc, loc := .preamble 0,
      pre := "为正确审理生态环境损害赔偿案件，严格保护生态环境，依法追究损害生态环境责任人的赔偿责任，依据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国民事诉讼法》等法律的规定，结合审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cda1104c57df.doc, loc := .preamble 0,
      pre := "为正确审理生态环境损害赔偿案件，严格保护生态环境，依法追究损害生态环境责任人的赔偿责任，依据《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判工作实际，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cda1104c57df.doc, loc := .preamble 0,
      pre := "为正确审理生态环境损害赔偿案件，严格保护生态环境，依法追究损害生态环境责任人的赔偿责任，依据《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.doc, loc := .preamble 0,
      pre := "为保证人民法院正确认定案件事实，公正、及时审理生态环境侵权责任纠纷案件，保障和便利当事人依法行使诉讼权利，保护生态环境，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民法典》《中华人民共和国民事诉讼法》等有关法律规定，结合生态环境侵权民事案件审判经验和实际情况，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.doc, loc := .preamble 0,
      pre := "为保证人民法院正确认定案件事实，公正、及时审理生态环境侵权责任纠纷案件，保障和便利当事人依法行使诉讼权利，保护生态环境，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等有关法律规定，结合生态环境侵权民事案件审判经验和实际情况，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.doc, loc := .preamble 0,
      pre := "为保证人民法院正确认定案件事实，公正、及时审理生态环境侵权责任纠纷案件，保障和便利当事人依法行使诉讼权利，保护生态环境，根据《中华人民共和国生态环境法典》《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，结合生态环境侵权民事案件审判经验和实际情况，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd1b5f0a532d.doc, loc := .preamble 2,
      pre := "为依法办理海洋生态环境公益诉讼案件，根据", name := "《中华人民共和国生态环境法典》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国刑事诉讼法》《中华人民共和国行政诉讼法》《中华人民共和国海事诉讼特别程序法》等法律规定，结合审判、检察工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd1b5f0a532d.doc, loc := .preamble 2,
      pre := "为依法办理海洋生态环境公益诉讼案件，根据《中华人民共和国生态环境法典》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国刑事诉讼法》《中华人民共和国行政诉讼法》《中华人民共和国海事诉讼特别程序法》等法律规定，结合审判、检察工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd1b5f0a532d.doc, loc := .preamble 2,
      pre := "为依法办理海洋生态环境公益诉讼案件，根据《中华人民共和国生态环境法典》《中华人民共和国民事诉讼法》", name := "《中华人民共和国刑事诉讼法》",
      post := "《中华人民共和国行政诉讼法》《中华人民共和国海事诉讼特别程序法》等法律规定，结合审判、检察工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd1b5f0a532d.doc, loc := .preamble 2,
      pre := "为依法办理海洋生态环境公益诉讼案件，根据《中华人民共和国生态环境法典》《中华人民共和国民事诉讼法》《中华人民共和国刑事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "《中华人民共和国海事诉讼特别程序法》等法律规定，结合审判、检察工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd1b5f0a532d.doc, loc := .preamble 2,
      pre := "为依法办理海洋生态环境公益诉讼案件，根据《中华人民共和国生态环境法典》《中华人民共和国民事诉讼法》《中华人民共和国刑事诉讼法》《中华人民共和国行政诉讼法》", name := "《中华人民共和国海事诉讼特别程序法》",
      post := "等法律规定，结合审判、检察工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019ebaf6aea006f4.doc, loc := .preamble 1,
      pre := "为切实保护耕地，保障国家粮食安全，依法办理涉及非法占用耕地行政、民事、刑事等各类案件，根据", name := "《中华人民共和国土地管理法》",
      post := "等相关法律规定，结合审判、检察工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.doc, loc := .preamble 1,
      pre := "为正确审理道路交通事故损害赔偿案件，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国道路交通安全法》、《中华人民共和国保险法》、《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.doc, loc := .preamble 1,
      pre := "为正确审理道路交通事故损害赔偿案件，根据《中华人民共和国民法典》、", name := "《中华人民共和国道路交通安全法》",
      post := "、《中华人民共和国保险法》、《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.doc, loc := .preamble 1,
      pre := "为正确审理道路交通事故损害赔偿案件，根据《中华人民共和国民法典》、《中华人民共和国道路交通安全法》、", name := "《中华人民共和国保险法》",
      post := "、《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel

end LeanLawCn.Hierarchy.Part12
