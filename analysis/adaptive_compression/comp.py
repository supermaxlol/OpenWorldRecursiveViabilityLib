"""Adaptive compression experiment. Usage: python comp.py dev | confirm | score
Nine binary features are seen each step; an agent acts on a one-feature code (1 bit). Features 0-4 copy a slowly varying
background state (easy to predict, irrelevant). Features 5-8 are coin flips; one hidden feature r with hidden sign s decides
whether approaching gives +GAIN or -PEN. The outcome is seen only after approaching. (r, s) is redrawn with prob lam."""
import sys, os, json
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); F, T, N = 9, 800, 400
E0, CAP, MET, GAIN, PEN, CTRACK = 5., 6., .04, .2, .2, .0015     # CTRACK: default upkeep per tracked (feature, learner) pair
AGENTS = ("A", "B", "Bsearch0", "full", "C", "Cmeta", "Cmetafree", "Cblindrev")
# A: code = the feature that best predicts the next observation, chosen once (re-choosing on the same objective gives the same block).
# B: code = the feature with the largest estimated value difference, chosen once (after a 60-step search), values still learned afterwards.
# C: B + monitors its own energy trend; on a fall it reopens the search (tracks all features, explores) and re-chooses.
# Cmeta: C + three learners with different rates, acts on the one with the best recent record. full: always tracks all features.
# Bsearch0: B with the same trigger and the same cost but the re-chosen feature is drawn at random (control: reorganisation
# without information). Cblindrev: C whose first search is normal but whose later searches cannot approach (revision without
# information). Cmetafree: Cmeta charged for one learner only (isolates the benefit of several rates from their cost).
# late: upkeep is .0015 for t < 100 and c afterwards.
# mis: for t < 120 the rewarded feature is the background block (a misleading signal), then it becomes one of 5-8.


def predictive_best(X):        # bits about the next observation carried by each feature now; X: [T,N,F]
    a, b = X[:-1].reshape(-1, F), X[1:].reshape(-1, F); out = np.zeros(F)
    for f in range(F):
        s = 0.
        for g in range(F):
            p = np.array([[np.mean((a[:, f] == i) & (b[:, g] == j)) for j in (0, 1)] for i in (0, 1)]) + 1e-9
            s += (p * np.log2(p / (p.sum(1, keepdims=True) * p.sum(0, keepdims=True)))).sum()
        out[f] = s
    return out


def run(agent, lam, seed, c=CTRACK, mis=False, late=False, rates=(.02, .1, .3)):
    g = np.random.default_rng(seed); n = N; L = np.arange(n)
    bg = g.integers(0, 2, n); r = g.integers(5, F, n); s = g.integers(0, 2, n); r = np.zeros(n, int) if mis else r; E = np.full(n, E0); alive = np.ones(n, bool)
    meta = agent in ("Cmeta", "Cmetafree"); al = np.array(rates if meta else (.1,)); K = len(al)
    Q = np.zeros((K, n, F, 2)); rec = np.full((K, n), .5); code = np.zeros(n, int); lk = np.zeros(n, int)
    search = np.full(n, 60 if agent[0] in "BC" else 0); refr = np.zeros(n, int); trend = np.zeros(n); Elast = E.copy()
    acn = 0.; acd = 0; tr = 0; seen = np.zeros(n, bool); lag = np.zeros(n, int); m1 = m2 = seen; e1 = k1 = e2 = k2 = rel = reln = pbits = tracked = 0
    if agent == "A": code[:] = 0       # the background block (checked by predictive_best in `dev`)
    for t in range(T):
        bg = np.where(g.random(n) < .05, 1 - bg, bg); x = np.empty((n, F), int)
        x[:, :5] = bg[:, None] ^ (g.random((n, 5)) < .05); x[:, 5:] = g.integers(0, 2, (n, F - 5))
        good = x[L, r] ^ s
        q = Q[lk, L, code, x[L, code]]; searching = search > 0
        blind = searching & (agent == "Cblindrev") & (t > 100)
        pa = np.where(searching, np.where(blind, 0., .5), np.where(q >= 0, .97, .03))
        a = g.random(n) < pa; rew = np.where(a, np.where(good == 1, GAIN, -PEN), 0.)
        ok = (a == (good == 1)); m1 = m1 & alive; m2 = m2 & alive
        if t >= 300: acn += ok[alive].sum(); acd += alive.sum()
        if t > 150:
            e1 += ok[m1].sum(); k1 += m1.sum(); e2 += ok[m2].sum(); k2 += m2.sum()
            rel += (code == r)[alive].sum(); reln += alive.sum(); pbits += PB[code][alive].sum()
        # learning: the kept feature always; every feature while searching or if "full"
        wide = searching | (agent == "full")
        for k in range(K):
            for f in range(F):
                m = a & (wide | (code == f)); v = x[:, f]; Q[k, L[m], f, v[m]] += al[k] * (np.where(good == 1, 1, -1)[m] - Q[k, L[m], f, v[m]])
            if meta and a.any():
                pr = Q[k, L, code, x[L, code]]; rec[k] = np.where(a, .9 * rec[k] + .1 * ((pr >= 0) == (good == 1)), rec[k])
        nl = 1 if agent == "Cmetafree" else K; cost = (.0015 if late and t < 100 else c) * nl * np.where(wide, F, 1)
        if t > 150: tracked += (nl * np.where(wide, F, 1))[alive].sum()
        E = np.minimum(E - MET - cost + rew, CAP); alive &= E > 0
        trend = .9 * trend + .1 * (E - Elast); Elast = E.copy(); search = np.maximum(search - 1, 0); refr = np.maximum(refr - 1, 0)
        if agent == "full":
            d = np.abs(Q[lk, L, :, 1] - Q[lk, L, :, 0]); code = d.argmax(1)
        elif agent[0] in "BC":
            end = searching & (search == 0)
            if end.any():
                d = np.abs(Q[..., 1] - Q[..., 0]); best = d.mean(0).argmax(1); rnd = g.integers(0, F, n)
                code = np.where(end, rnd if agent == "Bsearch0" and t > 100 else best, code)
        if agent in ("Bsearch0", "C", "Cmeta", "Cmetafree", "Cblindrev"):
            trig = (trend < -.03) & (refr == 0) & (search == 0) & (t > 100)
            tr += int((trig & alive).sum()); refr = np.where(trig, 90, refr); search = np.where(trig, 40, search)
        if meta: lk = rec.argmax(0)
        ch = (g.random(n) < lam) | (mis and t == 119)
        if mis and t < 119: ch = np.zeros(n, bool)
        r = np.where(ch, g.integers(5, F, n), r); s = np.where(ch, g.integers(0, 2, n), s)
        seen |= ch; lag = np.where(ch, 0, lag + 1); m1 = (lag < 20) & (t > 150) & seen; m2 = (lag >= 60) & (lag < 120) & (t > 150) & seen
    return dict(surv=float(alive.mean()), acc=float(acn / max(acd, 1)), searches=tr / n, E=float(E.mean()),
                relevant=float(rel / max(reln, 1)), nextbits=float(pbits / max(reln, 1)), tracked=float(tracked / max(reln, 1)),
                early=float(e1 / max(k1, 1)), late=float(e2 / max(k2, 1)))


