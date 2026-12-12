# A245212 at exact v₂=36: all five ordinary-positive p61 pairs are excluded

No solution of `H(n)+σ(n)=2nτ(n)` with exact `v₂(n)=36` and exactly three distinct odd prime divisors begins with (61,67), (61,71), (61,73), (61,79), or (61,83). This does not address the positive-near pair (61,89), the fixed p61 supports, or smaller first primes.

The [ordinary-positive proof](../a245212-v2-thirtysix-p71-q73-preflight.md) gives the exact mixed-gap and two-exponent bounds used here. The new arithmetic checker recomputes all constants. In particular, the prefix cap pairs (6,8), (8,9), (10,9), (14,16), (23,21) give exact disjoint covers: either the first exponent lies below its cap, or it meets its cap and the second lies below its cap. At any solution the H-product forbids both exponents meeting their caps. The same exact low-sigma tests, positive-tail inequalities and valuation-product bounds apply with the new constants. The last prime exceeds both prefix primes and the capped shifted prefix exponent, so it cannot divide the fixed target prefix.

| First two odd primes | Disjoint prefixes | Prospective slots |
|---|---:|---:|
| (61,67) | 12 | 5,458 |
| (61,71) | 15 | 7,001 |
| (61,73) | 17 | 9,315 |
| (61,79) | 28 | 22,764 |
| (61,83) | 42 | 51,290 |
| **Total** | **114** | **95,828** |

The [exact last-base recovery and signed residual identity](../p71-q73-terminal/README.md) supplies at most one possible last base for each slot. The rejection counts are 787 nonpositive gaps, 127 last bases below prime order, 82,068 proper small divisors, 12,845 failures of exact last-power divisibility, and one nonzero signed final residual. The final candidate is (2^{36}61^{24}79\cdot101). Its original residual is `−230434807053578252459663636363546266865421492614896578775`. The independently computed scaled residual equals exactly (100^2) times that value, so it is not a solution.

A second implementation reconstructs local divisor sums directly and reproduces all 114 exact ray digests, not just the aggregate counts.

## Replay

```sh
for q in 67 71 73 79 83; do
  timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js "$q" > "q$q-bounds-replay.ndjson"
  cmp "q$q-bounds-replay.ndjson" "q$q-bounds.ndjson"
  timeout -k 1 45 node --max-old-space-size=64 positive-terminal.js "$q" > "q$q-terminal-replay.ndjson"
  cmp "q$q-terminal-replay.ndjson" "q$q-terminal.ndjson"
done
timeout -k 1 45 python3 audit.py
```
