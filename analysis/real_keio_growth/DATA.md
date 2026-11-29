# Data: Keio knockout growth curves and UniProt classes

- Lao Z, Ying B-W. *Bacterial growth dynamics of 3,909 genetic variants.* figshare, version 2,
  doi 10.6084/m9.figshare.28342043.v2, CC BY 4.0. Paper: Lao and Ying, "Growth dynamics of 3,909 Escherichia coli
  single-gene knockouts in rich and minimal media", Scientific Data (2026), doi 10.1038/s41597-026-07075-9,
  PMC13153163. Files used: `Growth_parameters.xlsx` (K, r and validation indicators per curve),
  `Curves_knockouts_media.xlsx` (curve to JW ID, gene name, category, medium). `Bacterial_stocks.xlsx` is kept for
  completeness. md5 checked against the figshare API on download (2026-11-29). Unchanged except for file name.
- UniProt Consortium, UniProtKB (CC BY 4.0), downloaded 2026-11-29 from `rest.uniprot.org` with
  `query=proteome:UP000000625 AND keyword:<KW>`, fields accession, gene_names, keyword:
  `uniprot_KW-0028.tsv`, `KW-1005`, `KW-0975`, `KW-0145`, `KW-0805`, `KW-0961`. UniProt changes between releases;
  the frozen copies here are the ones used.

All files are in `data/`, read-only, with `data/SHA256SUMS`. Both sources are CC BY 4.0, so they are redistributed
here with attribution.
