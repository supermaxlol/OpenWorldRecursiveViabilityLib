"""Frozen with PREREG_keio_cost_2026-11-29.md. Usage: python -I keio_cost_tests.py DATA_DIR {dev|confirm} OUT.json"""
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
            elif c.get("t") == "inlineStr":
                x = "".join(t.text or "" for t in c.iter(M + "t"))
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


# curve -> (JW, gene name, medium). Header row has 4 names over 5 columns (col 0 = curve ID).
meta = {}
for r in first_sheet(f"{D}/Curves_knockouts_media.xlsx")[1:]:
    r = r + [""] * (5 - len(r))
    if r[0]:
        meta[r[0]] = (r[1], r[2], r[4])

prm = first_sheet(f"{D}/Growth_parameters.xlsx")
h = prm[0]
iS, iM, iK, iKi, iR, iRi = (h.index("Sample"), h.index("medium"), h.index("K"), h.index("indicator_K (0, 1, 3)"),
                            h.index("r (1/h)"), h.index("indicator_r (0 or 2 or 3)"))
vals = {}  # (jw, medium) -> {"r": [...], "K": [...]}
name_of = {}
for r in prm[1:]:
    r = r + [""] * (len(h) - len(r))
    if r[iS] not in meta:
        continue
    jw, gname, med = meta[r[iS]]
    assert med == r[iM], (r[iS], med, r[iM])
    name_of[jw] = gname
    if not in_half(gname):
        continue
    d = vals.setdefault((jw, med), {"r": [], "K": []})
    rv = fnum(r[iR])
    if rv is not None and "2" not in str(r[iRi]):
        d["r"].append(rv)
    kv = fnum(r[iK])
    if kv is not None:  # K is reported only; not filtered by indicator_K
        d["K"].append(kv)

per = {}  # medium -> param -> jw -> value
for (jw, med), d in vals.items():
    for p in ("r", "K"):
        if len(d[p]) >= 2:
            per.setdefault(med, {}).setdefault(p, {})[jw] = statistics.median(d[p])

cls = {}
for name, kws in (("AA", ["KW-0028"]), ("Motility", ["KW-1005", "KW-0975", "KW-0145"]),
                  ("Watcher", ["KW-0805"]), ("Skin", ["KW-0961"])):
    s = set()
    for kw in kws:
        for line in open(f"{D}/uniprot_{kw}.tsv").read().splitlines()[1:]:
            s |= set(re.findall(r"JW\d{4}", line.split("\t")[1]))
    cls[name] = s
inany = set().union(*cls.values())


def test(med, p, c, alt):
    v = per.get(med, {}).get(p, {})
    a = [x for j, x in v.items() if j in cls[c]]
    o = [x for j, x in v.items() if j not in inany]
    res = {"medium": med, "param": p, "class": c, "n_class": len(a), "n_other": len(o),
           "median_class": statistics.median(a) if a else None, "median_other": statistics.median(o) if o else None}
    if len(a) < MIN_CLASS or len(o) < MIN_CLASS:
        res["verdict"] = "underpowered"
        return res
    mw = mannwhitneyu(a, o, alternative=alt)
    res["p"] = mw.pvalue
    res["rank_biserial_class_higher"] = 2 * mannwhitneyu(a, o).statistic / (len(a) * len(o)) - 1
    res["median_diff"] = res["median_class"] - res["median_other"]
    res["verdict"] = "pass" if mw.pvalue < 0.05 else "fail"
    return res


spec = {"G0": ("M63", "AA", "less"), "G1": ("LB", "AA", "greater"), "G2": ("LB", "Motility", "greater"),
        "G3": ("M63", "Watcher", "greater"), "G4": ("LB", "Skin", "greater")}
result = {"half": half, "label": "real system, mapped capacities",
          "n_strains": {m: {p: len(v) for p, v in d.items()} for m, d in per.items()}}
for gid, (med, c, alt) in spec.items():
    result[gid] = test(med, "r", c, alt)
    other_med = "LB" if med == "M63" else "M63"
    result[gid]["reported"] = {"other_medium_r": test(other_med, "r", c, alt), "same_medium_K": test(med, "K", c, alt)}
if result["G0"]["verdict"] != "pass" and result["G1"]["verdict"] != "underpowered":
    result["G1"]["verdict"] = "invalid"

with open(out, "w") as f:
    json.dump(result, f, indent=1)
print("strains", result["n_strains"])
for gid in spec:
    g = result[gid]
    print(gid, {k: g.get(k) for k in ("medium", "class", "n_class", "n_other", "median_class", "median_other", "p",
                                      "rank_biserial_class_higher", "verdict")})
