"""Frozen with PREREG_depletion_2026-11-29.md. Usage: python -I depletion_tests.py XLSX {dev|confirm|all} OUT.json"""
import sys, re, json, math, zipfile, hashlib, statistics
import xml.etree.ElementTree as ET
from scipy.stats import mannwhitneyu

path, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm", "all")
M = "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}"
MIN_CLASS = 10
SKIN = ("LPS synthesis", "LPS transport", "PG synthesis", "Lipoprotein production", "OMP localization",
        "Phospholipid synthesis")
WATCH = ("General regulators",)

z = zipfile.ZipFile(path)
ss = ["".join(t.text or "" for t in si.iter(M + "t"))
      for si in ET.fromstring(z.read("xl/sharedStrings.xml")).findall(M + "si")]


def col(ref):
    n = 0
    for ch in re.match(r"[A-Z]+", ref).group(0):
        n = n * 26 + ord(ch) - 64
    return n - 1


rows = []
for row in ET.fromstring(z.read("xl/worksheets/sheet1.xml")).iter(M + "row"):
    cells = {}
    for c in row.findall(M + "c"):
        v = c.find(M + "v")
        x = v.text if v is not None and v.text is not None else ""
        if c.get("t") == "s" and x:
            x = ss[int(x)]
        cells[col(c.get("r"))] = x
    rows.append(cells)
hdr = rows[3]
assert hdr[0] == "Locus" and hdr[8] == "Functional processes" and hdr[col("AP1")] == "hours" \
    and hdr[col("AR1")] == "hours", hdr


def fval(x):
    try:
        v = float(x)
    except (ValueError, TypeError):
        return None
    return None if math.isnan(v) else v


def in_half(key):
    if half == "all":
        return True
    return (hashlib.sha256(key.encode()).digest()[0] % 2 == 0) == (half == "dev")


genes = []
for r in rows[4:]:
    locus = r.get(0, "")
    if not locus.startswith("ACIAD") or not in_half(locus):
        continue
    cats = [s.strip() for s in r.get(8, "").split(",")]
    sk, wa = any(c in SKIN for c in cats), any(c in WATCH for c in cats)
    cls = "Skin" if sk and not wa else "Watcher" if wa and not sk else "Both" if sk and wa else "Rest"
    genes.append({"locus": locus, "gene": r.get(6, ""), "cats": r.get(8, ""), "cls": cls,
                  "t1": fval(r.get(col("AP1"))), "t2": fval(r.get(col("AR1")))})


def clip(v):
    return 1e6 if v == math.inf else -1e6 if v == -math.inf else v


def test(trial, a_cls, b_cls):
    a = [clip(g[trial]) for g in genes if g["cls"] == a_cls and g[trial] is not None]
    b = [clip(g[trial]) for g in genes if g["cls"] == b_cls and g[trial] is not None]
    res = {"trial": trial, "a": a_cls, "b": b_cls, "n_a": len(a), "n_b": len(b),
           "median_a": statistics.median(a) if a else None, "median_b": statistics.median(b) if b else None}
    if len(a) < MIN_CLASS or len(b) < MIN_CLASS:
        res["verdict"] = "underpowered"
        return res
    res["p_a_greater"] = mannwhitneyu(a, b, alternative="greater").pvalue
    res["p_a_less"] = mannwhitneyu(a, b, alternative="less").pvalue
    res["rank_biserial_a_higher"] = 2 * mannwhitneyu(a, b).statistic / (len(a) * len(b)) - 1
    return res


result = {"half": half, "label": "real system, mapped capacities",
          "counts": {k: sum(g["cls"] == k for g in genes) for k in ("Skin", "Watcher", "Both", "Rest")}}
for hid, (a, b) in {"D1": ("Skin", "Rest"), "D2": ("Skin", "Watcher")}.items():
    t = test("t1", a, b)
    if "verdict" not in t:
        t["verdict"] = "pass" if t["p_a_greater"] < 0.05 else "fail"
    t["reported_secondary"] = test("t2", a, b)
    result[hid] = t
result["reported_watcher_vs_rest"] = {tr: test(tr, "Watcher", "Rest") for tr in ("t1", "t2")}
bycat = {}
for g in genes:
    if g["t1"] is not None:
        bycat.setdefault(g["cats"], []).append(clip(g["t1"]))
result["median_t1_by_category"] = {k: [len(v), statistics.median(v)] for k, v in
                                   sorted(bycat.items(), key=lambda kv: statistics.median(kv[1]))}
with open(out, "w") as f:
    json.dump(result, f, indent=1)
print("counts", result["counts"])
for hid in ("D1", "D2"):
    print(hid, {k: result[hid].get(k) for k in ("n_a", "n_b", "median_a", "median_b", "p_a_greater",
                                                 "rank_biserial_a_higher", "verdict")})
