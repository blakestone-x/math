# A245212 at \(v_2=35\): all 1,174 fixed \(p=53\) supports

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed support class with \(n=2^{35}53^bq^cr^d\), distinct odd primes \(53<q<r\), and positive exponents. This combines the [separately replayed shard 13 pilot](v2-thirtyfive-fixed-p53-shard13.md) and exact replays of the other twelve disjoint shards from the [arithmetic catalog](v2-thirtyfive-fixed-p53-preflight.md). The catalog certifies the complete 1,174 supports in the [nominal partition](nominal-prime-upper-support.md). No \(p\le47\) selector was visited.

The [conditional ordered vertex proof](v2-thirtyfive-fixed-p67-preflight.md) and the [fixed-support axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) apply to this class. For each step choose the first position below cutoff, raising earlier floors in later branches. Every per-support first/second-window budget is recomputed only in the selected interval before any rays, against the unchanged packed support and slot list. The 34 analytic-only supports, including all four with a symbolic floor above 20,000, have zero first slots. Large symbolic floors never materialize powers at those exponents.

A solution on the remaining last-prime ray would satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\). Both coefficients cannot simultaneously vanish. With nonzero like-signed coefficients, the filter checks \(v\mid Z\), the only candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) and its necessary raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). A single ray in selector 1 passed those necessary filters. It failed **both** the original equality and the equivalent ray identity, whose Boolean results agreed. The code aborts on any witness or disagreement. All other rays were excluded earlier.

| Selector | Supports / analytic only | First slots / H-only cuts | Windows | Entered ray slots |
|---:|---:|---:|---:|---:|
| 1 | 176 / 0 | 6,416 / 117 | 11,186 | 235,895 |
| 2 | 52 / 0 | 4,516 / 54 | 7,370 | 294,471 |
| 3 | 42 / 0 | 3,633 / 0 | 6,370 | 293,262 |
| 4 | 38 / 0 | 2,865 / 0 | 4,883 | 292,817 |
| 5 | 44 / 0 | 2,796 / 0 | 4,335 | 295,796 |
| 6 | 63 / 0 | 3,497 / 0 | 4,094 | 297,275 |
| 7 | 176 / 12 | 6,935 / 11 | 2,854 | 111,125 |
| 8 | 128 / 3 | 5,610 / 75 | 9,533 | 298,275 |
| 9 | 100 / 2 | 4,994 / 56 | 8,510 | 296,750 |
| 10 | 123 / 5 | 5,167 / 69 | 8,905 | 299,945 |
| 11 | 128 / 3 | 5,728 / 62 | 9,908 | 296,272 |
| 12 | 89 / 6 | 4,738 / 48 | 8,202 | 295,738 |
| 13 (pilot) | 15 / 3 | 749 / 1 | 1,333 | 68,819 |
| **Union** | **1,174 / 34** | **57,644 / 493** | **87,483** | **3,376,440** |

| Selector | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit guard | \(Y\nmid Z\) | Failed original equalities | Maximum \(Z\) / power bits |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 109,532 | 125,184 | 45 | 143 | 990 | 1 | 1,205 / 5,116 |
| 2 | 136,747 | 156,176 | 16 | 203 | 1,329 | 0 | 1,665 / 8,437 |
| 3 | 100,806 | 189,762 | 18 | 270 | 2,406 | 0 | 1,916 / 8,826 |
| 4 | 67,254 | 222,074 | 5 | 401 | 3,083 | 0 | 2,250 / 8,736 |
| 5 | 43,392 | 248,509 | 5 | 746 | 3,144 | 0 | 2,279 / 11,771 |
| 6 | 34,445 | 258,473 | 1 | 772 | 3,584 | 0 | 2,486 / 12,884 |
| 7 | 31,843 | 77,748 | 5 | 685 | 844 | 0 | 2,538 / 13,770 |
| 8 | 121,809 | 174,187 | 29 | 313 | 1,937 | 0 | 2,000 / 10,001 |
| 9 | 123,901 | 170,798 | 25 | 317 | 1,709 | 0 | 1,968 / 8,993 |
| 10 | 129,769 | 168,022 | 19 | 316 | 1,819 | 0 | 1,892 / 8,455 |
| 11 | 132,399 | 161,841 | 17 | 283 | 1,732 | 0 | 1,828 / 8,867 |
| 12 | 136,606 | 157,075 | 19 | 254 | 1,784 | 0 | 1,771 / 6,989 |
| 13 (pilot) | 35,260 | 33,088 | 1 | 73 | 397 | 0 | 1,741 / 5,980 |
| **Union** | **1,203,763** | **2,142,937** | **205** | **4,776** | **24,758** | **1** | **2,538 / 13,770** |

The coefficient-zero rejection category was zero for all selectors. The remaining categories are exclusive and sum to every entered ray. Per-support observed output is hashed and the resulting deterministic digests and exact aggregate counts are asserted. One failed original equality is not counted as a witness.

## Replay

Place this checker alongside the immutable `v2-thirtyfive-fixed-p53-plan.json` (or both ordered fragments `.part1` and `.part2` with the same stem). Use consecutive processes:
```sh
set -e
for j in $(seq 1 12); do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p53_remainder.js "$j"
done
```
This checker accepts only selectors 1–12. Selector 13 uses its immutable independent pilot. Measured wall time for the twelve was 0.752–1.228 seconds each; measured peak RSS 66,308–69,244 KiB. The checker enforces per-support and per-selector work limits, coefficient and last-power size bounds, and 150 MiB RSS. Canonical source SHA-256 including final newline: `38ad48c54606739f39646f20792165b37105aedf8e630b1557dfb191683fb329`. Only literal outcome assertions were appended after execution, and this frozen source was syntax-checked.

With the 3,497 fixed supports already excluded for \(p\ge59\), this excludes all 4,671 fixed supports with \(p\ge53\). The 26,329 fixed supports with \(p\le47\), and the full \(v_2=35\) case, remain outside this certificate.
