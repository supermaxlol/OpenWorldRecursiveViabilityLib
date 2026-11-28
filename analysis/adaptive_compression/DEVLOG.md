# Development log (nothing frozen)
- v1: crashed in the first dev run (axis error when averaging value estimates). Not a result. Reading it also showed that the initial 200-step search costs about 10 energy against a starting 3, so every searching agent would have starved.
- v2: axis fixed, starting energy 5, initial search 60 steps, trigger threshold -.03; added recovery (accuracy 0-20 and 60-120 steps after a change), share of time holding the relevant feature, tracked pairs, and bits about the next observation.
- v2 patch: the first attempt to apply it failed (wrong anchor, nothing written), so v1 crashed a second time.
- v2 dev run (seeds 100-101, 400 lanes each, `comp_dev.json`; printed survival at change rate 0 / .002 / .01 / .03):
  A 0/0/0/0; B .94/.31/.004/0; Bsearch0 .24/.09/.007/0; C .94/.74/.22/.005; Cmeta .57/.41/.06/0; Cblindrev 0/0/0/0; full 1.0/.98/.86/.37.
  Code rate is 1 bit for every agent. A keeps the most next-observation bits (2.119) and dies: by construction, since it keeps a feature with no bearing on value.
  Against the hypothesis: `full` (tracks all 9 features, never reorganises) beats C in every cell; Cmeta (changes learning rate) survives less than C in every cell, with nearly equal accuracy, because it pays for 3 learners.
  Unfair or uninformative as built: Arev only counts triggers, so it equals A; Cblindrev can't eat during its first search either, so it dies before any revision; accuracy and code measures include dead lanes; the .0015 upkeep was chosen by hand and decides the full-vs-C result.
  Next: let Cblindrev's first search be normal; sweep upkeep to find where C overtakes full (if it does); exclude dead lanes; then new dev seeds, PREREG, freeze, confirm. `confirm` currently runs unfrozen: don't use it yet. `score` is not implemented.
- The hypothesis's "capacity to improve its own learning process" is only Cmeta (choice among 3 fixed rates).
- v3 (before any freeze): fixed the items above. Arev dropped; Cblindrev's first search is normal; dead lanes excluded from accuracy and code measures; upkeep swept 0-.006 (a perfect full tracker's break-even upkeep is (.1-.04)/9 = .0067); Cmetafree and the misleading-signal world added. v2 dev output kept as `comp_dev_v2.json`. New dev seeds 200-201.
- v3 dev (seeds 200-201, `comp_dev.json`): `full` had survival >= C in every cell, including all upkeep values up to .006; Cmeta was far below C once upkeep was positive; Cmetafree beat C clearly only at lambda .01, upkeep 0 (.458 vs .340); misleading signal: B 0, C .476/.389, full .924/.910. Cblindrev matched B or fell below it in most cells.
- v4: added `late` upkeep cells and (lambda .005, upkeep .003), not run on dev; `score` added; then frozen.
