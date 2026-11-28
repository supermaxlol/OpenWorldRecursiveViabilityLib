"""Usage: python access.py selftest|confirm. See the PREREG file."""
import sys, json, os, hashlib
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
V, NO, H = 8, 4, 64
DIMS = dict(T1=4, T2=4, T3=8, R=8, U=2, M=1)
oh = lambda i, n: np.eye(n)[i]
sm = lambda x: (lambda y: y / y.sum(1, keepdims=True))(np.exp(x - x.max(1, keepdims=True)))


def batch(rng, n, maps):
    a, b, cue, ctx = rng.integers(0, V, n), rng.integers(0, V, n), rng.integers(0, 2, n), rng.integers(0, NO, n)
    A = oh(a, V) + .4 * rng.standard_normal((n, V)); B = oh(b, V) + .4 * rng.standard_normal((n, V))
    s = np.where(cue == 0, a, b); o = np.where(cue == 0, b, a)
    y = dict(T1=maps[0][s], T2=maps[1][s], T3=(s + ctx) % V, R=s, U=(a >= 4).astype(int))
    return dict(x=np.hstack([A, B, oh(cue, 2)]), ctx=oh(ctx, NO), c=ctx, y=y, s=s, o=o, A=A, B=B, cue=cue)


def init(rng, w):
    g = lambda i, o: rng.standard_normal((i, o)) / np.sqrt(i)
    P = dict(W1=g(2 * V + 2, H) * 1.4, b1=np.zeros(H), W2=g(H, w), b2=np.zeros(w), W3=g(w + NO, H) * 1.4, b3=np.zeros(H))
    for k, d in DIMS.items(): P["H" + k] = g(H + w if k == "U" else H, d); P["c" + k] = np.zeros(d)
    return P


def fwd(P, d, z=None):
    h1 = np.maximum(0, d["x"] @ P["W1"] + P["b1"])
    zz = np.tanh(h1 @ P["W2"] + P["b2"]) if z is None else z
    zc = np.hstack([zz, d["ctx"]]); h2 = np.maximum(0, zc @ P["W3"] + P["b3"])
    uin = np.hstack([h1, zz]); L = {k: (uin if k == "U" else h2) @ P["H" + k] + P["c" + k] for k in DIMS}
    return dict(h1=h1, z=zz, zc=zc, h2=h2, uin=uin, L=L)


def grads(P, d):
    f = fwd(P, d); n = len(d["s"]); G = {}; dh2 = 0; loss = 0
    ok = (f["L"]["R"].argmax(1) == d["y"]["R"]).astype(float)
    for k in DIMS:
        if k == "M":
            p = 1 / (1 + np.exp(-f["L"][k][:, 0])); e = ((p - ok) / n)[:, None]
            loss += -np.mean(ok * np.log(p + 1e-12) + (1 - ok) * np.log(1 - p + 1e-12))
        else:
            p = sm(f["L"][k]); e = (p - oh(d["y"][k], DIMS[k])) / n; loss += -np.mean(np.log(p[np.arange(n), d["y"][k]] + 1e-12))
        inp = f["uin"] if k == "U" else f["h2"]; G["H" + k] = inp.T @ e; G["c" + k] = e.sum(0)
        if k == "U": du = e @ P["HU"].T
        else: dh2 = dh2 + e @ P["H" + k].T
    g3 = dh2 * (f["h2"] > 0); G["W3"] = f["zc"].T @ g3; G["b3"] = g3.sum(0); w = f["z"].shape[1]
    dz = (g3 @ P["W3"].T)[:, :w] + du[:, H:]; gz = dz * (1 - f["z"] ** 2); G["W2"] = f["h1"].T @ gz; G["b2"] = gz.sum(0)
    g1 = (gz @ P["W2"].T + du[:, :H]) * (f["h1"] > 0); G["W1"] = d["x"].T @ g1; G["b1"] = g1.sum(0)
    return G, loss


def train(seed, w, steps=4000):
    rng = np.random.default_rng([seed, w, 5]); mr = np.random.default_rng([seed, 9])
    maps = [mr.permutation(np.repeat(np.arange(4), 2)) for _ in range(2)]
    P = init(rng, w); m = {k: 0 * v for k, v in P.items()}; v = {k: 0 * x for k, x in P.items()}
    for t in range(1, steps + 1):
        G, _ = grads(P, batch(rng, 256, maps))
        for k in P:
            m[k] = .9 * m[k] + .1 * G[k]; v[k] = .999 * v[k] + .001 * G[k] ** 2
            P[k] = P[k] - 3e-3 * (m[k] / (1 - .9 ** t)) / (np.sqrt(v[k] / (1 - .999 ** t)) + 1e-8)
    return P, maps, rng


def probe(Xtr, ytr, Xte, yte):
    A = np.hstack([Xtr, np.ones((len(Xtr), 1))]); W = np.linalg.solve(A.T @ A + 1e-2 * len(A) * np.eye(A.shape[1]) / 10, A.T @ oh(ytr, V))
    return float(((np.hstack([Xte, np.ones((len(Xte), 1))]) @ W).argmax(1) == yte).mean())


def auroc(s, y):
    from scipy.stats import rankdata
    r = rankdata(s); n1 = y.sum(); n0 = len(y) - n1
    return float((r[y].sum() - n1 * (n1 + 1) / 2) / (n1 * n0)) if n1 and n0 else None


