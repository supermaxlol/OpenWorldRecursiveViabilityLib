#!/bin/sh
# Download the two Hawkins et al. 2020 supplementary tables and check their hashes.
set -e
cd "$(dirname "$0")"
mkdir -p data
B=https://ftp.ebi.ac.uk/pub/databases/biostudies/S-EPMC/046/S-EPMC7704046/Files
for n in 4 6; do
  f=NIHMS1642568-supplement-$n.xlsx
  [ -e "data/$f" ] || curl -sf -o "data/$f" "$B/$f"
done
cd data && shasum -a 256 -c SHA256SUMS
