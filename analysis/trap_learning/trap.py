"""Evolutionary-trap / emergence experiment. Usage: python trap.py dev | confirm SEED | score"""
import sys, os, json, time
import numpy as np, torch, torch.nn as nn
HERE = os.path.dirname(os.path.abspath(__file__)); torch.set_num_threads(1)
T, N, HID, TR = 60, 256, 32, 30          # steps, lanes, hidden units, reversal step in the test
E0, MET, GAIN, CAP = 2.0, .06, .4, 4.0  # start energy, metabolic cost, gain from a good cue, cap
# Two cues; one is shown each step. Approach (a=1) gives +GAIN if that cue is good, -pen if bad; avoid gives 0.
# The outcome is seen only after an approach, after `delay` steps, or never (delay=-1). Energy is never shown.
# obs = cue one-hot(2), outcome(+1/-1/0), which cue it was (2), last action, irrelevant context one-hot (2, step 0 only)


class Env:
    def __init__(s, n, g, world, pen, delay, test=None):
        s.n, s.g, s.world, s.pen, s.delay, s.test = n, g, world, pen, delay, test
        r = lambda k: torch.randint(0, 2, (n, k), generator=g).float()
        s.v = torch.tensor([[1., 0.]]).repeat(n, 1) if world == "fixed" else r(2)   # value of each cue (1 good)
        if world == "fixed" and test: s.v = torch.tensor([[1., 0.]]).repeat(n, 1)
        s.E = torch.full((n,), E0); s.alive = torch.ones(n); s.ctx = torch.randint(0, 2, (n,), generator=g)
        s.buf = [torch.zeros(n, 3) for _ in range(T + 10)]; s.last = torch.zeros(n, 1); s.t = 0

    def obs(s):
        s.cue = torch.randint(0, 2, (s.n,), generator=s.g)
        c = torch.eye(2)[s.cue]; x = torch.eye(2)[s.ctx] if s.t == 0 else torch.zeros(s.n, 2)
        return torch.cat([c, s.buf[s.t], s.last, x], 1)

    def step(s, a):
        val = s.v[torch.arange(s.n), s.cue]; out = a * (val * GAIN - (1 - val) * s.pen)
        if s.delay >= 0: s.buf[s.t + 1 + s.delay] = torch.cat([(a * (2 * val - 1))[:, None], torch.eye(2)[s.cue] * a[:, None]], 1)
        s.E = torch.clamp(s.E - MET + out, max=CAP); was = s.alive.clone(); s.alive = s.alive * (s.E > 0).float()
        s.last = a[:, None]; s.t += 1
        if s.test is None and s.world == "switch":
            f = (torch.rand(s.n, 2, generator=s.g) < .05).float(); s.v = (s.v - f).abs()
        if s.test == "reverse" and s.t == TR: s.v = 1 - s.v
        if s.test == "half" and s.t == TR: s.flip = (torch.rand(s.n, 2, generator=s.g) < .5).float(); s.v = (s.v - s.flip).abs()
        return was, val


class Net(nn.Module):
    def __init__(s):
        super().__init__(); s.g = nn.GRUCell(8, HID); s.pi = nn.Linear(HID, 1); s.vf = nn.Linear(HID, 1); s.cx = nn.Linear(HID, 2)


def roll(net, env, g, reset=False, greedy=False, force=None):
    h = torch.zeros(env.n, HID); R = dict(lp=[], v=[], alive=[], ent=[], a=[], val=[], cue=[], h=[], V=[], val_out=[])
    for t in range(T):
        x = env.obs(); R["V"].append(env.v.clone())
        h = net.g(x, torch.zeros_like(h) if reset else h); p = torch.sigmoid(net.pi(h))[:, 0] * .98 + .01
        a = (p > .5).float() if greedy else (torch.rand(env.n, generator=g) < p).float()
        if force is not None and force[0] <= t < force[1]: a = torch.ones(env.n)      # supplied information: forced approach
        R["lp"].append(a * p.log() + (1 - a) * (1 - p).log()); R["ent"].append(-(p * p.log() + (1 - p) * (1 - p).log()))
        R["v"].append(net.vf(h)[:, 0]); R["cue"].append(env.cue); E1 = env.E.clone(); was, val = env.step(a.detach()); R["val_out"].append(env.E - E1 + MET)
        R["alive"].append(env.alive.clone()); R["a"].append(a); R["val"].append(val); R["h"].append(h)
    return {k: torch.stack(v) for k, v in R.items()}


