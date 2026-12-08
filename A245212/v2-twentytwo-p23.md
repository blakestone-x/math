# Dyadic exponent twenty-two: exact replay at resonant prime 23

**Theorem.** No \(4194304\cdot23^bq^cr^d\) with \(23<q<r\) distinct odd primes and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is the resonant class of the dyadic exponent \(22\), not the nonresonant complement.

The [adaptive proof](v2-twentytwo-p23-adaptive.md) starts with \(b\le889\) and leaves \(b\le134\), with 17,300 generated supports after the [new lifted ceiling](resonant-lifted-ceiling.md). Its positive and bounded-negative cases are disjoint. In the negative case the last prime is bounded already by the lifted normalized inequality, so there is no late branch and no unbounded last-prime scan.

* For a positive mixed gap, use the [ordinary mixed bound](v2-five-three-odd-prime.md), the mutual prime-ray divisor, and the [positive-prefix tail cut](v2-eighteen-other.md) when \(H_0>(q-1)\sigma_0\). Any exceptional prime \(r\mid2U_0\) must divide \(b+1\), since \(r>q>23\); the existing mixed routine retains this possibility. No exceptional fixed support is instantiated in the replay.
* In the negative gap, put \(R=\lfloor v/(v-u)\rfloor\) using the exact lifted numerator and denominator \(u/v\). Apply the [uniform last-two exponent bound](uniform-last-two.md) with this \(R\) and base \(q\). If \(r\mid2U_0\), then \(r\mid b+1\) but \(H_0/\sigma_0>b+1\ge r\). This makes both linear residual coefficients positive and the same nonvanishing bound applies. Mutual divisibility bounds both exponents when their minimum is below the logarithmic cutoff.
* Intersect the affine inequalities in \(D=d+1\) for \(q<r\le R\), jump over the entire [constant-ceiling run](v2-sixteen-p17.md), and recover the unique inverse exponent after modular screening. The [exact surrogate weights](surrogate-ceiling.md) preserve all affine endpoints and ceilings when replacing the large power \(q^c\); the actual cofactor is rebuilt only after a modular survivor. Any composite ceiling passing the filters is also allowed at the algebraic terminal test. None gives an equality.

Run [the exact checker](verify_v2_twentytwo_p23.js) with Node.js 18+ and one of the shard selectors `1`, `2`, `3`, `4`, `5`. Run the [adaptive checker](verify_v2_twentytwo_p23_adaptive.js) with no arguments. Exact prefix counts and all filter totals are asserted per shard. The redundant last endpoint at \(b=160\) checks all exceptional rows of the weaker original envelope; the stronger adaptive cutoff independently accounts for the entire initial domain up to \(b=889\).

| Shard | \(b\) range | Positive supports | Bounded negative supports | Positive pairs | Ceiling runs | Terminal tests |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 1–30 | 916 | 1,648 | 183,527 | 1,042,271 | 143 |
| 2 | 31–60 | 2,272 | 4,106 | 792,540 | 7,360,187 | 321 |
| 3 | 61–90 | 3,491 | 1,704 | 1,841,975 | 4,796,992 | 139 |
| 4 | 91–115 | 3,100 | 0 | 2,508,438 | 0 | 0 |
| 5 | 116–160 | 63 | 0 | 880,133 | 0 | 0 |
| **Total** | | **9,842** | **7,458** | **6,206,613** | **13,199,450** | **603** |

The bounded affine intervals contain 13,637,720 last-exponent values. There are 602 exact bounded inverse tests and one ordinary mixed equality test. All fail.
