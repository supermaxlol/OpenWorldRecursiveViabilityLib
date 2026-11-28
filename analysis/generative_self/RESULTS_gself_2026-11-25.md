# Results: learned world-self model, planning and ablation

8 confirm seeds, scored by the frozen script. Hashes verified after the run (`FROZEN_gself.sha256`). Timestamps local only.
**Run history:** the background job was cut off when its session ended, after seed 7. Seed 8 had written no file and was
run later the same day with the same frozen script. Nothing was scored before all 8 files existed. (The first seven
seeds' raw files were on disk, unscored.) stderr for seeds 1-7 was discarded.

**8 of 9 predictions pass. G3 fails.** Thresholds came from dev seeds, so this is replication and not a high-risk test.

| ID | Seeds | Verdict | Finding |
|---|---|---|---|
| G1 | 8/8 | pass | The intact agent works: median 19.6 food per 60 steps, survival 1.0 |
| G2 | 8/8 | pass | No sensory correction: median .23 eaten, survival 0 (near-certain by construction) |
| G3 | 1/8 | **FAIL** | Silencing proprioception is crippling in base (0.1-16% of intact, 8/8), but the predicted extra cost when the body changes is absent: the body-world ratio was higher in 7 of 8 |
| G4 | 8/8 | pass | One-step planning is as good as six steps in base (ratio 1.05-1.08, i.e. slightly better); it costs 12-32% with inertia |
| G5 | 6/8 | pass, at the bar | Corrupted valuation (by construction; 2 seeds miss a cell) |
| G6 | 8/8 | pass | No action fails; drift lets a little food arrive (by construction) |
| G7 | 8/8 | pass | Occlusion leaves 44-46% of base intake |
| G8 | 7/8 | pass | An inverted self signal is worse than none. Both are near zero in several seeds, so the ratio is weak evidence there |
| G9 | 8/8 | pass | All disturbances together: median 5.0 eaten, survival .34 |

## What it means, and what it doesn't
- The self signal is needed to act, and by this measure the need is nearly absolute. The network was trained with it, so removing it is also a distribution shift. The run cannot separate "the self-model is necessary" from "this network never learned to do without that input".
- Look-ahead is not generally useful. In base, drift, occl, body, driftoccl and all, the one-step planner ate a little more (medians). Only inertia reversed it.
- `noself_x`, `nocorrect`, `badvalue` and `noact` remove or invert a needed input or objective, so they mostly check the code.
- One architecture, one small world, no uncertainty estimate, no online learning: the model is fixed at test time. "Revises its self-model when wrong" was not tested.
- Nothing here bears on felt experience, and no statement by an agent was used as a measure.

Development history (not confirmatory): v1 failed entirely, see `DEVLOG.md`.
