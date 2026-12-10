"""生成 Lean 结构层和检查结果。

全部文本来自国家法律法规数据库的官方 docx：民法典、劳动合同法放在 sources/flk/（见 manifest.json），
全语料（现行的国家层面文件）的清单在 sources/flk/corpus.json，文件另行下载。
LawRefBook 快照只用来对比：两部法律逐条对比，全语料按标题和版本对照。

用法：
    python3 -I tools/fetch_flk.py --corpus data/flk          # 下载全语料官方 docx（按 sources/flk/corpus.json）
    python3 -I tools/build.py --flk data/flk --lawrefbook data/laws --history data/flk-history --npc data/npc

生成：
    LeanLawCn/CivilCode/Text/*.lean        民法典全文（每条一个 Lean 值，款项按引用位置切片）
    LeanLawCn/CivilCode/Skeleton.lean      骨架 + 条号连续、骨架与全文一致的定理
    LeanLawCn/CivilCode/Refs.lean          全部内部引用 + 每编两条定理：没有找不到的引用；引用文字出自原文
    LeanLawCn/LaborContractLaw/*.lean      劳动合同法，同上
    LeanLawCn/Corpus/<类别>/D_<编号>.lean   全语料其余每份文件一个模块：全文、骨架、引用和定理
    LeanLawCn/Corpus.lean                  导入全部这些模块
    LeanLawCn/CrossRefs/<类别>/X_<编号>.lean 法律之间的引用：在被引法律现行文本里找得到、找不到的定理
    results/cross_law_references.csv       法律之间的引用，逐处
    LeanLawCn/History/<类别>/H_<编号>.lean    被引法律的旧版本（引用方公布时施行的那一版）
    LeanLawCn/Versions/<类别>/V_<编号>.lean   对照旧版本：目标当时在不在，被引那一条现在是否相同、挪到了哪里
    results/cross_law_versions.csv         对照旧版本，逐处
    Audit.lean                             打印全部定理用到的公理
    results/*.csv, results/summary.json

生成器不过滤任何引用：找不到目标的引用会让 `…_unresolved` 定理编译失败。
"""
from __future__ import annotations

import csv
import difflib
import json
import shutil
import sys
import unicodedata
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
from cnlaw.npc import load_npc  # noqa: E402
from cnlaw.hierarchy import find_bases, find_detentions  # noqa: E402
from export_web import export_web, law_json  # noqa: E402
from cnlaw.refs import Ref, as_dict, art_id, set_known_laws  # noqa: E402
from cnlaw.crossrefs import Library, XRef, aliases, mentioned_laws, resolve as resolve_cross  # noqa: E402
from cnlaw.versions import Comparer, Match  # noqa: E402
from cnlaw.refs import resolves  # noqa: E402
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
    "LeanLawCn.IncomeTax.quick_deduction",
    "LeanLawCn.IncomeTax.quick_deduction2",
    "LeanLawCn.IncomeTax.tax1_mono",
    "LeanLawCn.IncomeTax.after1_mono",
    "LeanLawCn.IncomeTax.example_100k",
    "LeanLawCn.IncomeTax.monthly_from_table1",
    "LeanLawCn.IncomeTax.bonus_24000",
    "LeanLawCn.IncomeTax.jump_36000",
    "LeanLawCn.IncomeTax.jump_144000",
    "LeanLawCn.IncomeTax.jump_300000",
    "LeanLawCn.IncomeTax.jump_420000",
    "LeanLawCn.IncomeTax.jump_660000",
    "LeanLawCn.IncomeTax.jump_960000",
    "LeanLawCn.IncomeTax.dead_36000",
    "LeanLawCn.IncomeTax.dead_144000",
    "LeanLawCn.IncomeTax.dead_300000",
    "LeanLawCn.IncomeTax.dead_420000",
    "LeanLawCn.IncomeTax.dead_660000",
    "LeanLawCn.IncomeTax.dead_960000",
    "LeanLawCn.IncomeTax.dead_ends_tight",
    "LeanLawCn.IncomeTax.table1_text",
    "LeanLawCn.IncomeTax.table2_text",
    "LeanLawCn.IncomeTax.text_3",
    "LeanLawCn.IncomeTax.text_6",
]


def lstr(s: str) -> str:
    """Lean 字符串字面量。控制字符和看不见的格式字符（如零宽空格）写成转义。"""
    out = []
    for c in s:
        o = ord(c)
        if c in ESCAPES:
            out.append(ESCAPES[c])
        elif o < 0x20 or o == 0x7F:
            out.append(f"\\x{o:02x}")
        elif o <= 0xFFFF and unicodedata.category(c) in ("Cf", "Zl", "Zp", "Co", "Cs"):
            out.append(f"\\u{o:04x}")
        else:
            out.append(c)
    return '"' + "".join(out) + '"'


ESCAPES = {"\\": "\\\\", '"': '\\"', "\n": "\\n", "\t": "\\t", "\r": "\\r"}


def comment(s: str) -> str:
    """放进 Lean 注释的文字：注释可以嵌套，不能出现 /- 和 -/。"""
    return s.replace("/-", "/－").replace("-/", "－/")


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
             refs: list[Ref], book_of: dict, n_books: int, sections: dict, source: str, meta: dict) -> dict:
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
    sk += doc_value(meta["title"], meta["category"], meta["published"], meta["effective"], meta["status"],
                    meta["preamble"], meta["appendix"], True)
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

def gen_civil_code(cc: CivilCode, source: str, meta: dict) -> dict:
    refs = cc.refs()
    books = []
    book_of = {}
    for idx, mod, book in cc.books:
        books.append((mod, book.subtitle, book.articles, [book.subtitle]))
        for a in book.articles:
            book_of[(a.num, a.suffix)] = mod
    stats = emit_law("CivilCode", ROOT / "LeanLawCn" / "CivilCode", "民法典", books, refs, book_of,
                     BOOK_COUNT, cc.sections, source, meta)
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

def gen_single_law(doc: Doc, ns: str, title: str, source: str, meta: dict) -> dict:
    refs = doc.refs()
    book_of = {(a.num, a.suffix): "AllArticles" for a in doc.articles}
    books = [("AllArticles", "", doc.articles, [])]
    stats = emit_law(ns, ROOT / "LeanLawCn" / ns, title, books, refs, book_of, doc.n_books, doc.sections, source, meta)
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


# Lean 模块按类别分目录（GitHub 的目录列表最多显示 1000 个文件）
LEAN_DIRS = {"宪法": "Constitution", "法律": "Law", "法律解释": "LawInterpretation",
             "有关法律问题和重大问题的决定": "Decision", "修正案": "Amendment",
             "行政法规": "AdministrativeRegulation", "监察法规": "SupervisoryRegulation",
             "司法解释": "JudicialInterpretation"}
MODELED: dict[str, str] = {}   # 另有专门模块的文件：bbbs -> Lean 命名空间（民法典、劳动合同法）
PIECES: dict[str, dict] = {}   # bbbs -> {(条, 之, 款, 项, start, end): 片号}


def corpus_ns(e: Entry) -> str:
    return f"Corpus.{LEAN_DIRS[e.group]}.D_{e.bbbs}"


def lean_list(items: list[str], indent: str = "   ") -> str:
    return "[" + f",\n{indent}".join(items) + "]"


def doc_value(title: str, category: str, published: str, effective: str, status: str,
              preamble: list[str], appendix: list[str], has_articles: bool, tables=()) -> list[str]:
    """`preamble`、`appendix`、`tables` 和 `doc`。"""
    tbl = lean_list(["[" + ", ".join("[" + ", ".join(lstr(c) for c in row) + "]" for row in t) + "]" for t in tables])
    return [
        "/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/\n"
        f"def preamble : List String :=\n  {lean_list([lstr(t) for t in preamble])}\n",
        f"/-- 附件。 -/\ndef appendix : List String :=\n  {lean_list([lstr(t) for t in appendix])}\n",
        f"/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/\n"
        f"def tables : List (List (List String)) :=\n  {tbl}\n",
        "/-- 这份文件。 -/\ndef doc : Doc :=\n"
        f"  {{ title := {lstr(title)}, category := {lstr(category)},\n"
        f"    published := {lstr(published)}, effective := {lstr(effective)}, status := {lstr(status)},\n"
        f"    preamble := preamble, articles := {'articles' if has_articles else '[]'}, appendix := appendix,\n"
        f"    tables := tables }}\n",
    ]


