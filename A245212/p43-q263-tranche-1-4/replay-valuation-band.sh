#!/usr/bin/env bash
set -euo pipefail
# Run from this proof directory. The adjacent proof directories are in the same branch.
for b in 1 2 3 4; do
  for k in $(seq "$b"); do
    cat "original-block$b.ndjson" "block$b-manifest.ndjson" |
      timeout -k 1 45 node --max-old-space-size=64 ../p43-q263-remainder/model-export.js owners "$b" "$k" > "owner-$b-$k.ndjson"
    timeout -k 1 45 python3 valuation-band-1-4.py "$b" "$k" owner-pins-1-4.ndjson < "owner-$b-$k.ndjson"
  done
done
