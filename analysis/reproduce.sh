#!/bin/sh
# Verify the frozen pre-registered files, then run the self-tests (fast) or every confirm run.
# Usage: sh reproduce.sh          # hash checks + self-tests (about a minute)
#        sh reproduce.sh real     # also re-run the real-system confirm tests on included data (a few minutes)
#        sh reproduce.sh full     # also re-run the confirm experiments below (about 26 h on a laptop,
#                                 # almost all of it the stochastic confirm; overwrites the committed
#                                 # *_confirm_* outputs with fresh ones)
# The sensing and emergence confirms are not run here (several hours each): see
# sensing/PREREG_sensing_2026-11-26.md and emergence/run_confirm.sh.
set -e
cd "$(dirname "$0")"
PY=${PYTHON:-python3}
echo "== frozen-file hashes"
for d in coupled_stochastic coevolution sensing emergence open_ended generative_self trap_learning \
         adaptive_compression access_battery real_banks real_firms real_ecoli real_yeast real_crispri \
         real_crispri_hawkins real_keio_growth real_keio_repressor real_depletion_speed; do
  (cd "$d" && grep -hE '^[0-9a-f]{64} ' FROZEN_*.sha256 | shasum -a 256 -c -)
done
echo "== real-system data hashes (files not redistributed are skipped; see each fetch_data.sh)"
for f in real_*/data/SHA256SUMS; do
  (cd "$(dirname "$f")" && while read -r h n; do
     if [ -e "$n" ]; then echo "$h  $n" | shasum -a 256 -c -
     elif [ -e "../$n" ]; then (cd .. && echo "$h  $n" | shasum -a 256 -c -)
     else echo "$n: not present (fetch script)"; fi
   done < SHA256SUMS)
done
echo "== self-tests"
$PY coupled_stochastic/stoch_sim.py selftest
$PY coevolution/coevo_sim.py selftest
if [ "$1" = "real" ] || [ "$1" = "full" ]; then
  echo "== real-system confirm runs (included data; compared byte for byte with the committed outputs)"
  T=$(mktemp -d)
  for spec in "real_crispri crispri_tests.py crispri_confirm.json" "real_keio_growth keio_cost_tests.py keio_cost_confirm.json" \
              "real_keio_repressor repressor_tests.py repressor_confirm.json" "real_yeast yeast_tests.py yeast_confirm.json"; do
    set -- $spec
    $PY -I "$1/$2" "$1/data" confirm "$T/$3" > /dev/null && cmp "$T/$3" "$1/$3" && echo "$1: identical"
  done
  for d in real_banks:bank real_firms:firm; do
    dir=${d%%:*}; s=${d##*:}
    cp -R "$dir" "$T/$dir" && chmod -R u+w "$T/$dir"
    (cd "$T/$dir" && $PY -I "${s}_tests.py" confirm > /dev/null) && cmp "$T/$dir/${s}_confirm.json" "$dir/${s}_confirm.json" && echo "$dir: identical"
  done
  if [ -e real_depletion_speed/data/pnas.2001507117.sd01.xlsx ]; then
    $PY -I real_depletion_speed/depletion_tests.py real_depletion_speed/data/pnas.2001507117.sd01.xlsx confirm "$T/d.json" > /dev/null \
      && cmp "$T/d.json" real_depletion_speed/depletion_confirm.json && echo "real_depletion_speed: identical"
  fi
  rm -rf "$T"
fi
if [ "$1" = "full" ]; then
  echo "== confirm runs"
  (cd coupled && $PY coupled_sim.py confirm && $PY coupled_ext.py confirm)
  (cd coupled_stochastic && $PY stoch_sim.py confirm && $PY analyze.py confirm && $PY indep_sim.py confirm)
  $PY fetch_fred.py && $PY run_real.py confirm
  (cd coevolution && $PY coevo_sim.py confirm && $PY coevo_analyze.py confirm)
fi
echo "OK"