def emit_doc(e: Entry, off, d: Doc, rs: list[Ref] | None, mod: str | None = None,
             split: list[Ref] | None = None, note: str | None = None) -> list[str]:
    """一份文件一个模块：全文、骨架、引用和定理。rs 为 None 表示不检查引用。返回定理名（不带命名空间）。
    mod：模块名（不带 LeanLawCn.），默认是全语料里的位置；旧版本放在 History 下。"""
    mod = mod or corpus_ns(e)
    history = mod.startswith("History.")
    ns = f"LeanLawCn.{mod}"
    internal = [r for r in rs if r.kind != "external"] if rs is not None else []
    ok = [r for r in internal if d.check(r)]
    bad = [r for r in internal if not d.check(r)]
    by_art = defaultdict(list)
    for r in (rs or []) + (split or []):   # 外部引用也切片，跨法律引用的定理要用；split：旧版本按现行版本切片
        by_art[(r.from_article, r.from_suffix)].append(r)
    notes = []
    if history:
        notes.append(note or "数据库里标为“已修改”的旧版本，只用来对照：引用它的文件公布时，施行的是这个版本。")
    if not d.articles:
        notes.append("全文不分条，放在 `preamble` 里。")
    elif history:
        pass
    elif rs is None:
        notes.append("这是修正、修改或者授权、批准一类的文件：条文里的“第X条”说的是被修改的法律，不按本文件检查引用。")
    else:
        notes.append(f"内部引用一共 {len(internal)} 处，按能否找到目标分成 `refs`（{len(ok)} 处）和 `faults`（{len(bad)} 处）"
                     "两组，各有定理；生成器不丢掉任何一处。")
    if off.tables:
        notes.append(f"原文有 {len(off.tables)} 个表格，在 `tables` 里；正文里在表格的位置写“〔表N〕”。")
    lines = [HEADER, "import LeanLawCn.Kernel\n", f"namespace {ns}\n",
             f"/-! # {comment(e.title)}\n\n{e.group}。{comment(e.issuer)}，{e.published} 公布，"
             f"{e.effective + ' 施行' if e.effective else '数据库未标注施行日期'}；{e.status}。\n\n"
             + (f"文本来源：{e.source}；各页 HTML 按页序接起来的 SHA-256 `{e.sha256}`。" if e.source
                else f"文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `{e.bbbs}` 的官方 docx，SHA-256 `{e.sha256}`。"
                if e.sha256 else "文本来源：国家法律法规数据库（flk.npc.gov.cn）里的官方 docx，推法见下。")
             + "".join("\n\n" + n for n in notes) + " -/\n"]
    thms: list[str] = []
    piece_of = {}
    for a in d.articles:
        code, idx = emit_article(a, " / ".join(p for p in a.path if p), by_art[(a.num, a.suffix)])
        lines.append(code)
        for key, n in idx.items():
            piece_of[(a.num, a.suffix) + key] = n
    if d.articles:
        n = len(d.articles)
        names = [lean_name(a) for a in d.articles]
        lines.append(f"/-- 全部 {n} 条，按原文顺序。 -/\ndef articles : List Article :=\n  ["
                     + ",\n   ".join(", ".join(names[i:i + 16]) for i in range(0, n, 16)) + "]\n")
        ent = [f"({art_id(a.num, a.suffix)}, {str(a.shape).replace(' ', '')})" for a in d.articles]
        chapters = sorted((b, c, k) for (b, c), k in d.sections.items())
        lines += [
            "/-- 各条的编号和形状（每一款下的项数）。 -/",
            "def entries : List (ArtId × Shape) :=\n  [" + ",\n   ".join(
                ", ".join(ent[i:i + 12]) for i in range(0, n, 12)) + "]\n",
            "/-- 骨架。 -/",
            f"def skeleton : Skeleton :=\n  {{ entries := entries, books := {d.n_books},\n    chapters := ["
            + ", ".join(f"({b}, {c}, {k})" for b, c, k in chapters) + "] }\n",
            "/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/",
            "theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel\n",
        ]
        thms.append("skeleton_from_text")
        main = [a.num for a in d.articles if not a.suffix]
        first = main[0] if main else 1
        if main and main == list(range(first, first + len(main))) and (first == 1 or rs is None):
            # 修正案接着上一次修正案编号，不从第1条开始
            rng = f"(List.range' {first} {len(main)}).map (fun n => (⟨n, 0⟩ : ArtId))"
            span = f"从第{first}条到第{first + len(main) - 1}条连续"
            if len(main) == n:
                lines.append(f"/-- 条号{span}，没有缺号、重号，也没有“之几”。 -/\n"
                             f"theorem numbering : articles.map Article.id = {rng} := by decide +kernel\n")
            else:
                lines.append(f"/-- 不算“之几”，条号{span}，没有缺号、重号。 -/\n"
                             f"theorem numbering : (articles.map Article.id).filter (fun a => a.sfx == 0) = {rng}"
                             " := by decide +kernel\n")
            thms.append("numbering")
        elif main and len(set(main)) == len(main) and rs is not None:
            gone = sorted(set(range(1, max(main) + 1)) - set(main))
            lines.append(f"/-- 官方文本中没有{'、'.join(f'第{x}条' for x in gone)}：骨架里找不到。 -/\n"
                         f"theorem missing : ([{', '.join(map(str, gone))}] : List ArtId).all "
                         "(fun a => !(Target.article a).resolves skeleton) = true := by decide +kernel\n")
            thms.append("missing")
        for name, group, doc_ in (("refs", ok, "每一处都指向本文件中真实存在的条、款、项、编、章、节"),
                                  ("faults", bad, "目标在本文件中**不存在**")):
            if not group:
                continue
            body = ",\n   ".join(emit_ref(r, piece_of[(r.from_article, r.from_suffix, r.from_para, r.from_item,
                                                     r.start, r.end)]) for r in group)
            lines.append(f"/-- 内部引用（{len(group)} 处），{doc_}。 -/\ndef {name} : List Ref :=\n  [{body}]\n")
            if name == "refs":
                lines.append("/-- 每一处引用都找得到目标。 -/\n"
                             "theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel\n")
                thms.append("refs_unresolved")
            else:
                lines.append("/-- 这些引用一处也找不到目标。 -/\n"
                             "theorem faults_none : noneResolve skeleton faults = true := by decide +kernel\n")
                thms.append("faults_none")
            lines.append(f"/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/\n"
                         f"theorem {name}_quoted : allQuoted articles {name} = true := by decide +kernel\n")
            thms.append(f"{name}_quoted")
    lines += doc_value(e.title, e.category, e.published, e.effective, e.status, off.preamble, off.appendix,
                       bool(d.articles), off.tables)
    lines.append(f"end {ns}\n")
    write(ROOT / "LeanLawCn" / Path(*mod.split(".")).with_suffix(".lean"), "\n".join(lines))
    THEOREMS.extend(f"{ns}.{t}" for t in thms)
    PIECES[e.bbbs] = piece_of
    return thms


GROUP_ORDER = list(LEAN_DIRS)


