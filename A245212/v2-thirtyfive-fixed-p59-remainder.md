# A245212 at \(v_2=35\): all 802 fixed \(p=59\) supports

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed support class with \(n=2^{35}59^bq^cr^d\), distinct odd primes \(59<q<r\), and positive exponents. This combines the [separately replayed shard 7 pilot](v2-thirtyfive-fixed-p59-shard7.md) with exact tests of the six other disjoint shards of the [arithmetic catalog](v2-thirtyfive-fixed-p59-preflight.md). The catalog contains the complete 802 supports under the [nominal support partition](nominal-prime-upper-support.md). No fixed \(p\le53\) selector was visited.

The [conditional ordered vertex argument](v2-thirtyfive-fixed-p67-preflight.md) extends the [fixed-support axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) to \(p=59\). At each partition choose the first position below its cutoff and raise earlier floors in the later branches. The checker asserts the immutable ordered support/slot list, recomputes every first- and second-window budget only in its selected interval before entering any ray, and preserves each exact support cap. The 23 analytic-only supports have no first slots.

The final variable would satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\). Both coefficients cannot vanish simultaneously. For nonzero like-signed coefficients, apply \(v\mid Z\), the single candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) respecting the possibly raised last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The original and ray equalities are compared only if all checks pass; no ray reached this step.

| Selector | Supports / analytic only | First slots / H-only cuts | Windows | Entered ray slots |
|---:|---:|---:|---:|---:|
| 1 | 138 / 0 | 6,062 / 59 | 10,544 | 298,876 |
| 2 | 142 / 2 | 5,630 / 47 | 8,408 | 296,581 |
| 3 | 122 / 4 | 5,329 / 49 | 8,819 | 294,398 |
| 4 | 139 / 4 | 5,258 / 64 | 8,862 | 299,577 |
| 5 | 126 / 2 | 5,587 / 72 | 9,715 | 293,494 |
| 6 | 121 / 9 | 5,531 / 68 | 9,907 | 298,978 |
| 7 (separate pilot) | 14 / 2 | 701 / 2 | 1,300 | 60,685 |
| **Union** | **802 / 23** | **34,098 / 361** | **57,555** | **1,842,589** |

| Selector | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit guard | \(Y\nmid Z\) | Equality tests | Maximum \(Z\) / power bits |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 130,860 | 166,194 | 28 | 203 | 1,591 | 0 | 1,627 / 7,353 |
| 2 | 101,258 | 192,845 | 18 | 355 | 2,105 | 0 | 2,013 / 11,326 |
| 3 | 121,491 | 170,839 | 18 | 264 | 1,786 | 0 | 1,881 / 9,468 |
| 4 | 125,411 | 172,014 | 18 | 294 | 1,840 | 0 | 1,820 / 8,589 |
| 5 | 130,984 | 160,734 | 12 | 203 | 1,561 | 0 | 1,756 / 7,743 |
| 6 | 140,831 | 156,457 | 20 | 213 | 1,457 | 0 | 1,636 / 6,513 |
| 7 (separate pilot) | 32,951 | 27,377 | 1 | 46 | 310 | 0 | 1,557 / 7,477 |
| **Union** | **783,786** | **1,046,460** | **115** | **1,578** | **10,650** | **0** | **2,013 / 11,326** |

The zero-coefficient rejection category was zero for all selectors. The categories are exclusive and sum to 1,842,589. Per-support observed counts enter a deterministic digest; all digests and exact aggregate counts are asserted.

## Replay

Place this checker adjacent to the unchanged `v2-thirtyfive-fixed-p59-plan.json`. Use consecutive processes:
```sh
set -e
for j in 1 2 3 4 5 6; do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p59_remainder.js "$j"
done
```
This checker accepts only 1–6; shard 7 uses its already frozen independent executable. Measured wall for the six was 0.788–1.318 seconds each, with measured peak RSS 67,140–70,372 KiB. It checked the exact per-support execution caps, per-selector coefficient and power sizes, and 150 MiB peak RSS. Source SHA-256 including final newline: `2e460aabe8280f4335761e8f0476610b6a69f18926b20a6bc348adf6df0d5a47`. After the observed execution, only the literal exact outcome assertions were appended; this source was syntax-checked.

Together with the 2,695 fixed supports already excluded for \(p\ge61\), this excludes all 3,497 fixed supports with \(p\ge59\). The 27,503 fixed \(p\le53\) supports and the full \(v_2=35\) case are outside this certificate.
