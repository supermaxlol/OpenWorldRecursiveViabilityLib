# Pre-registration: Brake predictions on US listed-firm bankruptcies (2026-11-28)

Status: written before any outcome label (`status_label`) was read or tabulated. What had been seen before writing:
- the header and first row of `american_bankruptcy_dataset.csv`. That file is **not used**: no additive accounting
  identity holds among its X1–X18 columns, and X14 = X17 in every row, so its column meanings cannot be recovered;
- the named files `dataset_paper/financial_{train,validation,test}.csv`, examined with outcomes dropped. This
  established: 6,190 rows, one per firm (cik); revenue − COGS = gross profit and EBITDA − D&A = EBIT in every row;
  prefixes 1_/2_/3_ are consecutive fiscal years; the change in retained earnings 1→2 tracks 2_net_income
  (corr 0.72 vs 0.34), so the order is 1 (oldest) < 2 < 3 (latest). The 2→3 retained-earnings check was
  inconclusive (corr 0.03), so this ordering is an assumption with one supporting check;
- the counts of rows per `fyear`.

Source: Lombardo et al. (2022), Future Internet 14(8):244; repository `sowide/bankruptcy_dataset`, CC-BY-4.0.
The label: failed = Chapter 7 or 11 filing in the year after the reported fiscal year.

The label is "real system, mapped capacities". Firms are real; the mapping is an assumption. A fail falsifies the
prediction under this mapping only.

## Variables
- Equity ratio e = (3_total_assets − 3_total_liabilities) / 3_total_assets.
- Δr12 = log(2_total_revenue / 1_total_revenue), Δr23 likewise for 2→3. Δo12 and Δo23 are the same for
  total_operating_expenses. Rows with a non-positive revenue or opex value in the years used are excluded from that
  test.
- Brake gain b = Δo23 / Δr23, defined only when Δr23 < −0.05 (revenue fell by more than about 5%).

## Split
- Dev = cik % 2 == 0, used to fix bugs only. Confirm = cik % 2 == 1. The script is hashed before the confirm half
  is run. Changes are logged in `DEVLOG_firms.md`. Hypotheses and thresholds below are final.

## Hypotheses (confirm half)

| ID | Source | Prediction | Pass rule |
|---|---|---|---|
| F0 | Skin window (sanity check only) | Failure rate in the lowest tercile of e > highest tercile | Fisher one-sided p < 0.05 |
| F1 | Brake window: too little and too much braking both diverge | Among firms with Δr23 < −0.05, the middle tercile of b has a lower failure rate than both outer terciles | Both one-sided Fisher tests p < 0.05 |
| F2 | Brake delay shrinks the stable window | Among firms with Δr12 < −0.05: "immediate" (Δo12 < 0) vs "delayed" (Δo12 ≥ 0 and Δo23 < 0). Delayed has the higher failure rate | Fisher one-sided p < 0.05 |

Terciles are computed on the confirm rows that enter each test. If a test has fewer than 10 failures in total,
it is reported as "underpowered" rather than pass or fail.

## Known limits
- survivor-heavy 2018 rows (2,336 of 6,190) mix the fiscal year with the outcome;
- one observation per firm, so firms that failed in early years are seen only once;
- annual data with three years of history allows only a crude Brake measure;
- observational, not intervention.
