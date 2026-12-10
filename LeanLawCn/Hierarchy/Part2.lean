-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b
import LeanLawCn.Corpus.Decision.D_ff8080817703add201771951babd2055
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5c6680131
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8a38c0b59
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cb8515010ba
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d134c88132b
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d256fdd13d7
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d5318af145e
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20e4396a16fb
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f4bf851746
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20fe96881756
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f210989b9179a
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f210efccb17b9
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212401b317cc
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212ea20a17f8
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2170ba331afb
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e38094d7e07
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e4443b37e86
import LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0
import LeanLawCn.Corpus.Law.D_ff80808172b5f24f0173094174de251e
import LeanLawCn.Corpus.Law.D_ff80808175265dd40175d58c08410310
import LeanLawCn.Corpus.Law.D_ff80808175265dd40175e4c1504b0f2e
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4c797ed15ff
import LeanLawCn.Corpus.Law.D_ff808081752b7d430176a89d613a3565
import LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33
import LeanLawCn.Corpus.Law.D_ff80808177e75f88017823fdf7d73bf1
import LeanLawCn.Corpus.Law.D_ff80808177e75f880178241833053c56
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8
import LeanLawCn.Corpus.Law.D_ff808181944069720194960dcea345a2

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy.Part2
open LeanLawCn.Hierarchy

