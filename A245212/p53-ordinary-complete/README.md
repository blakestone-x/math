# Exact elimination of the fourteen ordinary-positive pairs at least prime 53

For the exact $v_2(n)=36$ search with three distinct odd prime divisors, the [p53 support partition](fixed-preflight.md) leaves 1,260 fixed supports and 14 ordinary-positive second primes:
$59,61,67,71,73,79,83,89,97,101,103,107,109,113$. There is no near pair in this partition. **All fourteen ordinary-positive pairs are excluded here.** Only one of the 1,260 fixed supports has been tested by this packet; the remaining fixed supports are not excluded.

The [arithmetic bounds](ordinary-preflight.md) give 377 independent frozen prefixes and 12,948 affine owner columns. The catalog replays all 388,402 retained slots, including the earlier three-slot preliminary pilot. Its SHA authenticates the exact order and per-column bounds. For each column, use explicit local divisor sums to form $H,S,W$ from the first two odd prime powers and the factor $2^{36}$. At shifted last exponent $D=d+1$ the only possible base is the exact integer
$$
 r=\left\lceil\frac{dH+S}{D(W-H)-S}\right\rceil.
$$
The checker verifies the positive denominator, both ceiling inequalities and the prospective size caps before considering the base. If it has a proper factor among $2,3,5,7,11$, reject it. For every other recovered integer, sum the last local divisor contributions explicitly, and compute the original signed equality residual. This includes all possible prime bases; checking composite integers as well does not exclude any prime. No congruence or power valuation filter is used for this direct pass.

Of 388,402 slots, 307,468 have one of the verified proper factors. The remaining 80,934 all have nonzero exact signed residuals. The replay commits the ordered ray outcomes separately for each of the fourteen second primes. See [the exact receipt](independent-ordinary-all.ndjson) and [fixed and ordinary pilot scopes](pilot-and-remainder.md).

```sh
set -eu
timeout -k 1 45 node --max-old-space-size=64 catalog.js ordinary ordinary-preflight.js > ordinary.catalog
timeout -k 1 45 python3 selector-planner.py ordinary manifest < ordinary.catalog > ordinary-selectors.fresh
cmp ordinary-selectors.ndjson ordinary-selectors.fresh
timeout -k 1 45 python3 independent-ordinary-all.py ordinary.catalog > ordinary-all.fresh
cmp independent-ordinary-all.ndjson ordinary-all.fresh
```
