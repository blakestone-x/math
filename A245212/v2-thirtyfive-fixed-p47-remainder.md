# A245212 at \(v_2=35\): all 1,949 fixed \(p=47\) supports

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed support class with \(n=2^{35}47^bq^cr^d\), odd primes \(47<q<r\), and positive exponents. This combines the [separately replayed shard 23 pilot](v2-thirtyfive-fixed-p47-shard23.md) and exact replays of the other 22 disjoint shards of the [arithmetic catalog](v2-thirtyfive-fixed-p47-preflight.md). The catalog certifies the complete 1,949 supports in the [nominal partition](nominal-prime-upper-support.md). No \(p\le43\) selector was visited.

The [conditional ordered vertex proof](v2-thirtyfive-fixed-p67-preflight.md) and [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) apply to this class. For each step choose the first position below cutoff, raising earlier floors in later branches. The checker asserts the unchanged packed plan and recomputes every first- and second-window budget only in the selected interval before any rays, with exact per-support caps. The 49 analytic-only supports include all four with symbolic floor above 20,000; each has no first slots and no high local power is formed.

A solution on the remaining last-prime ray must satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\). The proof excludes simultaneous zero coefficients. With nonzero like-signed coefficients, apply \(v\mid Z\), the only candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) with its raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The code would compare both integer equalities if these necessary filters passed; none did.

| Selector | Supports / analytic only | First slots / H-only cuts | Windows | Entered ray slots |
|---:|---:|---:|---:|---:|
| 1 | 176 / 0 | 6,733 / 146 | 11,608 | 255,634 |
| 2 | 51 / 0 | 4,625 / 54 | 7,133 | 299,773 |
| 3 | 39 / 0 | 3,618 / 0 | 6,068 | 292,366 |
| 4 | 33 / 0 | 2,805 / 0 | 4,655 | 296,618 |
| 5 | 37 / 0 | 2,694 / 0 | 3,858 | 299,442 |
| 6 | 65 / 0 | 3,666 / 0 | 3,369 | 297,614 |
| 7 | 176 / 9 | 5,886 / 54 | 6,208 | 132,005 |
| 8 | 61 / 0 | 5,001 / 42 | 7,889 | 297,186 |
| 9 | 35 / 0 | 2,969 / 0 | 4,974 | 294,025 |
| 10 | 156 / 4 | 5,878 / 49 | 7,924 | 298,190 |
| 11 | 51 / 0 | 4,446 / 11 | 7,131 | 298,723 |
| 12 | 127 / 2 | 4,942 / 35 | 7,169 | 297,994 |
| 13 | 50 / 0 | 4,117 / 11 | 6,634 | 295,758 |
| 14 | 119 / 2 | 5,446 / 45 | 8,370 | 293,048 |
| 15 | 109 / 3 | 5,105 / 49 | 8,112 | 295,362 |
| 16 | 96 / 4 | 4,694 / 37 | 7,599 | 294,165 |
| 17 | 89 / 1 | 4,466 / 41 | 7,208 | 299,145 |
| 18 | 127 / 3 | 5,780 / 68 | 9,459 | 299,353 |
| 19 | 98 / 3 | 4,988 / 55 | 8,129 | 298,839 |
| 20 | 100 / 6 | 5,019 / 53 | 8,234 | 294,413 |
| 21 | 78 / 4 | 4,609 / 37 | 7,481 | 296,312 |
| 22 | 64 / 6 | 4,040 / 21 | 6,481 | 297,172 |
| 23 (pilot) | 12 / 2 | 584 / 1 | 827 | 54,533 |
| **Union** | **1,949 / 49** | **102,111 / 809** | **156,520** | **6,377,670** |

