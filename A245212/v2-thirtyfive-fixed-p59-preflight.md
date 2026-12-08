# A245212 \(v_2=35\): fixed \(p=59\) arithmetic-only catalog and allocation plan

This covers exactly 802 fixed negative-mixed supports \((59,q,r)\) from the [nominal-prime support partition](nominal-prime-upper-support.md). The [conditional ordered-prime vertex proof](v2-thirtyfive-fixed-p67-preflight.md) and the [fixed-support analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) justify both disjoint exponent-window cuts. The checker finds 23 supports with no first slots (analytic-only exclusions), and bounds the other supports by 34,098 first slots, 361 H-only first-slot cuts, 57,555 nonempty second windows and 1,842,589 prospective ray slots in total. It does not run terminal congruences or exponent equalities, does not enter any terminal ray loop, and does not enumerate the fixed supports of \(p=53\) or any lower first prime.

## Ordered exact support list and selectors

The adjacent file `v2-thirtyfive-fixed-p59-plan.json` contains the entire ordered support catalog and all per-support budgets:
```
[q,r,analyticallyEmpty,firstSlots,HonlyCuts,pairWindows,slotCeiling,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxAxisFloor,maxLocalHbits]
```
Its projection onto the ordered \([q,r]\) rows has canonical JSON SHA-256 `d4e70d643a6ad3eaf2e203f264fa346c57391626b489f41aa6865230edcae9ce`. The catalog is reconstructed using the exact nominal support inequalities and a prime sieve through 4,999. Greedily close each shard before adding the next support if it would exceed 176 supports, 12,000 nonempty second windows, or 300,000 slots. The resulting explicit half-open row intervals \([a,b)\) are disjoint and cover all 802 rows. The endpoint pairs refer to the ascending lexicographic \((q,r)\) order and may split a group with fixed \(q\). The plan stores each complete per-shard row digest as well.

| Selector | Row interval | Endpoints \((q,r)\) | Supports / analytic empty | First slots / H-only | Windows | Slot ceiling | Max slots per support | \(|Z|\) / power bits | Model / forecast RSS KiB | Forecast wall s |
|---:|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | `[0,138)` | `(97,101)`–`(97,967)` | 138 / 0 | 6062 / 59 | 10544 | 298876 | 7283 | 1649 / 16490 | 64868 / 97636 | 8.478 |
| 2 | `[138,280)` | `(97,971)`–`(101,599)` | 142 / 2 | 5630 / 47 | 8408 | 296581 | 6920 | 2108 / 23188 | 64900 / 97668 | 8.432 |
| 3 | `[280,402)` | `(101,601)`–`(103,569)` | 122 / 4 | 5329 / 49 | 8819 | 294398 | 7145 | 1959 / 19590 | 65488 / 98256 | 8.388 |
| 4 | `[402,541)` | `(103,571)`–`(109,271)` | 139 / 4 | 5258 / 64 | 8862 | 299577 | 7378 | 1890 / 18900 | 66348 / 99116 | 8.492 |
| 5 | `[541,667)` | `(109,277)`–`(127,271)` | 126 / 2 | 5587 / 72 | 9715 | 293494 | 7157 | 1809 / 18090 | 65824 / 98592 | 8.370 |
| 6 | `[667,788)` | `(127,277)`–`(163,179)` | 121 / 9 | 5531 / 68 | 9907 | 298978 | 7475 | 1793 / 16137 | 65644 / 98412 | 8.480 |
| 7 | `[788,802)` | `(163,181)`–`(179,181)` | 14 / 2 | 701 / 2 | 1300 | 60685 | 7554 | 1663 / 13304 | 50376 / 83144 | 3.714 |

The power bit bound is the shard's \(Z\) bit bound times the bit length of its largest prime, by the prior necessary candidate condition \(B-1<\operatorname{bitlength}|Z|\). The maximum across all support budgets is 2,108 bits for \(Z\), 23,188 for the prospective power, and 78/223 for the exclusive first/second exponent caps. The largest axis floor is 16,252; maximum single-axis prefix local \(H\) bit length reported by the first-slice arithmetic is 569.

## Arithmetic allocation model

Each modeled shard reconstructs every prescribed support budget, asserts the exact row digest, and retains the same window records and first-prefix \(H,S,D\) BigInts as a possible later execution. To model the later local-power cache, it merges the projected second-coordinate intervals by base and materializes only the local cache keys, never forming a two-coordinate coefficient or a ray equality. The maximum cache size was 8,463 entries (cap 10,000). The modeled wall measurement is an allocation experiment, not an executed terminal experiment. A 32 MiB margin is added to its measured RSS for the tentative forecast; the tentative time budget is 2.5 s plus 20 μs per prospective slot. Neither is a substitute for the hard guard during any separately authorized exact computation.

**Smallest proposed pilot: shard 7.** Its 14 supports (2 analytic-only) occupy rows \([788,802)\), endpoints \((163,181)\) and \((179,181)\), with 701 first slots, 2 H-only cuts, 1,300 windows, 60,685 prospective rays, maximum 7,554 per support, and 1,663/13,304 bit ceilings. It modeled at 0.168 s / 50,376 KiB peak RSS; empirical forecasts are 3.714 s / 83,144 KiB. If authorized, run separately at 45 seconds / 64 MiB old heap / 150 MiB measured RSS, hard-stopping at exact stage and per-support caps. No such run happened here.

## Replay these bounds only

```sh
set -e
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p59_preflight.js catalog > regenerated.json
cmp regenerated.json v2-thirtyfive-fixed-p59-plan.json
for j in 1 2 3 4 5 6 7; do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p59_preflight.js model "$j"
done
```

The final asserted catalog replay took 1.659 s. Model processes ran consecutively at 64 MiB old heap and 150 MiB measured RSS hard cap; observed wall was 0.168–0.345 s and peak RSS 50,376–66,348 KiB. Highest forecasts were 8.492 seconds and 99,116 KiB. SHA-256 including each final newline: source `c035bfce41ac5fc5ee2ec932deab0105bd5d34850cb23a103151c15562563e96`; plan `dd5afb0257fc9d88062cd22aaa4ed12a487b22ef46a4846c850e0f7eff56e9d9`.
