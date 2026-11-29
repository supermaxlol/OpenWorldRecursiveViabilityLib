"""Frozen with PREREG_yeast_2026-11-29.md. Usage: python -I yeast_tests.py DATA_DIR {dev|confirm} OUT.json"""
import sys, json, hashlib, math, statistics
from scipy.stats import mannwhitneyu

D, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm")

def rows(p):
    with open(p) as f:
        return [l.rstrip("\n").split("\t") for l in f]

def num(x):
    try:
        v = float(x)
    except ValueError:
        return None
    return None if math.isnan(v) else v

def in_half(orf):
    b = hashlib.sha256(orf.encode()).digest()[0]
    return (b % 2 == 0) == (half == "dev")

# classes
W, S, A, anno = set(), set(), set(), set()
for r in rows(f"{D}/sgd_go_slim_mapping.tab"):
    if len(r) < 5: continue
    orf, asp, term = r[0], r[3], r[4]
    anno.add(orf)
    if (asp == "P" and term == "signal transduction") or (asp == "F" and term == "DNA-binding transcription factor activity"): W.add(orf)
    if (asp == "P" and term == "cell wall organization or biogenesis") or (asp == "C" and term == "cell wall"): S.add(orf)
    if asp == "P" and term == "amino acid metabolic process": A.add(orf)

# thresholds (FDR 10% slow = 4th column)
thr = {}
for r in rows(f"{D}/vds2014_S4_fdr.tsv"):
    if len(r) >= 4 and num(r[3]) is not None: thr[r[0]] = num(r[3])

# rN from z-scores
z = rows(f"{D}/vds2014_S3_zscores.tsv")
zc = z[0][1:]
assert len(zc) == 20 and all(c != "glucose ammonium" for c in zc), zc
rN = {}
for r in z[1:]:
    orf = r[0]
    if not in_half(orf): continue
    n = k = 0
    for c, x in zip(zc, r[1:]):
        v = num(x)
        if v is None or c not in thr: continue
        n += 1; k += v <= thr[c]
    if n >= 10: rN[orf] = k / n

# g from raw growth vs WT
s1 = rows(f"{D}/vds2014_S1_raw_growth.tsv")
h1 = s1[0][1:] if len(s1[0]) == len(s1[1]) else s1[0]
s2 = rows(f"{D}/vds2014_S2_wt_growth.tsv")
h2 = s2[0][1:]
assert s2[0][0] == "condition"
wt = {c: [] for c in h2}
for r in s2[1:]:
    if r[0] in ("condition", "average"): continue
    for c, x in zip(h2, r[1:]):
        v = num(x)
        if v is not None: wt[c].append(v)
dc = [c for c in h1 if c.startswith("glucose ammonium") and c in wt and len(wt[c]) >= 50]
wmed = {c: statistics.median(wt[c]) for c in dc}
g = {}
for r in s1[1:]:
    orf = r[0]
    if not in_half(orf): continue
    vals = [num(x) for c, x in zip(h1, r[1:]) if c in wmed]
    cols = [c for c in h1 if c in wmed]
    rel = [v / wmed[c] for v, c in zip(vals, cols) if v is not None]
    if len(rel) >= 3: g[orf] = statistics.median(rel)

def test(m, a, b):
    xa = [m[o] for o in m if o in a]; xb = [m[o] for o in m if o in b]
    if len(xa) < 20 or len(xb) < 20: return {"n_a": len(xa), "n_b": len(xb), "p": None}
    U, p = mannwhitneyu(xa, xb, alternative="greater")
    return {"n_a": len(xa), "n_b": len(xb), "p": p, "rank_biserial": 2 * U / (len(xa) * len(xb)) - 1,
            "mean_a": statistics.mean(xa), "mean_b": statistics.mean(xb)}

other = anno - W - S - A
res = {"half": half, "default_columns": dc, "n_wt": {c: len(wt[c]) for c in dc},
       "Y0": test(rN, A, other), "Y1": test(rN, W, other), "YC": test(g, W, other)}
y0p = res["Y0"]["p"]
res["verdict"] = {
    "Y0": "pass" if y0p is not None and y0p < 0.05 else "fail",
    "Y1": ("invalid" if res["Y0"]["p"] is None or y0p >= 0.05 else
           ("pass" if res["Y1"]["p"] is not None and res["Y1"]["p"] < 0.05 else "fail")),
    "YC": "pass" if res["YC"]["p"] is not None and res["YC"]["p"] < 0.05 else "fail"}
json.dump(res, open(out, "w"), indent=1)
print(json.dumps(res, indent=1))
