"""Pre-registered firm tests F0-F2 (PREREG_firms_2026-11-28.md). Usage: firm_tests.py dev|confirm"""
import sys, json
import numpy as np, pandas as pd
from scipy.stats import fisher_exact
half = sys.argv[1]; assert half in ("dev", "confirm")
d = pd.concat([pd.read_csv(f"data/financial_{s}.csv") for s in ("train", "validation", "test")])
assert d.cik.is_unique
d["cid"] = d.cik.str.lstrip("C").astype(int)
d = d[d.cid % 2 == (0 if half == "dev" else 1)].copy()
d["fail"] = (d.status_label == "failed").astype(int)
assert set(d.status_label) <= {"alive", "failed"}
f = lambda L, n: d[f"{L}_{n}"].astype(float)
def lg(a, b):
    with np.errstate(all="ignore"):
        return np.where((a > 0) & (b > 0), np.log(b / a), np.nan)
d["e"] = (f(3, "total_assets") - f(3, "total_liabilities")) / f(3, "total_assets").where(f(3, "total_assets") > 0)
d["dr12"] = lg(f(1, "total_revenue"), f(2, "total_revenue")); d["dr23"] = lg(f(2, "total_revenue"), f(3, "total_revenue"))
d["do12"] = lg(f(1, "total_operating_expenses"), f(2, "total_operating_expenses")); d["do23"] = lg(f(2, "total_operating_expenses"), f(3, "total_operating_expenses"))
def rate(s): return {"n": int(len(s)), "fail": int(s.sum()), "rate": float(s.mean()) if len(s) else None}
def fisher_gt(a, b):  # one-sided: rate(a) > rate(b)
    t = [[a.sum(), len(a) - a.sum()], [b.sum(), len(b) - b.sum()]]
    return float(fisher_exact(t, alternative="greater")[1])
def terc(x):
    q = np.nanquantile(x, [1/3, 2/3]); return np.where(x <= q[0], 0, np.where(x <= q[1], 1, 2)), q.tolist()
out = {"half": half, "n_rows": int(len(d)), "n_fail": int(d.fail.sum())}
def under(s): return int(s.sum()) < 10
# F0
s = d[d.e.notna() & np.isfinite(d.e)]; t, q = terc(s.e.values)
lo, hi = s.fail[t == 0], s.fail[t == 2]; p = fisher_gt(lo, hi)
out["F0"] = {"cuts": q, "low": rate(lo), "mid": rate(s.fail[t == 1]), "high": rate(hi), "p": p,
             "verdict": "underpowered" if under(s.fail) else ("pass" if p < 0.05 else "fail")}
# F1
s = d[(d.dr23 < -0.05) & np.isfinite(d.do23)].copy(); s["b"] = s.do23 / s.dr23
t, q = terc(s.b.values); lo, mid, hi = s.fail[t == 0], s.fail[t == 1], s.fail[t == 2]
p1, p2 = fisher_gt(lo, mid), fisher_gt(hi, mid)
out["F1"] = {"cuts": q, "low": rate(lo), "mid": rate(mid), "high": rate(hi), "p_low_gt_mid": p1, "p_high_gt_mid": p2,
             "verdict": "underpowered" if under(s.fail) else ("pass" if max(p1, p2) < 0.05 else "fail")}
# F2
s = d[(d.dr12 < -0.05) & np.isfinite(d.do12) & np.isfinite(d.do23)]
imm = s.fail[s.do12 < 0]; dly = s.fail[(s.do12 >= 0) & (s.do23 < 0)]; p = fisher_gt(dly, imm)
out["F2"] = {"immediate": rate(imm), "delayed": rate(dly), "p": p,
             "verdict": "underpowered" if under(pd.concat([imm, dly])) else ("pass" if p < 0.05 else "fail")}
json.dump(out, open(f"firm_{half}.json", "w"), indent=1); print(json.dumps(out, indent=1))
