"""生成 Lean 结构层和检查结果。

民法典、劳动合同法的条文来自国家法律法规数据库的官方 docx（sources/flk/，见 manifest.json）；
全语料检查仍用 LawRefBook 快照，并把两部法律的 LawRefBook 文本和官方文本逐条对比。

用法：
    python3 -I tools/build.py <LawRefBook 法律文本解压目录>

生成：
    LeanLawCn/CivilCode/Text/*.lean        民法典全文（每条一个 Lean 值，款项按引用位置切片）
    LeanLawCn/CivilCode/Skeleton.lean      骨架 + 条号连续、骨架与全文一致的定理
    LeanLawCn/CivilCode/Refs.lean          全部内部引用 + 每编两条定理：没有找不到的引用；引用文字出自原文
    LeanLawCn/LaborContractLaw/*.lean      劳动合同法，同上
    LeanLawCn/Corpus/RefFaults.lean        全语料中找不到目标的引用（写成"找不到"的定理）
    Audit.lean                             打印全部定理用到的公理
    results/*.csv, results/summary.json

生成器不过滤任何引用：找不到目标的引用会让 `…_unresolved` 定理编译失败。
"""
from __future__ import annotations

import csv
import difflib
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
ROOT = HERE.parent

from cnlaw.civil_code import CivilCode, BOOK_COUNT  # noqa: E402
from cnlaw.corpus import catalogue, Doc  # noqa: E402
from cnlaw.official import load as load_official  # noqa: E402
from cnlaw.parse import Article  # noqa: E402
from cnlaw.repealed import scan_text  # noqa: E402
from cnlaw.refs import Ref, as_dict, art_id  # noqa: E402

HEADER = "-- 本文件由 tools/build.py 生成，请勿手改。\n"
THEOREMS: list[str] = []   # 生成的全部定理，供 Audit.lean 使用

# 手写模块里的定理（Audit.lean 也要列出）
HANDWRITTEN = [
    "LeanLawCn.Severance.text_47", "LeanLawCn.Severance.halfMonths_mono",
    "LeanLawCn.Severance.twiceSeverance_mono", "LeanLawCn.Severance.severance_cap",
    "LeanLawCn.Severance.severance_regular",
    "LeanLawCn.Succession.text_1127", "LeanLawCn.Succession.text_1129",
    "LeanLawCn.Succession.second_excluded", "LeanLawCn.Succession.second_inherits",
    "LeanLawCn.Succession.first_inherits", "LeanLawCn.Succession.renounced_not_inherit",
]


