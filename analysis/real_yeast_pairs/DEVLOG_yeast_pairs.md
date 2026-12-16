# DEVLOG: yeast pair test

- 2026-12-10T04:57:55Z: `PREREG_DRAFT_yeast_pairs.md` frozen as written, on the owner's instruction
  (chmod 444, SHA-256 in `FROZEN_yeast_pairs.sha256`). Its "Status: DRAFT" line is kept unchanged;
  the hash file is the freeze record. `LIT_REVIEW_redundancy.md` frozen at the same time.
  No interaction data existed on disk at freeze.
- 2026-12-10: Data File S1 downloaded and hashed (`data/SHA256SUMS`). Only the header line of each
  SGA file was read. Columns match the prereg's expected fields: strain IDs, allele names,
  Arraytype/Temp, ε, P-value, query SMF, array SMF, DMF, DMF sd. Open mapping detail, to fix before
  any value is read: ORF = Strain ID text before the first "_" (to confirm against the xlsx).
- 2026-12-10: strain-ID check (ID columns only, no values read). 9,043 distinct strain IDs across
  ExE, ExN, NxN. All begin with a standard systematic ORF name followed by "_". One ID does not have
  exactly one "_" (see scratch strains list); the rule "ORF = text before the first _" still applies.
  ExN Arraytype/Temp values: DMA26, DMA30, TSA26, TSA30 (same pair at two temperatures is handled by
  the prereg's smallest-p dedupe). GO slim mapping includes CPX- complex rows, which are not ORFs and
  never match a strain ORF. Analysis script not yet written.
