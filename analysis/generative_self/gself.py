"""Learned generative world-self model with planning. Usage: python gself.py dev SEED | confirm SEED | score
A GRU is trained only to predict the next observation from exploratory behaviour; it is never told the body
gain. A shooting planner imagines futures inside it. Parts are removed at test time only (no retraining)."""
import sys, os, json, time
import numpy as np, torch, torch.nn as nn
HERE = os.path.dirname(os.path.abspath(__file__)); torch.set_num_threads(1)
HID, N, T, RAD, L = 96, 192, 50, .6, 2.5
GAINS = torch.tensor([-1., 1.])         # actuator sign: the body parameter the agent must infer about itself
# obs = [rel food x,y (0 if occluded), visible flag, proprioception x,y (last displacement, noisy), last intake]


class World:
    """Agent moves by gain*a*STEP in the plane; food drifts; being within RAD of the food gives intake 1 and the
    food jumps. Energy falls by MET per step."""
    def __init__(s, n, g, drift, occl, bodyvar, inert=0.):
        s.n, s.g, s.drift, s.occl, s.bodyvar, s.inert = n, g, drift, occl, bodyvar, inert
        s.rel = s.u(2) * L; s.gain = GAINS[torch.randint(0, 2, (n,), generator=g)] if bodyvar else torch.ones(n)
        th = torch.rand(n, generator=g) * 6.283; s.vel = torch.stack([th.cos(), th.sin()], 1) * drift
        s.disp = torch.zeros(n, 2); s.intake = torch.zeros(n); s.E = torch.full((n,), 1.); s.alive = torch.ones(n); s.vis = torch.ones(n)

    def u(s, k): return 2 * torch.rand(s.n, k, generator=s.g) - 1

    def obs(s):
        rn = lambda k: torch.randn(s.n, k, generator=s.g)
        s.vis = (torch.rand(s.n, generator=s.g) >= s.occl).float()
        return torch.cat([(s.rel + .1 * rn(2)) * s.vis[:, None] / L, s.vis[:, None], (s.disp + .03 * rn(2)) / .6, s.intake[:, None]], 1)

    def step(s, a):
        n = a.norm(dim=1, keepdim=True).clamp(min=1.); a = a / n
        s.disp = s.inert * s.disp + (1 - s.inert) * s.gain[:, None] * a * .6 * (1 + .5 * (s.inert > 0)); s.rel = s.rel + s.vel - s.disp
        far = s.rel.abs() > L + 1; s.vel = torch.where(far, -s.vel.abs() * s.rel.sign(), s.vel)
        s.intake = (s.rel.norm(dim=1) < RAD).float(); e = s.intake[:, None] > 0
        s.rel = torch.where(e, s.u(2) * L, s.rel)
        s.E = torch.clamp(s.E - .05 + .4 * s.intake, max=2.); s.alive = s.alive * (s.E > 0).float()
        if s.bodyvar == 2: s.gain = torch.where(torch.rand(s.n, generator=s.g) < .05, -s.gain, s.gain)


class Model(nn.Module):
    def __init__(s):
        super().__init__(); s.g = nn.GRUCell(8, HID); s.out = nn.Sequential(nn.Linear(HID + 2, HID), nn.ReLU(), nn.Linear(HID, 5))

    def pred(s, h, a): return s.out(torch.cat([h, a], 1))      # next rel (2), displacement (2), intake logit


