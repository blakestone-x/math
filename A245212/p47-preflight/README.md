# A245212, exact v₂ = 36: a candidate-free partition for least odd prime 47

This is a finite arithmetic reduction for the next least-prime case in the exact-$v_2=36$, three-odd-prime setting. **No terminal equality is checked by this packet.**

The [negative-side proof](fixed-preflight.md) exhausts the ordered prime supports with negative mixed limit. It certifies **2,301** fixed triples and a separate **1,238** triples in the negative-near $q=173$ strip; the latter's upper bound is exactly 10,455 on the last base. Their bounded arithmetic windows contain 5,255,684 and 3,976,103 prospective terminal slots respectively. An independent trial-prime Python census verifies both ordered support streams, the raw second-prime cutoff, and the doubled positive thresholds.

The [positive-side proof](positive-preflight.md) gives **22 ordinary positive pairs** and two positive-near pairs, at $q=163,167$. The 1,110 disjoint frozen-prefix bounds cover 443,781 ordinary prospective slots and 12,530,920 near slots. In exactly five negative-prefix subcases the older low-sigma condition is not assumed: an exact interpolated four-corner bound replaces it. The nonvanishing check for possible divisors of a frozen exponent also applies in the two-factor equation, so those opportunities are not excluded by an unproved coprimality assumption.

I independently regenerated all three complete manifests and reproduced the Python census. The published source guards actual power exponents separately from symbolic exponent estimates. This packet leaves every possible terminal case at least odd prime 47 open.

```sh
set -eu
timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js fixed
timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js negative173
timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js all
timeout -k 1 45 python3 independent-census.py
```

Compare canonical output with the supplied manifests after removing the machine-specific RSS and elapsed-time fields.
