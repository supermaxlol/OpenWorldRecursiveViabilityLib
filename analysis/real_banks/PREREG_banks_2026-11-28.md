# Pre-registration: five-capacity predictions on US bank failures (2026-11-28)

Status: written before any FDIC financial data was downloaded. Only two things had been seen: the failure list's
size (4,117 records, 1934–2026) and the field names in a single 2009Q1 record for one surviving bank (CERT 628).
No failure rates, ratios or distributions had been looked at.

This is the project's first test on a **real system measured directly**. The agents are real banks, not simulated
ones. The mapping from model capacities to balance-sheet quantities is an assumption made here, and its weakness is
the main limit on what any result means. A pass supports the mapped prediction, not the theory as such. A fail
falsifies the prediction under this mapping. It does not say whether the mapping or the theory is at fault.

## Data
- FDIC BankFind API (`api.fdic.gov/banks`): `failures` (CERT, FAILDATE) and quarterly `financials` (REPDTE, ASSET,
  EQ, LNLSNET, NTLNLS, ELNATR).
- Window: 2001Q1–2026Q2 report dates. A bank-quarter is in the sample if ASSET > 0 and EQ is present.
- Failure: the CERT is in `failures` with FAILDATE in 2001-01-01 … 2026-09-30. The failure quarter is the last report
  date at or before FAILDATE.
- NTLNLS (net charge-offs) and ELNATR (provisions) are year-to-date. They are converted to quarterly values by
  differencing within a calendar year (Q1 = the YTD value). Rates are divided by the previous quarter's LNLSNET.

## Variables (the mapping)
- Equity ratio e_t = EQ/ASSET.
- Skin (buffer) X_t = e_t − 0.02. The 2% figure is the prompt-corrective-action "critically undercapitalised"
  tangible-equity line, used as the boundary.
- Disturbance size a_t = standard deviation of Δe over the previous 8 quarters.
- Loss shock c_t = quarterly net charge-offs / lagged net loans.
- Brake gain b = −slope of next-quarter log net-loan growth on c_t, estimated per bank by OLS over the 12 quarters of
  the bank's **assessment window** (defined below). At least 10 valid quarters are needed.
- Brake delay L = the lag k ∈ {0, 1, 2, 3} that maximises −corr(c_t, loan growth_{t+1+k}) in the same window. "Delayed"
  means L ≥ 2.
- Watcher (loss recognition) w = corr(provision rate_t, charge-off rate_{t+1}) in the same window, where the provision
  rate is quarterly ELNATR / lagged net loans. A timely Watcher is one with w ≥ the sample median.

**Assessment window.** For a failed bank, the 12 quarters ending 4 quarters before the failure quarter, so that the
last year's mechanical collapse is excluded. For a surviving bank, one window is drawn per bank: the 12 quarters ending
at a uniformly random report date between 2004Q4 and 2022Q2. The seed is fixed per CERT
(`numpy.random.default_rng(CERT)`). The outcome is failure within 16 quarters after the window's end; for survivors,
"no failure" is counted only if the bank is observed or merged rather than failed. A surviving bank that leaves the
data without failing (merger or charter change) within the 16 quarters is kept and counted as no failure. This is
recorded as a known bias.

**Stress episode** (for B4). The first quarter at or after 2001Q1 with e_t < 0.06 and the 8 previous quarters
present. ttd = the number of quarters from that quarter to the failure quarter. X and a are measured at the entry
quarter.

## Split
- Dev = banks with CERT % 2 == 0. Confirm = CERT % 2 == 1.
- Dev is used only to fix code bugs and to check that each test runs. The analysis script is hashed after dev and
  before the confirm half is computed. Every change made during dev goes in `DEVLOG_banks.md`.
- **The hypotheses, thresholds and test statistics below do not change after this file is frozen.**

## Hypotheses (confirm half; α = 0.05 one-sided unless stated)

| ID | Source in theory | Prediction under the mapping | Pass rule |
|---|---|---|---|
| B0 | Skin window (sanity check, not evidence) | Failure rate in the lowest tercile of e at window end > highest tercile | Fisher exact p < 0.05 |
| B1 | Brake window: too little and too much braking both diverge (`Brake.lean`, `BrakeViability`) | U-shape in b: the failure rate of the middle tercile of b is below both outer terciles | Both one-sided Fisher tests (middle vs low, middle vs high) p < 0.05 |
| B1c | same, with the Skin held fixed | U-shape survives when only the confirm banks with e at window end in the middle tercile of e are used | Same two Fisher tests, p < 0.10 each |
| B2 | Brake delay shrinks the stable window (`BrakeDelayExact`) | Delayed braking (L ≥ 2) has a higher failure rate than L ≤ 1 | Fisher p < 0.05 |
| B3a | A static Watcher delays death but cannot prevent it (`WatcherViability`) | Among banks entering a stress episode that later fail, timely Watchers (w ≥ median) take longer to fail | Mann–Whitney ttd(timely) > ttd(late), p < 0.05 |
| B3b | same ("cannot prevent") | Among all banks entering a stress episode, failure probability does not differ by Watcher | Two-sided Fisher p ≥ 0.05 **and** the absolute difference in failure rates < 0.10 |
| B4 | Time-to-death law ttd ∝ X²/a² (H4a) | Among failed banks with a stress episode, the OLS slope of log ttd on log(X²/a²) is positive and its 95% CI includes 1 | slope > 0 with p < 0.05 **and** 1 ∈ the 95% CI |

For B3a and B3b, w is computed over the 12 quarters ending at the stress-entry quarter, with at least 10 valid
quarters. The median is taken over the confirm banks that entered a stress episode.

## Reporting
- Every row is reported pass or fail, with counts and p-values, including the rows that fail.
- The result is labelled "real system, mapped capacities". No row is evidence about the Lean theorems themselves,
  which concern the models.
- Known limits:
  - survivorship and merger bias;
  - equity ratio rather than regulatory capital (the regulatory ratio is not available for all years);
  - the bank's response is not an experimental intervention, so the tests are observational;
  - the failure wave of 2009–2012 dominates the sample.
