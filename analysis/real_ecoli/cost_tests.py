"""Capacity-cost tests (see PREREG_cost_2026-11-29.md). Usage: python -I cost_tests.py DB {dev|confirm} OUT"""
import sys, json, sqlite3
from scipy.stats import mannwhitneyu, binomtest, combine_pvalues

ORGS = ["Keio", "psRCH2", "Marino", "Phaeo", "Btheta", "Burkholderia_OAS925", "Caulo", "Cola", "Dino", "DvH", "MR1",
        "MycoTube", "Pedo557", "SB2B", "WCS417", "acidovorax_3H11", "pseudo1_N1B4", "pseudo3_N2E3", "pseudo5_N2C3_1",
        "pseudo6_N2E2"]
TOP = {"Watcher": "Regulation and Cell signaling", "Skin": "Cell Wall and Capsule",
       "Biosynthesis": "Amino Acids and Derivatives", "Motility": "Motility and Chemotaxis"}
MIN_CLASS = 20

db, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm")
par = 0 if half == "dev" else 1
con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)


def mw(a, b):
    r = mannwhitneyu(a, b, alternative="greater")
    return float(r.pvalue), float(2 * r.statistic / (len(a) * len(b)) - 1)


def one(org):
    exps = con.execute("select expName, expGroup, num from Experiment where orgId=?", (org,)).fetchall()
    S = {e for e, g, n in exps if g == "stress" and n % 2 == par}
    N = {e for e, g, n in exps if g in ("carbon source", "nitrogen source") and n % 2 == par}
    genes = {l for (l,) in con.execute("select locusId from Gene where orgId=? and type=1", (org,))}
    cls = {k: {l for (l,) in con.execute(
        "select distinct a.locusId from SEEDAnnotation a join SEEDAnnotationToRoles t on a.seed_desc=t.seed_desc "
        "join SEEDRoles r on r.seedrole=t.seedrole where a.orgId=? and r.toplevel=?", (org, top))} & genes
           for k, top in TOP.items()}
    gS, gN, seen = {}, {}, set()
    for l, e, f, t in con.execute("select locusId, expName, fit, t from GeneFitness where orgId=?", (org,)):
        if l not in genes or (e not in S and e not in N):
            continue
        seen.add(l)
        if f > 1 and t > 4:  # knockout grows better: the gene had a cost in that condition
            m = gS if e in S else gN
            m[l] = m.get(l, 0) + 1
    G = sorted(seen)
    res = {"nS": len(S), "nN": len(N), "nGenes": len(G)}
    if not S or not N:
        return res | {"eligible": False, "reason": "no experiments in this half"}
    cS = {g: gS.get(g, 0) / len(S) for g in G}
    cN = {g: gN.get(g, 0) / len(N) for g in G}
    cA = {g: (gS.get(g, 0) + gN.get(g, 0)) / (len(S) + len(N)) for g in G}
    M = {k: [g for g in G if g in c] for k, c in cls.items()}
    O = [g for g in G if not any(g in c for c in cls.values())]
    res["n"] = {k: len(v) for k, v in M.items()} | {"Other": len(O)}
    if min(len(M["Skin"]), len(M["Watcher"]), len(M["Motility"])) < MIN_CLASS:
        return res | {"eligible": False, "reason": f"class below {MIN_CLASS} genes"}
    v = lambda m, gs: [m[g] for g in gs]
    T = {"C0": mw(v(cA, M["Motility"]), v(cA, O)),
         "C1": mw(v(cS, M["Watcher"]), v(cS, O)),
         "C2": mw(v(cN, M["Skin"]), v(cN, O))}
    res["p"] = {k: x[0] for k, x in T.items()}
    res["effect"] = {k: x[1] for k, x in T.items()}
    res["eligible"] = T["C0"][0] < 0.05
    if not res["eligible"]:
        res["reason"] = "sanity C0 failed"
    return res


per = {o: one(o) for o in ORGS}
el = [o for o in ORGS if per[o]["eligible"]]
meta = {}
for h in ("C1", "C2"):
    pos = sum(per[o]["effect"][h] > 0 for o in el)
    sign_p = float(binomtest(pos, len(el), 0.5, alternative="greater").pvalue) if el else None
    fisher_p = float(combine_pvalues([per[o]["p"][h] for o in el], method="fisher").pvalue) if el else None
    meta[h] = {"eligible": len(el), "positive": pos, "passing_individually": sum(per[o]["p"][h] < 0.05 for o in el),
               "sign_p": sign_p, "fisher_p": fisher_p,
               "verdict": "underpowered" if len(el) < 8 else ("pass" if sign_p < 0.05 else "fail")}
meta["C0_passed_in"] = len(el)
res = {"half": half, "per_org": per, "eligible_orgs": el, "meta": meta}
json.dump(res, open(out, "x"), indent=1)
print(json.dumps(meta, indent=1))