def evaluate(seed, w):
    P, maps, rng = train(seed, w); tr, te = batch(rng, 8000, maps), batch(rng, 4000, maps)
    ftr, f = fwd(P, tr), fwd(P, te); ans = {k: f["L"][k].argmax(1) for k in ("T1", "T2", "T3", "R", "U")}
    out = dict(seed=seed, w=w, acc={k: float((ans[k] == te["y"][k]).mean()) for k in ans})
    out["probe_h1"] = probe(ftr["h1"], tr["o"], f["h1"], te["o"]); out["probe_z"] = probe(ftr["z"], tr["o"], f["z"], te["o"])
    perm = rng.permutation(len(te["s"])); keep = te["s"][perm] != te["s"]; fs = fwd(P, te, z=f["z"][perm])
    ds = {k: fs["L"][k].argmax(1) for k in ("T1", "T2", "T3", "R")}; dR = ans["R"][perm]
    out["follow"] = dict(R=float((ds["R"] == dR)[keep].mean()), T1=float((ds["T1"] == ans["T1"][perm])[keep].mean()),
                         T2=float((ds["T2"] == ans["T2"][perm])[keep].mean()), T3=float((ds["T3"] == (dR + te["c"]) % V)[keep].mean()))
    fl = fwd(P, te, z=np.repeat(ftr["z"].mean(0, keepdims=True), len(te["s"]), 0))
    out["lesion"] = {k: float((fl["L"][k].argmax(1) == te["y"][k]).mean()) for k in ("T1", "T2", "T3", "R", "U")}
    M = f["L"]["M"][:, 0]; out["M_auroc"] = auroc(M, ans["R"] == te["s"])
    y = np.r_[np.zeros(len(M), bool), np.ones(keep.sum(), bool)]; out["M_swap_auroc"] = auroc(-np.r_[M, fs["L"]["M"][keep, 0]], y)
    raw = np.where(te["cue"][:, None] == 0, te["A"], te["B"]); ix = np.arange(len(M))
    mism = lambda r: raw.max(1) - raw[ix, r]
    out["ledger_auroc"] = auroc(np.r_[mism(ans["R"]), mism(ds["R"])[keep]], y)
    return out


def main():
    res = [evaluate(s, w) for s in range(8) for w in (2, 4, 16)]
    G = {(r["seed"], r["w"]): r for r in res}; S = range(8); g = lambda s, w=4: G[(s, w)]
    tests = dict(
        B1=[g(s)["probe_h1"] >= .5 and g(s)["probe_z"] <= .275 for s in S], B2=[min(g(s)["follow"].values()) >= .7 for s in S],
        B3=[g(s)["lesion"]["T3"] <= .225 and g(s)["lesion"]["U"] >= .9 * g(s)["acc"]["U"] for s in S],
        B4=[g(s)["M_auroc"] is not None and g(s)["M_auroc"] >= .65 for s in S], B5=[.4 <= g(s)["M_swap_auroc"] <= .6 for s in S],
        B6=[g(s)["ledger_auroc"] >= .75 for s in S],
        B7=[(g(s, 16)["acc"]["T3"] - g(s, 2)["acc"]["T3"]) - (g(s, 16)["acc"]["T1"] - g(s, 2)["acc"]["T1"]) >= .05 for s in S],
        B8=[g(s, 16)["probe_z"] - g(s)["probe_z"] >= .05 for s in S])
    score = {k: dict(seeds=int(sum(v)), passed=bool(sum(v) >= 6)) for k, v in tests.items()}
    json.dump(dict(sha=hashlib.sha256(open(__file__, "rb").read()).hexdigest(), score=score, runs=res), open(os.path.join(HERE, "access_results.json"), "w"), indent=1)
    for k, v in score.items(): print(k, v)
    for w in (2, 4, 16):
        md = lambda fn: round(float(np.median([fn(g(s, w)) for s in S])), 3)
        print("w", w, {k: md(lambda r: r["acc"][k]) for k in ("T1", "T2", "T3", "R", "U")}, "probe h1/z", md(lambda r: r["probe_h1"]), md(lambda r: r["probe_z"]),
              "follow", {k: md(lambda r: r["follow"][k]) for k in ("R", "T1", "T2", "T3")}, "lesion", {k: md(lambda r: r["lesion"][k]) for k in ("T3", "U", "R")},
              "M", md(lambda r: r["M_auroc"]), "Mswap", md(lambda r: r["M_swap_auroc"]), "ledger", md(lambda r: r["ledger_auroc"]))


def selftest():
    rng = np.random.default_rng(0); P = init(rng, 4); maps = [np.arange(8) % 4, np.arange(8) // 2]; d = batch(rng, 32, maps); G, _ = grads(P, d)
    for k in ("W1", "W2", "W3", "HU", "HM", "b1"):
        ij = tuple(rng.integers(0, x) for x in P[k].shape); Q = dict(P); e = 1e-5; L = []
        for sg in (1, -1): Q[k] = P[k].copy(); Q[k][ij] += sg * e; L.append(grads(Q, d)[1])
        num = (L[0] - L[1]) / (2 * e); assert abs(num - G[k][ij]) < 1e-5, (k, num, G[k][ij])
    print("gradcheck ok")


if __name__ == "__main__": selftest() if sys.argv[1:] == ["selftest"] else main()
