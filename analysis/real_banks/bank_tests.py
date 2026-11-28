"""Pre-registered bank tests B0-B4 (PREREG_banks_2026-11-28.md). Usage: bank_tests.py dev|confirm"""
import sys, json
import numpy as np, pandas as pd
from scipy.stats import fisher_exact, mannwhitneyu, linregress, t as tdist
half = sys.argv[1]; assert half in ("dev", "confirm")
fin = pd.read_csv("data/financials.csv.gz")
fin = fin[fin.CERT % 2 == (0 if half == "dev" else 1)]
fin = fin[(fin.ASSET > 0) & fin.EQ.notna()].copy()
rd = fin.REPDTE.astype(int).astype(str)
fin["yr"] = rd.str[:4].astype(int); fin["q"] = fin.yr * 4 + rd.str[4:6].astype(int) // 3 - 1
fin = fin.sort_values(["CERT", "q"]).drop_duplicates(["CERT", "q"])
fl = pd.DataFrame(json.load(open("data/failures.json")))
fl["FAILDATE"] = pd.to_datetime(fl.FAILDATE, format="%m/%d/%Y")
fl = fl[(fl.FAILDATE >= "2001-01-01") & (fl.FAILDATE <= "2026-09-30")]
fdate = dict(zip(fl.CERT.astype(int), fl.FAILDATE))
Q0, Q1 = 2004 * 4 + 3, 2022 * 4 + 1  # 2004Q4, 2022Q2

def bankseries(g):
    q = g.q.values; s = pd.DataFrame(index=np.arange(q.min(), q.max() + 1))
    for c in ("ASSET", "EQ", "LNLSNET", "NTLNLS", "ELNATR", "yr"): s[c] = pd.Series(g[c].values, index=q)
    s["e"] = s.EQ / s.ASSET
    prev_same_yr = s.yr.shift(1) == s.yr
    first_q = (s.index % 4) == 0
    for c in ("NTLNLS", "ELNATR"):
        s[c + "q"] = np.where(first_q, s[c], np.where(prev_same_yr, s[c] - s[c].shift(1), np.nan))
    lag = s.LNLSNET.shift(1).where(s.LNLSNET.shift(1) > 0)
    s["c"] = s.NTLNLSq / lag; s["prov"] = s.ELNATRq / lag
    with np.errstate(all="ignore"):
        s["g"] = np.log(s.LNLSNET / lag).where(s.LNLSNET > 0)
    return s

def brake(s, end):
    w = s.loc[end - 11:end]
    if len(w) < 12: return None, None
    x = w.c.values[:-1]; y = w.g.values[1:]; ok = np.isfinite(x) & np.isfinite(y)
    if ok.sum() < 10 or np.std(x[ok]) == 0: return None, None
    b = -linregress(x[ok], y[ok]).slope
    best, L = None, None
    for k in range(4):
        xx = w.c.values[: len(w) - 1 - k]; yy = w.g.values[1 + k:]; m = np.isfinite(xx) & np.isfinite(yy)
        if m.sum() < 6 or np.std(xx[m]) == 0 or np.std(yy[m]) == 0: continue
        r = -np.corrcoef(xx[m], yy[m])[0, 1]
        if best is None or r > best: best, L = r, k
    return b, L

def watcher(s, end):
    w = s.loc[end - 11:end]
    x = w.prov.values[:-1]; y = w.c.values[1:]; m = np.isfinite(x) & np.isfinite(y)
    if (np.isfinite(w.prov.values) & np.isfinite(w.c.values)).sum() < 10 or m.sum() < 6: return None
    if np.std(x[m]) == 0 or np.std(y[m]) == 0: return None
    return float(np.corrcoef(x[m], y[m])[0, 1])

rows, eps = [], []
for cert, g in fin.groupby("CERT"):
    s = bankseries(g); failed = cert in fdate
    if failed:
        fq_c = g.q[g.REPDTE.astype(int).astype(str).apply(lambda r: pd.Timestamp(r) <= fdate[cert])]
        if len(fq_c) == 0: continue
        fq = int(fq_c.max()); end = fq - 4
    else:
        cand = [q for q in g.q.values if Q0 <= q <= Q1]
        if not cand: continue
        end = int(np.random.default_rng(int(cert)).choice(cand))
    if end in s.index and np.isfinite(s.e.get(end, np.nan)):
        b, L = brake(s, end)
        rows.append({"CERT": int(cert), "fail": int(failed), "e_end": float(s.e[end]), "b": b, "L": L})
    # stress episode
    for q in s.index:
        if q < 2001 * 4: continue
        if s.e[q] < 0.06 and s.e.loc[q - 8:q - 1].notna().sum() == 8 and (q - 8) in s.index:
            de = s.e.loc[q - 8:q].diff().dropna(); a = float(de.std())
            ep = {"CERT": int(cert), "fail": int(failed), "X": float(s.e[q] - 0.02), "a": a, "w": watcher(s, q)}
            if failed:
                ep["ttd"] = int(fq - q) if fq >= q else None
            eps.append(ep); break

