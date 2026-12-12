# A245212 at \(v_2=35\): all 850 fixed intermediate supports

There is no solution to \(H(n)+\sigma(n)=2n\tau(n)\) for \(n=2^{35}p^bq^cr^d\) with \(p<q<r\) distinct odd primes and positive exponents, in the **fixed negative-mixed support class with \(p\in\{71,73,79\}\)**. The [intermediate arithmetic-only preflight](v2-thirtyfive-fixed-intermediate-preflight.md), using the [nominal support partition](nominal-prime-upper-support.md), fixes the exact 850 supports and the strict ordered-vertex proof. This remainder certifies only \(p=71,73\). The [separate \(p=79\) pilot](v2-thirtyfive-fixed-p79-pilot.md) is unchanged.

The [analytic exponent and terminal-ray proof](v2-thirtyfive-fixed-high-preflight.md) and the ordered-vertex preflight justify the same disjoint partitions: for each fixed support choose the first coordinate below its prescribed cap, raise each earlier coordinate's floor, and repeat after fixing that first exponent. The H-only test rejects entire first slots when already at or above target at both remaining floors. The 30 analytic-only supports have no first slots at all. Neither case enters a ray prematurely.

For each remaining second slot the last variable would satisfy \((vY-1)Z=(v-1)BYT'\), where \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\) and \(T'=36D'(v-1)-vH'\). As proved in the preflight, the two coefficients cannot both vanish. When they have equal signs and are nonzero, the necessary checks are \(v\mid Z\), the unique candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) satisfying the raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The checker evaluates both the original equality and the equivalent ray identity only if every check passes; no tested ray reached that step.

| \(p\) | Supports | Analytic only | First slots | H-only cuts | Second windows | Ray slots |
|---:|---:|---:|---:|---:|---:|---:|
| 71 | 390 | 9 | 14,809 | 193 | 26,275 | 738,712 |
| 73 | 318 | 13 | 11,656 | 163 | 20,941 | 557,763 |
| 79 (separate pilot) | 142 | 8 | 5,085 | 65 | 9,403 | 243,024 |
| **Union** | **850** | **30** | **31,550** | **421** | **56,619** | **1,539,499** |

| \(p\) | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit bound | \(Y\nmid Z\) | Terminal equalities | Max \(Z\) bits | Max \(Y\) bits |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 71 | 342,888 | 378,848 | 210 | 2,102 | 14,664 | 0 | 1,649 | 8,229 |
| 73 | 265,897 | 288,214 | 68 | 408 | 3,176 | 0 | 1,551 | 7,286 |
| 79 (separate pilot) | 121,563 | 120,239 | 14 | 121 | 1,087 | 0 | 1,351 | 6,150 |
| **Union** | **730,348** | **787,301** | **292** | **2,631** | **18,927** | **0** | **1,649** | **8,229** |

The zero-coefficient category was zero in all selectors, and the remaining rejection categories are exclusive. The companion checker prints the analytic-only support list for each selected prime. Its exact phase and per-support output digests are asserted in addition to aggregate counters.

Run in separate consecutive processes:
```sh
set -e
for p in 71 73; do
  timeout -k 1 45 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_intermediate_remainder.js "$p"
done
```
The \(p=79\) replay uses its own immutable script. The remainder checker accepts only 71 or 73. The only complete run took 2.215 s / 94,884 KiB peak RSS at 71 and 1.619 s / 90,428 KiB at 73. Hard guards include selector and per-support caps, 150 MiB measured RSS, coefficient bit bounds of 1,783 / 1,678, and last-power bit bounds of 17,830 / 16,780 respectively. Canonical source SHA-256 with final newline: `2d77119ef1e74a6a80dbdafe85ddb9b60b98bdd39437f190072a51163c3b10b4`. The final source only adds literal plan and result assertions after the successful run; it passed Node syntax checking.

Together with the [separate 126-support fixed high-band proof](v2-thirtyfive-fixed-high-remainder.md), this excludes all 976 fixed supports with \(p\ge71\). The 30,024 fixed supports with \(p\le67\) are outside these certificates; no full \(v_2=35\) claim follows.
