"""生成 Lean 结构层和检查结果。

全部文本来自国家法律法规数据库的官方 docx：民法典、劳动合同法放在 sources/flk/（见 manifest.json），
全语料（现行的国家层面文件）的清单在 sources/flk/corpus.json，文件另行下载。
LawRefBook 快照只用来对比：两部法律逐条对比，全语料按标题和版本对照。

用法：
    python3 -I tools/fetch_flk.py --corpus data/flk          # 下载全语料官方 docx（按 sources/flk/corpus.json）
    python3 -I tools/build.py --flk data/flk --lawrefbook data/laws

生成：
    LeanLawCn/CivilCode/Text/*.lean        民法典全文（每条一个 Lean 值，款项按引用位置切片）
    LeanLawCn/CivilCode/Skeleton.lean      骨架 + 条号连续、骨架与全文一致的定理
    LeanLawCn/CivilCode/Refs.lean          全部内部引用 + 每编两条定理：没有找不到的引用；引用文字出自原文
    LeanLawCn/LaborContractLaw/*.lean      劳动合同法，同上
    LeanLawCn/Corpus/RefFaults.lean        全语料（官方文本）中找不到目标的引用（写成"找不到"的定理）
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
from cnlaw.repealed import citation_re, scan, date_repeals, short_name  # noqa: E402
from cnlaw.flk_corpus import load_docs, Entry  # noqa: E402
from export_web import export_web, law_json  # noqa: E402
from cnlaw.refs import Ref, as_dict, art_id, set_known_laws  # noqa: E402
from cnlaw.parse import NUM  # noqa: E402
import re  # noqa: E402

HEADER = "-- 本文件由 tools/build.py 生成，请勿手改。\n"
THEOREMS: list[str] = []   # 生成的全部定理，供 Audit.lean 使用
WEB: dict = {}             # 网站（web/）要用的明细，由 tools/export_web.py 写出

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


# ------------------------------------------------------------------ 全语料（官方文本）

MISSING_TIAO = re.compile(rf"第{NUM}(?=第{NUM}[款项])")


def _scan_segments(e: Entry, off) -> list[tuple[str, str]]:
    """废止法律扫描用：第一条之前的文字、各条、附件。"""
    segs = [("正文（第一条之前）", t) for t in off.preamble]
    for b in off.books:
        for a in b.articles:
            segs += [(f"第{a.label}条", t) for p in a.paras for t in [p.text, *p.items]]
    segs += [("附件", t) for t in off.appendix]
    return segs


def gen_corpus(docs, repealed_laws: list[dict]) -> dict:
    stats = Counter()
    groups: dict[str, Counter] = defaultdict(Counter)
    ref_faults, struct_faults, unextracted, hits = [], [], [], []
    fault_docs: dict[str, tuple] = {}
    pattern = citation_re([short_name(r["title"]) for r in repealed_laws])
    # 修正案、修改决定、授权和批准决定之类：引用的是当时的法律，本来就会提到后来废止的法律
    amending = {e.title for e, _ in docs if e.group == "有关法律问题和重大问题的决定" or not e.checkable}
    anomalies = []
    per_doc = []
    for e, off in docs:
        g = groups[e.group]
        g["documents"] += 1
        segs = _scan_segments(e, off)
        n_hits = len(hits)
        hits += scan(e.title, e.group, e.published, e.effective, segs, pattern)
        row = {"id": e.bbbs, "title": e.title, "group": e.group, "published": e.published,
               "effective": e.effective, "status": e.status, "articles": 0, "refs": 0, "checked": False,
               "refFaults": 0, "structureFaults": 0, "anomalies": len(off.layout_fixes),
               "repealedCitations": len(hits) - n_hits}
        per_doc.append(row)
        anomalies += [(e, where, what, "") for where, what in off.layout_fixes]
        for where, t in segs:
            for m in MISSING_TIAO.finditer(t):
                anomalies.append((e, where, "条号后漏了\"条\"字", t[max(0, m.start() - 20): m.end() + 20]))
                row["anomalies"] += 1
        d = Doc(off.books[0])
        row["articles"] = len(d.articles)
        if not d.articles:
            g["without_articles"] += 1
            continue
        g["articles"] += len(d.articles)
        if not e.checkable:
            g["amending_documents"] += 1
            continue
        rs = d.refs()
        g["checked_documents"] += 1
        g["internal_references"] += sum(r.kind != "external" for r in rs)
        row["checked"] = True
        row["refs"] = sum(r.kind != "external" for r in rs)
        for r in rs:
            if r.kind != "external" and not d.check(r):
                ref_faults.append((e, r))
                fault_docs[e.bbbs] = (e, d)
                row["refFaults"] += 1
        sf = d.structure_faults()
        row["structureFaults"] = len(sf)
        if sf:
            WEB.setdefault("struct_docs", {})[e.bbbs] = d
        struct_faults += [(e, f) for f in sf]
        unextracted += [(e.title, x) for x in d.leftovers(rs)]
    when = date_repeals(hits)
    WEB.update(docs=per_doc, ref_faults=ref_faults, fault_docs=fault_docs, struct_faults=struct_faults,
               anomalies=anomalies, hits=hits, amending=amending, repeal_dates=when)
    for g in groups.values():
        stats.update(g)

    res = ROOT / "results"
    with open(res / "corpus_reference_faults.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["类别", "文件", "公布日期", "出处", "原文", "目标", "被引条的形状"])
        for e, r in ref_faults:
            d = fault_docs[e.bbbs][1]
            w.writerow([e.group, e.title, e.published, f"第{r.from_article}条第{r.from_para}款"
                        + (f"第{r.from_item}项" if r.from_item else ""), r.text,
                        json.dumps(as_dict(r)["target"], ensure_ascii=False), d.shapes.get((r.target.a, r.target.s))])
    with open(res / "corpus_structure_faults.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["类别", "文件", "公布日期", "问题"])
        for e, x in struct_faults:
            w.writerow([e.group, e.title, e.published, x])
    with open(res / "corpus_text_anomalies.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["类别", "文件", "公布日期", "位置", "情况", "上下文"])
        for e, where, kind, ctx in anomalies:
            w.writerow([e.group, e.title, e.published, where, kind, ctx])
    with open(res / "corpus_unextracted.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["文件", "上下文"])
        w.writerows(unextracted)
    with open(res / "repealed_law_citations.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["被引用的已废止法律", "废止日期", "废止它的文件", "引用它的文件", "类别", "文件公布日期", "出处",
                    "上下文", "是废止条款", "像过渡性规定", "修正、修改、授权或批准类文件", "公布于废止之后"])
        for h in hits:
            w.writerow([h.law, h.repealed_on, h.repealed_by, h.doc, h.level, h.publish, h.where, h.context,
                        h.repeal_clause, h.transitional, h.doc in amending,
                        "" if h.after_repeal is None else h.after_repeal])

    # 找不到目标的引用也写成定理。骨架只列文件里真有的条（含"之几"），缺的条就是不存在。
    lines = [HEADER, "import LeanLawCn.Kernel\n", "namespace LeanLawCn.Corpus\n",
             "/-! 全语料（国家法律法规数据库现行文本）中目标不存在的引用。每条定理证明：按官方文本，这些引用**找不到**。\n"
             "  这说明文本本身有问题（多半是起草或修改时的疏漏），或者是抽取器理解错了写法；逐条判断见 README。 -/\n"]
    for i, (bbbs, (e, d)) in enumerate(sorted(fault_docs.items(), key=lambda x: x[1][0].title)):
        rs = [r for ee, r in ref_faults if ee.bbbs == bbbs]
        entries = ", ".join(f"({art_id(a.num, a.suffix)}, {str(a.shape).replace(' ', '')})" for a in d.articles)
        lines.append(f"/-- {e.title}（{e.group}，{e.published}）的骨架 -/\ndef doc{i} : Skeleton :=\n"
                     f"  {{ entries := [{entries}], books := {d.n_books}, chapters := [] }}\n")
        body = ",\n   ".join(emit_ref(r, 0) for r in rs)
        lines.append(f"def doc{i}Faults : List Ref :=\n  [{body}]\n")
        lines.append(f"/-- {e.title}：这些引用指向的条款在官方文本中不存在。 -/\n"
                     f"theorem doc{i}_faults : noneResolve doc{i} doc{i}Faults = true := by decide +kernel\n")
        THEOREMS.append(f"LeanLawCn.Corpus.doc{i}_faults")
    lines.append("end LeanLawCn.Corpus\n")
    write(ROOT / "LeanLawCn" / "Corpus" / "RefFaults.lean", "\n".join(lines))

    cited = [h for h in hits if not h.repeal_clause and h.doc not in amending]
    return {
        **stats,
        "by_group": {k: dict(v) for k, v in sorted(groups.items())},
        "reference_faults": len(ref_faults),
        "reference_fault_documents": len(fault_docs),
        "structure_faults": len(struct_faults),
        "text_anomalies": dict(Counter(k for _, _, k, _ in anomalies)),
        "unextracted": len(unextracted),
        "repealed_laws": len(repealed_laws),
        "repealed_laws_with_repeal_clause": len(when),
        "repealed_law_citations": len(cited),
        "repealed_law_citing_documents": len({h.doc for h in cited}),
        "repealed_law_citing_documents_after_repeal": len({h.doc for h in cited if h.after_repeal and not h.transitional}),
        "repealed_law_citing_documents_not_transitional": len({h.doc for h in cited if not h.transitional}),
    }


# ------------------------------------------------------------------ 语料目录对照

def compare_catalogues(entries: list[Entry], repealed_laws: list[dict], src: Path) -> dict:
    """LawRefBook 语料里的现行文件 vs 数据库现行文件：按标题（去掉"中华人民共和国"）对照版本。"""
    key = lambda t: short_name(t).replace("（", "(").replace("）", ")").replace("〈", "《").replace("〉", "》")
    cur: dict[str, Entry] = {}
    for e in entries:
        k = key(e.title)
        if k not in cur or (e.status == "有效" and cur[k].status != "有效"):
            cur[k] = e
    gone = {key(r["title"]) for r in repealed_laws}
    lrb = defaultdict(list)
    for c in catalogue(src):
        if not c.expired and c.level in ("宪法", "法律", "行政法规", "司法解释"):
            lrb[key(c.name)].append(c)
    rows, tally = [], Counter()
    for k, e in cur.items():
        cs = lrb.get(k)
        if not cs:
            tag, lv = "数据库有、语料没有", ""
        else:
            lv = max(c.publish for c in cs)
            tag = "版本一致" if lv == e.published else ("语料是旧版本" if lv < e.published else "语料标注的日期比数据库晚")
        tally[(tag, e.group)] += 1
        rows.append([tag, e.group, e.title, e.published, e.status, lv])
    for k, cs in lrb.items():
        if k in cur:
            continue
        tag = "数据库中已整部废止" if k in gone else "数据库现行文件中没有这个标题"
        for c in cs:
            tally[(tag, c.level)] += 1
            rows.append([tag, c.level, c.name, "", "", c.publish])
    rows.sort(key=lambda r: (r[0], r[1], r[2]))
    WEB["lrb"] = {e.bbbs: next((r[0] for r in rows if r[2] == e.title), "") for e in cur.values()}
    with open(ROOT / "results" / "lawrefbook_vs_official_catalogue.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["对照结果", "类别", "标题", "数据库版本公布日期", "数据库时效性", "语料版本公布日期"])
        w.writerows(rows)
    out: dict[str, dict] = defaultdict(dict)
    for (tag, g), n in sorted(tally.items()):
        out[tag][g] = n
    return {"distinct_current_titles": len(cur), **{t: {"total": sum(v.values()), **v} for t, v in out.items()}}


def gen_audit() -> None:
    lines = ["-- 本文件由 tools/build.py 生成，请勿手改。", "import LeanLawCn", "",
             "/-!", "# 审计", "",
             "构建时打印每一条定理用到的公理。预期只出现 Lean 的标准公理（或者一个都没有），",
             "不应出现 `sorryAx`（未完成的证明）或 `Lean.ofReduceBool`（用编译后的代码代替内核求值）。", "-/", ""]
    lines += [f"#print axioms {t}" for t in THEOREMS + HANDWRITTEN]
    write(ROOT / "Audit.lean", "\n".join(lines) + "\n")


def main() -> None:
    import argparse
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--flk", required=True, type=Path, help="全语料官方 docx 目录（tools/fetch_flk.py --corpus 下载）")
    ap.add_argument("--lawrefbook", required=True, type=Path, help="LawRefBook 法律文本解压目录（只用于对比）")
    args = ap.parse_args()
    src = args.lawrefbook
    (ROOT / "results").mkdir(exist_ok=True)
    corpus_manifest = ROOT / "sources" / "flk" / "corpus.json"
    corpus_meta = json.loads(corpus_manifest.read_text(encoding="utf-8"))
    # 已知法律名：抽取器据此判断"依照刑法第二十条"是外部引用
    set_known_laws({re.sub(r"[（(][^）)]*[）)]$", "", short_name(d["title"])) for d in corpus_meta["documents"]
                    if d["group"] in ("宪法", "法律", "行政法规", "监察法规")}
                   | {short_name(r["title"]) for r in corpus_meta["repealed"] if r["group"] == "法律"})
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

    docs = load_docs(corpus_manifest, args.flk)
    summary = {
        "sources": {
            "civil_code": {k: cc_meta[k] for k in ("title", "published", "effective", "status", "sha256")},
            "labor_contract_law": {k: lab_meta[k] for k in ("title", "published", "effective", "status", "sha256")},
            "corpus": f"国家法律法规数据库现行的国家层面文件 {len(docs)} 份（sources/flk/corpus.json）",
            "official_retrieved": corpus_meta["retrieved"],
            "comparison": "LawRefBook laws.zip（快照，元数据更新时间 2025-04-19）",
        },
        "civil_code": gen_civil_code(cc, cc_src),
        "labor_contract_law": gen_single_law(labor, "LaborContractLaw", "劳动合同法", lab_src),
        "official_vs_lawrefbook": diff,
        "corpus": gen_corpus(docs, [r for r in corpus_meta["repealed"] if r["group"] == "法律"]),
        "lawrefbook_vs_official_catalogue": compare_catalogues([e for e, _ in docs], corpus_meta["repealed"], src),
    }
    gen_audit()
    (ROOT / "results" / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    version = lambda m: {k: m[k] for k in ("title", "published", "effective", "status", "detail_url", "sha256")}
    export_web(ROOT, WEB, summary,
               law_json("民法典", version(cc_meta), [(idx, b.subtitle, mod, b.articles) for idx, mod, b in cc.books],
                        cc.refs(), "LeanLawCn.CivilCode"),
               law_json("劳动合同法", version(lab_meta), [(0, "", "AllArticles", labor.articles)], labor.refs(),
                        "LeanLawCn.LaborContractLaw"),
               [r for r in corpus_meta["repealed"] if r["group"] == "法律"], rows)
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
