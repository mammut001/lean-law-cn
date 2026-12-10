# lean-law-cn：用 Lean 4 检查中国法律

[![Lean](https://github.com/mammut001/lean-law-cn/actions/workflows/lean.yml/badge.svg)](https://github.com/mammut001/lean-law-cn/actions/workflows/lean.yml)

把中国法律写成 Lean 4 代码，让证明检查器检查法律文本"对自己说的话"是否成立：
被引用的条、款、项是否存在，引用文字是否真出自原文，条号是否连续，以及一些可以计算的条文是否具有我们期望的性质。

现在做了四件事：

1. **民法典和劳动合同法全文结构化**：民法典 1260 条、劳动合同法 98 条，每条是一个 Lean 值。
   条文直接取自国家法律法规数据库下载的官方文本（`sources/flk/`）。
   两部法律的全部内部引用（民法典 152 处、劳动合同法 38 处）都写成数据，Lean 内核检查两件事：
   引用的目标都存在；引用的文字确实是出处那一款（或项）原文中的一片。
2. **全语料引用检查**：用同一套抽取器检查 937 部法律和行政法规的 7405 处内部引用和条号。
3. **对照国家法律法规数据库核实**：把发现逐条拿到[国家法律法规数据库](https://flk.npc.gov.cn)的现行版本上核对（2026-12-10）。
4. **两个可计算条文**：《劳动合同法》第四十七条（经济补偿）和《民法典》第一千一百二十七条（法定继承顺序），
   给出定义和证明过的性质，并用定理把模型和条文原文绑在一起。

> **English summary.** Chinese law in Lean 4. The full Civil Code (1,260 articles) and the Labor Contract Law (98 articles),
> taken from the official Word files of the National Database of Laws and Regulations, are encoded as Lean values; every internal cross-reference (152 + 38) is kernel-checked both to resolve and to be quoted
> verbatim from its source paragraph. The same extractor checks 7,405 references across 937 national laws and
> administrative regulations. Findings were re-checked against the official National Database of Laws and Regulations
> (flk.npc.gov.cn) on 2026-12-10. Two computable provisions (severance pay; order of intestate succession) come with proved
> properties and theorems pinning them to the statutory text.

## 结果

| | 数量 | 结论 |
|---|---:|---|
| 民法典 | 1260 条 / 1752 款 / 374 项 | 条号 1–1260 连续（`numbering`），骨架与全文一致（`skeleton_from_text`） |
| 民法典内部引用 | 152 处 | 全部能找到（`refs…_unresolved`），引用文字全部出自原文（`refs…_quoted`） |
| 劳动合同法（2012 年修正） | 98 条 / 152 款 / 80 项 | 同上 |
| 劳动合同法内部引用 | 38 处 | 同上 |
| 全语料（法律、行政法规） | 937 部 / 46649 条 / 7405 处内部引用 | 2 处找不到目标，2 处条号缺失，见下 |
| 没能抽取的引用写法 | 97 处 | 列在 `results/corpus_unextracted.csv` |

所有结果都在 [`results/`](results/) 下（CSV，`summary.json` 是汇总）。

## 对照国家法律法规数据库核实（2026-12-10）

### 民法典、劳动合同法：改用官方文本

两部法律的 Lean 文本现在由国家法律法规数据库详情页"下载"给出的 Word 文件生成，文件原样放在
[`sources/flk/`](sources/flk/)，版本、日期和 SHA-256 记在 `manifest.json`，生成器读入前会先校验。

| 法律 | 官方版本 | 与 LawRefBook 语料对比 |
|---|---|---|
| 民法典 | 2020-05-28 公布，2021-01-01 施行，有效 | 1260 条的文字、款项结构和全部编章节标题**完全一致** |
| 劳动合同法 | 2012-12-28 修正，2013-07-01 施行，有效 | 15 条共 16 处不同，**全是标点**：语料把全角冒号"："录成了半角":"；没有文字差异 |

逐处差异在 `results/official_vs_lawrefbook.csv`。引用数量、定理和结论都没有变化。
重新下载并核对：`python3 -I tools/fetch_flk.py`。

### 其他文件

全语料检查用的仍是 LawRefBook（2025 年 4 月的快照，不是官方文本）。下面每一条都拿到国家法律法规数据库的
现行版本上核对过，明细在 `results/official_check_*.csv`、`results/official_fulltext_*.csv`。

### 引用问题和条号缺失

| 文件 | 位置 | 语料原文 | 核实结果 |
|---|---|---|---|
| 外国籍船舶航行长江水域管理规定 | 第七条第（三）项 | "前款所报时间如有变化，应当随时报告。" | **法律文本本身的问题，已确认。**官方现行文本（2019 年第四次修订）与语料一致：第七条只有一款，"前款"写在这一款的第（三）项里，指的应是前两项 |
| 计算机信息网络国际联网管理暂行规定实施办法 | 第二十二条 | "违反本办法第二十一条第二款规定的" | **未核实**：这份文件不在国家法律法规数据库中。第二十二条同时引用了第二十一条第一款和第二款，多半是语料把两款合成了一段 |
| 农民专业合作社法 | 缺第五十四条 | "笫五十四条" | 语料录入错误："第"录成了形近字"笫" |
| 刑事诉讼法 | 缺第一百二十八条 | "第一百二十八 条" | 语料录入错误：空格位置错了 |

前两条也写成了定理（`LeanLawCn/Corpus/RefFaults.lean`）：按语料文本，这些引用**找不到**。

### 仍在引用已废止法律的现行文件

民法典第一千二百六十条规定，2021 年 1 月 1 日起婚姻法、继承法、民法通则、收养法、担保法、合同法、物权法、
侵权责任法、民法总则同时废止。

**语料扫描出的 17 个文件**，对照现行版本后（`results/official_check_repealed_citations.csv`）：

- **已经解决的 5 个**：环境保护法（2014）在数据库中已废止，同期《生态环境法典》于 2026-03-12 公布、2026-08-15 施行；
  婚姻登记条例（现行 2025-04-06 版，第一条改为依据《民法典》）、不动产登记暂行条例（现行 2024-03-10 版）、
  中国公民收养子女登记办法（现行 2023-07-20 版）、外国人在中华人民共和国收养子女登记办法（现行 2024-12-06 版）
  都已修改，现行版本不再引用。语料里是旧版本。
- **合理引用的 1 个**：最高人民法院关于适用《民法典》时间效力的若干规定（过渡性规定）。
- **无法核实的 1 个**：道路交通事故处理程序规定（部门规章，不在数据库中）。
- **仍在引用的 10 个**：见下表。

**官方数据库全文检索**：在数据库里按九部法律的全称做精确全文检索，限定"法律、行政法规、司法解释"和"有效"，
除民法典自己的废止条款、最高人民法院的废止目录和过渡性规定外，现行有效、正文仍含这些全称的文件共 **15 个**
（`results/official_fulltext_repealed_citations.csv`），比语料扫描多出 5 个司法解释：

| 层级 | 文件（公布日期） | 引用 |
|---|---|---|
| 法律 | 石油天然气管道保护法（2010-06-25） | 侵权责任法 |
| 法律 | 电子商务法（2018-08-31） | 民法总则、合同法 |
| 法律 | 邮政法（2015-04-24） | 合同法 |
| 法律 | 母婴保健法（2017-11-04） | 婚姻法 |
| 法律 | 涉外民事关系法律适用法（2010-10-28） | 民法通则、继承法（该条本身是处理与这些法律关系的冲突规范） |
| 法律 | 保险法（2015-04-24） | 继承法 |
| 行政法规 | 财政违法行为处罚处分条例（2011-01-08） | 担保法 |
| 行政法规 | 计算机软件保护条例（2013-01-30） | 继承法 |
| 行政法规 | 关于外商参与打捞中国沿海水域沉船沉物管理办法（2020-11-29） | 合同法 |
| 司法解释 | 最高人民法院关于审理企业破产案件若干问题的规定（2002-07-30） | 担保法、民法通则 |
| 司法解释 | 最高人民法院关于超过诉讼时效期间借款人在催款通知单上签字或者盖章的法律效力问题的批复（1999-02-11） | 民法通则 |
| 司法解释 | 最高人民法院关于当事人申请财产保全错误造成案外人损失应否承担赔偿责任问题的解释（2005-08-15） | 民法通则 |
| 司法解释 | 最高人民法院关于审理涉及会计师事务所在审计业务活动中民事侵权赔偿案件的若干规定（2007-06-11） | 民法通则 |
| 司法解释 | 最高人民法院关于审理涉及农村集体土地行政案件若干问题的规定（2011-08-07） | 物权法 |
| 司法解释 | 最高人民法院关于审理房屋登记案件若干问题的规定（2010-11-05） | 物权法 |

这里只检索了全称（"中华人民共和国合同法"），用简称（"《合同法》"）引用的不在其内。
引用已废止的法律不一定是错：有的是在处理新旧法衔接，要逐条看上下文。

## Lean 检查了什么，没检查什么

和 [lean-us-law](https://github.com/lexifina/lean-us-law) 一样，把发现分成三类：

- **证明的**：Lean 内核按文本结构检查过的定理。例如"民法典每一处内部引用都指向存在的条、款、项、编、章、节"，
  "每一处引用的文字都是出处原文中的一片"，"第二十一条只有一款，所以'第二十一条第二款'不存在"。
- **机械的**：Python 脚本或数据库检索得出、没写成定理的。例如引用已废止法律的扫描、条号缺失。
- **阅读的**：人读出来的判断。例如"指的应是前两项""多半是语料合并了两款"。这些判断从不标为"证明的"。

证明只针对**文本的结构**：一处引用能不能找到目标，不涉及它在法律上用得对不对，更不涉及法律解释。
生成器不过滤任何引用：哪怕只有一处找不到目标，`…_unresolved` 定理就编译不过。

款和项的文字在 Lean 里按引用位置切成若干片，连起来就是原文；`…_quoted` 定理检查每处引用的文字就是其中一片，
所以"引用确实出自这段原文"不再只靠 Python 抽取器保证。

## 结构

```
LeanLawCn/
  Kernel.lean                     手写：条号（含"第X条之Y"）、款项切片、引用目标，以及"能否找到""是否出自原文"的定义
  CivilCode/Text/*.lean           生成：民法典全文，每编一个文件，每条一个 Lean 值
  CivilCode/Skeleton.lean         生成：各条编号和形状、编章节；定理：条号连续、骨架与全文一致
  CivilCode/Refs.lean             生成：152 处引用；定理：每编的引用都能找到、都出自原文
  LaborContractLaw/…              生成：劳动合同法，结构同上
  Corpus/RefFaults.lean           生成：全语料中找不到目标的引用；定理：它们确实找不到
  Computable/Severance.lean       手写：劳动合同法第四十七条，经济补偿
  Computable/Succession.lean      手写：民法典第一千一百二十七条、第一千一百二十九条，法定继承顺序
Audit.lean                        生成：打印每一条定理用到的公理
sources/flk/                      国家法律法规数据库下载的官方 docx 和 manifest.json（版本、日期、SHA-256）
tools/                            Python：解析（含官方 docx）、引用抽取、扫描、生成 Lean
results/                          检查结果和官方核实结果（CSV / JSON）
```

### 可计算条文里证明了什么

- 经济补偿：工作时间越长，补偿不会越少（`twiceSeverance_mono`）；高收入者的补偿最多是当地月平均工资的
  36 倍（`severance_cap`）；不超过三倍的，补偿与当地平均工资无关（`severance_regular`）。
  `text_47` 检查模型依据的就是 `LaborContractLaw.a47` 第一、二款的原文。
- 法定继承：只要有第一顺序继承人继承，第二顺序继承人都不继承（`second_excluded`）；没有时，能继承的第二顺序
  继承人都参与继承（`second_inherits`）；第一顺序继承人只要能继承就参与继承（`first_inherits`）；
  放弃继承的人不参与继承（`renounced_not_inherit`）。"放弃继承"和"丧失继承权"分开记。
  `text_1127`、`text_1129` 检查模型依据的就是 `CivilCode.a1127`、`a1129` 的原文。

## 构建

需要 [elan](https://github.com/leanprover/elan)。Lean 4.36，只用核心库，不依赖 Mathlib。

```bash
lake build
```

证明里不允许用 `sorry`、`native_decide` 或自定义公理，CI（`.github/workflows/lean.yml`）会检查。
大的检查用 `decide +kernel`，由内核求值。`Audit.lean` 在构建时打印每一条定理用到的公理。

## 从原始文本重新生成

```bash
git clone --depth 1 https://github.com/RanKKI/LawRefBook
python3 -I tools/unzip_laws.py LawRefBook/laws.zip data/laws    # 处理压缩包里的中文文件名
python3 -I tools/build.py data/laws
```

民法典和劳动合同法读的是 `sources/flk/` 里的官方文件，LawRefBook 只用于全语料检查和对比。
`python3 -I tools/fetch_flk.py` 重新从数据库下载这两个文件，和仓库里的比 SHA-256。

## 数据来源与许可

民法典和劳动合同法的文本来自[国家法律法规数据库](https://flk.npc.gov.cn)（2026-12-10 下载，见 `sources/flk/manifest.json`）。
全语料检查用 [LawRefBook](https://github.com/RanKKI/LawRefBook) 整理的语料（`laws.zip`，元数据更新于 2025-04-19；
它的文本也取自国家法律法规数据库），其许可证见 [`third_party/LawRefBook-LICENSE`](third_party/LawRefBook-LICENSE)。
语料里有些文件的版本已经过时，见上面的核实结果。
根据《著作权法》第五条，法律、法规及其官方译文不适用著作权保护。

## 下一步

- 全语料也改用国家法律法规数据库的现行文本（目前只有民法典和劳动合同法）
- 把全语料（不只是有问题的文件）都生成 Lean 骨架和引用定理
- 法律之间的引用（"依照《刑法》第X条"）：检查被引法律中确有该条
- 上位法、下位法的层级检查（《立法法》）
- 更多可计算条文：个人所得税综合所得税率表、年终奖单独计税的"临界点"
