# DEVLOG banks
- 2026-11-28 21:47 PREREG frozen (7de1cdc5…), before any financial data was downloaded.
- fetch_fdic.py: 102 quarters 2001Q1–2026Q2, 710,692 bank-quarter rows; failures.json 4,117 records.
- Interpretations made while coding, not in the PREREG text:
  - the survivor window end is drawn from that bank's own report dates in 2004Q4–2022Q2;
  - lag correlations (L) and Watcher correlations need at least 6 valid pairs;
  - Δe for a uses the 9 points entry−8 … entry;
  - B4 drops ttd < 1 and non-positive X.
- 22:1x dev run 1: completed without code errors, so no code changes. Script frozen with the hash below before the
  confirm half was run.
0fd61f7b3880fc5aa63d447cfc55328a1cadfaafa1005aedd58abf5061b1b27a  bank_tests.py
c80f25a0bce59da7ce51dd6acde16c8348c0c192bd7f088c620ea52eedbcaba0  fetch_fdic.py
