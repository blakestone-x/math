# A245212 \(v_2=35\): fixed \(p=61\) arithmetic-only catalog and allocation plan

Scope: exactly the 923 fixed negative-mixed supports \((61,q,r)\) identified by the [nominal-prime support partition](nominal-prime-upper-support.md). The [conditional ordered-prime vertex proof](v2-thirtyfive-fixed-p67-preflight.md) covers this \(p\), and the [fixed-support analytic exponent and ray bounds](v2-thirtyfive-fixed-high-preflight.md) give exact axis floors and finite disjoint first- and second-window cuts. Nothing in this artifact imports a terminal exclusion from \(p=67\) to \(p=61\). It runs no last-prime ray loop, terminal congruence, or prime-power equality; it does not enumerate supports of \(p<61\).

There are **22 analytically empty supports** (their top cut supplies zero first slots). The arithmetic plan for the remaining supports has 40,676 first slots, 403 H-only first-slot cuts, 64,468 nonempty second windows and a total ceiling of 2,189,067 prospective ray slots. These are counts of windows and widths, not tested terminal candidates or support exclusions beyond the 22.

## Exact support list and disjoint selection

The packed adjacent file `v2-thirtyfive-fixed-p61-plan.json` stores every support and its precise arithmetic budget in ascending lexicographic \((q,r)\) order. It independently reconstructs from the fixed symbolic inequalities and the prime sieve through 4,999. The `rows` columns are
```
[q,r,analyticallyEmpty,firstSlots,HonlyCuts,pairWindows,slotCeiling,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxAxisFloor,maxLocalHbits]
```
The canonical JSON digest of the projected ordered \([q,r]\) rows is `b3e471dcecd92608e4cf476ed1215ac97831d8dfe014f477b5beae99c6cb3f5f`. Zero-based rows are partitioned greedily into consecutive half-open shards: before adding the next support, close the current shard if adding it would exceed 176 supports, 12,000 windows, or 300,000 slots. These intervals are disjoint and exhaustive by construction. Some \(q\) groups cross a shard boundary; the explicit \((q,r)\) bounds make it impossible to confuse this with a partition by \(q\) alone. The `summary` stores those immutable intervals, endpoint tuples, capacities and each shard's full row digest.

| Selector | Row interval | Inclusive endpoints \((q,r)\) | Supports / analytic empty | First slots / H-only cuts | Windows | Slot ceiling | Max slots per support | \(|Z|\) bits / projected power bits | Model / forecast RSS KiB | Forecast wall s |
|---:|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | `[0,174)` | `(89,97)`–`(89,1213)` | 174 / 0 | 6921 / 151 | 11925 | 281995 | 5596 | 1425 / 15675 | 65716 / 98484 | 8.140 |
| 2 | `[174,218)` | `(89,1217)`–`(89,1531)` | 44 / 0 | 3784 / 18 | 6629 | 299016 | 7312 | 1863 / 20493 | 63492 / 96260 | 8.481 |
| 3 | `[218,269)` | `(89,1543)`–`(89,1913)` | 51 / 0 | 3104 / 0 | 5187 | 295332 | 6639 | 1988 / 21868 | 61296 / 94064 | 8.407 |
| 4 | `[269,445)` | `(89,1931)`–`(97,359)` | 176 / 6 | 6637 / 14 | 5311 | 222444 | 4876 | 2312 / 27744 | 64364 / 97132 | 6.949 |
| 5 | `[445,571)` | `(97,367)`–`(101,449)` | 126 / 2 | 5684 / 57 | 9636 | 297404 | 7214 | 1884 / 18840 | 65960 / 98728 | 8.449 |
| 6 | `[571,709)` | `(101,457)`–`(107,373)` | 138 / 3 | 5612 / 63 | 9723 | 299347 | 7271 | 1792 / 17920 | 64664 / 97432 | 8.487 |
| 7 | `[709,855)` | `(107,379)`–`(131,223)` | 146 / 5 | 5681 / 66 | 10127 | 293348 | 7407 | 1723 / 15507 | 64452 / 97220 | 8.367 |
| 8 | `[855,923)` | `(131,227)`–`(167,173)` | 68 / 6 | 3253 / 34 | 5930 | 200181 | 7436 | 1709 / 13672 | 53752 / 86520 | 6.504 |

The power limit in a shard uses the necessary \(B-1<\operatorname{bitlength}|Z|\) and bounds the largest allowed \(v^{B-1}\) using the product of its \(Z\) bit bound and the bit length of its largest prime. Every per-support first and second exclusive cap is packed; globally they are no larger than 77 and 238. Maximum support prime is 2,917, global \(|Z|\) cap 2,312 bits and the largest endpoint floor is 19,448.

## Bounded resource model, not a production replay

Each allocation-model process reconstructs the selected shard and asserts its complete preflight row digest before modeling. It retains the exact number and shapes of future job records, including all first-prefix \(H,S,D\) BigInts; these are computed only from first-axis data. For memory, it merges the second-coordinate intervals by base into a bit mask, then fills the local prime-power cache for the distinct projected keys without evaluating any two-coordinate or ray equation. Thus it never loops across the 2,189,067 ray slots. Maximum modeled cache occupancy was 8,943 entries, under the 10,000 hard cache cap. A later production checker should reject on any per-support/per-shard count or bit-bound mismatch, and sample measured RSS during planning and execution.

Wall projections are provisional: 2.5 s base plus 20 microseconds per planned ray slot. The per-slot allowance is over six times that of the measured \(p=67\) run (5.874 s including overhead across 1,781,320 slots), not a theorem about \(p=61\). RSS forecasts add 32 MiB to allocation-model measurements for V8 variation and future transient terminal powers. These forecasts are not strict resource guarantees. Confirm the caps on any separately authorized replay, one Node process at a time, 45 seconds, 96 MiB heap, 150 MiB measured RSS. If starting with a pilot, shard 8 has the smallest predicted workload and RSS (200,181 slots and 5,930 windows); shard 4 has the largest prospective power bit bound and is a distinct useful stress case. Neither was executed as a terminal pilot.

## Replay these bounds only

```sh
set -e
timeout -k 1 20 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_p61_preflight.js catalog > regenerated.json
cmp regenerated.json v2-thirtyfive-fixed-p61-plan.json
for j in 1 2 3 4 5 6 7 8; do
  timeout -k 1 45 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_p61_preflight.js model "$j"
done
```

The canonical catalog measured 1.522 s; the models 0.229–0.704 s wall and 53,752–65,960 KiB peak RSS. The exact output digests, budget and allocation key counts are asserted. The script's only modes are catalog and model. SHA-256 with final newline: code `9b14c07aabb4fbe5b57bd25312dcd3ba9e4b153aca133ef1af1cde61a1f885cf`; packed plan `4325d38aea8a7d455c2e8be5f314ca9806c955c5f7c2190ffc7c39c86ee3954f`. See the checked table for exact scope rather than treating the modeled workload as a proof by enumeration.