def emit_corpus(docs, lean_refs: dict) -> None:
    """全语料：每份文件一个模块，外加一个把它们全部导入的 LeanLawCn/Corpus.lean。"""
    out = ROOT / "LeanLawCn" / "Corpus"
    if out.exists():
        shutil.rmtree(out)   # 整个目录都是生成的
    imports, counts = [], Counter()
    lean_docs = {}
    for e, off in sorted(docs, key=lambda x: (GROUP_ORDER.index(x[0].group), x[0].published, x[0].title)):
        if e.bbbs in MODELED:
            lean_docs[e.bbbs] = {"ns": MODELED[e.bbbs], "theorems": []}
            continue
        d, rs = lean_refs[e.bbbs]
        thms = emit_doc(e, off, d, rs)
        imports.append(f"import LeanLawCn.{corpus_ns(e)}  -- {comment(e.title)}（{e.published}）")
        counts[e.group] += 1
        lean_docs[e.bbbs] = {"ns": f"LeanLawCn.{corpus_ns(e)}", "theorems": thms}
    WEB["lean_docs"] = lean_docs
    total = sum(counts.values())
    body = "\n".join(f"* `LeanLawCn.Corpus.{LEAN_DIRS[g]}`：{g} {counts[g]} 份" for g in GROUP_ORDER if counts[g])
    write(ROOT / "LeanLawCn" / "Corpus.lean", "\n".join([
        HEADER.rstrip(), *imports, "",
        f"/-! # 全语料\n\n国家法律法规数据库现行的国家层面文件，每份一个模块（{total} 份）：\n\n{body}\n\n"
        "民法典、劳动合同法另有按编拆分的模块：`LeanLawCn.CivilCode`、`LeanLawCn.LaborContractLaw`。\n\n"
        "每个模块里有全文（`articles`、`preamble`、`appendix`）和 `doc : Doc`；有条文的另有骨架和定理：\n"
        "`skeleton_from_text`（骨架就是从全文数出来的）、`numbering`（条号连续）或 `missing`（缺哪几条），\n"
        "以及检查引用的文件的 `refs_unresolved`、`refs_quoted`（找得到的引用）和 `faults_none`、`faults_quoted`（找不到的）。 -/",
        ""]))


CROSS_STATUS = {"ok": "现行文本里找得到", "missing": "现行文本里找不到", "repealed": "引的是已废止的法律",
                "not_in_db": "数据库现行文件里没有这个名字", "old_version": "说的是修改前的版本",
                "no_articles": "被引文件不分条", "unparsed": "没认出法律名或条号"}


def cited_ns(e: Entry) -> tuple[str, str, str]:
    """被引文件在 Lean 里的 (命名空间, 要导入的模块, 定义名里用的短名)。"""
    if e.bbbs in MODELED:
        ns = MODELED[e.bbbs]
        return ns, f"{ns}.Skeleton", ns.rsplit(".", 1)[1]
    return f"LeanLawCn.{corpus_ns(e)}", f"LeanLawCn.{corpus_ns(e)}", f"D_{e.bbbs}"


def newer(x: XRef, citing: Entry) -> bool:
    """被引法律的现行版本，是在引用方公布之后才施行的。"""
    return (x.cited.effective or x.cited.published) > citing.published


def gen_crossrefs(docs, repealed: list[dict]) -> dict:
    """法律之间的引用："依照刑法第二十条"。认出被引法律，到它的现行文本里找目标；
    找得到、找不到的都写成定理，放在 LeanLawCn/CrossRefs/<类别>/X_<编号>.lean（导入引用方和被引方的模块）。"""
    lean_refs = WEB["lean_refs"]
    D = {e.bbbs: lean_refs[e.bbbs][0] for e, _ in docs}
    entry = {e.bbbs: e for e, _ in docs}
    lib = Library.build([e for e, _ in docs], [r["title"] for r in repealed])
    out_dir = ROOT / "LeanLawCn" / "CrossRefs"
    if out_dir.exists():
        shutil.rmtree(out_dir)
    xs_by_doc: dict[str, list[XRef]] = {}
    rows, imports = [], []
    for e, off in sorted(docs, key=lambda x: (GROUP_ORDER.index(x[0].group), x[0].published, x[0].title)):
        d, rs = lean_refs[e.bbbs]
        if rs is None or not d.articles:
            continue
        segs = {}
        for a in d.articles:
            for k, para in enumerate(a.paras, 1):
                segs[(a.num, a.suffix, k, 0)] = para.text
                for j, it in enumerate(para.items, 1):
                    segs[(a.num, a.suffix, k, j)] = it
        texts = list(off.preamble) + list(segs.values())
        xs = resolve_cross(e, rs, segs, lib, D, aliases(texts), mentioned_laws(texts))
        if not xs:
            continue
        assert e.bbbs not in MODELED, "民法典、劳动合同法没有法律之间的引用；有了要在 emit_law 里切片"
        xs_by_doc[e.bbbs] = xs
        for x in xs:
            r = x.ref
            rows.append([e.bbbs, e.title, e.group, e.published, r.from_article, r.from_suffix, r.from_para,
                         r.from_item, r.text, x.law, x.cited.bbbs if x.cited else "", x.cited.title if x.cited else "",
                         (x.cited.effective or x.cited.published) if x.cited else "",
                         x.target.lean() if x.target else "", x.status, x.cited is not None and newer(x, e), x.note])
        checkable = [x for x in xs if x.status in ("ok", "missing")]
        if not checkable:
            continue
        cns = f"LeanLawCn.{corpus_ns(e)}"
        mod = f"CrossRefs.{LEAN_DIRS[e.group]}.X_{e.bbbs}"
        by_cited: dict[str, list[XRef]] = {}
        for x in checkable:
            by_cited.setdefault(x.cited.bbbs, []).append(x)
        other = Counter(x.status for x in xs if x.status not in ("ok", "missing"))
        head = (f"/-! # {comment(e.title)}：引用其他法律\n\n"
                f"按目标计一共 {len(xs)} 处。{len(checkable)} 处认出了被引法律和条款，到它在数据库里的现行文本中查找，"
                f"按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。")
        if other:
            head += "\n\n没写成定理的：" + "，".join(f"{CROSS_STATUS[k]} {v} 处" for k, v in other.items()) + "。"
        head += ("\n\n注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，"
                 "同一个条号说的可能已经是别的内容。 -/\n")
        mods = sorted({cited_ns(entry[b])[1] for b in by_cited})
        lines = [HEADER, f"import {cns}", *[f"import {m}" for m in mods], "", f"namespace LeanLawCn.{mod}\n", head]
        thms = []
        pieces = PIECES[e.bbbs]
        for b, group in by_cited.items():
            c = entry[b]
            ns_c, _, short = cited_ns(c)
            eff = c.effective or c.published
            for suffix, st, claim, thm in (("", "ok", "都找得到", "found"), ("_missing", "missing", "都找不到", "none")):
                g = [x for x in group if x.status == st]
                if not g:
                    continue
                late = sum(1 for x in g if newer(x, e))
                note = f"其中 {late} 处：这个现行版本是在本文件公布之后才施行的。" if late else ""
                name = f"to_{short}{suffix}"
                body = ",\n   ".join(
                    emit_ref(Ref(x.ref.from_article, x.ref.from_para, x.ref.from_item, x.ref.text, "external", x.target,
                                 x.ref.start, x.ref.end, x.ref.from_suffix),
                             pieces[(x.ref.from_article, x.ref.from_suffix, x.ref.from_para, x.ref.from_item,
                                     x.ref.start, x.ref.end)]) for x in g)
                lines.append(f"/-- 引用《{comment(c.title)}》（`{ns_c}`，{eff} 施行的现行文本）{len(g)} 处，{claim}。{note} -/\n"
                             f"def {name} : List Ref :=\n  [{body}]\n")
                stmt = (f"unresolved {ns_c}.skeleton {name} = []" if st == "ok"
                        else f"noneResolve {ns_c}.skeleton {name} = true")
                lines.append(f"/-- 《{comment(c.title)}》现行文本里，这些目标{claim}。 -/\n"
                             f"theorem {name}_{thm} : {stmt} := by decide +kernel\n")
                lines.append(f"/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/\n"
                             f"theorem {name}_quoted : allQuoted {cns}.articles {name} = true := by decide +kernel\n")
                thms += [f"{name}_{thm}", f"{name}_quoted"]
        lines.append(f"end LeanLawCn.{mod}\n")
        write(ROOT / "LeanLawCn" / Path(*mod.split(".")).with_suffix(".lean"), "\n".join(lines))
        THEOREMS.extend(f"LeanLawCn.{mod}.{t}" for t in thms)
        imports.append(f"import LeanLawCn.{mod}  -- {comment(e.title)}（{e.published}）")
        WEB.setdefault("cross_modules", {})[e.bbbs] = {"ns": f"LeanLawCn.{mod}", "theorems": thms}

    allx = [(entry[b], x) for b, xs in xs_by_doc.items() for x in xs]
    st = Counter(x.status for _, x in allx)
    stats = {
        "references": len(allx),
        "citing_documents": len(xs_by_doc),
        "lean_modules": len(imports),
        "cited_documents": len({x.cited.bbbs for _, x in allx if x.status in ("ok", "missing")}),
        **{k: st.get(k, 0) for k in CROSS_STATUS},
        "ok_cited_newer": sum(1 for e, x in allx if x.status == "ok" and newer(x, e)),
        "missing_cited_newer": sum(1 for e, x in allx if x.status == "missing" and newer(x, e)),
    }
    write(ROOT / "LeanLawCn" / "CrossRefs.lean", "\n".join([
        HEADER.rstrip(), *imports, "",
        f"/-! # 法律之间的引用\n\n{stats['citing_documents']} 份文件引用了其他法律的条款，按目标计 {stats['references']} 处。"
        f"认出了被引法律和条款的 {stats['ok'] + stats['missing']} 处写成定理：在被引法律的现行文本里，"
        f"{stats['ok']} 处找得到，{stats['missing']} 处找不到。每份引用方文件一个模块（{len(imports)} 个）。 -/",
        ""]))
    with open(ROOT / "results" / "cross_law_references.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["引用方编号", "引用方", "类别", "引用方公布日期", "条", "之", "款", "项", "原文", "法律名",
                    "被引文件编号", "被引文件", "被引文件现行版本施行日期", "目标", "结果", "被引法律现行版本在引用方公布后才施行",
                    "说明"])
        w.writerows(rows)
    WEB["cross"] = xs_by_doc
    return stats


