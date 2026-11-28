# Pre-registration: capacity predictions on E. coli genome-wide mutant fitness (2026-11-29)

Status: written before any value of `GeneFitness.fit` or `GeneFitness.t` was read. What had been seen before
writing:
- the table list and the schemas of `Organism`, `Experiment`, `Gene`, `GeneFitness`;
- for orgId `Keio` (E. coli BW25113, a pooled transposon-mutant library in the Fitness Browser; the orgId name
  is not the Keio deletion collection): the count of experiments per `expGroup` (carbon source 83, stress 55,
  nitrogen source 32, motility 7, sulfur source 4, lb 2), the number of protein-coding genes (4,146), and the
  number of protein-coding genes matching the Watcher (67) and Skin (131) keyword classes below.

Source: Fitness Browser database `feba.db` (Price et al. 2018, Nature 557:503, and later updates), figshare
34741677, CC BY 4.0. Checksums in `/Volumes/Backup/ecoli_fitness/SHA256SUMS`.

Label: **real system, mapped capacities.** The bacteria and measurements are real; the mapping from model
capacities to gene descriptions is an assumption made here. A fail falsifies the prediction under this mapping
only.

## Units and measures
- Genes: `Gene.orgId = 'Keio'`, `type = 1`, present in `GeneFitness` for the half's experiments.
- Experiments: `Experiment.orgId = 'Keio'`. Stress set S = `expGroup = 'stress'`. Nutrient set N =
  `expGroup IN ('carbon source', 'nitrogen source')`. Other groups are not used.
- Strong defect of gene g in experiment e: `fit < -1` and `t < -4`.
- Per gene: rS = share of experiments in S with a strong defect; rN = the same for N; d = rS − rN.

## Capacity classes (case-insensitive substring match on `Gene.desc`; frozen)
- Watcher (sensing): `sensor`, `two-component`, `histidine kinase`, `response regulator`.
- Skin (boundary/buffer): `outer membrane`, `lipopolysaccharide`, `LPS`, `peptidoglycan`, `efflux`.
- Biosynthesis (sanity class only): `biosynthesis`.
- Other: genes in none of the three classes. A gene in several classes counts in each.

## Split
- Dev = experiments with `num % 2 == 0`; confirm = `num % 2 == 1`. All rates are computed within one half.
- Dev is used only to fix bugs. `ecoli_tests.py` is hashed into `DEVLOG_ecoli.md` before the confirm half runs.
  Hypotheses and thresholds below are final.

## Hypotheses (confirm half; one-sided Mann–Whitney U, α = 0.05)

| ID | Source | Prediction | Pass rule |
|---|---|---|---|
| E0 | sanity check (known biology, not evidence) | Biosynthesis genes have lower d than Other | p < 0.05 |
| E1 | Skin buffers persistent disturbance (`SkinViability`) | Skin genes have higher d than Other | p < 0.05 |
| E2 | Watcher matters when the environment changes (`WatcherViability`) | Watcher genes have higher d than Other | p < 0.05 |
| E3 | A static Watcher delays but cannot prevent failure under persistent stress; a buffer can (`WatcherViability` vs `SkinViability`) | Skin genes have higher rS than Watcher genes | p < 0.05 |

Also reported, not tested: per-class medians and means of rS, rN, d, and the share of class genes with no strong
defect in any confirm experiment (capacities that are worst-case but not practically necessary in this assay set).

## Known limits
- Keyword mapping is crude; descriptions are annotations, not measured function.
- The stress group is dominated by antibiotics and metals, which act on the envelope, so E1 is close to known
  biology and is weak evidence for the theory specifically.
- Pooled competitive fitness over a few generations is not viability in the model sense.
- One organism, lab conditions; experiments share media and time-zero samples, so they are not independent.
- Gene knockouts intervene on genes, not on the mapped capacities.