R = pd.DataFrame(rows); E = pd.DataFrame(eps)
def rate(x): return {"n": int(len(x)), "fail": int(x.sum()), "rate": float(x.mean()) if len(x) else None}
def fgt(a, b, alt="greater"):
    return float(fisher_exact([[a.sum(), len(a) - a.sum()], [b.sum(), len(b) - b.sum()]], alternative=alt)[1])
def terc(x):
    q = np.nanquantile(x, [1/3, 2/3]); return np.where(x <= q[0], 0, np.where(x <= q[1], 1, 2)), q.tolist()
out = {"half": half, "n_banks": int(len(R)), "n_fail": int(R.fail.sum()), "n_episodes": int(len(E))}
t, q = terc(R.e_end.values); p = fgt(R.fail[t == 0], R.fail[t == 2])
out["B0"] = {"cuts": q, "low": rate(R.fail[t == 0]), "mid": rate(R.fail[t == 1]), "high": rate(R.fail[t == 2]), "p": p, "verdict": "pass" if p < 0.05 else "fail"}
def ushape(S, thr):
    t, q = terc(S.b.values); lo, mid, hi = S.fail[t == 0], S.fail[t == 1], S.fail[t == 2]
    p1, p2 = fgt(lo, mid), fgt(hi, mid)
    return {"cuts": q, "low": rate(lo), "mid": rate(mid), "high": rate(hi), "p_low_gt_mid": p1, "p_high_gt_mid": p2, "verdict": "pass" if max(p1, p2) < thr else "fail"}
Rb = R[R.b.notna()]; out["B1"] = ushape(Rb, 0.05)
te, _ = terc(Rb.e_end.values); out["B1c"] = ushape(Rb[te == 1], 0.10)
RL = R[R.L.notna()]; dl, im = RL.fail[RL.L >= 2], RL.fail[RL.L <= 1]; p = fgt(dl, im)
out["B2"] = {"delayed": rate(dl), "prompt": rate(im), "p": p, "verdict": "pass" if p < 0.05 else "fail"}
Ew = E[E.w.notna()].copy(); med = float(Ew.w.median()); Ew["timely"] = Ew.w >= med
F = Ew[(Ew.fail == 1) & Ew.ttd.notna()]
p = float(mannwhitneyu(F.ttd[F.timely], F.ttd[~F.timely], alternative="greater").pvalue)
out["B3a"] = {"median_w": med, "ttd_timely_median": float(F.ttd[F.timely].median()), "n_timely": int(F.timely.sum()),
              "ttd_late_median": float(F.ttd[~F.timely].median()), "n_late": int((~F.timely).sum()), "p": p, "verdict": "pass" if p < 0.05 else "fail"}
a, b_ = Ew.fail[Ew.timely], Ew.fail[~Ew.timely]; p = fgt(a, b_, "two-sided"); diff = float(a.mean() - b_.mean())
out["B3b"] = {"timely": rate(a), "late": rate(b_), "diff": diff, "p_two_sided": p, "verdict": "pass" if (p >= 0.05 and abs(diff) < 0.10) else "fail"}
G = E[(E.fail == 1) & E.ttd.notna()]; G = G[(G.ttd >= 1) & (G.X > 0) & (G.a > 0)]
lr = linregress(np.log(G.X ** 2 / G.a ** 2), np.log(G.ttd)); df = len(G) - 2; tc = tdist.ppf(0.975, df)
ci = [lr.slope - tc * lr.stderr, lr.slope + tc * lr.stderr]; p1 = lr.pvalue / 2 if lr.slope > 0 else 1 - lr.pvalue / 2
out["B4"] = {"n": int(len(G)), "slope": float(lr.slope), "ci95": ci, "p_one_sided": float(p1), "r": float(lr.rvalue),
             "verdict": "pass" if (lr.slope > 0 and p1 < 0.05 and ci[0] <= 1 <= ci[1]) else "fail"}
json.dump(out, open(f"bank_{half}.json", "w"), indent=1); print(json.dumps(out, indent=1))
