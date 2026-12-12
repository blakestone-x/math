# A245212 at exact v₂=36: the positive-near pair (61,89) is excluded

There is no solution to `H(n)+σ(n)=2nτ(n)` with exact v₂ = 36 and exactly three distinct odd prime divisors whose first two odd primes are 61 and 89. The fixed p61 supports are not addressed.

## Finite support and exact test

This applies the [exact ordinary-positive and tail bounds](../a245212-v2-thirtysix-p71-q73-preflight.md) and the [positive-near affine window proof](../a245212-v2-thirtysix-p67-q79-positive-near-preflight.md) with fresh exact constants. In the exact H-product test the first doubled symmetric cap is 128, but caps 66 and 62 suffice. The arithmetic checker verifies the optimal total cap 128 for this criterion. The two disjoint prefix scopes are `b<66` or `b≥66, c<62`, yielding 126 prefixes. Every candidate last prime exceeds the fixed prefix's shifted exponent and bases, so it cannot divide the fixed dyadic prefix target. The arithmetic bounds check every mixed sign and required low-sigma and tail inequality with the new constants.

The affine constraints use the exact prefix factors `H,S,W`, shifted last exponent `D=d+1`, `g=D(W−H)−S`, and `N=(D−1)H+S`. A solution requires `g>0`, `N>96g` (last prime at least 97), and, on a finite negative branch, `N≤R·g`. Their exact intersection clips the integer window endpoints without candidate evaluation. This reduces the frozen partition from 686,990 to 686,266 prospective slots over 7,902 nonempty columns. The largest certified last-base and power sizes are 36 and 7,272 bits. Exact candidate recovery and both signed final equalities follow the already audited [terminal identity](../p71-q73-terminal/README.md).

| Necessary rejection | Slots |
|---|---:|
| Proper small divisor of the recovered last base | 602,229 |
| Last base does not divide the exact residual coefficient | 84,008 |
| Last power does not divide that coefficient though the base does | 28 |
| Both signed equality residuals nonzero | 1 |
| **Total** | **686,266** |

The sole exact equality candidate is `2^36·61^34·89^99·3203`. Both signed integer residuals are negative, and their ratio is exactly (3203-1) squared. The literal values are preserved in the receipt. No candidate survives. The 14 exact selectors partition the full column stream, and an independent Python implementation using direct weighted divisor sums reproduces every ray digest.

## Replay

```sh
timeout -k 1 45 node --max-old-space-size=64 preflight.js > full.json
timeout -k 1 45 node --max-old-space-size=64 emit-columns.js > rebuilt.json
cmp full.json rebuilt.json
mkdir -p terminal-receipts
for j in $(seq 1 14); do
  timeout -k 1 45 node --max-old-space-size=64 terminal.js "$j" > "terminal-receipts/$j.ndjson"
done
for j in $(seq 1 14); do cat "terminal-receipts/$j.ndjson"; done > fresh.ndjson
cmp fresh.ndjson terminal-receipts.ndjson
timeout -k 1 45 python3 audit.py
```

The exact columns digest is `1a434ede73feb8d0372bd2b00cd7ef2338af8de8de49ab4c6ee0ff8b067d9fb1`; terminal manifest SHA-256 is `14f42a7a8d8fe2b8706ea79fa6a3d802a3b6f668aa4e57e28d1af19e61efc8e3`. The large column file is proof-generated, not checked in.