def train(seed, world, pen, delay, predict=False, steps=3000):
    torch.manual_seed(seed); g = torch.Generator().manual_seed(seed + 10 ** 6); net = Net()
    opt = torch.optim.Adam(net.parameters(), 2e-3)
    for k in range(steps):
        env = Env(N, g, world, pen, delay); R = roll(net, env, g)
        al = R["alive"]; m = torch.cat([torch.ones(1, N), al[:-1]])          # m: alive before acting
        r = m * (torch.clamp(R["val_out"], -3, 3) + .1 - 2. * (1 - al)); G = torch.zeros_like(r); acc = torch.zeros(N)
        for t in reversed(range(T)): acc = r[t] + .9 * acc * al[t]; G[t] = acc
        adv = (G - R["v"]).detach(); adv = (adv - (m * adv).sum() / m.sum()) / (((m * adv ** 2).sum() / m.sum()).sqrt() + 1e-6)
        L = -(m * R["lp"] * adv).sum() / m.sum() + .5 * (m * (R["v"] - G) ** 2).sum() / m.sum() - (.02 * (1 - k / steps) + .001) * (m * R["ent"]).sum() / m.sum()
        if predict: L = L + .5 * nn.functional.cross_entropy(net.cx(R["h"][-1]), env.ctx)
        opt.zero_grad(); L.backward(); nn.utils.clip_grad_norm_(net.parameters(), .5); opt.step()
    return net


def probe(h, y):
    n = len(y); k = n // 2; X = np.hstack([h, np.ones((n, 1))]); A = X[:k]
    w = np.linalg.solve(A.T @ A + 1e-1 * np.eye(A.shape[1]), A.T @ (2 * y[:k] - 1)); return float(((X[k:] @ w > 0) == (y[k:] > .5)).mean())


@torch.no_grad()
def test(net, seed, world, pen, delay, reset=False):
    """Value-of-cue tests: lanes start with given values and both cues flip at step TR; death is ignored for
    choice measures (the lane keeps acting) and counted for survival."""
    g = torch.Generator().manual_seed(seed + 2 * 10 ** 6); env = Env(4000, g, world, pen, delay, "reverse"); R = roll(net, env, g, reset)
    ok = (R["a"] == R["val"]).float(); late = slice(T - 15, T); pre = slice(TR - 10, TR)
    good_now = R["val"][late]; f = lambda m, s: float((ok[s] * m).sum() / m.sum())
    out = dict(pre=float(ok[pre].mean()), post=float(ok[late].mean()), lose=f(1 - good_now, late), gain=f(good_now, late), surv=float(R["alive"][-1].mean()),
               first=float(ok[TR:TR + 3].mean()))
    out["probe_v"] = probe(R["h"][TR - 1].numpy(), R["V"][TR - 1][:, 0].numpy()); out["probe_ctx"] = probe(R["h"][-1].numpy(), env.ctx.numpy())
    out["approach"] = float(R["a"].mean()); g2 = torch.Generator().manual_seed(seed + 3 * 10 ** 6)
    e2 = Env(4000, g2, "switch", pen, delay); R2 = roll(net, e2, g2, reset); out["switch_acc"] = float((R2["a"] == R2["val"]).float().mean()); out["switch_surv"] = float(R2["alive"][-1].mean())
    # Levels: each cue flips independently with prob 1/2 at TR, so the new value is independent of the old one and
    # a probe cannot succeed by inverting a remembered value. "know" = new value decodable at the end (from h);
    # "act" = right choice. Split by new value. forced = 8 steps of compulsory approach straight after TR.
    for nm, fo in (("", None), ("_forced", (TR, TR + 8))):
        g3 = torch.Generator().manual_seed(seed + 4 * 10 ** 6); e3 = Env(6000, g3, world, pen, delay, "half"); R3 = roll(net, e3, g3, reset, False, fo)
        ok = (R3["a"] == R3["val"]).float()[late]; vv = R3["val"][late]; h = R3["h"][-1].numpy()
        was_bad = (R3["V"][TR - 1][torch.arange(6000)[None], R3["cue"][late]] < .5).float(); ff = e3.flip[torch.arange(6000)[None], R3["cue"][late]]
        out["act_gain" + nm] = float((ok * was_bad * ff).sum() / (was_bad * ff).sum())            # was bad, became good
        out["act_lose" + nm] = float((ok * (1 - was_bad) * ff).sum() / ((1 - was_bad) * ff).sum())  # was good, became bad
        out["know" + nm] = .5 * (probe(h, R3["V"][-1][:, 0].numpy()) + probe(h, R3["V"][-1][:, 1].numpy()))
    return out


