import sys, json, sqlite3, numpy as np
from scipy.stats import mannwhitneyu
db, org = sys.argv[1], sys.argv[2]
con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
exps = con.execute("select expName, expGroup from Experiment where orgId=?", (org,)).fetchall()
S = {e for e, g in exps if g == "stress"}; N = {e for e, g in exps if g in ("carbon source","nitrogen source")}
genes = {l for (l,) in con.execute("select locusId from Gene where orgId=? and type=1", (org,))}
TOP = {"W": "Regulation and Cell signaling", "K": "Cell Wall and Capsule", "A": "Amino Acids and Derivatives"}
cls = {k: {l for (l,) in con.execute("select distinct a.locusId from SEEDAnnotation a join SEEDAnnotationToRoles t on a.seed_desc=t.seed_desc join SEEDRoles r on r.seedrole=t.seedrole where a.orgId=? and r.toplevel=?", (org, t))} & genes for k, t in TOP.items()}
sS, sN, seen = {}, {}, set()
for l, e, f, t in con.execute("select locusId, expName, fit, t from GeneFitness where orgId=?", (org,)):
    if l not in genes or (e not in S and e not in N): continue
    seen.add(l)
    if f < -1 and t < -4:
        m = sS if e in S else sN; m[l] = m.get(l, 0) + 1
G = sorted(seen); rS = {g: sS.get(g,0)/len(S) for g in G}; rN = {g: sN.get(g,0)/len(N) for g in G}; d = {g: rS[g]-rN[g] for g in G}
O = [g for g in G if not any(g in c for c in cls.values())]; M = {k: [g for g in G if g in c] for k, c in cls.items()}
v = lambda m, gs: [m[g] for g in gs]
def t(a, b): r = mannwhitneyu(a, b, alternative="greater"); return round(float(r.pvalue),4), round(2*r.statistic/(len(a)*len(b))-1,3)
print(org, {k: len(x) for k, x in M.items()}, "H1 rN W>O", t(v(rN,M["W"]), v(rN,O)), "H2 d K>O", t(v(d,M["K"]), v(d,O)),
      "H3 d K>W", t(v(d,M["K"]), v(d,M["W"])), "R0 d O>A", t(v(d,O), v(d,M["A"])))