/-- 第 3 组制定依据（40 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.Law.D_ff80808177e75f88017823fdf7d73bf1.doc, loc := .para 1 0,
      pre := "根据", name := "宪法",
      post := "、全国人民代表大会组织法和全国人民代表大会的实践经验，制定本规则。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808177e75f88017823fdf7d73bf1.doc, loc := .para 1 0,
      pre := "根据宪法、", name := "全国人民代表大会组织法",
      post := "和全国人民代表大会的实践经验，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff80808177e75f880178241833053c56.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33.doc, loc := .para 1 0,
      pre := "为了规范行政处罚的设定和实施，保障和监督行政机关有效实施行政管理，维护公共利益和社会秩序，保护公民、法人或者其他组织的合法权益，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff808081752b7d430176a89d613a3565.doc, loc := .para 1 0,
      pre := "为了建设和巩固国防，保障改革开放和社会主义现代化建设的顺利进行，实现中华民族伟大复兴，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.doc, loc := .para 1 0,
      pre := "为了惩罚犯罪，保护人民，根据", name := "宪法",
      post := "，结合我国同犯罪作斗争的具体经验及实际情况，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.doc, loc := .para 1 0,
      pre := "为保护文学、艺术和科学作品作者的著作权，以及与著作权有关的权益，鼓励有益于社会主义精神文明、物质文明建设的作品的创作和传播，促进社会主义文化和科学事业的发展与繁荣，根据", name := "宪法",
      post := "制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808175265dd40175d58c08410310.doc, loc := .para 1 0,
      pre := "为了加强退役军人保障工作，维护退役军人合法权益，让军人成为全社会尊崇的职业，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808175265dd40175e4c1504b0f2e.doc, loc := .para 1 0,
      pre := "为了维护国旗的尊严，规范国旗的使用，增强公民的国家观念，弘扬爱国主义精神，培育和践行社会主义核心价值观，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4c797ed15ff.doc, loc := .para 1 0,
      pre := "为了维护国徽的尊严，正确使用国徽，增强公民的国家观念，弘扬爱国主义精神，培育和践行社会主义核心价值观，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808172b5f24f0173094174de251e.doc, loc := .para 1 0,
      pre := "为坚定不移并全面准确贯彻“一国两制”、“港人治港”、高度自治的方针，维护国家安全，防范、制止和惩治与香港特别行政区有关的分裂国家、颠覆国家政权、组织实施恐怖活动和勾结外国或者境外势力危害国家安全等犯罪，保持香港特别行政区的繁荣和稳定，保障香港特别行政区居民的合法权益，根据", name := "中华人民共和国宪法",
      post := "、中华人民共和国香港特别行政区基本法和全国人民代表大会关于建立健全香港特别行政区维护国家安全的法律制度和执行机制的决定，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808172b5f24f0173094174de251e.doc, loc := .para 1 0,
      pre := "为坚定不移并全面准确贯彻“一国两制”、“港人治港”、高度自治的方针，维护国家安全，防范、制止和惩治与香港特别行政区有关的分裂国家、颠覆国家政权、组织实施恐怖活动和勾结外国或者境外势力危害国家安全等犯罪，保持香港特别行政区的繁荣和稳定，保障香港特别行政区居民的合法权益，根据中华人民共和国宪法、", name := "中华人民共和国香港特别行政区基本法",
      post := "和全国人民代表大会关于建立健全香港特别行政区维护国家安全的法律制度和执行机制的决定，制定本法。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5c6680131.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808172b5f24f0173094174de251e.doc, loc := .para 1 0,
      pre := "为坚定不移并全面准确贯彻“一国两制”、“港人治港”、高度自治的方针，维护国家安全，防范、制止和惩治与香港特别行政区有关的分裂国家、颠覆国家政权、组织实施恐怖活动和勾结外国或者境外势力危害国家安全等犯罪，保持香港特别行政区的繁荣和稳定，保障香港特别行政区居民的合法权益，根据中华人民共和国宪法、中华人民共和国香港特别行政区基本法和", name := "全国人民代表大会关于建立健全香港特别行政区维护国家安全的法律制度和执行机制的决定",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Decision.D_ff8080817703add201771951babd2055.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0.doc, loc := .para 1 0,
      pre := "为了规范政务处分，加强对所有行使公权力的公职人员的监督，促进公职人员依法履职、秉公用权、廉洁从政从业、坚持道德操守，根据", name := "《中华人民共和国监察法》",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Law.D_ff808181944069720194960dcea345a2.doc },
   { lower := LeanLawCn.CivilCode.doc, loc := .para 1 0,
      pre := "为了保护民事主体的合法权益，调整民事关系，维护社会和经济秩序，适应中国特色社会主义发展要求，弘扬社会主义核心价值观，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e38094d7e07.doc, loc := .para 1 0,
      pre := "为了发展医疗卫生与健康事业，保障公民享有基本医疗卫生服务，提高公民健康水平，推进健康中国建设，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e4443b37e86.doc, loc := .para 1 0,
      pre := "为了推进和规范社区矫正工作，保障刑事判决、刑事裁定和暂予监外执行决定的正确执行，提高教育矫正质量，促进社区矫正对象顺利融入社会，预防和减少犯罪，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc.doc, loc := .para 1 0,
      pre := "为了加强土地管理，维护土地的社会主义公有制，保护、开发土地资源，合理利用土地，切实保护耕地，促进社会经济的可持续发展，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2170ba331afb.doc, loc := .para 1 0,
      pre := "为了全面推进高素质检察官队伍建设，加强对检察官的管理和监督，维护检察官合法权益，保障人民检察院依法独立行使检察权，保障检察官依法履行职责，保障司法公正，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd.doc, loc := .para 1 0,
      pre := "为了全面推进高素质法官队伍建设，加强对法官的管理和监督，维护法官合法权益，保障人民法院依法独立行使审判权，保障法官依法履行职责，保障司法公正，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6.doc, loc := .para 1 0,
      pre := "为了规范行政许可的设定和实施，保护公民、法人和其他组织的合法权益，维护公共利益和社会秩序，保障和监督行政机关有效实施行政管理，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d5318af145e.doc, loc := .para 1 0,
      pre := "为了进一步扩大对外开放，积极促进外商投资，保护外商投资合法权益，规范外商投资管理，推动形成全面开放新格局，促进社会主义市场经济健康发展，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774.doc, loc := .para 1 0,
      pre := "为了巩固和完善以家庭承包经营为基础、统分结合的双层经营体制，保持农村土地承包关系稳定并长久不变，维护农村土地承包经营当事人的合法权益，促进农业、农村经济发展和农村社会和谐稳定，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f210efccb17b9.doc, loc := .para 1 0,
      pre := "为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，提高全民族素质，根据", name := "宪法",
      post := "和教育法，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f210efccb17b9.doc, loc := .para 1 0,
      pre := "为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，提高全民族素质，根据宪法和", name := "教育法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20e4396a16fb.doc, loc := .para 1 0,
      pre := "为了规范公务员的管理，保障公务员的合法权益，加强对公务员的监督，促进公务员正确履职尽责，建设信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的高素质专业化公务员队伍，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5.doc, loc := .para 1 0,
      pre := "为了发展高等教育事业，实施科教兴国战略，促进社会主义物质文明和精神文明建设，根据", name := "宪法",
      post := "和教育法，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5.doc, loc := .para 1 0,
      pre := "为了发展高等教育事业，实施科教兴国战略，促进社会主义物质文明和精神文明建设，根据宪法和", name := "教育法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20fe96881756.doc, loc := .para 1 0,
      pre := "为实施科教兴国战略，促进民办教育事业的健康发展，维护民办学校和受教育者的合法权益，根据", name := "宪法",
      post := "和教育法制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20fe96881756.doc, loc := .para 1 0,
      pre := "为实施科教兴国战略，促进民办教育事业的健康发展，维护民办学校和受教育者的合法权益，根据宪法和", name := "教育法",
      post := "制定本法。",
      upper := LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212401b317cc.doc, loc := .para 1 0,
      pre := "为了规范政府收支行为，强化预算约束，加强对预算的管理和监督，建立健全全面规范、公开透明的预算制度，保障经济社会的健康发展，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f210989b9179a.doc, loc := .para 1 0,
      pre := "为了规范社会保险关系，维护公民参加社会保险和享受社会保险待遇的合法权益，使公民共享发展成果，促进社会和谐稳定，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f4bf851746.doc, loc := .para 1 0,
      pre := "为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737.doc, loc := .para 1 0,
      pre := "为了保护劳动者的合法权益，调整劳动关系，建立和维护适应社会主义市场经济的劳动制度，促进经济发展和社会进步，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212ea20a17f8.doc, loc := .para 1 0,
      pre := "为了预防、控制和消除职业病危害，防治职业病，保护劳动者健康及其相关权益，促进经济社会发展，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cb8515010ba.doc, loc := .para 1 0,
      pre := "为了规范人民检察院的设置、组织和职权，保障人民检察院依法履行职责，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d.doc, loc := .para 1 0,
      pre := "为了规范人民法院的设置、组织和职权，保障人民法院依法履行职责，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d256fdd13d7.doc, loc := .para 1 0,
      pre := "为了加强国家综合性消防救援队伍正规化、专业化、职业化建设，增强消防救援人员的责任感、荣誉感和组织纪律性，有利于国家综合性消防救援队伍的指挥、管理和依法履行职责，根据", name := "宪法",
      post := "，制定本条例。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d134c88132b.doc, loc := .para 1 0,
      pre := "为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc, loc := .para 1 0,
      pre := "为了保证刑法的正确实施，惩罚犯罪，保护人民，保障国家安全和社会公共安全，维护社会主义社会秩序，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc },
   { lower := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8a38c0b59.doc, loc := .para 1 0,
      pre := "为了加强对英雄烈士的保护，维护社会公共利益，传承和弘扬英雄烈士精神、爱国主义精神，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴中国梦的强大精神力量，根据", name := "宪法",
      post := "，制定本法。",
      upper := LeanLawCn.Corpus.Constitution.D_2c909fdd678bf17901678bf5a483004b.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel

end LeanLawCn.Hierarchy.Part2