def lstr(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def lean_name(a: Article) -> str:
    return f"a{a.num}" + (f"_{a.suffix}" if a.suffix else "")


# ------------------------------------------------------------------ 条文 → Lean

def split_pieces(text: str, spans: set[tuple[int, int]]) -> tuple[list[str], dict]:
    """按引用位置把一段文字切成片；返回各片和 {span: 片号}。"""
    pieces, index, pos = [], {}, 0
    for s, e in sorted(spans):
        assert s >= pos, "引用片段重叠"
        if s > pos:
            pieces.append(text[pos:s])
        index[(s, e)] = len(pieces)
        pieces.append(text[s:e])
        pos = e
    if pos < len(text) or not pieces:
        pieces.append(text[pos:])
    assert "".join(pieces) == text
    return pieces, index


def emit_article(a: Article, path: str, refs: list[Ref]) -> tuple[str, dict]:
    """生成一条的 Lean 定义；返回 (代码, {(款, 项, start, end): 片号})。"""
    spans = defaultdict(set)
    for r in refs:
        spans[(r.from_para, r.from_item)].add((r.start, r.end))
    piece_of: dict = {}
    paras = []
    for k, para in enumerate(a.paras, 1):
        segs = []
        for j, text in [(0, para.text)] + list(enumerate(para.items, 1)):
            pieces, idx = split_pieces(text, spans.get((k, j), set()))
            for (s, e), n in idx.items():
                piece_of[(k, j, s, e)] = n
            segs.append("[" + ", ".join(lstr(x) for x in pieces) + "]")
        paras.append("⟨" + segs[0] + ", [" + ", ".join(segs[1:]) + "]⟩")
    sfx = f", sfx := {a.suffix}" if a.suffix else ""
    code = (f"/-- 第{a.label}条 -/\ndef {lean_name(a)} : Article :=\n"
            f"  {{ num := {a.num}{sfx}, path := {lstr(path)},\n"
            f"    paras := [\n    " + ",\n    ".join(paras) + "] }\n")
    return code, piece_of


def emit_ref(r: Ref, piece: int) -> str:
    return (f"{{ fromArticle := {art_id(r.from_article, r.from_suffix)}, fromPara := {r.from_para}, "
            f"fromItem := {r.from_item}, piece := {piece}, text := {lstr(r.text)}, target := {r.target.lean()} }}")


def emit_law(ns: str, outdir: Path, title: str, books: list[tuple[str, str, list[Article], list[str]]],
             refs: list[Ref], book_of: dict, n_books: int, sections: dict, source: str) -> dict:
    """books: [(Lean 模块名, 标题, 条文, 路径前缀)]。生成 Text/Skeleton/Refs 三层。"""
    internal = [r for r in refs if r.kind != "external"]
    by_art = defaultdict(list)
    for r in internal:
        by_art[(r.from_article, r.from_suffix)].append(r)
    piece_of = {}
    mods = []
    for mod, sub, arts, prefix in books:
        lines = [HEADER, "import LeanLawCn.Kernel\n", f"namespace LeanLawCn.{ns}\n",
                 f"/-! # {title}{' · ' + sub if sub else ''}（第{arts[0].label}条至第{arts[-1].label}条）\n\n"
                 f"文本来源：{source} -/\n"]
        for a in arts:
            path = " / ".join([p for p in [*prefix, *a.path] if p])
            code, idx = emit_article(a, path, by_art[(a.num, a.suffix)])
            lines.append(code)
            for key, n in idx.items():
                piece_of[(a.num, a.suffix) + key] = n
        var = mod[0].lower() + mod[1:]
        lines.append(f"/-- {sub or title}的全部条文 -/\ndef {var} : List Article :=\n  ["
                     + ", ".join(lean_name(a) for a in arts) + "]\n")
        lines.append(f"end LeanLawCn.{ns}\n")
        write(outdir / "Text" / f"{mod}.lean", "\n".join(lines))
        mods.append((mod, var))

    all_arts = [a for _, _, arts, _ in books for a in arts]
    entries = [(a.num, a.suffix, a.shape) for a in all_arts]
    contiguous = [a.num for a in all_arts] == list(range(1, len(all_arts) + 1)) and not any(a.suffix for a in all_arts)
    chapters = sorted((b, c, n) for (b, c), n in sections.items())
    sk = [HEADER] + [f"import LeanLawCn.{ns}.Text.{m}" for m, _ in mods] + [
        f"\nnamespace LeanLawCn.{ns}\n",
        f"/-- {title}全部 {len(all_arts)} 条，按条号排列。 -/",
        "def articles : List Article :=\n  " + " ++ ".join(v for _, v in mods) + "\n",
        "/-- 各条的编号和形状（每一款下的项数）。 -/",
        "def entries : List (ArtId × Shape) :=\n  [" + ",\n   ".join(
            ", ".join(f"({art_id(n, s)}, {str(sh).replace(' ', '')})" for n, s, sh in entries[i:i + 12])
            for i in range(0, len(entries), 12)) + "]\n",
        f"/-- {title}的骨架。 -/",
        f"def skeleton : Skeleton :=\n  {{ entries := entries, books := {n_books},\n    chapters := ["
        + ", ".join(f"({b}, {c}, {n})" for b, c, n in chapters) + "] }\n",
        "/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/",
        "theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel\n",
    ]
    THEOREMS.append(f"LeanLawCn.{ns}.skeleton_from_text")
    if contiguous:
        sk += [f"/-- 条号从第1条到第{len(all_arts)}条连续，没有缺号、重号，也没有\"之几\"。 -/",
               f"theorem numbering : articles.map Article.id = (List.range' 1 {len(all_arts)}).map (fun n => (⟨n, 0⟩ : ArtId))"
               " := by decide +kernel\n"]
        THEOREMS.append(f"LeanLawCn.{ns}.numbering")
    sk.append(f"end LeanLawCn.{ns}\n")
    write(outdir / "Skeleton.lean", "\n".join(sk))

    rl = [HEADER, f"import LeanLawCn.{ns}.Skeleton\n", f"namespace LeanLawCn.{ns}\n",
          f"/-! {title}的全部内部引用：{len(internal)} 处。生成器不做过滤，找不到目标的引用会让下面的 "
          f"`…_unresolved` 定理编译失败。 -/\n"]
    groups = defaultdict(list)
    for r in internal:
        groups[book_of[(r.from_article, r.from_suffix)]].append(r)
    for mod, sub, arts, _ in books:
        rs = groups.get(mod, [])
        if not rs:
            continue
        name = "refs" + mod
        body = ",\n   ".join(emit_ref(r, piece_of[(r.from_article, r.from_suffix, r.from_para, r.from_item,
                                                     r.start, r.end)]) for r in rs)
        label = sub or title
        rl.append(f"/-- {label}中的引用（{len(rs)} 处） -/\ndef {name} : List Ref :=\n  [{body}]\n")
        rl.append(f"/-- {label}的每一处引用，都指向{title}中真实存在的条、款、项、编、章、节。 -/\n"
                  f"theorem {name}_unresolved : unresolved skeleton {name} = [] := by decide +kernel\n")
        rl.append(f"/-- {label}的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/\n"
                  f"theorem {name}_quoted : allQuoted articles {name} = true := by decide +kernel\n")
        THEOREMS.extend([f"LeanLawCn.{ns}.{name}_unresolved", f"LeanLawCn.{ns}.{name}_quoted"])
    rl.append(f"end LeanLawCn.{ns}\n")
    write(outdir / "Refs.lean", "\n".join(rl))
    return {"articles": len(all_arts), "paragraphs": sum(len(a.paras) for a in all_arts),
            "items": sum(sum(a.shape) for a in all_arts), "internal_references": len(internal),
            "by_target": dict(Counter(r.target.kind for r in internal))}


# ------------------------------------------------------------------ 民法典

def gen_civil_code(cc: CivilCode, source: str) -> dict:
    refs = cc.refs()
    books = []
    book_of = {}
    for idx, mod, book in cc.books:
        books.append((mod, book.subtitle, book.articles, [book.subtitle]))
        for a in book.articles:
            book_of[(a.num, a.suffix)] = mod
    stats = emit_law("CivilCode", ROOT / "LeanLawCn" / "CivilCode", "民法典", books, refs, book_of,
                     BOOK_COUNT, cc.sections, source)
    bad = [r for r in refs if r.kind != "external" and not cc.check(r)]
    with open(ROOT / "results" / "civil_code_refs.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["出处条", "出处款", "出处项", "原文", "类型", "目标", "能否找到"])
        for r in refs:
            w.writerow([r.from_article, r.from_para, r.from_item, r.text, r.kind,
                        json.dumps(as_dict(r)["target"], ensure_ascii=False),
                        "外部" if r.kind == "external" else cc.check(r)])
    return {**stats, "references": len(refs), "unresolved": len(bad), "unextracted": len(cc.leftovers(refs))}


# ------------------------------------------------------------------ 单文件法律（劳动合同法）

def gen_single_law(doc: Doc, ns: str, title: str, source: str) -> dict:
    refs = doc.refs()
    book_of = {(a.num, a.suffix): "AllArticles" for a in doc.articles}
    books = [("AllArticles", "", doc.articles, [])]
    stats = emit_law(ns, ROOT / "LeanLawCn" / ns, title, books, refs, book_of, doc.n_books, doc.sections, source)
    bad = [r for r in refs if r.kind != "external" and not doc.check(r)]
    return {**stats, "references": len(refs), "unresolved": len(bad), "unextracted": len(doc.leftovers(refs))}


# ------------------------------------------------------------------ 官方文本 vs LawRefBook

def _segments(a: Article) -> list[tuple[int, int, str]]:
    out = []
    for k, p in enumerate(a.paras, 1):
        out.append((k, 0, p.text))
        out += [(k, j, it) for j, it in enumerate(p.items, 1)]
    return out


def _describe(old: str, new: str) -> str:
    ops = difflib.SequenceMatcher(None, old, new, autojunk=False).get_opcodes()
    return "；".join(f"{t}：{old[i1:i2]!r} → {new[j1:j2]!r}" for t, i1, i2, j1, j2 in ops if t != "equal")


def compare_texts(name: str, official: list[Article], lrb: list[Article],
                  off_heads: list[str], lrb_heads: list[str], rows: list) -> dict:
    """逐条、逐款、逐项比较；返回统计，差异追加到 rows。"""
    by_key = {(a.num, a.suffix): a for a in lrb}
    stats = Counter(articles=len(official))
    for a in official:
        b = by_key.pop((a.num, a.suffix), None)
        if b is None:
            rows.append([name, a.label, "", "", "", "（语料缺这一条）", "缺条"])
            stats["missing_in_lawrefbook"] += 1
            continue
        if a.shape != b.shape:
            rows.append([name, a.label, "", "", str(b.shape), str(a.shape), "款项结构不同"])
            stats["shape_differences"] += 1
            continue
        changed = False
        for (k, j, t_off), (_, _, t_lrb) in zip(_segments(a), _segments(b)):
            if t_off != t_lrb:
                rows.append([name, a.label, k, j, t_lrb, t_off, _describe(t_lrb, t_off)])
                stats["differing_segments"] += 1
                changed = True
        stats["differing_articles"] += changed
    for b in by_key.values():
        rows.append([name, b.label, "", "", "（官方文本没有这一条）", "", "多条"])
        stats["extra_in_lawrefbook"] += 1
    stats["heading_differences"] = sum(x != y for x, y in zip(off_heads, lrb_heads)) + abs(len(off_heads) - len(lrb_heads))
    return dict(stats)


def headings(books) -> list[str]:
    return [h for b in books for _, h in b.headings]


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
        w.writerow(["被引用的已废止法律", "引用它的文件", "层级", "文件最新公布日期（语料）", "出处", "上下文",
                    "像过渡性规定", "2021年后修改过"])
        for h in repealed:
            w.writerow([h.law, h.doc, h.level, h.publish, h.article, h.context, h.transitional, h.after_2021])

    # 找不到目标的引用也写成定理。骨架只列语料里真有的条（含"之几"），缺的条就是不存在。
    lines = [HEADER, "import LeanLawCn.Kernel\n", "namespace LeanLawCn.Corpus\n",
             "/-! 全语料中目标不存在的引用。每条定理证明：按语料里的文本，这些引用**找不到**。\n"
             "  这只说明语料文本里有问题：可能是法律本身的笔误，也可能是语料转录错误；核实结果见 README。 -/\n"]
    for i, (name, (c, d)) in enumerate(sorted(fault_docs.items())):
        rs = [r for cc_, r in ref_faults if cc_.name == name]
        entries = ", ".join(f"({art_id(a.num, a.suffix)}, {str(a.shape).replace(' ', '')})" for a in d.articles)
        lines.append(f"/-- {name}（{c.level}，{c.publish}）的骨架 -/\ndef doc{i} : Skeleton :=\n"
                     f"  {{ entries := [{entries}], books := {d.n_books}, chapters := [] }}\n")
        body = ",\n   ".join(emit_ref(r, 0) for r in rs)
        lines.append(f"def doc{i}Faults : List Ref :=\n  [{body}]\n")
        lines.append(f"/-- {name}：这些引用指向的条款在语料文本中不存在。 -/\n"
                     f"theorem doc{i}_faults : noneResolve doc{i} doc{i}Faults = true := by decide +kernel\n")
        THEOREMS.append(f"LeanLawCn.Corpus.doc{i}_faults")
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


def gen_audit() -> None:
    lines = ["-- 本文件由 tools/build.py 生成，请勿手改。", "import LeanLawCn", "",
             "/-!", "# 审计", "",
             "构建时打印每一条定理用到的公理。预期只出现 Lean 的标准公理（或者一个都没有），",
             "不应出现 `sorryAx`（未完成的证明）或 `Lean.ofReduceBool`（用编译后的代码代替内核求值）。", "-/", ""]
    lines += [f"#print axioms {t}" for t in THEOREMS + HANDWRITTEN]
    write(ROOT / "Audit.lean", "\n".join(lines) + "\n")


def main() -> None:
    src = Path(sys.argv[1])
    (ROOT / "results").mkdir(exist_ok=True)
    official = load_official(ROOT / "sources" / "flk")
    cc_meta, cc_off = official["中华人民共和国民法典"]
    lab_meta, lab_off = official["中华人民共和国劳动合同法"]
    cc_src = f"国家法律法规数据库，{cc_meta['published']} 公布，{cc_meta['effective']} 施行（sources/flk/{cc_meta['file']}）"
    lab_src = f"国家法律法规数据库，{lab_meta['published']} 修正，{lab_meta['effective']} 施行（sources/flk/{lab_meta['file']}）"
    cc = CivilCode(cc_off.books)
    labor = Doc(lab_off.books[0])

    # 同两部法律的 LawRefBook 文本逐条对比
    cc_lrb = CivilCode.from_folder(src / "民法典")
    lab_file = next(c for c in catalogue(src) if c.name == "劳动合同法" and not c.expired)
    lab_lrb = Doc(lab_file.path)
    rows: list = []
    diff = {
        "民法典": compare_texts("民法典", cc.articles, cc_lrb.articles, headings(b for _, _, b in cc.books),
                             headings(b for _, _, b in cc_lrb.books), rows),
        "劳动合同法": compare_texts("劳动合同法", labor.articles, lab_lrb.articles, headings([labor.raw]),
                               headings([lab_lrb.raw]), rows),
    }
    with open(ROOT / "results" / "official_vs_lawrefbook.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["法律", "条", "款", "项", "LawRefBook 文本", "官方文本", "差异"])
        w.writerows(rows)

    summary = {
        "sources": {
            "civil_code": {k: cc_meta[k] for k in ("title", "published", "effective", "status", "sha256")},
            "labor_contract_law": {k: lab_meta[k] for k in ("title", "published", "effective", "status", "sha256")},
            "official_retrieved": "2026-12-10",
            "corpus": "LawRefBook laws.zip（快照，元数据更新时间 2025-04-19）",
        },
        "civil_code": gen_civil_code(cc, cc_src),
        "labor_contract_law": gen_single_law(labor, "LaborContractLaw", "劳动合同法", lab_src),
        "official_vs_lawrefbook": diff,
        "corpus": gen_corpus(src),
    }
    gen_audit()
    (ROOT / "results" / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