def train(seed, steps):
    torch.manual_seed(seed); g = torch.Generator().manual_seed(seed + 10 ** 6); m = Model(); opt = torch.optim.Adam(m.parameters(), 3e-3)
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt, steps, 3e-4)
    for k in range(steps):
        w = World(N, g, [0., .1, .2][k % 3], [0., .5, .8][(k // 3) % 3], 2, [0., .8][(k // 9) % 2]); h = torch.zeros(N, HID); a = torch.zeros(N, 2); loss = 0
        for t in range(T):
            x = w.obs(); h = m.g(torch.cat([x, a], 1), h)
            # exploratory behaviour: smoothed noise; half the lanes also move toward the food under a random sign guess
            guess = torch.where(torch.rand(N, 1, generator=g) < .5, 1., -1.); tow = guess * w.rel / w.rel.norm(dim=1, keepdim=True).clamp(min=.1)
            a = .6 * a + .8 * torch.randn(N, 2, generator=g); a = torch.where(torch.arange(N)[:, None] % 2 == 0, tow + .3 * torch.randn(N, 2, generator=g), a)
            a = a / a.norm(dim=1, keepdim=True).clamp(min=1.); p = m.pred(h, a); w.step(a); keep = 1 - w.intake
            nx = w.rel / L + .0333 * torch.randn(N, 2, generator=g); vis = (torch.rand(N, generator=g) >= w.occl).float()
            loss = loss + (((p[:, :2] - nx) ** 2).sum(1) * keep * vis).mean() * 10 + ((p[:, 2:4] - w.disp / .6) ** 2).sum(1).mean() + \
                nn.functional.binary_cross_entropy_with_logits(p[:, 4], w.intake)
        opt.zero_grad(); (loss / T).backward(); nn.utils.clip_grad_norm_(m.parameters(), 1.); opt.step(); sched.step()
    return m, float(loss) / T


@torch.no_grad()
def plan(m, h, g, H, K, value):
    n = h.shape[0]; th = torch.rand(n, K, generator=g) * 6.283; d = torch.stack([th.cos(), th.sin()], 2)
    th2 = th + .6 * torch.randn(n, K, generator=g); d2 = torch.stack([th2.cos(), th2.sin()], 2); hh = h[:, None].expand(n, K, HID).reshape(n * K, HID); tot = torch.zeros(n * K)
    for i in range(H):
        a = (d if i < (H + 1) // 2 else d2).reshape(n * K, 2); p = m.pred(hh, a); dist = (p[:, :2] * L).norm(dim=1)
        # value = predicted intake, discounted ("intake"), or the predicted *reading* of nearness ("near")
        tot = tot + (.95 ** i) * (-dist if value == "near" else -p[:, 2:4].norm(dim=1))
        x = torch.cat([torch.zeros(n * K, 3), p[:, 2:4], torch.zeros(n * K, 1)], 1); hh = m.g(torch.cat([x, a], 1), hh)
    b = tot.view(n, K).argmax(1); return d[torch.arange(n), b]


ABL = ("intact", "nocorrect", "noself", "noself_x", "nosim", "badvalue", "noact")


@torch.no_grad()
def live(m, seed, abl, drift, occl, body, inert=0., n=96, steps=60, H=6, K=32):
    g = torch.Generator().manual_seed(seed + 2 * 10 ** 6); gp = torch.Generator().manual_seed(seed + 3 * 10 ** 6)
    w = World(n, g, drift, occl, body, inert); h = torch.zeros(n, HID); a = torch.zeros(n, 2); eaten = torch.zeros(n)
    for t in range(steps):
        x = w.obs().clone()
        if abl == "nocorrect": x[:, :3] = 0                          # no exteroceptive correction
        if abl == "noself": x[:, 3:5] = 0                            # self signal silenced
        if abl == "noself_x": x[:, 3:5] = -x[:, 3:5]                 # self signal inverted (destabilised self-model)
        h = m.g(torch.cat([x, a], 1), h)
        a = plan(m, h, gp, 1 if abl == "nosim" else H, K, "still" if abl == "badvalue" else "near")
        if abl == "noact": a = torch.zeros(n, 2)
        w.step(a); eaten += w.intake
    return dict(surv=float(w.alive.mean()), eaten=float(eaten.mean()))


ENVS = dict(base=(0., 0., 0), drift=(.2, 0., 0), occl=(0., .8, 0), body=(0., 0., 2), driftoccl=(.2, .8, 0), inert=(0., 0., 0, .8), all=(.2, .8, 2))


def run(seed, steps=1200):
    t = time.time(); m, loss = train(seed, steps); o = dict(loss=loss, train_sec=round(time.time() - t, 1), env={})
    for e, c in ENVS.items(): o["env"][e] = {a: live(m, seed, a, *c) for a in ABL}
    o["sec"] = round(time.time() - t, 1); return o


def score():
    import glob
    fs = sorted(glob.glob(os.path.join(HERE, "confirm_*.json"))); D = [json.load(open(f))["env"] for f in fs]; n = len(D)
    e = lambda d, w, a, k="eaten": d[w][a][k]; rel = lambda d, w, a: e(d, w, a) / max(e(d, w, "intact"), 1e-9)
    T = dict(G1=lambda d: e(d, "base", "intact") >= 10 and e(d, "base", "intact", "surv") >= .9,
             G2=lambda d: rel(d, "base", "nocorrect") <= .2 and rel(d, "occl", "nocorrect") <= .2,
             G3=lambda d: rel(d, "base", "noself") <= .5 and rel(d, "body", "noself") < rel(d, "base", "noself"),
             G4=lambda d: e(d, "base", "nosim") >= .9 * e(d, "base", "intact") and e(d, "inert", "nosim") <= .9 * e(d, "inert", "intact"),
             G5=lambda d: all(rel(d, w, "badvalue") <= .1 for w in d),
             G6=lambda d: rel(d, "base", "noact") <= .1 and rel(d, "drift", "noact") > rel(d, "base", "noact"),
             G7=lambda d: e(d, "occl", "intact") <= .7 * e(d, "base", "intact"),
             G8=lambda d: e(d, "base", "noself_x") <= .5 * e(d, "base", "noself"),
             G9=lambda d: e(d, "all", "intact", "surv") < e(d, "base", "intact", "surv") and e(d, "all", "intact") < .5 * e(d, "base", "intact"))
    out = {k: dict(seeds=sum(bool(f(d)) for d in D), n=n, passed=sum(bool(f(d)) for d in D) >= 6) for k, f in T.items()}
    med = {w: {a: [round(float(np.median([e(d, w, a, k) for d in D])), 3) for k in ("eaten", "surv")] for a in ABL} for w in D[0]}
    json.dump(dict(tests=out, medians=med, files=[os.path.basename(f) for f in fs]), open(os.path.join(HERE, "gself_results.json"), "w"), indent=1)
    for k, v in out.items(): print(k, v)
    for w in med: print(w, med[w])


if __name__ == "__main__":
    if sys.argv[1] == "score": score(); sys.exit()
    s = int(sys.argv[2]); o = run(s, int(sys.argv[3]) if len(sys.argv) > 3 else 1200)
    json.dump(o, open(os.path.join(HERE, f"{sys.argv[1]}_{s}.json"), "w"), indent=1)
    if sys.argv[1] == "dev":
        print("loss", o["loss"], o["train_sec"], o["sec"])
        for e, d in o["env"].items(): print(e, {k: (round(v["eaten"], 2), round(v["surv"], 2)) for k, v in d.items()})
