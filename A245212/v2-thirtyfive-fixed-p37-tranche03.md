# A245212 at \(v_2=35\): exact fixed \(p=37\), blocks 25–44

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs on the **5,120 fixed supports in absolute rows \([6144,11264)\)** of the [frozen ordered \(p=37\) catalog](v2-thirtyfive-fixed-p37-preflight.md), with the three odd-prime exponents positive. These are precisely blocks 25–44, in 204 disjoint terminal shards. The earlier proofs of [blocks 1–8](v2-thirtyfive-fixed-p37-tranche01.md) and [blocks 9–24](v2-thirtyfive-fixed-p37-tranche02.md) are unchanged. No other terminal block was run here.

The [conditional vertex test](v2-thirtyfive-fixed-p67-preflight.md), [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md), and the frozen \(p=37\) preflight justify the exact partitions, including the no-power retirement of high symbolic floors. A shard checker verifies its canonical immutable block hash, support order and shard boundaries, and recomputes all exact per-support budgets only for the selected row interval. The first-below-cap partitions raise earlier floors in later branches. The 165 analytic-only supports have no first windows.

With \(v\) the final prime, \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\), and \(B\ge2\), the equation implies \((vY-1)Z=(v-1)BYT'\). The proof excludes simultaneous zero coefficients. For nonzero matching signs, apply \(v\mid Z\), the sole \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) respecting its raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). For any ray passing all such gates, the checker forms both integer defects and verifies the cleared ray defect is exactly \((v-1)^2\) times the original equation's defect; it stops on a witness or a discrepancy and otherwise records the failed-comparison coordinates and exact defect digests. No candidate reached that comparison in this tranche.

| Block | Shards | Analytic only | First slots / H-only cuts | Windows | Ray slots | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit bound | \(Y\nmid Z\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 25 | 10 | 0 | 26,236/120 | 34,292 | 2,840,068 | 702,773 | 2,074,617 | 128 | 22,008 | 40,542 |
| 26 | 10 | 8 | 25,748/119 | 33,647 | 2,771,000 | 670,048 | 2,037,913 | 97 | 22,057 | 40,885 |
| 27 | 10 | 6 | 25,129/104 | 32,556 | 2,713,155 | 679,137 | 1,967,536 | 102 | 23,568 | 42,812 |
| 28 | 10 | 13 | 24,803/107 | 32,165 | 2,670,472 | 648,059 | 1,956,373 | 87 | 22,496 | 43,457 |
| 29 | 9 | 11 | 24,861/117 | 32,325 | 2,634,308 | 644,573 | 1,917,745 | 161 | 26,618 | 45,211 |
| 30 | 10 | 7 | 25,318/109 | 33,103 | 2,672,712 | 665,959 | 1,924,979 | 173 | 29,136 | 52,465 |
| 31 | 10 | 6 | 25,665/121 | 33,900 | 2,692,814 | 704,024 | 1,922,256 | 160 | 23,045 | 43,329 |
| 32 | 10 | 6 | 26,688/108 | 34,946 | 2,782,800 | 732,008 | 1,965,608 | 150 | 29,605 | 55,429 |
| 33 | 10 | 8 | 26,904/97 | 34,256 | 2,840,219 | 698,908 | 2,082,657 | 84 | 19,829 | 38,741 |
| 34 | 11 | 7 | 26,562/89 | 33,328 | 3,096,077 | 654,230 | 2,361,036 | 107 | 25,450 | 55,254 |
| 35 | 10 | 13 | 24,250/86 | 30,440 | 2,834,693 | 690,305 | 2,038,601 | 176 | 42,972 | 62,639 |
| 36 | 9 | 6 | 25,634/135 | 34,218 | 2,651,583 | 727,903 | 1,860,693 | 147 | 21,906 | 40,934 |
| 37 | 10 | 8 | 27,209/93 | 35,084 | 2,768,960 | 720,160 | 1,975,251 | 128 | 24,844 | 48,577 |
| 38 | 11 | 8 | 27,052/72 | 33,566 | 3,156,038 | 663,346 | 2,422,826 | 74 | 22,357 | 47,435 |
| 39 | 10 | 16 | 23,989/94 | 30,663 | 2,699,371 | 680,252 | 1,949,734 | 96 | 30,757 | 38,532 |
| 40 | 10 | 8 | 27,599/118 | 36,177 | 2,823,894 | 766,335 | 1,987,309 | 156 | 22,810 | 47,284 |
| 41 | 12 | 6 | 26,899/58 | 32,769 | 3,309,959 | 686,805 | 2,513,339 | 126 | 43,791 | 65,898 |
| 42 | 10 | 13 | 26,570/110 | 35,218 | 2,723,082 | 772,504 | 1,897,682 | 142 | 18,481 | 34,273 |
| 43 | 12 | 5 | 26,823/55 | 32,579 | 3,293,106 | 717,936 | 2,485,887 | 123 | 32,341 | 56,819 |
| 44 | 10 | 10 | 27,463/99 | 35,970 | 2,819,163 | 785,431 | 1,948,558 | 238 | 27,758 | 57,178 |
| **Union** | **204** | **165** | **521,402/2,011** | **671,202** | **56,793,474** | **14,010,696** | **41,290,600** | **2,655** | **531,829** | **957,694** |

Each block contains 256 supports. There were zero coefficient-zero rejects and no terminal equality tests; the displayed disjoint categories exhaust the entered slots. The largest observed \(Z\)/last-power bit lengths were 5,703/45,826. The ordinary-local, auxiliary pair-certificate and last-prime materialized exponents peaked at 7,317, 343 and 4,474 respectively; the 20,000 hard guard includes the extra multiplication by the base where applicable.

## Replay and deterministic receipts

Place `verify_v2_thirtyfive_fixed_p37_tranche03.js` and the immutable `verify_v2_thirtyfive_fixed_p37_preflight.js` beside:
```sh
bash verify_v2_thirtyfive_fixed_p37_tranche03_replay.sh
```
The argument-free driver checks and reuses exact block files in its directory or in `P37_BLOCK_DIR`, otherwise regenerates each selected block once under the 20-second catalog cap. It supplies one exact block at a time to consecutive terminal processes. The checker accepts only blocks 25–44 with a valid local selector. All 204 observed processes used the 45-second per-shard limit, 64 MiB old heap, hard 150 MiB RSS and exact per-shard/support work caps. Actual times were 0.233–3.354 s and peak RSS 65,460–92,508 KiB per process. The final code only appends literal outcome checks; both code and driver are syntax-checked.

The compact `v2-thirtyfive-fixed-p37-tranche03-results.json` defines the unchanged receipt schema and pins the five deterministic section files. Each section contains exact per-shard row bounds, both digests, stage counts, exponent peaks and an empty comparison receipt array. SHA-256 including final newlines:

- Source: `7464e32351d447ca46a53a66f0d755f9c898961a2eacc032d90d574bc27efdc7`.
- Sequential guarded shell driver: `2362513af3e12aa9adf1906bd1aa0c5c423059fc02971540449fa8ad3f0e0de2`.
- Compact aggregate manifest: `2f8448d907ce77a3aa50868f20df7f90223ab826d51519ef22c3d8269a79d189`.
- Blocks 25–28: `9dd06c49f56ec93824863d3d2bbcc167918e177f0477bef64001a57f1623a123`.
- Blocks 29–32: `e4caaf803bea13af7a397102e5bf616852dfa2a778c6506b3d971e51b30f6546`.
- Blocks 33–36: `df9731a16f7cbca550f8cf8b170c203c3dd011b2b9290adce8a9b0f696cef8c3`.
- Blocks 37–40: `6966769b7dc8f6977e73e424be8c95653b13afaf30e2f721b09ec2734467fce6`.
- Blocks 41–44: `9fed8567a95cc295432c704ea8a409c72422a70cba54b11da2c2f12992ca1afc`.

Together with blocks 1–24, the cumulative \(p=37\) proof excludes the first **11,264** fixed supports (302 analytic-only), with 120,176,473 exact visited ray slots. The last **4,639** fixed \(p=37\) supports in blocks 45–63 were not tested in this tranche. Consequently the full \(v_2=35\) case is not claimed.

## Independent replay

The root independently ran all 204 guarded selectors with the frozen final checker. Every section row, interval, digest, exclusive counter, exponent maximum and empty comparison receipt matched the pinned records.

Peak measured RSS in the independent replay was 93,044 KiB.
