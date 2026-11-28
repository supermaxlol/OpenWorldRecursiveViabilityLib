# Dev log (generative_self). Nothing here is confirmatory.
- v1, seed 900, 600 updates, planner valued predicted intake: every lane died in every condition (survival 0.0), intact eats .15-.68 per 100 steps. The agent did not work, so ablations were uninterpretable. Kept as `dev_900_v1_failed.json`.
- Diagnostic, seed 900, 1200 updates (143 s): position error .21, displacement error .11 (size .44). The model predicts well; the planner's valuation was the weak part. v2 values predicted distance to food.
- v2 planner (seeds 901-902): agent works (intact eats 5-19 per 60 steps). H=1 is as good as H=6 in open space, so an inertia world was added (inert=.8) to give look-ahead a chance to matter.