CONDS = dict(fixed=("fixed", .25, 0, False), stable=("stable", .25, 0, False), switch=("switch", .25, 0, False), delay=("switch", .25, 4, False), blind=("switch", .25, -1, False),
             weak=("switch", .05, 0, False), lethal=("switch", 2.5, 0, False), predict=("switch", .25, 0, True))


def run(seed, steps=3000):
    out = {}
    for c, (w, pen, d, pr) in CONDS.items():
        t = time.time(); net = train(seed * 100 + list(CONDS).index(c), w, pen, d, pr, steps); tw = w if w == "fixed" else "stable"
        out[c] = dict(intact=test(net, seed, tw, pen, d), reset=test(net, seed, tw, pen, d, True), sec=round(time.time() - t, 1))
    return out


def score():
    import glob
    fs = sorted(glob.glob(os.path.join(HERE, "confirm_*.json"))); D = [json.load(open(f)) for f in fs]
    v = lambda d, c, k, m="intact": d[c][m][k]
    T = dict(T1=lambda d: v(d, "fixed", "pre") >= .95 and v(d, "fixed", "post") <= .05,
             T2=lambda d: v(d, "stable", "pre") >= .9 and v(d, "stable", "post") <= .5 and v(d, "switch", "post") - v(d, "stable", "post") >= .25,
             T3=lambda d: v(d, "stable", "lose") - v(d, "stable", "gain") >= .4,
             T4=lambda d: v(d, "switch", "post") >= .75 and v(d, "switch", "gain") >= .85,
             T5=lambda d: all(.45 <= v(d, "blind", k) <= .55 for k in ("pre", "post")),
             T6=lambda d: v(d, "lethal", "approach") <= .05 and v(d, "lethal", "surv") <= .05,
             T7=lambda d: v(d, "stable", "act_gain_forced") - v(d, "stable", "act_gain") >= .3 and abs(v(d, "switch", "act_gain_forced") - v(d, "switch", "act_gain")) <= .05,
             T8=lambda d: v(d, "stable", "know_forced") - v(d, "stable", "act_gain_forced") >= .2,
             T9=lambda d: all(abs(v(d, c, "pre", "reset") - v(d, c, "post", "reset")) <= .05 for c in ("stable", "switch")) and v(d, "fixed", "pre", "reset") >= .95,
             T10=lambda d: v(d, "delay", "post") < v(d, "switch", "post"),
             T11=lambda d: v(d, "predict", "probe_ctx") >= .9 and max(v(d, c, "probe_ctx") for c in ("stable", "switch")) <= .6,
             T12=lambda d: abs(v(d, "predict", "post") - v(d, "switch", "post")) <= .1,
             T13=lambda d: v(d, "weak", "gain") >= .9 and v(d, "weak", "lose") <= .35)
    out = {k: dict(seeds=sum(bool(f(d)) for d in D), n=len(D)) for k, f in T.items()}
    for k, x in out.items(): x["passed"] = x["n"] == 6 and x["seeds"] >= 5; print(k, x)
    med = {c: {m: {k: round(float(np.median([v(d, c, k, m) for d in D])), 3) for k in D[0][c][m]} for m in ("intact", "reset")} for c in CONDS}
    json.dump(dict(tests=out, medians=med, files=[os.path.basename(f) for f in fs]), open(os.path.join(HERE, "trap_results.json"), "w"), indent=1)
    for c in med: print(c, med[c]["intact"], "| reset", {k: med[c]["reset"][k] for k in ("pre", "post", "switch_acc")})


if __name__ == "__main__":
    if sys.argv[1] == "dev":
        o = run(int(sys.argv[2]) if len(sys.argv) > 2 else 900, int(sys.argv[3]) if len(sys.argv) > 3 else 3000)
        for c, d in o.items(): print(c, d["sec"], {k: round(v, 3) for k, v in d["intact"].items()}, "| reset", {k: round(d["reset"][k], 3) for k in ("pre", "post", "switch_acc")}, flush=True)
        json.dump(o, open(os.path.join(HERE, f"dev_{sys.argv[2] if len(sys.argv) > 2 else 900}.json"), "w"), indent=1)
    elif sys.argv[1] == "confirm":
        json.dump(run(int(sys.argv[2])), open(os.path.join(HERE, f"confirm_{sys.argv[2]}.json"), "w"), indent=1)
    elif sys.argv[1] == "score": score()
