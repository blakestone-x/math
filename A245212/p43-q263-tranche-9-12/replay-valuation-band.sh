#!/usr/bin/env bash
set -euo pipefail
for args in "9 14" "10 16" "11 16" "12 14"; do
  read -r b end <<< "$args"
  for k in $(seq "$end"); do
    cat "original-block$b.ndjson" "block$b-manifest.ndjson" |
      timeout -k 1 45 node --max-old-space-size=64 ../p43-q263-remainder/model-export.js owners "$b" "$k" > "owner-$b-$k.ndjson"
    timeout -k 1 45 python3 valuation-band-9-12.py "$b" "$k" owner-pins-9-12.ndjson < "owner-$b-$k.ndjson"
  done
done
