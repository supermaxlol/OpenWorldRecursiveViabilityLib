# Results: time to death after loss of a capacity, Gallagher et al. 2020 (2026-11-29)

Label: real system, mapped capacities. Pre-registration `PREREG_depletion_2026-11-29.md` and `depletion_tests.py`
frozen (`FROZEN_depletion.sha256`, verified before the confirm run); data hash verified (`data/SHA256SUMS`).
Dev half run once, no bugs (`DEVLOG_depletion.md`). Time = hours for a knockout's reads to halve (primary trial);
larger = slower death.

## Confirm half (Skin 29, Watcher 13, Rest 241 genes)
| ID | Prediction | Medians (h) | p (one-sided) | Rank-biserial | Verdict |
|---|---|---|---|---|---|
| D1 | Skin dies slower than Rest | 4.96 vs 4.13 | 4.3e-5 | +0.45 | **PASS** |
| D2 | Skin dies slower than Watcher | 4.96 vs 6.18 | .98 | −0.41 | **FAIL (reversed)** |

Secondary trial: D1 4.84 vs 3.68, p 2e-4 (same); D2 4.84 vs 5.31, p .78 (same). Dev half: D1 p 4e-5 pass; D2 p
.18 fail. Both halves pooled: Skin 61, Watcher 23 genes; D1 p 1.4e-6; D2 fails. Reported only: Watcher
("General regulators") knockouts die slower than Rest (5.33 vs 4.06 h, pooled).

## Reading
- D1: envelope knockouts die later than the average essential knockout, as the model's failure-response table
  says for Skin. One envelope gene (`lnt`) was seen before freezing (disclosed); D1 holds in both halves and both
  trials. Rest is dominated by fast killers (ATP synthase 2.4 h, ribosomal proteins 2.9 h, NADH dehydrogenase,
  nucleotide and amino-acid synthesis, about 3.2 to 3.5 h), so D1 says "the barrier fails later than the
  energy and protein-making machinery". The model has no organ for the latter; the comparison is with unmapped
  genes, so the pass supports Skin's late position only, not the model's ordering.
- D2: the model puts the Watcher (median 154 steps) before Skin (190). In the bacterium the regulators die later
  than the envelope genes. The predicted order of the two mapped capacities is wrong.
- Brake, Memory and Spotlight could not be mapped, so the model's main failure-response claim (Brake loss kills
  fastest) is untested here.
- The paper's own explanation of depletion speed (protein stability and abundance, how much product is left after
  the gene is lost) fits the model's store view (`../real_crispri_hawkins/`), but abundance was not measured here,
  so that reading is not tested.

Data are not redistributed (no open licence stated); `fetch_data.sh` downloads and checks them.
