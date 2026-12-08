# A245212 at \(v_2=35\): exact fixed \(p=41\), shard 11 only

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs on the **176 fixed supports in \(p=41\) shard 11**, with positive exponents on all three odd primes. These are rows \([497,673)\) of the [arithmetically certified fixed \(p=41\) catalog](v2-thirtyfive-fixed-p41-preflight.md), with inclusive \((q,r)\) endpoints \((307,4073)\) and \((311,1039)\). No other \(p=41\) selector or \(p=37\) terminal work was done.

The checker verifies the full immutable packed plan and symbolic support list, then reconstructs the first and second windows only in this selected shard. The [conditional ordered vertex test](v2-thirtyfive-fixed-p67-preflight.md), [fixed-support exponent and ray proof](v2-thirtyfive-fixed-high-preflight.md), and \(p=41\) preflight justify the exact disjoint first-below-cap partitions. Earlier coordinates have their floors raised in later branches. Seven supports, all with \(q=307\), have no first slots and are analytic-only: \(r=4567,4583,4591,4597,4603,4621,4637\).

On the last-prime ray, a solution must satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\). The proof excludes simultaneous zero coefficients. Given nonzero coefficients of like sign, the exact necessary gates are \(v\mid Z\), the sole candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) meeting its raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). If a candidate passes those filters the checker compares the original integer equality and the ray identity, aborting on a witness or disagreement. No candidate reached that step.

| Quantity | Exact |
|---|---:|
| Supports / analytic only | 176 / 7 |
| First slots / H-only cuts | 5,819 / 87 |
| Nonempty second windows | 6,764 |
| Entered ray slots | 187,986 |
| Zero-coefficient rejects | 0 |
| Opposite signs | 81,289 |
| \(v\nmid Z\) | 104,907 |
| Below last floor | 16 |
| Exponent bit bound | 1,284 |
| \(Y\nmid Z\) | 490 |
| Final equality tests | 0 |
| Largest actual \(|Z|\) / power bit lengths | 3,388 / 17,546 |

The exclusive gate counts sum to all 187,986 slots. The exact per-support budgets are asserted, including the overall 4,544 slots per support ceiling and 3,629/47,177 coefficient/power bit ceilings. The actual local, auxiliary pair-proof and last-prime construction maxima were 6,840/318/3,276 exponents, respectively, under the enforced 20,000 actual power construction cap including multiplication by the base. Large symbolic floors in analytic-only supports do not cause a power at that exponent.

Place the checker adjacent to the canonical `v2-thirtyfive-fixed-p41-plan.json` or all six ordered fragments `.part1` through `.part6` with the same stem. Replay the one selector without arguments:
`timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p41_shard11.js`.

The actual terminal process took 1.018 seconds and 73,528 KiB peak RSS. Source SHA-256 including the final newline: `dd62293c1f2b3cb5e2fa170e8535cf65f5b78f45e84c6e8ee7a593497868627e`. Plan row digest `cdf93f70a2142aad3c82e6f521f3ea2adf7dd1db5b0feebf707e8e3365d16a1e`; ordered result digest `87c5cbf594c5fdd10de38619df9c2a1bb9922fb64e625881afb7e39dc0915ee5`. Only literal exact outcome and exponent peak assertions were appended after the observed successful run, and the frozen code was syntax-checked.

## Independent replay of final guards

The exact frozen final checker, including the final assertions, reproduced the result digest with 72,968 KiB measured peak RSS (1.049 s wall time).
