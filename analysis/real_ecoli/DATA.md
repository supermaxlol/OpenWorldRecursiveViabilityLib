# Data for the E. coli and RCH2 tests

Both tests read the Fitness Browser SQLite database `feba.db` (Price et al., Fitness Browser; figshare
article 34741677, CC BY 4.0), about 10 GB uncompressed. It is not included here. Download it from figshare,
decompress it, and run:

    python -I ecoli_tests.py /path/to/feba.db confirm ecoli_out.json
    python -I rch2_tests.py  /path/to/feba.db confirm rch2_out.json

The output file must not exist already. The `SHA256SUMS` path named in `PREREG_ecoli_2026-11-29.md` refers to
the author's local copy; that file is frozen and was left unchanged. Dependencies: Python 3.12, scipy (see
`../requirements.txt`).
