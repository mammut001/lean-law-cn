"""把检查结果导出成网站（web/）用的 JSON。由 tools/build.py 在生成 Lean 之后调用。

小文件放 web/src/data/（构建时打包进页面），条文全文和全语料清单放 web/public/data/（页面按需加载）。
所有文件都是生成的，请勿手改。
"""
from __future__ import annotations

import json
import re
import shutil
from collections import Counter, defaultdict
from pathlib import Path

from cnlaw.parse import HEAD_KIND_RE, cn2int, Article
from cnlaw.refs import Ref, as_dict

DIGITS = "零一二三四五六七八九"


def int2cn(n: int) -> str:
    """1127 -> 一千一百二十七；10 -> 十；1063 -> 一千零六十三。"""
    if n == 0:
        return "零"
    units = [(1000, "千"), (100, "百"), (10, "十"), (1, "")]
    out, zero = "", False
    for v, u in units:
        d = n // v % 10
        if d:
            if zero and out:
                out += "零"
            out += ("" if (v == 10 and d == 1 and not out) else DIGITS[d]) + u
            zero = False
        elif out:
            zero = True
    return out


def label(a: Article) -> str:
    return f"第{int2cn(a.num)}条" + (f"之{int2cn(a.suffix)}" if a.suffix else "")


def _dump(path: Path, data) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")


def _units(a: Article) -> tuple[int | None, int | None]:
    ch = sec = None
    for h in a.path:
        m = HEAD_KIND_RE.match(h)
        if m and m.group(2) == "章":
            ch = cn2int(m.group(1))
        elif m and m.group(2) == "节":
            sec = cn2int(m.group(1))
    return ch, sec


def law_json(title: str, version: dict, books: list[tuple[int, str, str, list[Article]]], refs: list[Ref],
             lean_ns: str, check=None) -> dict:
    """books: [(编号, 编标题, Lean 模块, 条文)]；不分编的法律只有一份，编号 0、标题空。
    check(ref) 判断内部引用能否找到目标，结果记在 ok 里（不给则不记）。"""
    arts = [(idx, btitle, mod, a) for idx, btitle, mod, arts_ in books for a in arts_]
    where = {(a.num, a.suffix): (idx, *_units(a)) for idx, _, _, a in arts}

    def span(t) -> list[int] | None:
        k = t["kind"]
        if k in ("article", "para", "item", "itemOfArticle"):
            return [t["a"], t["a"]]
        if k == "articleRange":
            return [t["a"], t["b"]]
        sel = [n for (n, s), (b, c, x) in where.items()
               if (k == "book" and b == t["a"]) or (k == "chapter" and b == t["a"] and c == t["p"])
               or (k == "section" and b == t["a"] and c == t["p"] and x == t["b"])]
        return [min(sel), max(sel)] if sel else None

    by_art = defaultdict(list)
    for r in refs:
        by_art[(r.from_article, r.from_suffix)].append(r)
    out_arts, tree = [], []
    nodes: dict[tuple, dict] = {}
    for idx, btitle, mod, a in arts:
        path = ([btitle] if btitle else []) + list(a.path)
        parent = tree
        for depth in range(len(path)):
            key = tuple(path[:depth + 1])
            if key not in nodes:
                nodes[key] = {"title": path[depth], "range": [a.num, a.num], "children": []}
                parent.append(nodes[key])
            nodes[key]["range"][1] = a.num
            parent = nodes[key]["children"]
        rs = []
        for r in by_art[(a.num, a.suffix)]:
            t = as_dict(r)["target"]
            x = {"p": r.from_para, "i": r.from_item, "st": r.start, "en": r.end, "text": r.text,
                 "external": r.kind == "external", "target": t,
                 "span": None if r.kind == "external" else span(t)}
            if check and r.kind != "external":
                x["ok"] = check(r)
            rs.append(x)
        out_arts.append({"n": a.num, "s": a.suffix, "label": label(a), "book": idx, "path": path,
                         "lean": f"{lean_ns}.a{a.num}" + (f"_{a.suffix}" if a.suffix else ""), "module": mod,
                         "paras": [{"t": p.text, "items": p.items} for p in a.paras], "refs": rs})
    return {"title": title, "version": version, "tree": tree, "articles": out_arts}