VERSION_STATUS = {
    "same": "条文一字不差", "cosmetic": "只差标点、空格", "revised": "同一条，内容改过",
    "moved": "原文一字不差，挪到了另一条", "moved_revised": "原文改写后，最像另一条（程序估计）",
    "replaced": "同一个条号现在是别的内容", "deleted": "现行版本没有这一条，原文也找不到相近的",
    "then_missing": "当时的版本里也没有这个目标", "range": "条的范围，不逐条对照", "no_old": "数据库里没有当时的版本",
    "published_before": "引用方公布时，现行版本已经公布（尚未施行），引的就是现行版本",
}


def amend_events(title: str, corpus: list[Entry]) -> list[str]:
    """数据库版本以外的修改：刑法修正案，以及标题里写明"修改《某法》"的决定。返回公布日期
    （公布了、还没施行的修改，引用方也可能是照着它写的）。"""
    short = short_name(title)
    out = []
    for e in corpus:
        t = short_name(e.title)
        if e.group == "修正案" and t.startswith(short + "修正案"):
            out.append(e.published)
        elif e.group.startswith("有关") and re.search(rf"修改《{re.escape(short)}》", t):
            out.append(e.published)
    return out


def pick_version(olds: list, cur: tuple, when: str, t, events: list[str]):
    """引用方公布那天（when）它引的是被引法律的哪一版。olds: [(Entry, Doc)] 旧版本；cur: (Entry, Doc) 现行版本。
    返回 (Entry, Doc) 或者状态字符串 published_before / no_old。"""
    eff = lambda v: v[0].effective or v[0].published
    res = lambda v: resolves(t, v[1].shapes, v[1].n_books, v[1].sections)
    allv = olds + [cur]
    pub = [v for v in allv if v[0].published <= when]
    v_pub = max(pub, key=lambda v: v[0].published) if pub else None
    in_force = [v for v in olds if eff(v) <= when]
    v_eff = max(in_force, key=eff) if in_force else None
    if v_pub is cur and res(cur):
        return "published_before"
    v = v_eff
    if v_pub is not None and v_pub is not cur and v_pub is not v_eff and res(v_pub) and (v_eff is None or not res(v_eff)):
        v = v_pub
    if v is None:
        return "no_old"
    # 数据库没收的修改（刑法修正案、修改决定）发生在这一版之后、引用之前：这一版当时已经不是现行的
    if any(eff(v) < d <= when for d in events):
        return "no_old"
    return v


CRIMINAL = "中华人民共和国刑法"
CRIMINAL_BASE = "2c909fdd678bf17901678bf6922504bf"       # 数据库里 2009 年的刑法：1997 年文本加上 2009 年决定改的用词
DECISION_2009 = "ff808081777d0c940177846af9b508e8"       # 全国人大常委会关于修改部分法律的决定（2009）
CRIMINAL_STEPS = [                                        # 按时间顺序：修改刑法条文的决定和修正案
    "2c909fdd678bf17901678bf683480451",   # 关于惩治骗购外汇、逃汇和非法买卖外汇犯罪的决定（1998）
    "2c909fdd678bf17901678bf683f9045b", "2c909fdd678bf17901678bf6887d0465", "2c909fdd678bf17901678bf688fb046f",
    "2c909fdd678bf17901678bf6897b0479", "2c909fdd678bf17901678bf68a0e0483", "2c909fdd678bf17901678bf68a8f048d",
    "2c909fdd678bf17901678bf68b460497",   # 修正案（一）～（七）
    DECISION_2009,                        # "征用"改为"征收、征用"（第三百八十一条、第四百一十条）
    "2c909fdd678bf17901678bf68be604a1", "2c909fdd678bf17901678bf690bb04ab", "2c909fdd678bf17901678bf691ac04b5",
    "ff808081752b7d430176a8a177e9358b", "ff8081818c3ce31f018cb6a6bc412f55",   # 修正案（八）～（十二）
]


def criminal_versions(docs, hist, flk: Path):
    """由数据库 2009 年的刑法和各次修改推出各版刑法。返回 ([(Entry, off, Doc)], 说明, 与现行文本不同的条)。"""
    from types import SimpleNamespace
    from cnlaw.amend import Amender, fix_base, read_ops, substitute
    from cnlaw.parse import Book
    import copy
    entry = {e.bbbs: e for e, _ in docs}
    base_off = next(off for e, off in hist if e.bbbs == CRIMINAL_BASE)
    base = Doc(base_off.books[0])
    notes = fix_base(base.articles)
    am = Amender(substitute(base.articles, (381, 410), "征收、征用", "征用"))
    notes.append("1997 年文本：把数据库 2009 年版本第三百八十一条、第四百一十条里的“征收、征用”换回“征用”"
                 "（2009 年《关于修改部分法律的决定》做的是反过来的替换）")
    versions, steps = [], []

    def snap(pub: str, eff: str) -> None:
        e = Entry(f"xingfa{eff.replace('-', '')}", CRIMINAL, "法律", "法律", "全国人民代表大会", pub, eff,
                  "由修正案推出", "")
        book = Book(CRIMINAL, "", [], base.raw.headings, copy.deepcopy(am.arts), "reconstructed")
        off = SimpleNamespace(preamble=[], appendix=[], tables=[], books=[book], steps=list(steps))
        versions.append((e, off, Doc(book)))

    snap("1997-03-14", "1997-10-01")
    for b in CRIMINAL_STEPS:
        e = entry[b]
        if b == DECISION_2009:
            am.arts = substitute(am.arts, (381, 410), "征用", "征收、征用")
        else:
            for op in read_ops(flk / f"{b}.docx"):
                am.apply(op)
        steps.append(e.title)
        snap(e.published, e.effective or e.published)
    cur = next(WEB["lean_refs"][e.bbbs][0] for e, _ in docs if e.title == CRIMINAL)
    v2021 = next(d for e, _, d in versions if e.effective == "2021-03-01")
    full = lambda a: [(p.text, p.items) for p in a.paras]
    want = {(a.num, a.suffix): a for a in cur.articles}
    got = {(a.num, a.suffix): a for a in v2021.articles}
    assert list(want) == list(got), "推出的条号和现行文本不一致"
    diff = [k for k in want if full(want[k]) != full(got[k])]
    v2024 = {(a.num, a.suffix): a for a in versions[-1][2].articles}
    assert list(want) == list(v2024)
    a12 = [k for k in want if full(want[k]) != full(v2024[k])]
    return versions, notes, diff, a12


