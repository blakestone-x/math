# A245212 at \(v_2=35\): all 923 fixed \(p=61\) supports

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed support class with \(n=2^{35}61^bq^cr^d\), distinct odd primes \(61<q<r\), and positive exponents. This note combines the [separately replayed shard 8 pilot](v2-thirtyfive-fixed-p61-shard8.md) with exact replays of the seven disjoint remaining shards of the [arithmetic catalog](v2-thirtyfive-fixed-p61-preflight.md). The catalog contains all 923 supports of this selector, certified by the [nominal support partition](nominal-prime-upper-support.md); no smaller first-prime selector is replayed.

The [conditional ordered vertex argument](v2-thirtyfive-fixed-p67-preflight.md) extends the [fixed-support axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) to \(p=61\). Each step chooses the first position below cap, raising earlier floors in later branches. The computation asserts the immutable complete packed support/slot list, recomputes every first- and second-window budget only for the selected shard before entering any ray, and preserves each exact support cap. The 22 analytic-only supports have no first slots.

The final variable would obey \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\). The preflight rules out both coefficients vanishing. For nonzero like-signed coefficients, apply the necessary conditions \(v\mid Z\), the sole candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) respecting the raised last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The original equality and the ray identity are compared if a candidate passes all tests. None did.

| Shard | Supports / analytic only | First slots / H-only cuts | Windows | Ray slots |
|---:|---:|---:|---:|---:|
| 1 | 174 / 0 | 6,921 / 151 | 11,925 | 281,995 |
| 2 | 44 / 0 | 3,784 / 18 | 6,629 | 299,016 |
| 3 | 51 / 0 | 3,104 / 0 | 5,187 | 295,332 |
| 4 | 176 / 6 | 6,637 / 14 | 5,311 | 222,444 |
| 5 | 126 / 2 | 5,684 / 57 | 9,636 | 297,404 |
| 6 | 138 / 3 | 5,612 / 63 | 9,723 | 299,347 |
| 7 | 146 / 5 | 5,681 / 66 | 10,127 | 293,348 |
| 8 (separate pilot) | 68 / 6 | 3,253 / 34 | 5,930 | 200,181 |
| **Union** | **923 / 22** | **40,676 / 403** | **64,468** | **2,189,067** |

| Shard | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit guard | \(Y\nmid Z\) | Equality tests | Max \(Z\) / power bits |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 132,180 | 148,449 | 31 | 187 | 1,148 | 0 | 1,327 / 7,668 |
| 2 | 120,725 | 176,226 | 22 | 233 | 1,810 | 0 | 1,796 / 7,224 |
| 3 | 57,818 | 234,231 | 16 | 385 | 2,882 | 0 | 1,953 / 10,095 |
| 4 | 48,437 | 171,716 | 4 | 474 | 1,813 | 0 | 2,180 / 10,391 |
| 5 | 125,073 | 170,443 | 27 | 215 | 1,646 | 0 | 1,798 / 8,633 |
| 6 | 132,131 | 165,127 | 28 | 259 | 1,802 | 0 | 1,720 / 8,104 |
| 7 | 138,075 | 153,340 | 30 | 247 | 1,656 | 0 | 1,668 / 7,713 |
| 8 (separate pilot) | 102,780 | 96,344 | 6 | 124 | 927 | 0 | 1,547 / 6,999 |
| **Union** | **857,219** | **1,315,876** | **164** | **2,124** | **13,684** | **0** | **2,180 / 10,391** |

All one-zero-category counts were zero. Rejection categories are exclusive and sum to all 2,189,067 slots. Each selected support's observed counts enter an order-sensitive digest, asserted alongside the exact aggregate counts and all phase limits.

## Replay

Place this checker next to the unchanged `v2-thirtyfive-fixed-p61-plan.json`, then run the seven selectors in separate consecutive processes:
```sh
set -e
for j in 1 2 3 4 5 6 7; do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p61_remainder.js "$j"
done
```
This checker accepts only selectors 1–7; keep the separate shard 8 source and replay unchanged. Measured wall for these seven was 0.771–1.078 seconds each; measured peak RSS was 66,268–74,456 KiB, within the hard 150 MiB bound. Source SHA-256 including its final newline: `6b30669fd20817c7d1bc19559f42efcf800cff70c71dba4afcf1ca0b5f0c0063`. The frozen version only adds the already observed exact outcome assertions after execution and was syntax-checked.

Together with the 1,772 fixed supports already handled for \(p\ge67\), this excludes all 2,695 fixed supports with \(p\ge61\). The 28,305 fixed \(p\le59\) supports and the full \(v_2=35\) case are outside this certificate.
