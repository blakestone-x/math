# A245212 \(v_2=35\): fixed \(p=41\) arithmetic preflight

The [nominal prime support partition](nominal-prime-upper-support.md) has exactly 4,827 fixed negative-mixed supports with smallest prime 41. The [conditional ordered vertex test](v2-thirtyfive-fixed-p67-preflight.md) checks the minimum \((41,293,307)\). The [analytic axis and tail theory](v2-thirtyfive-fixed-high-preflight.md) gives 117 analytic-only supports, 311,182 first slots (2,283 H-only cuts), 435,236 nonempty second windows, and an exact ceiling of 23,053,979 prospective rays. This preflight computes no paired terminal coefficient or terminal equality and enters no ray loop. It visits no fixed \(p=37\) supports.

## Symbolic floor cancellation and strict power cap

Write \(C=N/D\), \(g=N-36D>0\), \(m=\lfloor N/((v-1)g)\rfloor\) and \(R=N-(v-1)gm\). The [axis proof](v2-thirtyfive-fixed-intermediate-preflight.md) reduces the only undecided boundary \(B=m\ge2\) to \(v^mR<N\). \(R\) is positive odd, because \(N\) is odd and \(v-1\) is even. Hence if \(m\ge\operatorname{bitlength}N\) the test fails symbolically, without constructing the power. A symbolic floor is kept as an exact integer up to a guard of \(10^6\), distinct from the 20,000 exponent ceiling for actual local materialization (including the multiplication to \(v^{e+1}\)) and for the auxiliary pair cutoff powers. The checker guards \(\operatorname{bitlength}N\) when the boundary power is evaluated.

The only 17 supports having an exponent floor above 20,000 are all analytic-only, with no first window. This implication is asserted before any local exponent loop. Their \((q,r)\) pairs and respective maximum symbolic floors are:

- `(307,4621)`: 30,938
- `(307,4637)`: 408,558
- `(311,3877)`: 79,369
- `(311,3881)`: 509,416
- `(313,3581)`: 24,296
- `(313,3583)`: 28,635
- `(313,3593)`: 260,291
- `(317,3137)`: 203,857
- `(331,2207)`: 37,708
- `(337,1973)`: 52,424
- `(353,1559)`: 96,307
- `(359,1451)`: 45,030
- `(373,1259)`: 27,846
- `(401,1019)`: 55,317
- `(409,971)`: 219,189
- `(443,821)`: 63,647
- `(547,607)`: 68,065

No power at one of these symbolic exponents is formed. Largest measured constructed local and auxiliary pair-certificate exponents were respectively 6,840 and 318. The analytic top proof uses only its bounded loop up to 256; no terminal powers were constructed.

## Immutable plan and resource-limited selectors

The canonical `v2-thirtyfive-fixed-p41-plan.json` can be regenerated from the catalog mode or concatenated from `v2-thirtyfive-fixed-p41-plan.part1` through `.part6`, in that order with no separator. The first five parts each contain exactly 45,000 bytes; the last contains 2,062 bytes including the only final newline. The model can load the adjacent fragments directly; use a file or separately sized environment parts rather than a single shell variable passed to Node as an environment entry. The canonical JSON SHA-256 of projected ordered pairs \([q,r]\) is `3f892fe96ff2364441e89180d66772a0100d7a728964310a2f973b33760ced28`. The packed rows are
```
[q,r,analyticallyEmpty,firstSlots,HonlyCuts,pairWindows,slotCeiling,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxAxisFloor,maxLocalHbits]
```
Exact stage totals, largest per-support bounds and individual row digests are packed for every selector. Close each shard before adding the next lexicographically ordered \((q,r)\) support if it would exceed 176 supports, 12,000 windows, or 300,000 prospective rays. The corresponding half-open intervals are disjoint and exhaustive.

