# All 22 ordinary-positive second primes are excluded at least prime 47

This is a terminal exclusion in the exact $v_2(n)=36$ class with three distinct odd prime divisors and smallest odd prime 47. It covers only the **22 ordinary-positive pairs** in the [p47 partition](../p47-preflight/README.md). The fixed branch, the negative-near pair $q=173$ and the positive-near pairs $q=163,167$ remain outside this proof; there is no new overall least-prime cutoff.

The authenticated catalog exporter checks the complete [arithmetic source](../p47-preflight/positive-preflight.js) SHA and changes only emission, leaving the pinned internal per-prime profiles, ordered owner digests, affine endpoints and bit guards active. Its exact 15,128 columns contain 443,781 slots. In each possible slot the ceiling quotient recovers the only possible last integer base. The checker verifies positivity, both ceiling inequalities, prime ordering and bit limits. A proper factor among $2,3,5,7,11$ excludes 351,404 integers. For the remaining 92,377 slots the original equation is evaluated directly using explicit local divisor sums. Every signed residual is nonzero. No valuation or congruence rejection is used for this direct pass, and no probable-prime assumption is needed.

The exact digest for each ordinary pair includes every ordered ray, recovered integer and factor or signed residual. See [the direct receipts](ordinary-direct.ndjson).

```sh
set -eu
timeout -k 1 45 node --max-old-space-size=64 ordinary-catalog.js ../p47-preflight/positive-preflight.js > ordinary.catalog
timeout -k 1 45 python3 ordinary-direct.py ordinary.catalog > fresh.ndjson
cmp fresh.ndjson ordinary-direct.ndjson
```
