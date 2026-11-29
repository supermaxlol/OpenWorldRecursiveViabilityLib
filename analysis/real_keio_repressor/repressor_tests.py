"""Frozen with PREREG_repressor_2026-11-29.md. Usage: python -I repressor_tests.py DATA_DIR {dev|confirm} OUT.json"""
import sys, re, json, math, zipfile, hashlib, statistics
import xml.etree.ElementTree as ET
from scipy.stats import mannwhitneyu

D, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm")
M = "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}"
R = "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}"
MIN_CLASS = 15


def first_sheet(path):
    z = zipfile.ZipFile(path)
    ss = []
    if "xl/sharedStrings.xml" in z.namelist():
        ss = ["".join(t.text or "" for t in si.iter(M + "t"))
              for si in ET.fromstring(z.read("xl/sharedStrings.xml")).findall(M + "si")]
    rels = {r.get("Id"): r.get("Target") for r in ET.fromstring(z.read("xl/_rels/workbook.xml.rels"))}
    s = ET.fromstring(z.read("xl/workbook.xml")).find(M + "sheets")[0]
    tgt = rels[s.get(R + "id")].lstrip("/")
    tgt = tgt if tgt.startswith("xl/") else "xl/" + tgt
    rows = []
    for row in ET.fromstring(z.read(tgt)).iter(M + "row"):
        cells = {}
        for c in row.findall(M + "c"):
            v = c.find(M + "v")
            x = v.text if v is not None and v.text is not None else ""
            if c.get("t") == "s" and x:
                x = ss[int(x)]
            n = 0
            for ch in re.match(r"[A-Z]+", c.get("r")).group(0):
                n = n * 26 + ord(ch) - 64
            cells[n - 1] = x
        w = max(cells) + 1 if cells else 0
        rows.append([cells.get(i, "") for i in range(w)])
    return rows


def fnum(x):
    try:
        v = float(x)
    except (ValueError, TypeError):
        return None
    return v if math.isfinite(v) else None


def in_half(key):
    return (hashlib.sha256(key.encode()).digest()[0] % 2 == 0) == (half == "dev")


meta = {}
for r in first_sheet(f"{D}/Curves_knockouts_media.xlsx")[1:]:
    r = r + [""] * (5 - len(r))
    if r[0]:
        meta[r[0]] = (r[1], r[2], r[4])
prm = first_sheet(f"{D}/Growth_parameters.xlsx")
h = prm[0]
iS, iM, iK, iR, iRi = h.index("Sample"), h.index("medium"), h.index("K"), h.index("r (1/h)"), h.index("indicator_r (0 or 2 or 3)")
vals = {}
for r in prm[1:]:
    r = r + [""] * (len(h) - len(r))
    if r[iS] not in meta:
        continue
    jw, gname, med = meta[r[iS]]
    assert med == r[iM]
    if not in_half(gname):
        continue
    d = vals.setdefault((jw, med), {"r": [], "K": []})
    rv = fnum(r[iR])
    if rv is not None and "2" not in str(r[iRi]):
        d["r"].append(rv)
    kv = fnum(r[iK])
    if kv is not None:
        d["K"].append(kv)
per = {}
for (jw, med), d in vals.items():
    for p in ("r", "K"):
        if len(d[p]) >= 2:
            per.setdefault(med, {}).setdefault(p, {})[jw] = statistics.median(d[p])


def kw(k):
    s = set()
    for line in open(f"{D}/uniprot_{k}.tsv").read().splitlines()[1:]:
        s |= set(re.findall(r"JW\d{4}", line.split("\t")[1]))
    return s


rep, act = kw("KW-0678"), kw("KW-0010")
excl = rep | act
for k in ("KW-0805", "KW-0028", "KW-1005", "KW-0975", "KW-0145", "KW-0961"):
    excl |= kw(k)
groups = {"Rep": rep - act, "Act": act - rep}


def test(med, p, a_name, b_name):
    v = per.get(med, {}).get(p, {})
    a = [x for j, x in v.items() if j in groups[a_name]]
    b = [x for j, x in v.items() if (j not in excl if b_name == "Other" else j in groups[b_name])]
    res = {"medium": med, "param": p, "a": a_name, "b": b_name, "n_a": len(a), "n_b": len(b),
           "median_a": statistics.median(a) if a else None, "median_b": statistics.median(b) if b else None}
    if len(a) < MIN_CLASS or len(b) < MIN_CLASS:
        res["verdict"] = "underpowered"
        return res
    mw = mannwhitneyu(a, b, alternative="less")
    res["p"] = mw.pvalue
    res["rank_biserial_a_higher"] = 2 * mannwhitneyu(a, b).statistic / (len(a) * len(b)) - 1
    res["verdict"] = "pass" if mw.pvalue < 0.05 else "fail"
    return res


spec = {"Q1": ("LB", "Other"), "Q2": ("LB", "Act"), "Q3": ("M63", "Other"), "Q4": ("M63", "Act")}
result = {"half": half, "label": "real system, mapped capacities"}
for q, (med, b) in spec.items():
    result[q] = test(med, "r", "Rep", b)
    result[q]["reported_K"] = test(med, "K", "Rep", b)
with open(out, "w") as f:
    json.dump(result, f, indent=1)
for q in spec:
    print(q, {k: result[q].get(k) for k in ("medium", "b", "n_a", "n_b", "median_a", "median_b", "p", "rank_biserial_a_higher", "verdict")})