def gen_versions(docs, hist, flk: Path) -> dict:
    """被引法律在引用之后修订过的，拿引用方公布时施行的旧版本对照。
    旧版本写成 LeanLawCn/History/<类别>/H_<编号>.lean；每份引用方一个 LeanLawCn/Versions/<类别>/V_<编号>.lean：
    引用目标在旧版本里找得到（或找不到）、被引那一条旧版本和现行版本全文相同、不同或者挪到了哪一条。"""
    entry = {e.bbbs: e for e, _ in docs}
    cur_doc = {e.bbbs: WEB["lean_refs"][e.bbbs][0] for e, _ in docs}
    by_title = defaultdict(list)
    hdoc = {}
    for e, off in hist:
        if e.title == CRIMINAL:
            continue                  # 数据库 2009 年的刑法没有并入修正案，不是当时施行的文本；用推出来的各版
        d = Doc(off.books[0])
        by_title[e.title].append((e, d))
        hdoc[e.bbbs] = (e, off, d)
    crim, crim_notes, crim_diff, crim_a12 = criminal_versions(docs, hist, flk)
    cur_crim = next(e for e, _ in docs if e.title == CRIMINAL)
    for e, off, d in crim:
        hdoc[e.bbbs] = (e, off, d)
        if e.effective < cur_crim.effective:      # 现行版本之前的才是旧版本
            by_title[CRIMINAL].append((e, d))
    comps: dict = {}
    events = {}
    results: dict[str, list] = {}   # 引用方 -> [(XRef, 旧版本 Entry 或 None, Match)]
    for b, xs in WEB["cross"].items():
        citing = entry[b]
        for x in xs:
            if x.status not in ("ok", "missing") or not newer(x, citing):
                continue
            if x.cited.title not in events:
                # 刑法的各版是推出来的，已经包含每一次修改
                events[x.cited.title] = [] if x.cited.title == CRIMINAL else amend_events(x.cited.title, [e for e, _ in docs])
            got = pick_version(by_title.get(x.cited.title, []), (x.cited, cur_doc[x.cited.bbbs]), citing.published,
                               x.target, events[x.cited.title])
            if isinstance(got, str):
                results.setdefault(b, []).append((x, None, Match(got)))
                continue
            old_e, old_d = got
            key = (old_e.bbbs, x.cited.bbbs)
            if key not in comps:
                comps[key] = Comparer(old_d, cur_doc[x.cited.bbbs])
            results.setdefault(b, []).append((x, old_e, comps[key].compare(x.target)))

    for sub in ("History", "Versions"):
        if (ROOT / "LeanLawCn" / sub).exists():
            shutil.rmtree(ROOT / "LeanLawCn" / sub)
    v2021 = next(e.bbbs for e, _, _ in crim if e.effective == "2021-03-01")
    v2024 = next(e.bbbs for e, _, _ in crim if e.effective == "2024-03-01")
    used = sorted({o.bbbs for rs in results.values() for _, o, _ in rs if o is not None} | {v2021, v2024})
    h_imports, v_imports = [], []
    history_ns = {}
    cur_refs = WEB["lean_refs"][cur_crim.bbbs][1]
    for ob in used:
        e, off, d = hdoc[ob]
        mod = f"History.{LEAN_DIRS[e.group]}.H_{ob}"
        note = None
        if e.source:
            note = ("国家法律法规数据库没有收这一版，文本取自中国人大网（见上）；网页文字的整理办法见 tools/cnlaw/npc.py。"
                    "只用来对照：引用它的文件公布时，施行的是这个版本。")
        if e.status == "由修正案推出":
            note = (f"不是数据库里的文件：由数据库 2009 年的刑法文本，依次用上{('、'.join(off.steps) or '（没有修改）')}推出，"
                    f"{e.effective} 起施行的文本。推法见 tools/cnlaw/amend.py。")
        keep = crim_diff if ob == v2021 else crim_a12 if ob == v2024 else None
        split = [r for r in cur_refs if (r.from_article, r.from_suffix) not in keep] if keep is not None else None
        thms = emit_doc(e, off, d, None, mod, split, note)
        history_ns[ob] = f"LeanLawCn.{mod}"
        h_imports.append(f"import LeanLawCn.{mod}  -- {comment(e.title)}（{e.published} 公布，已修改）")
        WEB.setdefault("history_docs", []).append((e, off, d, {"ns": f"LeanLawCn.{mod}", "theorems": thms}))

    rows = []
    for b, rs in sorted(results.items(), key=lambda x: (GROUP_ORDER.index(entry[x[0]].group), entry[x[0]].published)):
        citing = entry[b]
        for x, o, m in rs:
            r = x.ref
            rows.append([b, citing.title, citing.published, r.from_article, r.from_suffix, r.from_para, r.from_item,
                         r.text, x.cited.title, x.cited.effective or x.cited.published, x.target.lean(), x.status,
                         o.bbbs if o else "", (o.effective or o.published) if o else "", m.status,
                         "" if m.to is None else art_id(*m.to), round(m.ratio, 3), m.seg_same])
        checked = [(x, o, m) for x, o, m in rs if o is not None]
        if not checked:
            continue
        cns = f"LeanLawCn.{corpus_ns(citing)}"
        mod = f"Versions.{LEAN_DIRS[citing.group]}.V_{b}"
        groups: dict = {}
        for x, o, m in checked:
            groups.setdefault((x.cited.bbbs, o.bbbs), []).append((x, m))
        imports = {cns} | {history_ns[o] for _, o in groups} | {cited_ns(entry[c])[1] for c, _ in groups}
        lines = [HEADER, *[f"import {i}" for i in sorted(imports)], "", f"namespace LeanLawCn.{mod}\n",
                 f"/-! # {comment(citing.title)}：引用的法律后来修订过，对照当时的版本\n\n"
                 f"本文件 {citing.published} 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本"
                 "（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，"
                 "原文现在在哪一条。 -/\n"]
        thms = []
        pieces = PIECES[b]
        n_old = Counter(c for c, _ in groups)
        for (c, ob), group in groups.items():
            ce, oe = entry[c], hdoc[ob][0]
            cur_ns, _, short = cited_ns(ce)
            if n_old[c] > 1:            # 同一部法律，不同的引用对照不同的版本：名字里带上版本
                short = f"{short}_v{ob}"
            h_ns = history_ns[ob]
            when = f"{oe.published} 公布、{oe.effective or oe.published} 施行的版本（`{h_ns}`）"
            ref = lambda x: emit_ref(Ref(x.ref.from_article, x.ref.from_para, x.ref.from_item, x.ref.text, "external",
                                         x.target, x.ref.start, x.ref.end, x.ref.from_suffix),
                                     pieces[(x.ref.from_article, x.ref.from_suffix, x.ref.from_para, x.ref.from_item,
                                             x.ref.start, x.ref.end)])
            for suffix, sel, stmt, claim in (
                    ("", lambda m: m.status != "then_missing", "unresolved {h}.skeleton {n} = []", "都找得到"),
                    ("_missing", lambda m: m.status == "then_missing", "noneResolve {h}.skeleton {n} = true", "都找不到")):
                g = [x for x, m in group if sel(m)]
                if not g:
                    continue
                name = f"then_{short}{suffix}"
                lines.append(f"/-- 引用《{comment(ce.title)}》{len(g)} 处。本文件公布时施行的是{when}。 -/\n"
                             f"def {name} : List Ref :=\n  [" + ",\n   ".join(ref(x) for x in g) + "]\n")
                lines.append(f"/-- 在当时的版本里，这些目标{claim}。 -/\n"
                             f"theorem {name}_{'found' if not suffix else 'none'} : "
                             f"{stmt.format(h=h_ns, n=name)} := by decide +kernel\n")
                lines.append(f"/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/\n"
                             f"theorem {name}_quoted : allQuoted {cns}.articles {name} = true := by decide +kernel\n")
                thms += [f"{name}_{'found' if not suffix else 'none'}", f"{name}_quoted"]
            done = set()
            cur = {(a.num, a.suffix) for a in cur_doc[c].articles}
            for x, m in group:
                k = (x.target.a, x.target.s)
                if m.status in ("then_missing", "range") or k in done:
                    continue
                done.add(k)
                aid, an = art_id(*k), f"a{k[0]}" + (f"_{k[1]}" if k[1] else "")
                lab = f"第{k[0]}条" + (f"之{k[1]}" if k[1] else "")
                if m.status == "same":
                    lines.append(f"/-- {lab}：当时的版本和现行版本全文一字不差。 -/\n"
                                 f"theorem {short}_{an}_same : sameText {h_ns}.articles {cur_ns}.articles {aid} {aid} = true"
                                 " := by decide +kernel\n")
                    thms.append(f"{short}_{an}_same")
                if m.status == "moved":
                    to, tn = art_id(*m.to), f"a{m.to[0]}" + (f"_{m.to[1]}" if m.to[1] else "")
                    lines.append(f"/-- {lab}：当时的全文，一字不差就是现行版本的第{m.to[0]}条"
                                 + (f"之{m.to[1]}" if m.to[1] else "") + "。 -/\n"
                                 f"theorem {short}_{an}_moved_{tn} : sameText {h_ns}.articles {cur_ns}.articles {aid} {to}"
                                 " = true := by decide +kernel\n")
                    thms.append(f"{short}_{an}_moved_{tn}")
                if m.status != "same" and k in cur:
                    lines.append(f"/-- {lab}：当时的版本和现行版本都有这一条，全文不同。 -/\n"
                                 f"theorem {short}_{an}_changed : changedText {h_ns}.articles {cur_ns}.articles {aid} = true"
                                 " := by decide +kernel\n")
                    thms.append(f"{short}_{an}_changed")
        lines.append(f"end LeanLawCn.{mod}\n")
        write(ROOT / "LeanLawCn" / Path(*mod.split(".")).with_suffix(".lean"), "\n".join(lines))
        THEOREMS.extend(f"LeanLawCn.{mod}.{t}" for t in thms)
        v_imports.append(f"import LeanLawCn.{mod}  -- {comment(citing.title)}（{citing.published}）")
        WEB.setdefault("version_modules", {})[b] = {"ns": f"LeanLawCn.{mod}", "theorems": thms}

    # 推出来的 2021 年、2024 年刑法与数据库现行文本逐条对照。逐条比全文太慢（内核里拼字符串），
    # 两边相同的条，生成时切片也相同，用 rfl：两边的字面量一字不差，内核直接比对字面量。
    cur_ns = f"LeanLawCn.{corpus_ns(cur_crim)}"
    h21, h24 = history_ns[v2021], history_ns[v2024]
    cur_arts = WEB["lean_refs"][cur_crim.bbbs][0].articles
    lines = [HEADER, f"import {h21}", f"import {h24}", f"import {cur_ns}", "", "namespace LeanLawCn.History.CriminalLaw\n",
             "/-! # 推出来的刑法和数据库现行文本\n\n数据库里的刑法只有 2009 年版本（1997 年文本加上 2009 年决定改的用词，"
             "没有并入修正案）和现行版本。由 2009 年版本依次用上 1998 年的决定、刑法修正案（一）至（十一）和 2009 年的决定，"
             f"推出 2021 年 3 月 1 日起施行的文本（`{h21}`），再用上修正案（十二）推出 2024 年 3 月 1 日起施行的文本"
             f"（`{h24}`），都与数据库现行文本（`{cur_ns}`）逐条对照。\n\n"
             "条号逐个比；相同的条，各款（连同切片、各项）用 `rfl` 证明相等；不同的条用 `changedText` 证明全文不同。 -/\n"]
    thms = []

    def compare(tag: str, other: str, diff: list, what: str) -> None:
        lines.append(f"/-- {what}：条号和数据库现行文本一一对应。 -/\n"
                     f"theorem ids{tag} : {other}.articles.map (·.id) = {cur_ns}.articles.map (·.id) := by decide +kernel\n")
        thms.append(f"ids{tag}")
        same = [a for a in cur_arts if (a.num, a.suffix) not in diff]
        for k in range(0, len(same), 50):
            part = same[k:k + 50]
            lhs = ", ".join(f"{other}.{lean_name(a)}.paras" for a in part)
            rhs = ", ".join(f"{cur_ns}.{lean_name(a)}.paras" for a in part)
            lines.append(f"/-- {what}：第{part[0].num}条至第{part[-1].num}条（除了{'、'.join(f'第{x[0]}条' for x in diff)}）"
                         f"与数据库现行文本一字不差。 -/\n"
                         f"theorem same{tag}_{k // 50} :\n    [{lhs}] =\n    [{rhs}] := rfl\n")
            thms.append(f"same{tag}_{k // 50}")
        for x in diff:
            lines.append(f"/-- {what}：第{x[0]}条与数据库现行文本不同。 -/\n"
                         f"theorem differs{tag}_{x[0]} : changedText {other}.articles {cur_ns}.articles {art_id(*x)} = true"
                         " := by decide +kernel\n")
            thms.append(f"differs{tag}_{x[0]}")

    compare("21", h21, crim_diff, "推出来的 2021 年文本")
    compare("24", h24, crim_a12, "再用上修正案（十二）的 2024 年文本（除第一百九十条外，不同的都是修正案（十二）改的条；"
            "数据库的现行文本没有并入修正案（十二））")
    lines.append("end LeanLawCn.History.CriminalLaw\n")
    write(ROOT / "LeanLawCn" / "History" / "CriminalLaw.lean", "\n".join(lines))
    THEOREMS.extend(f"LeanLawCn.History.CriminalLaw.{t}" for t in thms)
    h_imports.append("import LeanLawCn.History.CriminalLaw")
    WEB["criminal"] = {"notes": crim_notes, "diff": [list(k) for k in crim_diff], "amendment12": [list(k) for k in crim_a12],
                       "versions": [{"id": e.bbbs, "published": e.published, "effective": e.effective,
                                     "steps": off.steps} for e, off, _ in crim]}
    write(ROOT / "LeanLawCn" / "History.lean", "\n".join([
        HEADER.rstrip(), *h_imports, "",
        f"/-! # 旧版本\n\n被现行文件引用、后来又修订过的法律，引用方公布时施行的版本（{len(h_imports)} 份），"
        "数据库里标为“已修改”。只用来和现行版本对照。 -/", ""]))
    allr = [(entry[b], x, o, m) for b, rs in results.items() for x, o, m in rs]
    st = Counter(m.status for _, _, _, m in allr)
    stats = {"references": len(allr), "compared_documents": len(v_imports), "old_versions": len(used),
             "npc_versions": sum(u.startswith("npc_") for u in used),
             "criminal_versions": sum(u.startswith("xingfa") for u in used),
             **{k: st.get(k, 0) for k in VERSION_STATUS},
             "ok": {k: sum(1 for _, x, _, m in allr if x.status == "ok" and m.status == k) for k in VERSION_STATUS},
             "missing": {k: sum(1 for _, x, _, m in allr if x.status == "missing" and m.status == k)
                         for k in VERSION_STATUS},
             "revised_target_same": sum(1 for *_, m in allr if m.status == "revised" and m.seg_same)}
    write(ROOT / "LeanLawCn" / "Versions.lean", "\n".join([
        HEADER.rstrip(), *v_imports, "",
        f"/-! # 对照旧版本\n\n被引法律在引用之后修订过的引用 {stats['references']} 处，"
        f"其中 {stats['references'] - stats['no_old']} 处在数据库里找得到当时的版本，逐份对照（{len(v_imports)} 个模块）。 -/",
        ""]))
    with open(ROOT / "results" / "cross_law_versions.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["引用方编号", "引用方", "引用方公布日期", "条", "之", "款", "项", "原文", "被引法律",
                    "现行版本施行日期", "目标", "现行文本里", "当时版本编号", "当时版本施行日期", "对照结果", "现在在第几条",
                    "相似度", "被引那一款（项）没变"])
        w.writerows(rows)
    WEB["versions"] = results
    WEB["history_ns"] = history_ns
    return stats


