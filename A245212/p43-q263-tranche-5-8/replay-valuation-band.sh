#!/usr/bin/env bash
set -euo pipefail
for args in "5 5" "6 7" "7 9" "8 12"; do
  read -r b end <<< "$args"
  for k in $(seq "$end"); do
    cat "original-block$b.ndjson" "block$b-manifest.ndjson" |
      timeout -k 1 45 node --max-old-space-size=64 ../p43-q263-remainder/model-export.js owners "$b" "$k" > "owner-$b-$k.ndjson"
    timeout -k 1 45 python3 valuation-band-5-8.py "$b" "$k" owner-pins-5-8.ndjson < "owner-$b-$k.ndjson"
  done
done
