"""E. coli capacity tests (see PREREG_rch2_2026-11-29.md). Usage: python -I ecoli_tests.py DB {dev|confirm} OUT"""
import sys, json, sqlite3
import numpy as np
from scipy.stats import mannwhitneyu

db, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm")
par = 0 if half == "dev" else 1
con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
exps = con.execute("select expName, expGroup, num from Experiment where orgId='psRCH2'").fetchall()
S = {e for e, g, n in exps if g == "stress" and n % 2 == par}
N = {e for e, g, n in exps if g in ("carbon source", "nitrogen source") and n % 2 == par}
genes = {l: (d or "") for l, d in con.execute("select locusId, desc from Gene where orgId='psRCH2' and type=1")}
TOP = {"Watcher": "Regulation and Cell signaling", "Skin": "Cell Wall and Capsule",
       "Biosynthesis": "Amino Acids and Derivatives"}
cls = {k: {l for (l,) in con.execute(
    "select distinct a.locusId from SEEDAnnotation a join SEEDAnnotationToRoles t on a.seed_desc=t.seed_desc "
    "join SEEDRoles r on r.seedrole=t.seedrole where a.orgId='psRCH2' and r.toplevel=?", (top,))} & set(genes)
       for k, top in TOP.items()}
strongS, strongN, seen = {}, {}, set()
for l, e, f, t in con.execute("select locusId, expName, fit, t from GeneFitness where orgId='psRCH2'"):
    if l not in genes or (e not in S and e not in N):
        continue
    seen.add(l)
    if f < -1 and t < -4:
        (strongS if e in S else strongN)[l] = (strongS if e in S else strongN).get(l, 0) + 1
G = sorted(seen)
rS = {g: strongS.get(g, 0) / len(S) for g in G}
rN = {g: strongN.get(g, 0) / len(N) for g in G}
d = {g: rS[g] - rN[g] for g in G}
other = [g for g in G if not any(g in c for c in cls.values())]
def vals(m, gs): return np.array([m[g] for g in gs if g in m])
def mw(a, b, alt): return float(mannwhitneyu(a, b, alternative=alt).pvalue)
members = {k: [g for g in G if g in c] for k, c in cls.items()}
res = {"half": half, "nS": len(S), "nN": len(N), "nGenes": len(G),
       "n": {k: len(v) for k, v in members.items()} | {"Other": len(other)}}
summ = {}
for k, gs in list(members.items()) + [("Other", other)]:
    summ[k] = {m: {"median": float(np.median(vals(M, gs))), "mean": float(np.mean(vals(M, gs)))}
               for m, M in (("rS", rS), ("rN", rN), ("d", d))}
    summ[k]["share_no_defect"] = float(np.mean([strongS.get(g, 0) + strongN.get(g, 0) == 0 for g in gs]))
res["summary"] = summ
tests = {"R0": mw(vals(d, members["Biosynthesis"]), vals(d, other), "less"),
         "R1": mw(vals(d, members["Skin"]), vals(d, other), "greater"),
         "R2": mw(vals(d, members["Watcher"]), vals(d, other), "greater"),
         "R3": mw(vals(rS, members["Skin"]), vals(rS, members["Watcher"]), "greater")}
res["p"] = tests
res["verdict"] = {k: ("pass" if p < 0.05 else "fail") for k, p in tests.items()}
json.dump(res, open(out, "x"), indent=1)
print(json.dumps({k: res[k] for k in ("nS", "nN", "nGenes", "n", "p", "verdict")}))