ARTICLE_KINDS = ("article", "para", "item", "itemOfArticle", "articleRange")
XRANK = ["missing", "ok", "old_version", "repealed", "not_in_db", "no_articles", "unparsed"]


def akey(n: int, s: int = 0) -> str:
    """条在网址里的键："120"，"之一"写成 "120-1"。"""
    return f"{n}-{s}" if s else str(n)


def _target_dict(t) -> dict:
    keep = {"article": "a s", "para": "a p s", "item": "a p i s", "itemOfArticle": "a i s", "articleRange": "a b",
            "book": "a", "chapter": "a p", "section": "a p b"}
    return {"kind": t.kind, **{k: getattr(t, k) for k in keep[t.kind].split() if k != "s" or t.s}}


VRANK = ["replaced", "deleted", "moved", "moved_revised", "revised", "cosmetic", "same", "then_missing", "range",
         "published_before", "no_old"]


def version_json(o, m) -> dict:
    """对照旧版本的结果：当时的版本、对照结论、原文现在在哪一条。"""
    return {"status": m.status, "old": o and {"doc": o.bbbs, "published": o.published,
                                               "effective": o.effective or o.published},
            "to": m.to and akey(*m.to), "ratio": round(m.ratio, 2), "seg": m.seg_same}


def doc_json(e, off, d, rs, lean: dict, lean_file: str | None, lean_dir: str | None, law: dict | None = None,
             xrefs=None, cited_by=None, cross=None, versions=None, vmod=None, basis=None) -> dict:
    """条文页的一份文件：元数据、全文、引用（不检查引用的文件不列引用）和 Lean 里的名字、定理。
    xrefs：这份文件引用其他法律的结果（挂到对应的外部引用上）；cited_by：其他文件引用它的哪一条。"""
    if law is None:
        law = law_json(e.title, {}, [(0, "", "", d.articles)], rs or [], lean["ns"], d.check)
    at = defaultdict(list)
    for x in xrefs or []:
        r = x.ref
        at[(r.from_article, r.from_suffix, r.from_para, r.from_item, r.start)].append(x)
    for a in law["articles"]:
        for r in a["refs"]:
            xs = at.get((a["n"], a["s"], r["p"], r["i"], r["st"]))
            if not r["external"] or not xs:
                continue
            x0 = min(xs, key=lambda x: XRANK.index(x.status))
            vs = [versions[id(x)] for x in xs if versions and id(x) in versions]
            if vs:
                r["v"] = version_json(*min(vs, key=lambda v: VRANK.index(v[1].status)))
            r["x"] = {"status": x0.status, "law": x0.law,
                      **({"doc": x0.cited.bbbs, "title": x0.cited.title,
                          "effective": x0.cited.effective or x0.cited.published,
                          "newer": (x0.cited.effective or x0.cited.published) > e.published} if x0.cited else {}),
                      **({"key": akey(x0.target.a, x0.target.s) if x0.target.kind in ARTICLE_KINDS else None,
                          "targets": [_target_dict(x.target) for x in xs]} if x0.target else {})}
    return {"id": e.bbbs, "title": e.title, "group": e.group, "category": e.category, "issuer": e.issuer,
            "published": e.published, "effective": e.effective, "status": e.status,
            "checked": rs is not None, "tables": off.tables, "preamble": off.preamble, "appendix": off.appendix,
            "lean": {"ns": lean["ns"], "file": lean_file, "dir": lean_dir, "theorems": lean["theorems"],
                     "cross": cross, "versions": vmod},
            "citedBy": cited_by or {}, "basis": basis or [],
            "tree": law["tree"], "articles": law["articles"]}


def graph_json(law: dict) -> dict:
    """首页弧线图用的精简索引：每条的编号、所属编，和每处内部引用的起止条号。"""
    books = []
    for a in law["articles"]:
        if not books or books[-1]["idx"] != a["book"]:
            books.append({"idx": a["book"], "title": a["path"][0] if a["book"] else "", "lo": a["n"], "hi": a["n"]})
        books[-1]["hi"] = a["n"]
    edges = []
    for a in law["articles"]:
        for r in a["refs"]:
            if r["external"] or not r["span"]:
                continue
            edges.append({"f": a["n"], "t": r["span"][0], "t2": r["span"][1], "k": r["target"]["kind"],
                          "x": r["text"]})
    return {"title": law["title"], "count": len(law["articles"]), "books": books,
            "articles": [[a["n"], a["book"]] for a in law["articles"]], "edges": edges}


