# A245212 at exact v₂=36: both ordinary-positive p67 pairs are excluded

No solution of `H(n)+σ(n)=2nτ(n)` with exact `v₂(n)=36` and exactly three distinct odd prime divisors has its first two odd primes equal to (67,71) or (67,73). This does not address the positive-near pair (67,79), the 1,033 fixed p67 supports, or a smaller first prime.

## Finite bound and exact check

The [ordinary-positive proof for (71,73)](../a245212-v2-thirtysix-p71-q73-preflight.md) gives the mixed-gap, valuation-product, two-exponent, and positive-tail bounds used here. The source independently recomputes every constant and sign with the new prime parameters. The cutoffs and comparisons use exact integers, not asymptotic estimates.

For (67,71) take the one-prime exponent bounds 14 and 17 in the upper H-product condition; for (67,73) use 18 and 21. In each pair the H-product already exceeds the target when both bounds are met, so every solution is in one of the disjoint prefix families: first exponent less than its cap, or first exponent at least its cap and second exponent less than its cap. The bounds-only checker verifies these exact tests, derives the two signed mixed windows, and checks all required low-sigma and positive-tail hypotheses. No exceptional last-prime divisor of a fixed prefix target can occur: the last prime exceeds both prefix primes, the normalized dyadic parameter, and the capped shifted prefix exponent. The least possible last primes are 73 and 79 respectively.

| First two odd primes | Prefixes | Slots | Nonpositive gap | Below last-prime order | Proper small divisor | Exact last-power divisibility obstruction |
|---|---:|---:|---:|---:|---:|---:|
| (67,71) | 29 | 23,582 | 141 | 5 | 20,221 | 3,215 |
| (67,73) | 37 | 38,435 | 138 | 43 | 33,121 | 5,133 |
| **Combined** | **66** | **62,017** | **279** | **48** | **53,342** | **8,348** |

Each slot has at most one last-base candidate by the exact recovery `r=ceil(N/g)` from [the pinned last-base analysis](../p71-q73-terminal/README.md). For a candidate not excluded by a proper small divisor, the same identity implies `r^d | ((r−1)Sp−Hp)`, with `Hp,Sp` the exact prefix factors. Every slot fails a necessary gate before either final equality comparison. The code implements both signed final forms and checks agreement if reached. The independent Python audit reconstructs the local divisor sums directly and reproduces every ray digest in all 66 prefixes.

## Reproduce

```sh
for q in 71 73; do
  timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js "$q" > "q$q-bounds-replay.ndjson"
  cmp "q$q-bounds-replay.ndjson" "q$q-bounds.ndjson"
  timeout -k 1 45 node --max-old-space-size=64 positive-terminal.js "$q" > "q$q-terminal-replay.ndjson"
  cmp "q$q-terminal-replay.ndjson" "q$q-terminal.ndjson"
done
timeout -k 1 45 python3 audit.py
```
