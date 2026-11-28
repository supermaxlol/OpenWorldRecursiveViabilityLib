"""Scores O1-O12 (PREREG_open_ended_2026-11-25.md)."""
import json, os, itertools
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(HERE, "open_confirm_raw.json"))); R = {}
C = {(c["change"], c["lam"], c["beta"], tuple(c["cfg"])): c for c in D["cells"]}
sv = lambda ch, l, b, cfg: C[(ch, l, b, cfg)]["surv"]
CF = list(itertools.product((0, 1), repeat=4)); L = (0.002, 0.01, 0.03); name = lambda f: "".join(n for n, x in zip("RPVW", f) if x) or "-"
envs = sorted({k[:3] for k in C})
R["O1_mismatch"] = D["o1"]; R["O1_pass"] = D["o1"] == 0
P = (0, 1, 0, 0)
R["O2"] = [sv("param", .002, 0., P), sv("struct", .002, 0., P)]; R["O2_pass"] = R["O2"][0] >= .5 and R["O2"][1] <= .2
d = [max(sv("novel", l, 0., f) for f in CF if f[2]) - max(sv("novel", l, 0., f) for f in CF if not f[2]) for l in L]
R["O3"] = d; R["O3_pass"] = bool(np.mean(d) >= .3)
d = [sv("none", 0., .002, (r, 1, 1, 0)) - sv("none", 0., .002, (r, 1, 0, 0)) for r in (0, 1)]
R["O4"] = d; R["O4_pass"] = bool(max(d) <= 0 and np.mean(d) <= -.1)
d = [sv(ch, l, b, (1, 1, 1, 1)) - sv(ch, l, b, (1, 1, 1, 0)) for ch in ("novel", "struct") for l in L for b in (0., .002)]
R["O5"] = d; R["O5_pass"] = bool(np.mean(d) >= .1)
def lanes(l, b, v, w): return np.array(C[("novel", l, b, (1, 1, v, w))]["lanes"])
I = np.concatenate([lanes(l, b, 1, 1) - lanes(l, b, 1, 0) - lanes(l, b, 0, 1) + lanes(l, b, 0, 0) for l in L for b in (0., .002)])
rng = np.random.default_rng(3); bs = [rng.choice(I, len(I)).mean() for _ in range(4000)]
R["O6"] = [float(I.mean()), *np.percentile(bs, [2.5, 97.5]).tolist()]; R["O6_pass"] = R["O6"][1] > 0
d1 = [sv(ch, l, .002, (1, 1, v, w)) - sv(ch, l, .002, (0, 1, v, w)) for ch, l, b in envs if b == .002 for v in (0, 1) for w in (0, 1)]
d0 = [sv(ch, l, 0., (1, 1, v, w)) - sv(ch, l, 0., (0, 1, v, w)) for ch, l, b in envs if b == 0 for v in (0, 1) for w in (0, 1)]
R["O7"] = [float(np.mean(d1)), float(np.max(np.abs(d0)))]; R["O7_pass"] = R["O7"][0] >= .2 and R["O7"][1] <= .02
ok = [e for e in envs if max(sv(*e, f) for f in CF) >= .2]
near = [name(f) for f in CF if all(sv(*e, f) >= max(sv(*e, g) for g in CF) - .05 for e in ok)]
R["O8"] = dict(n_env=len(ok), near_best_everywhere=near); R["O8_pass"] = len(near) == 0 and len(ok) > 1
c = C[("none", 0., .002, P)]; R["O9"] = [c["surv100"], c["surv"]]; R["O9_pass"] = c["surv100"] >= .9 and c["surv"] <= .1
d = [max(sv("novel", l, 0., f) for f in CF) for l in L]; R["O10"] = d; R["O10_pass"] = d[0] >= d[1] >= d[2] and d[2] <= .3
g = {x["k"]: x["surv"] for x in D["group"]}; R["O11"] = g; R["O11_pass"] = g[0] >= .8 and min(g.values()) <= .1
im = {k: 1 - v["surv"] for k, v in D["imit"].items()}; sp = [x["spend"][0] for x in D["group"] if x["spend"]]
R["O12"] = dict(death=im, spend=sp); R["O12_pass"] = bool(sp) and all(f < r for r, f in sp) and im["False"] >= .8 and im["True"] <= .2
tab = {}
for e in envs:
    b = max(CF, key=lambda f: sv(*e, f)); m = sv(*e, b); flip = lambda j: tuple(1 - x if i == j else x for i, x in enumerate(b))
    tab[str(e)] = dict(best=name(b), surv=m, necessary=[n for j, n in enumerate("RPVW") if b[j] and m - sv(*e, flip(j)) >= .05],
        interfering=[n for j, n in enumerate("RPVW") if not b[j] and m - sv(*e, flip(j)) >= .05])
R["reassess"] = tab
json.dump(R, open(os.path.join(HERE, "open_confirm_results.json"), "w"), indent=1)
for k, v in R.items(): print(k, v if k != "reassess" else "")
for k, v in tab.items(): print(k, v)
