# Reproduce the four isolated pilot scopes

The two negative pilots are the fixed support $(47,179,3163)$ and the negative-near support $(47,173,8647)$. Their exact remainder [packet](../p47-negative-complete/README.md) deliberately omits original ordinals 405 and 1036. The authentic input blocks retained here prove their owner scopes contain respectively four and three slots. Each slot fails necessary last-power divisibility, independently already below a materialized lower bound $47^{700}$. Direct independent divisor sums reproduce the four forced shifted exponent values 5,705,772, 277,370, 142,644, 96,236 and the three 820,763, 261,630, 156,010; the largest coefficient bit length is 3,267, below the 3,889-bit lower power. The [ordinary-positive packet](../p47-ordinary-complete/README.md) independently includes the ordinary q53 pilot scope, so it is not excluded from the overall census.

Selector 1, which is omitted by each positive-near complement, contains 11 slots for q163 and 127 for q167. The exact pilot rejects them either by a proper factor or by the signed coefficient congruence. A separate explicit divisor-sum check evaluates both original and scaled residuals on all 138 recovered integers and finds no equality. Its two signed streams are archived by digest in the independent receipt, and the exact cutoff inputs are included.

```sh
set -eu
node --max-old-space-size=64 fixed-near-pilot.js exact 47,179,3163 < fixed-pilot-block6.json
node --max-old-space-size=64 fixed-near-pilot.js exact 47,173,8647 < negative173-pilot-block13.json
python3 pilot-audit.py fixed
python3 pilot-audit.py negative173
node --max-old-space-size=64 positive-near-pilot-ready.js exact 163 23406cac48513a09a3b745b0ff87d26efa30620e5c7707e92ab3f8b9228d7223 < q163-pilot-owners.csv
node --max-old-space-size=64 positive-near-pilot-ready.js exact 167 7d9d6523f0648fe894a79222c1f708303a70acb7f7222c6ca5ce9ddcac4df71c < q167-pilot-owners.csv
python3 positive-near-pilot-audit.py 163 '[]' < q163-pilot-owners.csv
python3 positive-near-pilot-audit.py 167 '[]' < q167-pilot-owners.csv
```

A fresh run reproduced all four exact pilot digests and the stable independent receipt fields.
