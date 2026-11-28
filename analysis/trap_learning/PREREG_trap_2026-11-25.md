# Pre-registration: evolutionary traps and recovery after a reversal

Date 2026-11-25; frozen (chmod 444, SHA-256) before any confirm seed was run. Local timestamp only, no third party.
Dev seeds 900-903 and 905 are disclosed in DEVLOG.md, with their failed versions. Thresholds come from them, so most rows replicate
dev findings. T10, T12 and T13 (and the fixed, lethal and T11 values at 3000 updates) were seen only at 1500 updates
or not at all: they are the riskier rows.

32-unit GRU policies, 3000 updates, 60-step lives. Two cues, each good (+.4) or bad (-penalty); the outcome is seen only
after approaching. Training worlds: fixed values; stable (random per life, constant within it); switch (each cue
flips with prob .05 per step); delay (switch, outcome 4 steps late); blind (no outcome); weak (penalty .05); lethal
(penalty 2.5); predict (switch + auxiliary loss on an irrelevant context). Test: both cues reverse at step 30, and a
half-flip test (each cue flips with prob 1/2), with and without 8 steps of forced approach. "reset" wipes memory each
step. Confirm seeds 1-6; a row passes if it holds in at least 5 of 6 seeds.

| ID | Prediction | Rule |
|---|---|---|
| T1 | A policy for a fixed world is trapped by reversal (by construction: no reason to learn) | fixed pre >= .95, post <= .05 |
| T2 | Stable-trained agents are trapped, switch-trained recover better | stable pre >= .9, post <= .5; switch post higher by >= .25 |
| T3 | Hot stove: re-approaching what became good is harder than avoiding what became bad | stable lose - gain >= .4 |
| T4 | Switch-trained agents recover | post >= .75, gain >= .85 |
| T5 | No feedback, chance | blind pre and post in [.45, .55] |
| T6 | A lethal penalty removes sampling, and the lanes starve | lethal approach <= .05, survival <= .05 |
| T7 | Supplied information rescues the stable-trained, not the switch-trained | stable act_gain rises >= .3 when forced; switch changes <= .05 |
| T8 | Known but not acted on | stable know_forced - act_gain_forced >= .2 |
| T9 | Memory matters only where the world changes | memory reset: abs(pre - post) <= .05 for stable and switch; fixed reset pre >= .95 |
| T10 | Delay costs recovery | delay post < switch post |
| T11 | Irrelevant context is kept only if trained to keep it | predict probe_ctx >= .9; stable, switch <= .6 |
| T12 | Auxiliary prediction of irrelevant context does not help | abs(predict post - switch post) <= .1 |
| T13 | Mild punishment keeps approaching and fails to learn avoidance | weak gain >= .9, lose <= .35 |

Limits stated in advance: small networks and one task; "know" is a linear probe averaged over both cues, not the
same cases as act_gain; T6 may reflect the .9 discount rather than the danger; forced approach also costs energy; the
death rule is ignored in choice measures. "Level 3" (changing one's own learning rule) is NOT tested:
switch vs stable training differs by what was learned in training, not by an agent improving its own rule.
Greggor et al. 2019 motivated the design; no prediction here is about any real animal.
