# DEVLOG firms
- 2026-11-28 21:56 dev run 1 crashed: `cik` is an anonymised string "C<n>", not an integer. Fix: split on the integer n
  ("cik % 2" in the PREREG is read as n % 2). This is a code bug only; no outcome had been printed.
62b10411a9160556d932ccc2d5272bc31f5d23019c37ee37a78e7a293a91a344  firm_tests.py
- 21:58 dev ran; script frozen with the hash above before the confirm half.
