# DRAFT pre-registration: prospective test of buffer coverage and adaptation in US banks

Status: **DRAFT, not frozen.** Nothing here counts as pre-registered until the owner approves it, the file is
renamed without `DRAFT`, set read-only (`chmod 444`), and its SHA-256 is recorded with a public timestamp.

## Why prospective
Every bank failure from 2001 to 2026 has already been read by the November test (`analysis/real_banks/`). A new
hypothesis tested on those failures would not be clean. This test therefore scores only failures that have not
happened yet: FDIC failures with FAILDATE from 2026-10-01 to 2029-09-30.

## Prediction (from `IntegratedGrow.unified`, `deficit_fails`, `sparse_fails`)
The theorems say that a system whose reserve covers the worst-case shift survives without detection. A system whose
reserve does not cover the shift survives only if it detects the shift and changes course. Under the mapping below:
- **P1.** Among *uncovered* banks, adapters fail less often than non-adapters.
- **P2.** Among *covered* banks, adapting makes no difference, and the failure rate is low.
- **P0 (sanity check, not evidence).** Uncovered banks fail more often than covered banks.

Prior evidence against P1: in the November test, the brake gain was associated with failure in an inverted U, not
the predicted pattern (B1). That result is disclosed here and is part of why P1 is a real risk.

## Data and mapping (inputs only; no outcome data used)
- FDIC quarterly financials up to report date 2026-06-30 (`real_banks/data/financials.csv.gz`, already on disk).
- Sample: banks with a 2026-06-30 report, ASSET > 0, and at least 12 valid quarters ending there.
- Buffer X = EQ/ASSET − 0.02 at 2026-06-30.
- Stressed loss s = 2 × the bank's largest 4-quarter sum of net charge-offs divided by assets, over all its quarters
  since 2001.
- Covered: X ≥ s. Uncovered: X < s.
- Adaptation b = −slope of next-quarter log net-loan growth on the charge-off rate, over the last 12 quarters (as in
  the November test). An adapter has b above the median among uncovered banks.

## Outcome and tests
- Failure: CERT appears in the FDIC failures list with FAILDATE 2026-10-01 to 2029-09-30.
- P1: one-sided Fisher exact test, failure rate of uncovered non-adapters > uncovered adapters, p < 0.05.
- P2: among covered banks, two-sided Fisher p ≥ 0.05 by adapter status **and** a failure rate below 1%.
- P0: one-sided Fisher, uncovered > covered, p < 0.05.
- **Power rule:** if fewer than 10 failures occur in the window, the result is reported as underpowered. In that
  case the window is extended, one year at a time, up to 2031-09-30. No other changes are allowed.

## Before freezing
1. The owner reviews the mapping (especially the factor 2 in s and the 1% bound in P2).
2. The script computes covered/uncovered and adapter status from the 2026-06-30 inputs, and saves the bank lists
   with a hash. No failure data after 2026-09-30 is downloaded before the lists are hashed.
3. The pre-registration and the hashed lists get a public timestamp (for example a Zenodo deposit).

A pass would support this one mapped prediction in one economic system. It would not show that the framework
describes economic systems in general.
