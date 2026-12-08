# A245212 \(v_2=35\): exact fixed \(p=37\), blocks 9–24

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs on the **4,096 fixed supports in absolute rows \([2048,6144)\)** of the [frozen ordered \(p=37\) catalog](v2-thirtyfive-fixed-p37-preflight.md), with three positive exponents on \(37<q<r\). These are precisely blocks 9–24; every one of their 156 disjoint terminal shards completed. The [earlier exact proof of blocks 1–8](v2-thirtyfive-fixed-p37-tranche01.md) is unchanged; none of its terminal selectors was repeated.

The [conditional vertices](v2-thirtyfive-fixed-p67-preflight.md), [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md), and \(p=37\) preflight justify the first-below-cap partitions, including the analytic-only treatment of high symbolic floors, and raising earlier floors in later branches. The checker verifies the immutable canonical block digest, ordered support identities and exact shard geometry, then recomputes every local bound only in the selected interval before entering any terminal loop. Ninety-eight supports were analytic-only.

For the final prime \(v\), with \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\), and \(B\ge2\), the equation implies \((vY-1)Z=(v-1)BYT'\). The preflight excludes both coefficients being zero. With nonzero like signs, first require \(v\mid Z\), then the unique \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) above its necessary floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). For any ray passing all gates, the code forms both integer defects and verifies the ray defect is exactly \((v-1)^2\) times the original equation's defect, aborting for a witness or disagreement. A failed final comparison would emit coordinates and both defect hashes. No candidate reached that comparison in this tranche.

| Block | Shards | Analytic only | First slots / H-only cuts | Windows | Ray slots | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit bound | \(Y\nmid Z\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 9 | 10 | 10 | 22,953/104 | 28,584 | 2,720,026 | 519,589 | 2,109,042 | 181 | 33,604 | 57,610 |
| 10 | 11 | 4 | 27,304/55 | 34,327 | 3,187,871 | 711,757 | 2,384,004 | 146 | 33,191 | 58,773 |
| 11 | 8 | 2 | 25,863/153 | 36,111 | 2,324,416 | 695,592 | 1,584,539 | 221 | 9,446 | 34,618 |
| 12 | 8 | 8 | 22,742/157 | 30,671 | 2,303,316 | 634,261 | 1,623,716 | 72 | 20,423 | 24,844 |
| 13 | 10 | 7 | 23,330/112 | 29,826 | 2,697,715 | 562,221 | 2,069,861 | 134 | 23,013 | 42,486 |
| 14 | 11 | 6 | 25,753/87 | 32,281 | 2,945,989 | 646,535 | 2,196,438 | 199 | 36,292 | 66,525 |
| 15 | 11 | 0 | 27,407/91 | 35,328 | 3,047,356 | 703,448 | 2,272,120 | 109 | 25,856 | 45,823 |
| 16 | 9 | 6 | 25,315/125 | 34,415 | 2,449,241 | 677,078 | 1,724,895 | 149 | 11,444 | 35,675 |
| 17 | 9 | 10 | 24,003/143 | 32,606 | 2,363,702 | 706,084 | 1,609,730 | 124 | 17,880 | 29,884 |
| 18 | 9 | 7 | 24,059/136 | 31,782 | 2,577,688 | 650,695 | 1,840,425 | 106 | 35,486 | 50,976 |
| 19 | 10 | 5 | 24,253/140 | 31,990 | 2,755,957 | 673,038 | 1,993,711 | 122 | 32,642 | 56,444 |
| 20 | 10 | 5 | 24,623/109 | 31,398 | 2,704,180 | 596,272 | 2,027,973 | 88 | 29,676 | 50,171 |
| 21 | 10 | 8 | 25,218/106 | 32,163 | 2,788,266 | 636,870 | 2,058,452 | 125 | 33,018 | 59,801 |
| 22 | 10 | 7 | 25,675/99 | 32,893 | 2,850,252 | 668,835 | 2,120,268 | 109 | 21,509 | 39,531 |
| 23 | 10 | 6 | 25,919/104 | 33,491 | 2,865,528 | 688,111 | 2,084,653 | 221 | 34,539 | 58,004 |
| 24 | 10 | 7 | 25,773/107 | 33,455 | 2,830,218 | 688,056 | 2,058,293 | 147 | 29,546 | 54,176 |
| **Union** | **156** | **98** | **400,190/1,828** | **521,321** | **43,411,721** | **10,458,442** | **31,758,120** | **2,253** | **427,565** | **765,341** |

Every block contains 256 supports. One-zero coefficient rejects and final equality tests were both zero, so the displayed categories entirely account for all ray slots. Largest observed \(Z\)/last-power bit lengths were 5,803/42,226. Peak materialized ordinary-local, auxiliary pair-certificate and last-prime exponents were 8,289, 348 and 4,428 respectively; hard guard 20,000 including the multiplication by the base. The predeclared maximum-slot stress test 13/1 completed all 300,000 slots, peak RSS 86,412 KiB, observed \(Z\)/power 3,429/12,513 bits.

## Replay and immutable outputs

Place `verify_v2_thirtyfive_fixed_p37_tranche02.js` and the immutable `verify_v2_thirtyfive_fixed_p37_preflight.js` next to the driver:
```sh
bash verify_v2_thirtyfive_fixed_p37_tranche02_replay.sh
```
The driver verifies and reuses existing exact block files in its own directory or `P37_BLOCK_DIR`, otherwise regenerates each selected block once under the 20-second arithmetic cap. It passes one packed block to each consecutive terminal process. It accepts no arguments; the checker itself accepts just block 9–24 and a valid local selector. All 156 actual terminal runs were separate, with 45-second timeouts, 64 MiB old heap and hard peak 150 MiB RSS. Observed runs took 0.162–2.585 seconds each, with 65,476–93,004 KiB peak RSS. The final source adds only literal observed counters, per-support digests, maximum-exponent receipts and empty comparison arrays; source and driver both passed syntax checks.

The compact `v2-thirtyfive-fixed-p37-tranche02-results.json` defines the receipt columns and pins the four deterministic sections `v2-thirtyfive-fixed-p37-tranche02-section09-12.json` through `...section21-24.json`. Each row has the selected interval, plan and result digests, exclusive counts, exponent peaks and receipt array. SHA-256 including final newline:
- Exact source: `59956db31dfc5ef2a68b2f033e27eb69f6f90f4221bfa47413017ee27b444913`.
- Guarded sequential shell driver: `5c060137027fd1d4314c5ae1e57a02169808e775d750f42b151479723249e181`.
- Compact aggregate manifest: `29b08fd01242d13cdca3cf8ff71ac562ba42f98427c65a70765b92f27a8d9ff6`.
- Blocks 9–12: `9fdc772b3a71f8f1ec438455a7c4cedec23b7b2bf5c30073f9d6b6374bb9f798`.
- Blocks 13–16: `83a0f19a93bae27518c03bd9bcb6e3233ce89e2d8810312e601ee7eb0e1e92d2`.
- Blocks 17–20: `cdaf502680e5e42566ceec9340fe87b19e487e5c09054b7e7920cfe9af72db7d`.
- Blocks 21–24: `9e5a46fd32b3f8badf45e6d3201245d0bf99c5cb399cd5414642fcca13a0456b`.

With the already excluded blocks 1–8, the cumulative \(p=37\) exclusion covers the first 6,144 supports (137 analytic-only), through absolute row 6,143, and 63,382,999 exact visited slots. The remaining **9,759 fixed \(p=37\) supports** in blocks 25–63 were not terminally evaluated here. This is not a full \(v_2=35\) result.

## Independent replay

The root independently replayed all 156 guarded selectors, then compared every row with the four pinned result sections. All exact intervals, counters, hashes, maximum exponents and empty equality receipts matched. Root peak RSS was 93,592 KiB.