def _article_brief(a: Article) -> dict:
    return {"n": a.num, "s": a.suffix, "label": label(a), "paras": [{"t": p.text, "items": p.items} for p in a.paras]}


def export_web(root: Path, web: dict, summary: dict, cc_law: dict, labor_law: dict, repealed_laws: list[dict],
               lrb_texts: list[list], modeled: dict) -> None:
    """modeled: 另有专门模块的文件 bbbs -> (条文 JSON, Lean 文件目录)。"""
    pub, src = root / "web" / "public" / "data", root / "web" / "src" / "data"
    for old in ("civil-code.json", "labor-contract-law.json"):
        (pub / old).unlink(missing_ok=True)
    # 条文页：每份文件一个 JSON
    if (pub / "docs").exists():
        shutil.rmtree(pub / "docs")
    # 其他文件引用了这份文件的哪一条：{被引编号: {条: [[引用方编号, 引用方的条, 原文, 结果]]}}
    cited_by: dict = defaultdict(lambda: defaultdict(list))
    for b, xs in web["cross"].items():
        seen = set()
        for x in xs:
            if x.status not in ("ok", "missing") or x.target.kind not in ARTICLE_KINDS:
                continue
            r = x.ref
            k = (x.cited.bbbs, akey(x.target.a, x.target.s), r.from_article, r.from_suffix, r.from_para, r.from_item, r.start)
            if k in seen:
                continue
            seen.add(k)
            cited_by[x.cited.bbbs][k[1]].append([b, akey(r.from_article, r.from_suffix), r.text, x.status])
    for e, off in web["all"]:
        d, rs = web["lean_refs"][e.bbbs]
        lean = web["lean_docs"][e.bbbs]
        extra = {"xrefs": web["cross"].get(e.bbbs), "cited_by": cited_by.get(e.bbbs),
                 "cross": web.get("cross_modules", {}).get(e.bbbs),
                 "versions": {id(x): (o, m) for x, o, m in web["versions"].get(e.bbbs, [])},
                 "vmod": web.get("version_modules", {}).get(e.bbbs),
                 "basis": web["hierarchy"]["by_doc"].get(e.bbbs)}
        if e.bbbs in modeled:
            law, lean_dir = modeled[e.bbbs]
            ns = lean["ns"]
            lean = {"ns": ns, "theorems": [t[len(ns) + 1:] for t in web["theorems"] if t.startswith(ns + ".")]}
            _dump(pub / "docs" / f"{e.bbbs}.json", doc_json(e, off, d, rs, lean, None, lean_dir, law, **extra))
        else:
            f = lean["ns"].replace(".", "/") + ".lean"
            _dump(pub / "docs" / f"{e.bbbs}.json", doc_json(e, off, d, rs, lean, f, None, **extra))
    # 被引法律的旧版本：条文页可以打开（不在文件清单里，从引用处点进来）
    current = {e.title: e.bbbs for e, _ in web["all"]}
    for e, off, d, lean in web.get("history_docs", []):
        url = re.search(r"https?://\S+?(?=[（；，。\s]|$)", e.source) if e.source else None
        origin = ({"kind": "npc", "url": url.group(0), "where": e.source[:e.source.find("http")].strip().removeprefix("中国人大网")} if url
                  else {"kind": "amend", "steps": off.steps} if e.status == "由修正案推出" else {"kind": "flk"})
        _dump(pub / "docs" / f"{e.bbbs}.json",
              {**doc_json(e, off, d, None, lean, lean["ns"].replace(".", "/") + ".lean", None),
               "current": current.get(e.title), "origin": origin})
    _dump(src / "civil-code-graph.json", graph_json(cc_law))
    # 首页弧线图点开时要看的条文：引用的出处，以及单条或五条以内的被引范围
    need = set()
    for a in cc_law["articles"]:
        for r in a["refs"]:
            if r["external"] or not r["span"]:
                continue
            need.add(a["n"])
            lo, hi = r["span"]
            need.update(range(lo, hi + 1) if hi - lo <= 4 else (lo, hi))
    _dump(pub / "civil-code-ref-articles.json",
          [{k: a[k] for k in ("n", "label", "book", "path", "lean", "module", "paras", "refs")}
           for a in cc_law["articles"] if a["n"] in need])
    _dump(src / "labor-contract-law-graph.json", graph_json(labor_law))

    # 全语料清单
    # 只算真正的引用：不算废止条款本身，也不算修正案、修改决定和授权、批准类决定
    cites = defaultdict(int)
    for h in web["hits"]:
        if not h.repeal_clause and h.doc not in web["amending"]:
            cites[h.doc] += 1
    docs = []
    for d in web["docs"]:
        docs.append({**d, "repealedCitations": cites.get(d["title"], 0), "lrb": web["lrb"].get(d["id"], "")})
    _dump(pub / "corpus.json", docs)
    _dump(src / "corpus-grid.json", [[d["group"], d["title"], d["published"],
                                      int(d["refFaults"] > 0 or d["structureFaults"] > 0 or d["anomalies"] > 0),
                                      int(d["repealedCitations"] > 0), d["id"]] for d in docs])

    # 发现
    ref_faults = []
    for e, r in web["ref_faults"]:
        d = web["fault_docs"][e.bbbs][1]
        art = next(a for a in d.articles if (a.num, a.suffix) == (r.from_article, r.from_suffix))
        ref_faults.append({"id": e.bbbs, "doc": e.title, "group": e.group, "published": e.published,
                           "article": _article_brief(art), "p": r.from_para, "i": r.from_item,
                           "st": r.start, "en": r.end, "text": r.text, "target": as_dict(r)["target"],
                           "shape": d.shapes.get((r.target.a, r.target.s)), "lean": web["lean_docs"][e.bbbs]["ns"]})
    struct = []
    for e, f in web["struct_faults"]:
        nums = [cn2int(x) if not x.isdigit() else int(x) for x in re.findall(r"第(\d+)条", f)]
        d = web.get("struct_docs", {}).get(e.bbbs)
        before = [_article_brief(a) for a in (d.articles if d else []) for n in nums if a.num == n - 1 and not a.suffix]
        struct.append({"id": e.bbbs, "doc": e.title, "group": e.group, "published": e.published, "problem": f,
                       "missing": nums, "before": before, "lean": web["lean_docs"][e.bbbs]["ns"]})
    anomalies = [{"id": e.bbbs, "doc": e.title, "group": e.group, "published": e.published, "where": w,
                  "kind": k, "context": c} for e, w, k, c in web["anomalies"]]
    hits = [{"law": h.law, "repealedOn": h.repealed_on, "repealedBy": h.repealed_by, "doc": h.doc, "group": h.level,
             "published": h.publish, "where": h.where, "context": h.context, "repealClause": h.repeal_clause,
             "transitional": h.transitional, "amending": h.doc in web["amending"],
             "afterRepeal": h.after_repeal} for h in web["hits"]]
    repealed = [{"title": r["title"], "short": r["title"].replace("中华人民共和国", ""),
                 "lastVersion": r["published"],
                 "repealedOn": web["repeal_dates"].get(r["title"].replace("中华人民共和国", ""), ("", ""))[0],
                 "repealedBy": web["repeal_dates"].get(r["title"].replace("中华人民共和国", ""), ("", ""))[1]}
                for r in repealed_laws]
    # 法律之间的引用：在被引法律现行文本里找不到的
    cross = []
    entries = {e.bbbs: e for e, _ in web["all"]}
    vmap = {id(x): (o, m) for rs in web["versions"].values() for x, o, m in rs}
    hist_label = {}
    for he, _, hd, _ in web.get("history_docs", []):
        hist_label[he.bbbs] = {(a.num, a.suffix): label(a) for a in hd.articles}
    for b, xs in web["cross"].items():
        e = entries[b]
        for x in xs:
            if x.status != "missing":
                continue
            r, c = x.ref, web["lean_refs"][x.cited.bbbs][0]
            nums = [a.num for a in c.articles if not a.suffix]
            cross.append({"id": b, "doc": e.title, "group": e.group, "published": e.published,
                          "key": akey(r.from_article, r.from_suffix),
                          "label": label(next(a for a in web["lean_refs"][b][0].articles
                                              if (a.num, a.suffix) == (r.from_article, r.from_suffix))),
                          "text": r.text, "law": x.law, "citedId": x.cited.bbbs, "cited": x.cited.title,
                          "citedEffective": x.cited.effective or x.cited.published,
                          "newer": (x.cited.effective or x.cited.published) > e.published,
                          "target": _target_dict(x.target), "citedShape": c.shapes.get((x.target.a, x.target.s)),
                          "citedMax": max(nums) if nums else 0,
                          "v": version_json(*vmap[id(x)]) if id(x) in vmap else None})
    # 对照旧版本：现行文本里找得到，但当时引的那一条现在在别处，或者同一个条号已经是别的内容
    moved = []
    for b, rs in web["versions"].items():
        e = entries[b]
        for x, o, m in rs:
            if x.status != "ok" or m.status not in ("moved", "moved_revised", "replaced"):
                continue
            r = x.ref
            moved.append({"id": b, "doc": e.title, "group": e.group, "published": e.published,
                          "key": akey(r.from_article, r.from_suffix),
                          "label": label(next(a for a in web["lean_refs"][b][0].articles
                                              if (a.num, a.suffix) == (r.from_article, r.from_suffix))),
                          "text": r.text, "citedId": x.cited.bbbs, "cited": x.cited.title,
                          "citedEffective": x.cited.effective or x.cited.published,
                          "target": _target_dict(x.target), **version_json(o, m)})
    moved.sort(key=lambda m: (["moved", "moved_revised", "replaced"].index(m["status"]), m["doc"]))
    # 首页举的例子：找不到的最多的那份文件里的第一处
    example = None
    most = Counter(m["id"] for m in cross).most_common(1)
    ex = next(m for m in cross if m["id"] == most[0][0]) if most else None
    if ex:
        dj = json.loads((pub / "docs" / f"{ex['id']}.json").read_text(encoding="utf-8"))
        cj = json.loads((pub / "docs" / f"{ex['citedId']}.json").read_text(encoding="utf-8"))
        art = next(a for a in dj["articles"] if akey(a["n"], a["s"]) == ex["key"])
        cart = next((a for a in cj["articles"] if (a["n"], a["s"]) == (ex["target"]["a"], ex["target"].get("s", 0))), None)
        example = {**ex, "count": most[0][1], "article": {k: art[k] for k in ("n", "s", "label", "paras", "refs")},
                   "citedArticle": cart and {k: cart[k] for k in ("n", "s", "label", "paras")}}
    # 上位法和下位法
    hier = {"repealed": [], "unknown": [], "same": [], "stale": [], "detentions": []}
    for b, ms in web["hierarchy"]["by_doc"].items():
        e = entries[b]
        for m in ms:
            row = {"id": b, "docTitle": e.title, "docGroup": e.group, "docPublished": e.published,
                   "name": m["name"], "title": m["title"], "status": m["status"], "upperId": m["doc"],
                   "upperGroup": m["group"], "upperPublished": m["published"], "stale": m["stale"],
                   "compared": m["compared"], "changed": m["changed"]}
            if m["status"] in ("repealed", "unknown", "same"):
                hier[m["status"]].append(row)
            elif m["stale"] and m["changed"]:
                hier["stale"].append(row)
    for k in ("repealed", "unknown", "same"):
        hier[k].sort(key=lambda r: (r["docGroup"], r["docPublished"]), reverse=True)
    hier["stale"].sort(key=lambda r: (-r["changed"], r["docPublished"]))
    for x in web["hierarchy"]["detains"]:
        art = next(a for a in web["lean_refs"][x.doc.bbbs][0].articles if (a.num, a.suffix) == x.article)
        hier["detentions"].append({"id": x.doc.bbbs, "doc": x.doc.title, "group": x.doc.group,
                                   "published": x.doc.published, "key": akey(*x.article), "label": label(art),
                                   "para": x.para, "text": x.text, "match": x.match, "lawNearby": x.law_nearby})
    _dump(src / "findings.json", {"refFaults": ref_faults, "structureFaults": struct, "anomalies": anomalies,
                                  "crossMissing": cross, "crossExample": example, "versionMoved": moved,
                                  "hierarchy": hier})
    _dump(src / "repealed.json", {"laws": repealed, "citations": hits})
    _dump(src / "lawrefbook.json", {"catalogue": summary["lawrefbook_vs_official_catalogue"],
                                    "texts": [dict(zip(["law", "article", "para", "item", "lrb", "official", "diff"], r))
                                              for r in lrb_texts]})
    _dump(src / "summary.json", summary)

    # Lean 源码片段（网站上原样展示）：手写的两个可计算模块，以及第一千一百二十五条从文本到定理的样子
    lean = {}
    for name in ("Severance", "Succession", "IncomeTax", "IncomeTaxText"):
        lean[name] = (root / "LeanLawCn" / "Computable" / f"{name}.lean").read_text(encoding="utf-8")
    text6 = (root / "LeanLawCn" / "CivilCode" / "Text" / "Book6Succession.lean").read_text(encoding="utf-8")
    m = re.search(r"/-- 第1125条 -/\n(?:.+\n)+?(?=\n)", text6)
    lean["a1125"] = m.group(0).rstrip() if m else ""
    refs = (root / "LeanLawCn" / "CivilCode" / "Refs.lean").read_text(encoding="utf-8")
    lean["refs1125"] = "\n".join(l.strip().lstrip("[").rstrip(",]") for l in refs.splitlines()
                                 if "fromArticle := 1125," in l)
    lean["theorems6"] = "\n".join(l for l in refs.splitlines()
                                  if l.startswith("theorem refsBook6Succession"))
    briefs = {}
    # 个人所得税法第三条、第六条和两张税率表（全语料文件）
    iit = next((e for e, _ in web["all"] if e.title == "中华人民共和国个人所得税法"), None)
    if iit:
        dj = json.loads((pub / "docs" / f"{iit.bbbs}.json").read_text(encoding="utf-8"))
        for a in dj["articles"]:
            if a["n"] in (3, 6) and not a["s"]:
                briefs[f"个人所得税法{a['n']}"] = {k: a[k] for k in ("n", "label", "paras", "refs", "lean")}
        lean["iitTables"] = dj["tables"]
        lean["iitId"] = iit.bbbs
    for law, keys in ((labor_law, (47,)), (cc_law, (1125, 1127, 1129))):
        for a in law["articles"]:
            if a["n"] in keys and not a["s"]:
                briefs[f"{law['title']}{a['n']}"] = {k: a[k] for k in ("n", "label", "paras", "refs", "lean")}
    lean["articles"] = briefs
    lean["Kernel"] = (root / "LeanLawCn" / "Kernel.lean").read_text(encoding="utf-8")
    audit = (root / "Audit.lean").read_text(encoding="utf-8")
    thms = [l.split()[-1] for l in audit.splitlines() if l.startswith("#print axioms ")]
    # 全语料模块太多，网站上按定理种类计数
    lean["theorems"] = [t for t in thms if not t.startswith(("LeanLawCn.Corpus.", "LeanLawCn.CrossRefs."))]
    xk = defaultdict(int)
    for t in thms:
        if t.startswith("LeanLawCn.CrossRefs."):
            name = t.rsplit(".", 1)[1]
            xk[next(k for k in ("missing_none", "missing_quoted", "found", "quoted") if name.endswith("_" + k))] += 1
    lean["cross"] = {"total": sum(xk.values()), "modules": len(web.get("cross_modules", {})), "byKind": dict(xk)}
    vk = defaultdict(int)
    for t in thms:
        if t.startswith("LeanLawCn.Versions."):
            n = t.rsplit(".", 1)[1]
            vk["then_none" if n.endswith("_missing_none") else "then_found" if n.endswith("_found")
               else "then_quoted" if n.endswith("_quoted") else "moved" if "_moved_" in n
               else "same" if n.endswith("_same") else "changed"] += 1
    hist = [t for t in thms if t.startswith("LeanLawCn.History.")]
    lean["versions"] = {"total": sum(vk.values()), "modules": len(web.get("version_modules", {})),
                        "history": len(web.get("history_docs", [])), "historyTheorems": len(hist), "byKind": dict(vk)}
    lean["theorems"] = [t for t in lean["theorems"] if not t.startswith(("LeanLawCn.Versions.", "LeanLawCn.History."))]
    lean["total"] = len(thms)
    corpus = [t for t in thms if t.startswith("LeanLawCn.Corpus.")]
    kinds = defaultdict(int)
    for t in corpus:
        kinds[t.rsplit(".", 1)[1]] += 1
    lean["corpus"] = {"total": len(corpus), "modules": len(web["lean_docs"]) - len(modeled), "byKind": dict(kinds)}
    _dump(src / "lean-sources.json", lean)