def background_stream(seed=1):
    g = np.random.default_rng(seed); bg = g.integers(0, 2, 400); X = np.empty((400, 400, F), int)
    for t in range(400):
        bg = np.where(g.random(400) < .05, 1 - bg, bg); X[t, :, :5] = bg[:, None] ^ (g.random((400, 5)) < .05); X[t, :, 5:] = g.integers(0, 2, (400, F - 5))
    return X


PB = predictive_best(background_stream())      # bits each feature carries about the next observation (summed over features)


LAMS, CS = (0., .002, .01, .03), (0., .0015, .003, .005, .006)
CELLS = [(l, c, False, False) for l in LAMS for c in CS] + [(l, .0015, True, False) for l in (0., .002)]
NEW = [(.005, .003, False, False), (0., .008, False, True), (.002, .008, False, True)]        # never run on dev seeds


def main(mode):
    seeds = range(200, 202) if mode == "dev" else range(5000, 5010); out = dict(pred_bits_next=PB.tolist(), cells=[])
    for l, c, mis, late in CELLS + (NEW if mode == "confirm" else []):
        out["cells"].append(dict(lam=l, c=c, mis=mis, late=late, res={a: [run(a, l, s, c, mis, late) for s in seeds] for a in AGENTS}))
        print(l, c, mis, late, {a: round(float(np.mean([d["surv"] for d in out["cells"][-1]["res"][a]])), 3) for a in AGENTS}, flush=True)
    json.dump(out, open(os.path.join(HERE, f"comp_{mode}.json"), "w"))
    for x in [x for x in out["cells"] if x["c"] == .0015]:
        print(x["lam"], x["mis"], {a: [round(float(np.mean([y[k] for y in x["res"][a]])), 3) for k in ("acc", "early", "late", "relevant", "nextbits", "tracked")] for a in AGENTS})


def score():
    D = json.load(open(os.path.join(HERE, "comp_confirm.json"))); G = {(x["lam"], x["c"], x["mis"], x["late"]): x["res"] for x in D["cells"]}
    v = lambda k, a, q="surv": np.array([d[q] for d in G[k][a]]); cell = lambda l, c, m=False, t=False: (l, c, m, t)
    wins = lambda k, a, b: int((v(k, a) > v(k, b)).sum()) >= 9; mean = lambda k, a, q="surv": float(v(k, a, q).mean())
    mid = [cell(.002, c) for c in (0., .0015, .003, .005)] + [cell(.01, c) for c in (0., .0015, .003)]
    allc = [k for k in G if not k[3]]; T = {}
    T["K1"] = all(mean(k, "A") <= .01 for k in allc)
    T["K2"] = all(wins(k, "C", "B") for k in mid)
    T["K3"] = all(wins(k, "C", "Bsearch0") and wins(k, "C", "Cblindrev") for k in mid)
    T["K4"] = all(mean(k, "full") >= mean(k, "C") for k in allc if not k[2] and k[0] <= .01 and k[1] <= .005)
    T["K5"] = all(wins(cell(.002, c), "C", "Cmeta") for c in (.0015, .003, .005)) and mean(cell(.01, 0.), "Cmetafree") - mean(cell(.01, 0.), "C") >= .05
    T["K6"] = all(mean(k, "B") <= .01 and mean(k, "C") >= .25 and mean(k, "full") > mean(k, "C") for k in G if k[2])
    q = cell(.002, .0015); T["K7"] = mean(q, "C", "late") >= .88 and mean(q, "C", "early") <= .6
    n1, n2, n3 = NEW; T["K8"] = all(wins(k, "C", "full") for k in (n2, n3)); T["K9"] = wins(n1, "full", "C") and wins(n1, "C", "B")
    json.dump(T, open(os.path.join(HERE, "comp_results.json"), "w"), indent=1)
    for k, x in T.items(): print(k, "PASS" if x else "FAIL")
    for k in G: print(k, {a: round(mean(k, a), 3) for a in AGENTS})


if __name__ == "__main__": score() if sys.argv[1] == "score" else main(sys.argv[1])
