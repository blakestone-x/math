#!/usr/bin/env bash
set -euo pipefail
for args in "13 12" "14 12" "15 10" "16 9" "17 7" "18 5" "19 3" "20 1"; do
  read -r b end <<< "$args"
  for k in $(seq "$end"); do
    cat "original-block$b.ndjson" "block$b-manifest.ndjson" |
      timeout -k 1 45 node --max-old-space-size=64 ../p43-q263-remainder/model-export.js owners "$b" "$k" > "owner-$b-$k.ndjson"
    timeout -k 1 45 python3 valuation-band-13-20.py "$b" "$k" owner-pins-13-20.ndjson < "owner-$b-$k.ndjson"
  done
done