| Selector | Row interval | Endpoints \((q,r)\) | Supports / analytic only | Second windows | Prospective rays | \(Z\) / power bit caps | Model RSS KiB |
|---:|:---|:---|---:|---:|---:|---:|---:|
| 1 | [0,176) | (307,311)–(307,1499) | 176/0 | 11207 | 236572 | 1511/16621 | 68204 |
| 2 | [176,234) | (307,1511)–(307,1951) | 58/0 | 7639 | 296693 | 2312/25432 | 65036 |
| 3 | [234,270) | (307,1973)–(307,2239) | 36/0 | 5923 | 296327 | 2694/32328 | 65188 |
| 4 | [270,309) | (307,2243)–(307,2543) | 39/0 | 5667 | 298587 | 2252/27024 | 65472 |
| 5 | [309,339) | (307,2549)–(307,2753) | 30/0 | 4490 | 292455 | 2662/31944 | 64740 |
| 6 | [339,366) | (307,2767)–(307,2971) | 27/0 | 3472 | 294107 | 3206/38472 | 64520 |
| 7 | [366,392) | (307,2999)–(307,3217) | 26/0 | 2719 | 299707 | 3262/39144 | 64316 |
| 8 | [392,418) | (307,3221)–(307,3433) | 26/0 | 2220 | 291583 | 3524/42288 | 65288 |
| 9 | [418,449) | (307,3449)–(307,3671) | 31/0 | 2159 | 295431 | 3549/42588 | 63528 |
| 10 | [449,497) | (307,3673)–(307,4057) | 48/0 | 2518 | 296226 | 3594/43128 | 63044 |
| 11 | [497,673) | (307,4073)–(311,1039) | 176/7 | 6764 | 187986 | 3629/47177 | 67332 |
| 12 | [673,761) | (311,1049)–(311,1669) | 88/0 | 9477 | 298956 | 1936/21296 | 68436 |
| 13 | [761,801) | (311,1693)–(311,1999) | 40/0 | 6301 | 293917 | 2601/28611 | 64524 |
| 14 | [801,840) | (311,2003)–(311,2297) | 39/0 | 5697 | 295553 | 2252/27024 | 65176 |
| 15 | [840,870) | (311,2309)–(311,2543) | 30/0 | 4384 | 298222 | 2897/34764 | 64604 |
| 16 | [870,896) | (311,2549)–(311,2729) | 26/0 | 2975 | 289602 | 3219/38628 | 63772 |
| 17 | [896,923) | (311,2731)–(311,2953) | 27/0 | 2465 | 299383 | 3418/41016 | 64108 |
| 18 | [923,955) | (311,2957)–(311,3229) | 32/0 | 2193 | 296030 | 3501/42012 | 64840 |
| 19 | [955,1123) | (311,3251)–(313,881) | 168/8 | 6395 | 299432 | 3559/42708 | 66436 |
| 20 | [1123,1223) | (313,883)–(313,1601) | 100/0 | 10003 | 295807 | 1918/21098 | 67716 |
| 21 | [1223,1266) | (313,1607)–(313,1933) | 43/0 | 6591 | 297978 | 2599/28589 | 65100 |
| 22 | [1266,1304) | (313,1949)–(313,2239) | 38/0 | 5558 | 298394 | 2353/28236 | 64068 |
| 23 | [1304,1333) | (313,2243)–(313,2441) | 29/0 | 4074 | 299226 | 2986/35832 | 64400 |
| 24 | [1333,1359) | (313,2447)–(313,2677) | 26/0 | 2746 | 290967 | 3219/38628 | 63956 |
| 25 | [1359,1387) | (313,2683)–(313,2861) | 28/0 | 2274 | 297450 | 3406/40872 | 63336 |
| 26 | [1387,1432) | (313,2879)–(313,3259) | 45/0 | 2509 | 299812 | 3502/42024 | 65060 |
| 27 | [1432,1608) | (313,3271)–(317,1223) | 176/9 | 8814 | 208525 | 3525/42300 | 66612 |
| 28 | [1608,1667) | (317,1229)–(317,1637) | 59/0 | 7827 | 298832 | 2251/24761 | 64524 |
| 29 | [1667,1707) | (317,1657)–(317,1979) | 40/0 | 6006 | 299370 | 2540/27940 | 64116 |
| 30 | [1707,1737) | (317,1987)–(317,2207) | 30/0 | 4455 | 292323 | 2943/35316 | 64696 |
| 31 | [1737,1763) | (317,2213)–(317,2389) | 26/0 | 2828 | 290974 | 3221/38652 | 63996 |
| 32 | [1763,1792) | (317,2393)–(317,2657) | 29/0 | 2240 | 292213 | 3373/40476 | 65156 |
| 33 | [1792,1938) | (317,2659)–(331,877) | 146/4 | 6555 | 298895 | 3477/41724 | 70764 |
| 34 | [1938,2007) | (331,881)–(331,1373) | 69/0 | 8435 | 294236 | 2270/24970 | 66976 |
| 35 | [2007,2045) | (331,1381)–(331,1627) | 38/0 | 5549 | 295148 | 2290/25190 | 64832 |
| 36 | [2045,2073) | (331,1637)–(331,1871) | 28/0 | 3039 | 297799 | 3187/35057 | 62912 |
| 37 | [2073,2202) | (331,1873)–(337,887) | 129/3 | 6735 | 299204 | 3291/39492 | 67788 |
| 38 | [2202,2263) | (337,907)–(337,1319) | 61/0 | 8077 | 298791 | 2342/25762 | 68308 |
| 39 | [2263,2296) | (337,1321)–(337,1571) | 33/0 | 4696 | 294404 | 2851/31361 | 65660 |
| 40 | [2296,2326) | (337,1579)–(337,1789) | 30/0 | 2540 | 295077 | 3174/34914 | 63892 |
| 41 | [2326,2461) | (337,1801)–(347,1097) | 135/3 | 9773 | 298969 | 3254/35794 | 68820 |
| 42 | [2461,2498) | (347,1103)–(347,1381) | 37/0 | 5400 | 296242 | 2823/31053 | 63556 |
| 43 | [2498,2554) | (347,1399)–(349,433) | 56/3 | 3080 | 299892 | 3140/34540 | 63108 |
| 44 | [2554,2660) | (349,439)–(349,1151) | 106/0 | 9875 | 297959 | 2137/23507 | 66740 |
| 45 | [2660,2693) | (349,1153)–(349,1409) | 33/0 | 4476 | 292523 | 3001/33011 | 64240 |
| 46 | [2693,2807) | (349,1423)–(353,859) | 114/4 | 6608 | 299407 | 3137/34507 | 68504 |
| 47 | [2807,2857) | (353,863)–(353,1217) | 50/0 | 7060 | 296523 | 2086/22946 | 64792 |
| 48 | [2857,2888) | (353,1223)–(353,1451) | 31/0 | 3212 | 299881 | 3092/34012 | 63984 |
| 49 | [2888,3007) | (353,1453)–(359,1039) | 119/4 | 9309 | 296660 | 3115/34265 | 68812 |
| 50 | [3007,3040) | (359,1049)–(359,1283) | 33/0 | 4233 | 292751 | 3045/33495 | 64180 |
| 51 | [3040,3148) | (359,1289)–(367,937) | 108/5 | 7871 | 294467 | 3091/34001 | 66564 |
| 52 | [3148,3183) | (367,941)–(367,1181) | 35/0 | 4783 | 290072 | 2975/32725 | 65004 |
| 53 | [3183,3287) | (367,1187)–(373,907) | 104/3 | 7656 | 298020 | 3056/33616 | 66460 |
| 54 | [3287,3321) | (373,911)–(373,1129) | 34/0 | 4493 | 294660 | 2976/32736 | 64760 |
| 55 | [3321,3420) | (373,1151)–(379,929) | 99/2 | 8081 | 295800 | 3033/33363 | 66696 |
| 56 | [3420,3464) | (379,937)–(383,421) | 44/3 | 3767 | 299453 | 2988/32868 | 64204 |
| 57 | [3464,3547) | (383,431)–(383,977) | 83/0 | 8269 | 293009 | 2223/22230 | 67064 |
| 58 | [3547,3631) | (383,983)–(389,761) | 84/2 | 6160 | 299895 | 2989/32879 | 67896 |
| 59 | [3631,3667) | (389,769)–(389,1019) | 36/0 | 4824 | 293672 | 2915/29150 | 64544 |
| 60 | [3667,3755) | (389,1021)–(397,881) | 88/4 | 7487 | 294853 | 3002/33022 | 67612 |
| 61 | [3755,3835) | (397,883)–(401,769) | 80/3 | 6464 | 297119 | 2915/32065 | 64816 |
| 62 | [3835,3904) | (401,773)–(409,619) | 69/3 | 5717 | 298233 | 2904/29040 | 66960 |
| 63 | [3904,3947) | (409,631)–(409,919) | 43/0 | 5303 | 299027 | 2879/28790 | 64776 |
| 64 | [3947,4020) | (409,929)–(419,853) | 73/2 | 6674 | 298216 | 2891/28910 | 65692 |
| 65 | [4020,4089) | (419,857)–(421,821) | 69/2 | 6441 | 290227 | 2858/28580 | 65644 |
| 66 | [4089,4154) | (421,823)–(431,761) | 65/1 | 6077 | 294101 | 2867/28670 | 66400 |
| 67 | [4154,4219) | (431,769)–(433,757) | 65/4 | 6028 | 294613 | 2844/28440 | 66568 |
| 68 | [4219,4280) | (433,761)–(439,743) | 61/2 | 5837 | 290805 | 2844/28440 | 65636 |
| 69 | [4280,4340) | (439,751)–(443,751) | 60/3 | 5797 | 298904 | 2833/28330 | 66992 |
| 70 | [4340,4396) | (443,757)–(449,757) | 56/3 | 5468 | 293283 | 2834/28340 | 64776 |
| 71 | [4396,4463) | (449,761)–(461,557) | 67/3 | 6056 | 296703 | 2846/28460 | 66932 |
| 72 | [4463,4519) | (461,563)–(463,617) | 56/2 | 6059 | 297166 | 2846/28460 | 64868 |
| 73 | [4519,4570) | (463,619)–(467,661) | 51/2 | 5634 | 298156 | 2847/28470 | 65112 |
| 74 | [4570,4620) | (467,673)–(487,503) | 50/4 | 4908 | 298256 | 2860/28600 | 64280 |
| 75 | [4620,4667) | (487,509)–(491,607) | 47/1 | 5496 | 293443 | 2822/28220 | 65692 |
| 76 | [4667,4710) | (491,613)–(503,509) | 43/3 | 4216 | 297035 | 2834/28340 | 64544 |
| 77 | [4710,4750) | (503,521)–(509,617) | 40/0 | 4730 | 293887 | 2836/28360 | 64816 |
| 78 | [4750,4790) | (509,619)–(523,617) | 40/4 | 3709 | 293748 | 2924/29240 | 64548 |
| 79 | [4790,4827) | (523,619)–(571,577) | 37/11 | 1989 | 214155 | 2923/29230 | 54012 |

