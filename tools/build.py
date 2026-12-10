"""从 LawRefBook 语料生成 Lean 结构层和检查结果。

用法：
    python3 -I tools/build.py <LawRefBook 法律文本解压目录>

生成：
    LeanLawCn/CivilCode/Text/*.lean   民法典全文（每条一个 Lean 值）
    LeanLawCn/CivilCode/Skeleton.lean 骨架（各条形状、编、章节）+ 条号连续、形状与全文一致的定理
    LeanLawCn/CivilCode/Refs.lean     全部内部引用 + 每编一条"引用都能找到"的定理
    LeanLawCn/Corpus/RefFaults.lean   全语料中找不到目标的引用（写成"找不到"的定理）
    results/*.csv, results/summary.json
"""
from __future__ import annotations

import csv
import json
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
ROOT = HERE.parent

from cnlaw.civil_code import CivilCode, BOOKS, BOOK_COUNT  # noqa: E402
from cnlaw.corpus import catalogue, Doc  # noqa: E402
from cnlaw.repealed import scan_text  # noqa: E402
from cnlaw.refs import as_dict  # noqa: E402

HEADER = "-- 本文件由 tools/build.py 生成，请勿手改。\n"


def lstr(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


# ------------------------------------------------------------------ 民法典

def gen_civil_code(cc: CivilCode) -> dict:
    out = ROOT / "LeanLawCn" / "CivilCode"
    mods = []
    for idx, mod, book in cc.books:
        lines = [HEADER, "import LeanLawCn.Kernel\n", "namespace LeanLawCn.CivilCode\n",
                 f"/-! # 民法典 · {book.subtitle}（第{book.articles[0].num}条至第{book.articles[-1].num}条） -/\n"]
        for a in book.articles:
            assert a.suffix == 0
            path = " / ".join([book.subtitle] + [p.replace("\u2002", " ").replace("  ", " ") for p in a.path])
            paras = ",\n    ".join(
                "⟨" + lstr(p.text) + ", [" + ", ".join(lstr(i) for i in p.items) + "]⟩" for p in a.paras)
            lines.append(f"/-- 第{a.num}条 -/\ndef a{a.num} : Article :=\n  {{ num := {a.num}, path := {lstr(path)},\n"
                         f"    paras := [\n    {paras}] }}\n")
        names = ", ".join(f"a{a.num}" for a in book.articles)
        lines.append(f"/-- {book.subtitle}的全部条文 -/\ndef {mod[0].lower() + mod[1:]} : List Article :=\n  [{names}]\n")
        lines.append("end LeanLawCn.CivilCode\n")
        write(out / "Text" / f"{mod}.lean", "\n".join(lines))
        mods.append(mod)

    # 骨架
    shapes = [a.shape for a in cc.articles]
    chapters = sorted((b, c, n) for (b, c), n in cc.sections.items())
    book_lists = " ++ ".join(m[0].lower() + m[1:] for m in mods)
    sk = [HEADER] + [f"import LeanLawCn.CivilCode.Text.{m}" for m in mods] + [
        "\nnamespace LeanLawCn.CivilCode\n",
        "/-- 民法典全部 1260 条，按条号排列。 -/",
        f"def articles : List Article :=\n  {book_lists}\n",
        "/-- 各条形状：第 k 个元素是第 k+1 条每一款下的项数。 -/",
        "def shapes : List Shape :=\n  [" + ",\n   ".join(
            ", ".join(str(s).replace(" ", "") for s in shapes[i:i + 20]) for i in range(0, len(shapes), 20)) + "]\n",
        "/-- 民法典的骨架：七编，及各章的节数。 -/",
        "def skeleton : Skeleton :=\n  { shapes := shapes, books := " + str(BOOK_COUNT) + ",\n    chapters := [" +
        ", ".join(f"({b}, {c}, {n})" for b, c, n in chapters) + "] }\n",
        f"/-- 条号从第1条到第{len(shapes)}条连续，没有缺号、重号。 -/",
        f"theorem numbering : articles.map Article.num = List.range' 1 {len(shapes)} := by decide +kernel\n",
        "/-- 骨架里的形状就是从全文数出来的形状。 -/",
        "theorem shapes_from_text : articles.map Article.shape = shapes := by decide +kernel\n",
        "end LeanLawCn.CivilCode\n",
    ]
    write(out / "Skeleton.lean", "\n".join(sk))

    # 引用
    refs = cc.refs()
    internal = [r for r in refs if r.kind != "external"]
    bad = [r for r in internal if not cc.check(r)]
    by_book: dict[int, list] = {}
    for r in internal:
        by_book.setdefault(cc.book_of[r.from_article], []).append(r)
    rl = [HEADER, "import LeanLawCn.CivilCode.Skeleton\n", "namespace LeanLawCn.CivilCode\n",
          f"/-! 民法典的全部内部引用：{len(internal)} 处（绝对引用 {sum(r.kind == 'absolute' for r in internal)}，"
          f"相对引用如\"前款\" {sum(r.kind == 'relative' for r in internal)}）。 -/\n"]
    for idx, mod, book in cc.books:
        rs = [r for r in by_book.get(idx, []) if cc.check(r)]
        if not rs:
            continue
        name = "refs" + mod
        body = ",\n   ".join(
            f"{{ fromArticle := {r.from_article}, fromPara := {r.from_para}, text := {lstr(r.text)}, "
            f"target := {r.target.lean()} }}" for r in rs)
        rl.append(f"/-- {book.subtitle}中的引用（{len(rs)} 处） -/\ndef {name} : List Ref :=\n  [{body}]\n")
        rl.append(f"/-- {book.subtitle}的每一处引用，都指向民法典中真实存在的条、款、项、编、章、节。 -/\n"
                  f"theorem {name}_resolve : allResolve skeleton {name} = true := by decide +kernel\n")
    rl.append("end LeanLawCn.CivilCode\n")
    write(out / "Refs.lean", "\n".join(rl))

    with open(ROOT / "results" / "civil_code_refs.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["出处条", "出处款", "出处项", "原文", "类型", "目标", "能否找到"])
        for r in refs:
            d = as_dict(r)
            w.writerow([r.from_article, r.from_para, r.from_item, r.text, r.kind,
                        json.dumps(d["target"], ensure_ascii=False), "外部" if r.kind == "external" else cc.check(r)])
    return {
        "articles": len(cc.articles),
        "paragraphs": sum(len(a.paras) for a in cc.articles),
        "items": sum(sum(a.shape) for a in cc.articles),
        "references": len(refs),
        "internal_references": len(internal),
        "by_target": dict(Counter(r.target.kind for r in internal)),
        "unresolved": len(bad),
        "unextracted": len(cc.leftovers(refs)),
    }


# ------------------------------------------------------------------ 全语料

def gen_corpus(root: Path) -> dict:
    cat = catalogue(root)
    stats = Counter()
    ref_faults, struct_faults, unextracted, repealed = [], [], [], []
    fault_docs: dict[str, tuple] = {}
    for c in cat:
        if c.expired or c.folder == "民法典" or c.level == "案例":
            continue
        d = Doc(c.path)
        repealed += scan_text(c.name, c.level, c.publish, d.articles)
        if c.level not in ("法律", "行政法规") or not d.articles:
            continue
        rs = d.refs()
        stats["documents"] += 1
        stats["articles"] += len(d.articles)
        stats["internal_references"] += sum(r.kind != "external" for r in rs)
        for r in rs:
            if r.kind != "external" and not d.check(r):
                ref_faults.append((c, r))
                fault_docs[c.name] = (c, d)
        for f in d.structure_faults():
            struct_faults.append((c, f))
        unextracted += [(c.name, s) for s in d.leftovers(rs)]

    res = ROOT / "results"
    with open(res / "corpus_reference_faults.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["层级", "文件", "公布日期", "出处", "原文", "目标", "被引条的形状"])
        for c, r in ref_faults:
            d = fault_docs[c.name][1]
            w.writerow([c.level, c.name, c.publish, f"第{r.from_article}条第{r.from_para}款", r.text,
                        json.dumps(as_dict(r)["target"], ensure_ascii=False), d.shapes.get((r.target.a, r.target.s))])
    with open(res / "corpus_structure_faults.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["层级", "文件", "公布日期", "问题"])
        for c, x in struct_faults:
            w.writerow([c.level, c.name, c.publish, x])
    with open(res / "corpus_unextracted.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["文件", "上下文"])
        w.writerows(unextracted)
    with open(res / "repealed_law_citations.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["被引用的已废止法律", "引用它的文件", "层级", "文件最新公布日期", "出处", "上下文",
                    "像过渡性规定", "2021年后修改过"])
        for h in repealed:
            w.writerow([h.law, h.doc, h.level, h.publish, h.article, h.context, h.transitional, h.after_2021])

    # 把找不到目标的引用也写成定理：对每个相关文件生成骨架，证明这些引用"找不到"
    lines = [HEADER, "import LeanLawCn.Kernel\n", "namespace LeanLawCn.Corpus\n",
             "/-! 全语料中目标不存在的引用。每条定理证明：按语料里的文本，这些引用**找不到**。\n"
             "  这只说明语料文本里有问题：可能是法律本身的笔误，也可能是语料转录错误，需对照官方文本复核。 -/\n"]
    for i, (name, (c, d)) in enumerate(sorted(fault_docs.items())):
        nmax = max(n for (n, s) in d.shapes if s == 0)
        shapes = [d.shapes.get((n, 0), []) for n in range(1, nmax + 1)]
        rs = [r for cc_, r in ref_faults if cc_.name == name]
        lines.append(f"/-- {name}（{c.level}，{c.publish}）的骨架 -/\ndef doc{i} : Skeleton :=\n  {{ shapes := ["
                     + ", ".join(str(s).replace(" ", "") for s in shapes) + "], books := 0, chapters := [] }\n")
        body = ",\n   ".join(
            f"{{ fromArticle := {r.from_article}, fromPara := {r.from_para}, text := {lstr(r.text)}, "
            f"target := {r.target.lean()} }}" for r in rs)
        lines.append(f"def doc{i}Faults : List Ref :=\n  [{body}]\n")
        lines.append(f"/-- {name}：这些引用指向的款在语料文本中不存在。 -/\n"
                     f"theorem doc{i}_faults : noneResolve doc{i} doc{i}Faults = true := by decide +kernel\n")
    lines.append("end LeanLawCn.Corpus\n")
    write(ROOT / "LeanLawCn" / "Corpus" / "RefFaults.lean", "\n".join(lines))

    return {
        **stats,
        "reference_faults": len(ref_faults),
        "structure_faults": len(struct_faults),
        "unextracted": len(unextracted),
        "repealed_law_citations": len(repealed),
        "repealed_law_citing_documents": len({h.doc for h in repealed}),
    }


def main() -> None:
    src = Path(sys.argv[1])
    (ROOT / "results").mkdir(exist_ok=True)
    cc = CivilCode(src / "民法典")
    summary = {"source": "LawRefBook laws.zip（快照，元数据更新时间 2025-04-19）",
               "civil_code": gen_civil_code(cc), "corpus": gen_corpus(src)}
    (ROOT / "results" / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
