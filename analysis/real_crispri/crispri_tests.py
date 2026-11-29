"""Frozen with PREREG_crispri_2026-11-29.md. Usage: python -I crispri_tests.py DATA_DIR {dev|confirm} OUT.json"""
import sys, csv, json, math, hashlib, statistics
from scipy.stats import binomtest, wilcoxon

D, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm")

def load(p):
    with open(p, newline="") as f:
        r = csv.reader(f); h = next(r)
        return h, [row for row in r]

def fnum(x):
    try:
        v = float(x)
    except ValueError:
        return None
    return v if math.isfinite(v) else None

def in_half(g):
    return (hashlib.sha256(g.encode()).digest()[0] % 2 == 0) == (half == "dev")

h, lib = load(f"{D}/20200923_sgRNA_Library_TableS1.csv")
assert h[1] == "Gene" and h[4] == "Mut. type"
mtype = {r[0]: r[4] for r in lib}
KEEP = {"Parent", "Single", "Double", "Comp"}

def gr(p):
    h, rows = load(p)
    assert h[5] == "norm.GR", h
    return {r[0]: fnum(r[5]) for r in rows}

glu = gr(f"{D}/20200923_glu_growth_rates_TableS5.csv")
gly = gr(f"{D}/20200923_gly_growth_rates_TableS6.csv")

genes = {}
for gid, t in mtype.items():
    g = gid.split("_")[0]
    if g == "negC" or t not in KEEP or not in_half(g): continue
    genes.setdefault(g, []).append(gid)

def sign(vals):
    pos = sum(v > 0 for v in vals); n = sum(v != 0 for v in vals)
    p = binomtest(pos, n, 0.5, alternative="greater").pvalue if n else None
    w = wilcoxon(vals, alternative="greater").pvalue if n >= 5 else None
    return {"n_genes": len(vals), "n_positive": pos, "n_nonzero": n, "sign_p": p, "wilcoxon_p": w,
            "median": statistics.median(vals) if vals else None}

# F0: per gene median(Single) - median(Parent) > 0 (glucose)
f0 = {}
for g, ids in genes.items():
    par = [glu[i] for i in ids if mtype[i] == "Parent" and glu.get(i) is not None]
    sgl = [glu[i] for i in ids if mtype[i] == "Single" and glu.get(i) is not None]
    if len(par) >= 2 and len(sgl) >= 5: f0[g] = statistics.median(sgl) - statistics.median(par)

# F1: per gene median over affected guides of gly - glu
f1, naff = {}, {}
for g, ids in genes.items():
    d = [gly[i] - glu[i] for i in ids if glu.get(i) is not None and gly.get(i) is not None and min(glu[i], gly[i]) < 0.9]
    naff[g] = len(d)
    if len(d) >= 5: f1[g] = statistics.median(d)

res = {"half": half, "n_genes_in_half": len(genes), "F0": sign(list(f0.values())), "F1": sign(list(f1.values())),
       "F0_per_gene": f0, "F1_per_gene": f1, "F1_affected_guides": naff}
p0, p1 = res["F0"]["sign_p"], res["F1"]["sign_p"]
res["verdict"] = {"F0": "pass" if p0 is not None and p0 < 0.05 else "fail",
                  "F1": "invalid" if not (p0 is not None and p0 < 0.05) else ("pass" if p1 is not None and p1 < 0.05 else "fail")}
json.dump(res, open(out, "w"), indent=1)
print(json.dumps({k: res[k] for k in ("half", "n_genes_in_half", "F0", "F1", "verdict")}, indent=1))
