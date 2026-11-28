"""Open-ended recursive viability. Usage: python open_sim.py selftest|confirm. See the PREREG file."""
import sys, os, json, itertools, hashlib, zlib
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
X, T, N, GAM, S0, Q0, BASE = 6.0, 1500, 300, 0.2, 60.0, 1.3, 0.5
CP, CV, CW = 0.05, 0.35, 0.05
SUB = np.array(list(itertools.product((0, 1), repeat=3)), bool)          # 8 cue subsets; index 0 = constant
START = [0, int(np.where((SUB == [1, 0, 0]).all(1))[0][0]), int(np.where((SUB == [0, 1, 0]).all(1))[0][0])]


def features(cues):                                                      # (n,3) -> (n,8)
    return np.stack([np.prod(np.where(m, cues, 1), axis=1) for m in SUB], axis=1)


def run(cfg, change, lam, beta, key, T=T, n=N, noise=0.3, eps=0.1, checkpoint=100):
    R, P, V, W = cfg
    rng = np.random.default_rng([zlib.crc32(repr(key).encode()), 7])      # same noise for every configuration
    e = np.zeros(n); S = np.full(n, S0); q = np.full(n, Q0); alive = np.ones(n, bool)
    s = np.ones(n); k = np.zeros(n, int); idx = np.arange(n)
    score = np.zeros((n, 8)); acc = np.ones(n); form = np.zeros(n, int); since = np.full(n, 10**6)
    sc_at = None; ttd = np.full(n, T)
    for t in range(T):
        cues = rng.choice([-1.0, 1.0], (n, 3)); ev = rng.random(n) < lam
        sn = rng.choice([-1.0, 1.0], n); k3 = np.array(START)[rng.integers(0, 3, n)]; k8 = rng.integers(0, 8, n)
        xi = rng.standard_normal(n); flip = rng.random(n) < eps
        if change == "param": s = np.where(ev, -s, s)
        elif change == "struct": s = np.where(ev, sn, s); k = np.where(ev, k3, k)
        elif change == "novel": s = np.where(ev, sn, s); k = np.where(ev, k8, k)
        F = features(cues); h = s * F[idx, k]
        c = np.full(n, BASE + CP * P + CW * W)
        if V:
            use8 = np.ones(n, bool) if not W else (since <= 20)
            c = c + CV * use8
            cand = np.abs(score) if P else score
            best = cand.argmax(1)
            form = np.where(use8, best, form)
        # forms not searched: starting form (constant)
        if P or V:
            sg = np.where(score[idx, form] >= 0, 1.0, -1.0) if P else 1.0
            p = sg * F[idx, form]
        else: p = np.ones(n)
        u = -p * np.clip(0.8 * e, -2, 2)
        e = e + h * u + noise * xi
        obs = np.where(flip, -h, h)
        score = 0.9 * score + 0.1 * obs[:, None] * F
        acc = 0.9 * acc + 0.1 * (obs == p)
        since = np.where(acc < 0.65, 0, since + 1)
        i = np.minimum(beta * c / GAM, np.maximum(0, S + q - c)) if R else np.zeros(n)
        S, q = S + q - c - i, q - beta * c + GAM * i
        now = alive & ((np.abs(e) > X) | (S < 0))
        ttd[now] = t; alive &= ~now
        e = np.where(alive, e, 0); S = np.where(alive, S, S0)
        if t + 1 == checkpoint: sc_at = float(alive.mean())
    return dict(surv=float(alive.mean()), surv100=sc_at, ttd=float(ttd.mean()), lanes=alive.astype(int).tolist())


def o1(m=40):
    rng = np.random.default_rng(11); mism = 0; used = 0
    while used < m:
        s0, q0, need, b, g = rng.uniform(0, 20), rng.uniform(0, 3), rng.uniform(.1, 2), rng.uniform(0, 1), rng.uniform(.1, 2)
        qs = need * (1 + b / g); line = g * s0 + (1 + g) * (q0 - qs)
        if abs(line) < 0.05: continue
        used += 1; S, q, ok = s0, q0, True
        for t in range(4000):
            i = max(0.0, S + q - need) if t == 0 else b * need / g
            S, q = S + q - need - i, q - b * need + g * i
            if S < -1e-9: ok = False; break
        mism += ok != (line >= 0)
    return mism


def group(k_free, rng, N_=10, T=1500, imitate=False, sanction=False, beta=0.002, runs=200):
    """Pooled store. Returns survival and mean spending of restorers and free riders (surviving groups)."""
    need = BASE; rc = beta * need / GAM; surv = 0; sp = []
    for _ in range(runs):
        S, q = S0 * N_ / 10, 0.51 * N_; free = np.zeros(N_, bool); free[:k_free] = True; alive = True
        for t in range(T):
            spend = np.where(free, need + (1.5 * rc if sanction else 0), need + rc)
            i = rc * (~free).sum()
            q_noise = 0.05 * rng.standard_normal()
            S, q = S + q + q_noise - spend.sum(), q - beta * need * N_ + GAM * i
            if S < 0: alive = False; break
            if imitate and rng.random() < 0.02:
                a, b = rng.integers(0, N_, 2)
                if spend[b] < spend[a]: free[a] = free[b]
        surv += alive
        if alive and 0 < free.sum() < N_: sp.append((float(spend[~free].mean()), float(spend[free].mean())))
    return dict(surv=surv / runs, spend=sp[:1])


def main():
    out = dict(sha=hashlib.sha256(open(__file__, "rb").read()).hexdigest(), o1=o1(), cells=[])
    for change in ("none", "param", "struct", "novel"):
        for lam in ((0.0,) if change == "none" else (0.002, 0.01, 0.03)):
            for beta in (0.0, 0.002):
                for cfg in itertools.product((0, 1), repeat=4):
                    r = run(cfg, change, lam, beta, (change, lam, beta, 500))
                    out["cells"].append(dict(change=change, lam=lam, beta=beta, cfg=cfg, **r))
                print(change, lam, beta, "done", flush=True)
    rng = np.random.default_rng(77)
    out["group"] = [dict(k=k, **group(k, rng)) for k in range(10)]
    out["imit"] = {str(s): group(1, rng, imitate=True, sanction=s) for s in (False, True)}
    json.dump(out, open(os.path.join(HERE, "open_confirm_raw.json"), "w"))


def selftest():
    assert o1(10) == 0
    F = features(np.array([[1., -1., -1.]])); assert F[0, 0] == 1 and set(np.unique(F)) <= {-1., 1.}
    a = run((1, 1, 1, 1), "novel", 0.01, 0.0, ("t",), T=20, n=8); b = run((1, 1, 1, 1), "novel", 0.01, 0.0, ("t",), T=20, n=8)
    assert a == b; assert [int(SUB[j].sum()) for j in START] == [0, 1, 1]
    # resource identity: no change, beta=0 -> q constant, stock = S0 + t(q0-c) so P alone is solvent
    assert Q0 - (BASE + CP) > 0
    print("selftest ok")


if __name__ == "__main__":
    selftest() if sys.argv[1:] == ["selftest"] else main()
