# lean-law-cn：用 Lean 4 检查中国法律

[![Lean](https://github.com/mammut001/lean-law-cn/actions/workflows/lean.yml/badge.svg)](https://github.com/mammut001/lean-law-cn/actions/workflows/lean.yml)

把中国法律写成 Lean 4 代码，让证明检查器检查法律文本"对自己说的话"是否成立：
被引用的条、款、项是否存在，条号是否连续，以及一些可以计算的条文是否具有我们期望的性质。

这是一个起步版本，做了三件事：

1. **民法典全文结构化**：1260 条、1752 款、374 项，每条是一个 Lean 值；
   152 处内部引用（"本法第X条""前款""前条""本编第X章第X节"等）全部写成数据，由 Lean 内核检查都能找到。
2. **全语料引用检查**：用同一套抽取器检查 937 部现行法律和行政法规的 7405 处内部引用和条号。
3. **两个可计算条文**：《劳动合同法》第四十七条（经济补偿）和《民法典》第一千一百二十七条（法定继承顺序），
   给出定义和证明过的性质。

> **English summary.** Chinese law in Lean 4. The full Civil Code (1,260 articles) is encoded as Lean values;
> all 152 internal cross-references are kernel-checked to resolve. The same extractor checks 7,405 references
> across 937 national laws and administrative regulations, and scans for citations of the nine laws repealed
> by the Civil Code. Two computable provisions (statutory severance pay; order of intestate succession) come with
> proved properties. Source text: a snapshot of the LawRefBook corpus (April 2025); findings must be checked
> against the official database at flk.npc.gov.cn.

## 结果

| | 数量 | 结论 |
|---|---:|---|
| 民法典条文 | 1260 条 / 1752 款 / 374 项 | 条号 1–1260 连续（定理 `numbering`） |
| 民法典内部引用 | 152 处 | 全部能找到（每编一条定理 `refs…_resolve`） |
| 全语料（法律、行政法规） | 937 部 / 46649 条 | |
| 全语料内部引用 | 7405 处 | 2 处找不到目标，见下 |
| 条号缺失 | 2 处 | 都是语料的转录问题，见下 |
| 引用民法典已废止的九部法律 | 17 个现行文件中 21 处 | 需逐条人工判断，见下 |
| 没能抽取的引用写法 | 97 处 | 列在 `results/corpus_unextracted.csv` |

所有结果都在 [`results/`](results/) 下（CSV，`summary.json` 是汇总）。

### 找不到目标的引用

| 文件 | 出处 | 原文 | 情况 |
|---|---|---|---|
| 计算机信息网络国际联网管理暂行规定实施办法 | 第二十二条 | "本办法第二十一条第二款" | 语料中第二十一条只有一款。第二十二条同时引用了第二十一条第一款和第二款，多半是语料把第二十一条的两款合成了一段 |
| 外国籍船舶航行长江水域管理规定 | 第七条第（三）项 | "前款所报时间如有变化" | 这句话写在第一款的第（三）项里，前面没有"前款"；指的应是前两项。**待对照官方文本确认** |

这两条也写成了定理（`LeanLawCn/Corpus/RefFaults.lean`）：按语料文本，这些引用**找不到**。

### 条号缺失

| 文件 | 问题 | 原因 |
|---|---|---|
| 农民专业合作社法（2017） | 缺第五十四条 | 语料把"第"写成了形近字"笫" |
| 刑事诉讼法（2018） | 缺第一百二十八条 | 语料写成"第一百二十八 条侦查人员……"，空格位置错了 |

### 仍在引用已废止法律的现行文件

民法典第一千二百六十条规定，2021 年 1 月 1 日起婚姻法、继承法、民法通则、收养法、担保法、合同法、物权法、
侵权责任法、民法总则同时废止。按语料快照，以下现行文件还在引用它们（完整列表见
`results/repealed_law_citations.csv`）：

- 法律：环境保护法第六十四条（侵权责任法）、保险法第四十二条（继承法）、邮政法第二十二条（合同法）、
  电子商务法第四十七条（民法总则、合同法）、母婴保健法第十条（婚姻法）、石油天然气管道保护法第四十条（侵权责任法）、
  涉外民事关系法律适用法第五十一条（民法通则、继承法）
- 行政法规：不动产登记暂行条例第一条、第二十九条（物权法），婚姻登记条例第一条（婚姻法），
  中国公民收养子女登记办法第一条（收养法）等 7 部
- 司法解释、部门规章：3 部

注意：**语料快照截至 2025 年 4 月**，其中一些文件之后可能已经修改；
有些引用是合理的（过渡性规定、冲突规范），不一定是问题。每一条都要对照国家法律法规数据库的现行文本核实。

## Lean 检查了什么，没检查什么

和 [lean-us-law](https://github.com/lexifina/lean-us-law) 一样，把发现分成三类：

- **证明的**：Lean 内核按语料结构检查过的定理。例如"民法典每一处内部引用都指向存在的条、款、项、编、章、节"，
  "第二十一条只有一款，所以'第二十一条第二款'不存在"。
- **机械的**：Python 脚本检查得出、没写成定理的。例如引用已废止法律的扫描、条号缺失。
- **阅读的**：人读出来的判断。例如上面"多半是语料合并了两款""指的应是前两项"。这些判断从不标为"证明的"。

证明只针对**文本的结构**：一处引用能不能找到目标，不涉及它在法律上用得对不对，更不涉及法律解释。
另外，语料不是官方文本：发现的问题可能是法律本身的，也可能是转录的，必须对照
[国家法律法规数据库](https://flk.npc.gov.cn) 复核。

## 结构

```
LeanLawCn/
  Kernel.lean                 手写：条、款、项、引用目标，以及"能否找到"的定义
  CivilCode/Text/*.lean       生成：民法典全文，每编一个文件，每条一个 Lean 值
  CivilCode/Skeleton.lean     生成：各条形状、编章节；定理：条号连续、形状与全文一致
  CivilCode/Refs.lean         生成：152 处引用；定理：每编的引用都能找到
  Corpus/RefFaults.lean       生成：全语料中找不到目标的引用；定理：它们确实找不到
  Computable/Severance.lean   手写：劳动合同法第四十七条，经济补偿
  Computable/Succession.lean  手写：民法典第一千一百二十七条、第一千一百二十九条，法定继承顺序
Audit.lean                    打印主要定理用到的公理
tools/                        Python：解析、引用抽取、扫描、生成 Lean
results/                      检查结果（CSV / JSON）
```

### 可计算条文里证明了什么

- 经济补偿：工作时间越长，补偿不会越少（`twiceSeverance_mono`）；高收入者的补偿最多是当地月平均工资的
  36 倍（`severance_cap`）；不超过三倍的，补偿与当地平均工资无关（`severance_regular`）。
- 法定继承：只要有第一顺序继承人继承，第二顺序继承人都不继承（`second_excluded`）；没有时，能继承的第二顺序
  继承人都参与继承（`second_inherits`）；第一顺序继承人只要能继承就参与继承（`first_inherits`）。

## 构建

需要 [elan](https://github.com/leanprover/elan)。只用 Lean 核心库，不依赖 Mathlib。

```bash
lake build
```

证明里不允许用 `sorry`、`native_decide` 或自定义公理，CI（`.github/workflows/lean.yml`）会检查。
大的检查用 `decide +kernel`，由内核求值。

`Audit.lean` 在构建时打印主要定理用到的公理：只有 Lean 的标准公理（`propext`、`Quot.sound`、`Classical.choice`），
条号连续、形状与全文一致这两条一个公理都不依赖。

## 从原始文本重新生成

```bash
git clone --depth 1 https://github.com/RanKKI/LawRefBook
python3 -I tools/unzip_laws.py LawRefBook/laws.zip data/laws    # 处理压缩包里的中文文件名
python3 -I tools/build.py data/laws
```

## 数据来源与许可

法律文本来自 [LawRefBook](https://github.com/RanKKI/LawRefBook) 整理的语料（`laws.zip`，元数据更新于 2025-04-19），
其许可证见 [`third_party/LawRefBook-LICENSE`](third_party/LawRefBook-LICENSE)。
根据《著作权法》第五条，法律、法规及其官方译文不适用著作权保护。

## 下一步

- 对照国家法律法规数据库的官方文本，逐条核实上面的发现
- 把全语料（不只是有问题的文件）都生成 Lean 骨架和引用定理
- 法律之间的引用（"依照《刑法》第X条"）：检查被引法律中确有该条
- 上位法、下位法的层级检查（《立法法》）
- 更多可计算条文：个人所得税综合所得税率表、年终奖单独计税的"临界点"