HIER_STATUS = {"higher": "依据是上位法", "same": "依据和本文件同一位阶", "lower": "依据的位阶比本文件低",
               "repealed": "依据已经整部废止", "unknown": "依据不在数据库里"}
CHANGED = ("revised", "moved", "moved_revised", "replaced", "deleted")


def gen_hierarchy(docs, repealed: list[dict]) -> dict:
    """上位法和下位法：制定依据的位阶、依据是否废止、上位法修改后下位法跟上没有、行政法规里的拘留。"""
    lib = Library.build([e for e, _ in docs], [r["title"] for r in repealed])
    D = {e.bbbs: WEB["lean_refs"][e.bbbs][0] for e, _ in docs}
    entry = {e.bbbs: e for e, _ in docs}
    bases, detains = [], []
    for e, off in docs:
        bases += find_bases(e, off, D[e.bbbs], lib)
        detains += find_detentions(e, D[e.bbbs])
    # 本文件引用依据的条：按跨法律引用的版本对照，多少处在上位法现行版本里已经挪了、改了
    vs = defaultdict(Counter)
    for lower, rs in WEB["versions"].items():
        for x, o, m in rs:
            if o is not None:
                vs[(lower, x.cited.bbbs)]["compared"] += 1
                vs[(lower, x.cited.bbbs)]["changed"] += m.status in CHANGED
    loc_lean = lambda loc: f".para {art_id(loc[1], loc[2])} {loc[3]}" if loc[0] == "para" else f".preamble {loc[1]}"
    ns = lambda e: cited_ns(e)[0]                   # 民法典、劳动合同法的 doc 在它们自己的模块里
    mod = lambda e: cited_ns(e)[1]
    rows, ok_items, miss_items = [], [], []
    stats = Counter({k: 0 for k in [*HIER_STATUS, "full", "stale", "stale_changed", "unnamed"]})
    web = defaultdict(list)
    for b in bases:
        stats["documents"] += 1
        stats["unnamed"] += not b.mentions
        for m in b.mentions:
            stats[m.status] += 1
            pre, post = b.text[:m.start], b.text[m.start + len(m.name):]
            body = (f"loc := {loc_lean(b.loc)},\n      pre := {lstr(pre)}, "
                    f"name := {lstr(m.name)},\n      post := {lstr(post)}")
            stale = changed = compared = 0
            if m.upper is not None:
                ok_items.append((f"{{ lower := {ns(b.doc)}.doc, {body},\n      upper := {ns(m.upper)}.doc }}",
                                 {mod(b.doc), mod(m.upper)}))
                stats["full"] += m.full
                stale = m.upper.published > b.doc.published and m.upper.group != "宪法"
                c = vs.get((b.doc.bbbs, m.upper.bbbs), Counter())
                compared, changed = c["compared"], c["changed"]
                stats["stale"] += stale
                stats["stale_changed"] += bool(stale and changed)
            else:
                miss_items.append((m.status, (f"{{ doc := {ns(b.doc)}.doc, {body} }}", {mod(b.doc)})))
            web[b.doc.bbbs].append({"name": m.name, "status": m.status, "doc": m.upper.bbbs if m.upper else None,
                                    "title": m.upper.title if m.upper else m.law,
                                    "group": m.upper.group if m.upper else None,
                                    "published": m.upper.published if m.upper else None,
                                    "stale": bool(stale), "compared": compared, "changed": changed})
            rows.append([b.doc.bbbs, b.doc.title, b.doc.group, b.doc.published, b.clause, m.name,
                         m.upper.bbbs if m.upper else "", m.upper.title if m.upper else "",
                         m.upper.group if m.upper else "", m.upper.published if m.upper else "",
                         HIER_STATUS[m.status], "是" if stale else "", compared, changed])
    stats["detentions"] = len(detains)
    stats["detentions_own"] = sum(not x.law_nearby for x in detains)
    rep = [i for s_, i in miss_items if s_ == "repealed"]
    unk = [i for s_, i in miss_items if s_ != "repealed"]
    det_items = [(f"{{ doc := {ns(x.doc)}.doc, loc := .para {art_id(*x.article)} {x.para},\n      "
                  f"pre := {lstr(x.text[:x.text.find(x.match)])}, name := {lstr(x.match)},\n      "
                  f"post := {lstr(x.text[x.text.find(x.match) + len(x.match):])} }}", {mod(x.doc)}) for x in detains]
    own = [i for x, i in zip(detains, det_items) if not x.law_nearby]
    # 一个模块放不下：分成若干部分并行编译，每部分 40 处依据，各自证明；最后一个模块把各部分接起来
    defs = [HEADER, "import LeanLawCn.Kernel\n", "namespace LeanLawCn.Hierarchy\n",
            "/-! # 上位法和下位法：定义\n\n见 `LeanLawCn.Hierarchy`。 -/\n",
            "/-- 位阶：数越大越高。 -/\ndef rank : String → Nat\n  | \"宪法\" => 4\n"
            "  | \"法律\" | \"法律解释\" | \"修正案\" | \"有关法律问题和重大问题的决定（部分）\" => 3\n"
            "  | \"行政法规\" | \"监察法规\" => 2\n  | \"司法解释\" => 1\n  | _ => 0\n",
            "/-- 在文件里的位置：某一条的某一款（从 0 数），或者序言的某一段。 -/\ninductive Loc where\n"
            "  | para (a : ArtId) (p : Nat)\n  | preamble (i : Nat)\n",
            "/-- 那一款（不含项）或者序言那一段的原文。 -/\ndef textAt (d : Doc) : Loc → Option String\n"
            "  | .para a p => (findArticle d.articles a).bind fun x => (nth? x.paras p).map fun q => String.join q.pieces\n"
            "  | .preamble i => nth? d.preamble i\n",
            "/-- 一处写法：`doc` 在 `loc` 那一款写着 `pre ++ name ++ post`。 -/\nstructure Quote where\n"
            "  doc : Doc\n  loc : Loc\n  pre : String\n  name : String\n  post : String\n",
            "def Quote.ok (q : Quote) : Bool := textAt q.doc q.loc == some (q.pre ++ q.name ++ q.post)\n",
            "/-- 一处认出了的制定依据：`lower` 在 `loc` 写着 `pre ++ name ++ post`，`name` 指的是 `upper`。 -/\n"
            "structure Basis where\n  lower : Doc\n  loc : Loc\n  pre : String\n  name : String\n  post : String\n  upper : Doc\n",
            "def Basis.quoted (b : Basis) : Bool := textAt b.lower b.loc == some (b.pre ++ b.name ++ b.post)\n",
            "/-- 用书名号写了上位文件的完整标题。 -/\ndef Basis.fullTitle (b : Basis) : Bool := b.name == \"《\" ++ b.upper.title ++ \"》\"\n",
            "def Basis.higher (b : Basis) : Bool := rank b.lower.category < rank b.upper.category\n",
            "def Basis.same (b : Basis) : Bool := rank b.lower.category == rank b.upper.category\n",
            "/-- 上位文件的现行版本比本文件晚公布（宪法除外）。 -/\n"
            "def Basis.stale (b : Basis) : Bool := b.upper.category != \"宪法\" && decide (b.lower.published < b.upper.published)\n",
            "end LeanLawCn.Hierarchy\n"]
    write(ROOT / "LeanLawCn" / "Hierarchy" / "Defs.lean", "\n".join(defs))
    for old in (ROOT / "LeanLawCn" / "Hierarchy").glob("Part*.lean"):
        old.unlink()
    chunk = 40
    parts = [ok_items[i:i + chunk] for i in range(0, len(ok_items), chunk)]
    part_mods, thms = [], []
    prof = ["set_option trace.profiler true", "set_option trace.profiler.threshold 2000", ""]
    for k, part in enumerate(parts):
        imps = sorted(set().union(*(i for _, i in part)))
        body = [HEADER, "import LeanLawCn.Hierarchy.Defs", *[f"import {m}" for m in imps], "", *prof,
                f"namespace LeanLawCn.Hierarchy.Part{k}\nopen LeanLawCn.Hierarchy\n",
                f"/-- 第 {k + 1} 组制定依据（{len(part)} 处）。 -/\ndef bases : List Basis :=\n  {lean_list([t for t, _ in part])}\n",
                "/-- 每一处依据的写法都出自本文件那一款原文。 -/\ntheorem quoted : bases.all Basis.quoted = true := by decide +kernel\n",
                "/-- 依据的位阶都不低于本文件。 -/\ntheorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel\n"
                if stats["lower"] == 0 else "",
                f"end LeanLawCn.Hierarchy.Part{k}\n"]
        write(ROOT / "LeanLawCn" / "Hierarchy" / f"Part{k}.lean", "\n".join(body))
        part_mods.append(f"LeanLawCn.Hierarchy.Part{k}")
        thms += [f"Part{k}.quoted"] + ([f"Part{k}.not_lower"] if stats["lower"] == 0 else [])
    miss_imps = sorted(set().union(set(), *(i for _, (_, i) in miss_items), *(i for _, i in det_items)))
    n_ok = len(ok_items)
    lines = [HEADER, "import LeanLawCn.Hierarchy.Defs", *[f"import {m}" for m in part_mods],
             *[f"import {m}" for m in miss_imps], "", *prof,
             "namespace LeanLawCn.Hierarchy\n",
             f"/-! # 上位法和下位法\n\n按《立法法》，宪法 > 法律 > 行政法规（监察法规）；司法解释是对法律的解释。这里检查能机械检查的部分：\n\n"
             f"1. 制定依据。{stats['documents']} 份文件写了“根据……制定本……”，认出 {sum(stats[k] for k in HIER_STATUS)} 处依据："
             f"{stats['higher']} 处是上位法，{stats['same']} 处同一位阶，{stats['lower']} 处位阶更低，"
             f"{stats['repealed']} 处已经整部废止，{stats['unknown']} 处不在数据库里。\n"
             f"2. 上位法修改以后：{stats['stale']} 处依据（不算宪法）的现行版本比本文件晚公布；其中 {stats['stale_changed']} 处，"
             "本文件引用上位法的条在上位法现行版本里已经挪了或者改了。\n"
             f"3. 设定权：行政法规、监察法规里写明拘留天数的 {stats['detentions']} 处，{stats['detentions_own']} 处同一句里拘留之前"
             "没有提到哪部法律（《行政处罚法》第十条：限制人身自由的行政处罚只能由法律设定），要人判断。\n\n"
             "依据废止、不在数据库里，是按国家法律法规数据库的目录认定的。认出了的依据分成 "
             f"{len(parts)} 组（`Part0` 至 `Part{len(parts) - 1}`），每组证明写法出自原文（`quoted`）、位阶不低于本文件（`not_lower`）。 -/\n",
             f"/-- 认出了的制定依据，一共 {n_ok} 处。 -/\ndef bases : List Basis :=\n  "
             + " ++\n  ".join(f"Part{k}.bases" for k in range(len(parts))) + "\n",
             f"/-- 依据已经整部废止（按数据库目录）。 -/\ndef repealedBases : List Quote :=\n  {lean_list([t for st, (t, _) in miss_items if st == 'repealed'])}\n",
             f"/-- 依据不在数据库里。 -/\ndef unknownBases : List Quote :=\n  {lean_list([t for st, (t, _) in miss_items if st != 'repealed'])}\n",
             f"/-- 行政法规、监察法规里写明拘留天数的地方。 -/\ndef detentions : List Quote :=\n  {lean_list([t for t, _ in det_items])}\n",
             f"/-- 其中同一句里拘留之前没有提到法律的。 -/\ndef detentionsOwn : List Quote :=\n  "
             f"{lean_list([t for (t, _), x in zip(det_items, detains) if not x.law_nearby])}\n",
             f"theorem count : bases.length = {n_ok} := by decide +kernel\n",
             f"theorem higher_count : (bases.filter Basis.higher).length = {stats['higher']} := by decide +kernel\n",
             f"/-- {n_ok} 处里 {stats['full']} 处用书名号写了完整标题，其余是简称、“宪法”这样的写法。 -/\n"
             f"theorem full_titles : (bases.filter Basis.fullTitle).length = {stats['full']} := by decide +kernel\n",
             "/-- 上位文件的现行版本比本文件晚公布的依据（宪法除外）。 -/\n"
             f"theorem stale_count : (bases.filter Basis.stale).length = {stats['stale']} := by decide +kernel\n",
             "/-- 废止的、不在数据库里的依据，写法也都出自原文。 -/\n"
             "theorem missing_quoted : (repealedBases ++ unknownBases).all Quote.ok = true := by decide +kernel\n",
             f"theorem repealed_count : repealedBases.length = {stats['repealed']} := by decide\n",
             "/-- 拘留的写法都出自原文。 -/\ntheorem detentions_quoted : detentions.all Quote.ok = true := by decide +kernel\n",
             "end LeanLawCn.Hierarchy\n"]
    thms += ["count", "higher_count", "full_titles", "stale_count", "missing_quoted", "repealed_count", "detentions_quoted"]
    write(ROOT / "LeanLawCn" / "Hierarchy.lean", "\n".join(lines))
    THEOREMS.extend(f"LeanLawCn.Hierarchy.{t}" for t in thms)
    with open(ROOT / "results" / "hierarchy.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["文件编号", "文件", "类别", "公布日期", "制定依据原文", "依据写法", "依据编号", "依据", "依据类别",
                    "依据现行版本公布日期", "结果", "依据后来又修改过", "引用依据的条已对照", "其中已挪了或改了"])
        w.writerows(rows)
    with open(ROOT / "results" / "detentions.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["文件编号", "文件", "公布日期", "条", "款", "拘留", "同一句里拘留之前提到法律", "原文"])
        w.writerows([[x.doc.bbbs, x.doc.title, x.doc.published, x.article[0], x.para + 1, x.match,
                      "是" if x.law_nearby else "否", x.text] for x in detains])
    WEB["hierarchy"] = {"by_doc": dict(web), "detains": detains, "stats": dict(stats)}
    return dict(stats)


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
    lean_refs: dict[str, tuple] = {}   # bbbs -> (Doc, 引用；不检查引用的文件为 None)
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
        lean_refs[e.bbbs] = (d, None)
        row["articles"] = len(d.articles)
        if not d.articles:
            g["without_articles"] += 1
            continue
        g["articles"] += len(d.articles)
        if not e.checkable:
            g["amending_documents"] += 1
            continue
        rs = d.refs()
        lean_refs[e.bbbs] = (d, rs)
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
    WEB.update(all=docs, lean_refs=lean_refs, docs=per_doc, ref_faults=ref_faults, fault_docs=fault_docs, struct_faults=struct_faults,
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

    # 每份文件一个 Lean 模块（民法典、劳动合同法另有更细的模块，这里跳过）
    emit_corpus(docs, lean_refs)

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
    ap.add_argument("--history", required=True, type=Path,
                    help="被引法律旧版本的官方 docx 目录（tools/fetch_flk.py --history 下载）")
    ap.add_argument("--npc", required=True, type=Path,
                    help="数据库没有的旧版本：中国人大网网页目录（tools/fetch_npc.py 下载）")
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
    MODELED.update({cc_meta["bbbs"]: "LeanLawCn.CivilCode", lab_meta["bbbs"]: "LeanLawCn.LaborContractLaw"})
    doc_meta = lambda m, off: {**{k: m[k] for k in ("title", "category", "published", "effective", "status")},
                               "preamble": off.preamble, "appendix": off.appendix}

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
        "civil_code": gen_civil_code(cc, cc_src, doc_meta(cc_meta, cc_off)),
        "labor_contract_law": gen_single_law(labor, "LaborContractLaw", "劳动合同法", lab_src,
                                             doc_meta(lab_meta, lab_off)),
        "official_vs_lawrefbook": diff,
        "corpus": gen_corpus(docs, [r for r in corpus_meta["repealed"] if r["group"] == "法律"]),
        "lawrefbook_vs_official_catalogue": compare_catalogues([e for e, _ in docs], corpus_meta["repealed"], src),
    }
    summary["cross_law"] = gen_crossrefs(docs, corpus_meta["repealed"])
    hist = load_docs(ROOT / "sources" / "flk" / "history.json", args.history)
    if args.npc:
        hist += load_npc(ROOT / "sources" / "npc" / "history.json", args.npc)
    summary["cross_law_versions"] = gen_versions(docs, hist, args.flk)
    summary["hierarchy"] = gen_hierarchy(docs, corpus_meta["repealed"])
    gen_audit()
    (ROOT / "results" / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    version = lambda m: {k: m[k] for k in ("title", "published", "effective", "status", "detail_url", "sha256")}
    cc_law = law_json("民法典", version(cc_meta), [(idx, b.subtitle, mod, b.articles) for idx, mod, b in cc.books],
                      cc.refs(), "LeanLawCn.CivilCode", cc.check)
    lab_law = law_json("劳动合同法", version(lab_meta), [(0, "", "AllArticles", labor.articles)], labor.refs(),
                       "LeanLawCn.LaborContractLaw", labor.check)
    WEB["theorems"] = THEOREMS
    export_web(ROOT, WEB, summary, cc_law, lab_law,
               [r for r in corpus_meta["repealed"] if r["group"] == "法律"], rows,
               {cc_meta["bbbs"]: (cc_law, "LeanLawCn/CivilCode/Text"),
                lab_meta["bbbs"]: (lab_law, "LeanLawCn/LaborContractLaw/Text")})
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
