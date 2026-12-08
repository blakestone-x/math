# Exact v₂ = 36 and three odd primes: least odd prime at most 53

**Theorem.** If $H(n)+\sigma(n)=2n\tau(n)$, where $H(n)=\sum_{d\mid n}d\tau(d)$, and $v_2(n)=36$ with exactly three distinct odd prime divisors, then its least odd prime is at most **53**.

[Batch 366](../../notes/Fathom-proof-batch-2026-12-08-366utc.md) gives least odd prime at most 59. For least odd prime 59, all [1,284 fixed supports](../p59-fixed-terminal/README.md) and [seven ordinary-positive pairs](../p59-ordinary-positive/README.md) are excluded. The only remaining case is $n=2^{36}59^b97^c r^d$ with prime $r>97$ and positive exponents. This packet excludes the entire pair. Since 53 is the preceding prime, the conclusion follows. No claim is made for all smaller primes.

The [arithmetic preflight](../p59-q97-preflight/README.md) proves a cover by 932 disjoint prefixes with 93,473,680 retained slots and incorporates the exceptional last-prime divisibility argument. The [first prefix](../p59-q97-pilot/README.md) accounts for ten slots, and the [next thirteen](../p59-q97-grouped/README.md) account for 10,833. The [authenticated complement](../p59-q97-complement/README.md) physically excludes those prefixes and supplies 346,807 owner columns and 93,462,837 slots across all 625 disjoint selectors. A separate Python packer verified all column bounds and their placement before terminal checking.

Within a column, maximal affine intervals have a single recovered last base $r=\lceil N/g\rceil$. The checker verifies complete non-overlapping interval ownership. A proper small factor or a nonzero remainder of $P+Q$ modulo $r$ excludes an entire interval. On the remaining slots, the exact bit and valuation bounds from the nonzero numerator $Z$ eliminate every candidate except those reaching signed equality. The [three pilot blocks](../p59-q97-complement/pilots.md) also have a separate scalar direct-equation check of their entire 302,320-slot scope.

| Exact rejection gate | All pair slots |
|:---|---:|
| Proper small factor | 74,044,929 |
| Nonzero remainder modulo the recovered base | 19,426,927 |
| Numerator too small for last power | 99 |
| Last exponent above the exact valuation | 1,706 |
| Nonzero signed residual | 19 |
| **Total** | **93,473,680** |

The committed manifest gives every exact selector receipt hash in order. The [independent arithmetic audit](final-audit-expected.json) includes both values of the signed residual for all 19 candidates that reached equality. The audit recomputes the original weighted local divisor sums from the prime powers directly, checks the multiplier $(r-1)^2$, and verifies that every original residual is nonzero. All slots are therefore excluded.

The archived worker parsed the final catalogue field as at most eight digits, but the certified negative-prefix cap can take nine digits in selectors 175–178. The included parser changes only that field, checks its published maximum 294,757,782, and independently reconstructs it per prefix. All other formats, resource guards, and mathematical tests are unchanged. The patched worker gives the same canonical receipt on overlapping preflight scopes and replays all 625 selectors.

## Replay

```sh
set -eu
previous=../p59-q97-complement
timeout -k 1 45 node --max-old-space-size=32 --max-semi-space-size=4 "$previous/catalog.js" catalog > catalog.csv
timeout -k 1 45 python3 "$previous/packer.py" manifest < catalog.csv > selectors.ndjson
python3 runner-wide-R.py --catalog catalog.csv --manifest selectors.ndjson --worker worker-wide-R.js --out results --lo 1 --hi 625 --mode exact --exact-scope q97:1-625
python3 collect-all.py selectors.ndjson results > fresh.ndjson
cat closure-part-?.ndjson > expected.ndjson
cmp fresh.ndjson expected.ndjson
cmp final-audit.json final-audit-expected.json
```

Run disjoint authenticated subranges instead of the complete range if desired. Each process is independently capped; the runner retains immutable per-selector canonical receipts for resumption.
