"""Exploratory, after the confirm run: probe accuracy of UNTRAINED networks under the frozen test (trap.py imported, not edited)."""
import json, torch, trap
o = []
for s in range(1, 7):
    torch.manual_seed(s * 100 + 99); r = trap.test(trap.Net(), s, "stable", .25, 0)
    o.append({k: round(r[k], 3) for k in ("know", "know_forced", "act_gain_forced", "pre", "post")}); print(s, o[-1], flush=True)
json.dump(o, open("untrained_probe.json", "w"), indent=1)