The first and second exclusive caps in the immutable support rows are at most 151 and 437. The largest \(Z\) bit bound is 3,629, and the largest derived last-power bit bound is 47,177, using \(B-1<\operatorname{bitlength}|Z|\) and the largest allowed prime's bit length for each shard.

## Allocation-only modeling and suggested smallest pilot

Each model holds the actual first-prefix window record shapes and exact first-prefix \(H,S,D\) values. It merges all second-coordinate local exponent intervals by prime, simulates only their distinct keys in the usual cache capped at 10,000 records, and performs no pair/terminal equation tests. Peak cache size reached 10,000, not a count of actual executed rays. Advisory wall uses 2.5 seconds plus 20 microseconds per prospective slot, up to 8.498 seconds. Advisory RSS adds 32 MiB to each observed allocation model, up to 103,532 KiB. These forecasts do not replace 45-second wall, 64 MiB Node old heap, and measured 150 MiB RSS hard guards on any authorized subsequent replay; use consecutive independent processes and stop on mismatches.

**Smallest by ray-slot count: selector 11 only**, rows \([497,673)\), endpoints \((307,4073)\)–\((311,1039)\): 176 supports (7 analytically empty), 5,819 first slots/87 cuts, 6,764 windows, 187,986 prospective slots (at most 4,544 per support), and \(Z\)/power ceilings 3,629/47,177 bits. The first/second exclusive caps are 65/317. Model 0.379 s / 67,332 KiB; empirical forecasts 6.260 s / 100,100 KiB. This is also the largest coefficient-size stress case despite having the fewest slots. If a pilot minimizing support count or allocation size is preferable, selector 79 has 37 supports (11 analytically empty), 1,989 windows, 214,155 prospective slots, and 2,923/29,230-bit ceilings; its model was 0.217 s / 54,012 KiB. **Neither was run terminally.**