| Selector | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit guard | \(Y\nmid Z\) | Final equalities | Maximum \(Z\) / power bits |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 116,921 | 137,401 | 33 | 195 | 1,084 | 0 | 1,326 / 6,471 |
| 2 | 132,092 | 165,930 | 24 | 228 | 1,499 | 0 | 1,757 / 8,083 |
| 3 | 92,103 | 197,471 | 24 | 346 | 2,422 | 0 | 2,042 / 7,762 |
| 4 | 61,727 | 230,995 | 15 | 520 | 3,361 | 0 | 2,514 / 9,143 |
| 5 | 37,274 | 257,374 | 6 | 858 | 3,930 | 0 | 2,545 / 13,037 |
| 6 | 39,682 | 252,542 | 0 | 1,383 | 4,007 | 0 | 2,708 / 14,174 |
| 7 | 59,102 | 71,953 | 11 | 390 | 549 | 0 | 2,779 / 14,054 |
| 8 | 125,701 | 169,709 | 14 | 259 | 1,503 | 0 | 1,711 / 7,371 |
| 9 | 70,644 | 219,906 | 11 | 433 | 3,031 | 0 | 2,380 / 9,271 |
| 10 | 88,718 | 205,761 | 14 | 949 | 2,748 | 0 | 2,530 / 13,412 |
| 11 | 114,874 | 181,782 | 15 | 251 | 1,801 | 0 | 1,894 / 8,118 |
| 12 | 86,359 | 207,952 | 18 | 708 | 2,957 | 0 | 2,467 / 11,732 |
| 13 | 103,098 | 189,888 | 15 | 359 | 2,398 | 0 | 2,257 / 9,725 |
| 14 | 113,595 | 177,017 | 18 | 497 | 1,921 | 0 | 2,357 / 11,903 |
| 15 | 109,881 | 182,751 | 13 | 493 | 2,224 | 0 | 2,308 / 10,500 |
| 16 | 107,018 | 184,210 | 23 | 442 | 2,472 | 0 | 2,291 / 9,016 |
| 17 | 108,526 | 187,659 | 19 | 506 | 2,435 | 0 | 2,205 / 10,942 |
| 18 | 125,708 | 171,476 | 27 | 362 | 1,780 | 0 | 2,197 / 10,226 |
| 19 | 118,306 | 178,034 | 21 | 409 | 2,069 | 0 | 2,176 / 9,665 |
| 20 | 121,092 | 170,968 | 20 | 412 | 1,921 | 0 | 2,092 / 9,021 |
| 21 | 117,527 | 176,313 | 15 | 360 | 2,097 | 0 | 2,074 / 9,432 |
| 22 | 120,011 | 174,598 | 13 | 418 | 2,132 | 0 | 2,062 / 9,138 |
| 23 (pilot) | 25,752 | 28,095 | 4 | 205 | 477 | 0 | 2,050 / 9,466 |
| **Union** | **2,195,711** | **4,119,785** | **373** | **10,983** | **50,818** | **0** | **2,779 / 14,174** |

The zero-coefficient reject count was zero throughout. The other exclusive categories sum to all 6,377,670 entered rays. Ordered per-support exact output digests and aggregate counts are asserted.

## Replay

Place the checker alongside the immutable `v2-thirtyfive-fixed-p47-plan.json` (or both ordered `.part1` and `.part2` fragments with the same stem). Use consecutive processes:
```sh
set -e
for j in $(seq 1 22); do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p47_remainder.js "$j"
done
```
This checker accepts only selectors 1–22; selector 23 uses its immutable independent pilot. The 22 observed replays took 0.693–1.324 seconds each, peak RSS 65,828–73,944 KiB; exact per-support and per-selector caps plus 150 MiB peak RSS were guarded. Canonical source SHA-256 including final newline: `f17f4fdedd93b64bbe6b00bd9458dcd9f44d7d26cf1bd3e24ef566b37596564b`. The final source only appends assertions of the already observed exact outcomes and was syntax-checked.

With the preceding 4,671 fixed supports excluded for \(p\ge53\), this excludes all 6,620 fixed supports with \(p\ge47\). The remaining 24,380 fixed supports with \(p\le43\), and the full \(v_2=35\) case, are outside this certificate.
