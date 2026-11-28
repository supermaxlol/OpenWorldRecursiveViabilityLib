# Pre-registration: learned world-self model, planning and ablation

Date 2026-11-25; frozen (chmod 444, SHA-256) before confirm seeds 1-8 were run. Local timestamp only.
Dev seeds 900-902 (disclosed in DEVLOG.md) were used to make the agent work at all and to pick the
thresholds below, so this replicates dev findings on new seeds; it is not a high-risk prediction.

An agent in a plane must reach moving food. It sees the food through noise and occlusion, sees its own last
displacement (proprioception), and a body gain of +1 or -1 that is never shown and may flip (5% per step).
A 96-unit GRU is trained only to predict the next observation and intake from exploratory behaviour
(1200 updates). A shooting planner (32 candidates, 6 steps) picks the action whose imagined futures bring
food nearest. Ablations are made at test time with no retraining. 96 lanes, 60 steps, 7 worlds.

Ablations: nocorrect (no exteroceptive input), noself (proprioception silenced), noself_x (inverted),
nosim (horizon 1), badvalue (prefers not moving), noact (acts zero).
"eaten" = mean food per lane in 60 steps. A prediction passes if it holds in >= 6 of 8 seeds.

| ID | Prediction | Rule |
|---|---|---|
| G1 | The intact agent works | base: eaten >= 10, survival >= .9 |
| G2 | Without sensory correction it does not | nocorrect <= .2 of intact, in base and occl |
| G3 | Without a self signal it fails, and worse when the body changes | noself/intact <= .5 in base; lower in body than base |
| G4 | Look-ahead matters only where it should | nosim >= .9 of intact in base; <= .9 in inert |
| G5 | Corrupted valuation removes competence | badvalue <= .1 of intact in all 7 worlds |
| G6 | Action is needed, less so when food comes to you | noact <= .1 of intact in base; ratio higher in drift |
| G7 | Occlusion costs the intact agent | occl eaten <= .7 of base |
| G8 | An inverted self signal is worse than none | noself_x <= .5 of noself, base |
| G9 | Combined drift, occlusion and body change are hard | all: survival below base, eaten < .5 of base |

G2, G5 and G6 are close to certain by construction (no input, wrong objective, no action) and mostly check
the code. G3, G4, G7 and G8 can fail. Functional results only: nothing here bears on felt experience.