## Bounds-only replay

```sh
set -e
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p41_preflight.js catalog > v2-thirtyfive-fixed-p41-plan.json
for j in $(seq 1 79); do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p41_preflight.js model "$j"
done
```
The initial catalog ran in 11.182 s/75,368 KiB and the final digest-asserting canonical catalog took 11.188 s. The 79 consecutive models took 0.217–0.508 s each and peaked at 54,012–70,764 KiB under 64 MiB old heap and 150 MiB measured RSS. Canonical SHA-256 including final newline: source `b81e42d032716dfc789d18137c4e1d2e18978e42f51f8f1694996f3853a70391`; concatenated packed plan `ff7af0ec364d465549d9f18c4de0fee5a91d5daa9470ed68759a26eae5122937`. The canonical JSON object digest without the final newline asserted in code is `c0f1f8f78197d4f16f0185e202d7aaadbf96dabcada4bcc6a8956c0b9b70f50b`. No arithmetic at \(p=37\) and no terminal exclusion beyond the 117 analytic-only supports is claimed.

## Independent replay

The canonical packed JSON was independently regenerated from this source with a 64 MiB old heap. Its SHA-256 matched the asserted plan; model 11 used 67,788 KiB peak RSS. The JSON can be regenerated on demand without committing the fragments.
