#!/bin/sh
# Downloads Dataset S1 of Gallagher et al. 2020 into data/ and checks its hash.
set -e
cd "$(dirname "$0")"
mkdir -p data
curl -sSf -o data/pnas.2001507117.sd01.xlsx \
  https://ftp.ebi.ac.uk/pub/databases/biostudies/S-EPMC/459/S-EPMC7395459/Files/pnas.2001507117.sd01.xlsx
cd data && shasum -a 256 -c SHA256SUMS
