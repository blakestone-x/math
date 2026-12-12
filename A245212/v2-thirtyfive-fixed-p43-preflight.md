# A245212 \(v_2=35\): fixed \(p=43\) arithmetic preflight

The [nominal-prime support partition](nominal-prime-upper-support.md) has exactly 3,650 fixed negative-mixed supports with first prime 43. The [conditional ordered vertex test](v2-thirtyfive-fixed-p67-preflight.md) checks the minimum \((43,223,227)\). The [analytic axis and ray bounds](v2-thirtyfive-fixed-high-preflight.md), carried out only for this fixed \(p\), give 72 analytic-only supports, 217,838 first slices (1,701 H-only cuts), 312,484 second windows, and an exact plan ceiling of 15,020,524 prospective slots. These are widths, not traversed terminal rays. The preflight uses no terminal congruence, paired terminal coefficients, or exponent equality, and visits no fixed supports at \(p=41,37\) or any other \(p\).

## Exact symbolic floors with unchanged materialization guard

Write \(C=N/D\), \(g=N-36D>0\), \(m=\lfloor N/((v-1)g)\rfloor\), \(R=N-(v-1)gm\). As in the [axis proof](v2-thirtyfive-fixed-intermediate-preflight.md), the only candidate boundary \(B=m\) (when \(m\ge2\)) meets the strict condition exactly if \(v^mR<N\). Because \(N\) is odd and \(v-1\) even, \(R\ge1\); the boundary fails with no power if \(m\ge\operatorname{bitlength}N\). Large floors are computed symbolically (checked at most \(10^6\)); all actual ordinary local exponents still have a 20,000 upper limit. The eight supports with a floor above 20,000 are analytic-only, with zero windows:

| \((q,r)\) | Largest symbolic floor |
|:---|---:|
| (227,4421) | 27,769 |
| (227,4423) | 31,531 |
| (229,3779) | 36,611 |
| (233,2939) | 23,526 |
| (241,2069) | 22,195 |
| (269,1091) | 23,112 |
| (277,977) | 72,913 |
| (401,467) | 191,725 |

The checker asserts that any such row has no first window before any actual exponent loop starts.

## Frozen packed plan and allocation-only measurement

The canonical JSON file `v2-thirtyfive-fixed-p43-plan.json` can be regenerated with the catalog mode or reconstructed by concatenating the four `v2-thirtyfive-fixed-p43-plan.part1` through `.part4` fragments without separators; byte lengths are 45,000 / 45,000 / 45,000 / 33,397, and the last fragment alone includes the trailing newline. The model will also read the adjacent fragments without combining them on disk. The canonical JSON SHA-256 of the projected \([q,r]\) pairs is `dd2d43f23867a8decc608d47fa4b4331e56927450d708af670cf33972b00a4fb`. Each row is
```
[q,r,analyticallyEmpty,firstSlots,HonlyCuts,pairWindows,slotCeiling,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxAxisFloor,maxLocalHbits]
```
Exact stage totals, maximum per-support budgets and row digests are packed for each selector. In the ascending lexicographic \((q,r)\) order, close each shard immediately before the next support if adding it would exceed 176 supports, 12,000 windows, or 300,000 slots. The resulting half-open intervals are disjoint and exhaustive. The global exclusive first/second caps are 126/406, and largest declared \(Z\)/power bounds 3,212/41,756 bits.

| Selector | Row interval | Endpoints \((q,r)\) | Supports / analytic only | Windows | Prospective slots | \(Z\) / power bit caps | Peak model RSS KiB |
|---:|:---|:---|---:|---:|---:|---:|---:|
| 1 | [0,176) | (227,229)–(227,1427) | 176/0 | 10809 | 228481 | 1406/15466 | 66912 |
| 2 | [176,233) | (227,1429)–(227,1831) | 57/0 | 7409 | 297795 | 1948/21428 | 63432 |
| 3 | [233,276) | (227,1847)–(227,2153) | 43/0 | 6222 | 295075 | 2183/26196 | 63900 |
| 4 | [276,311) | (227,2161)–(227,2423) | 35/0 | 5676 | 295201 | 2345/28140 | 62656 |
| 5 | [311,341) | (227,2437)–(227,2687) | 30/0 | 4231 | 296880 | 2947/35364 | 61956 |
| 6 | [341,370) | (227,2689)–(227,2897) | 29/0 | 3407 | 292911 | 2991/35892 | 61928 |
| 7 | [370,402) | (227,2903)–(227,3187) | 32/0 | 2755 | 299728 | 3208/38496 | 60444 |
| 8 | [402,446) | (227,3191)–(227,3539) | 44/0 | 2512 | 298514 | 3157/37884 | 61492 |
| 9 | [446,622) | (227,3541)–(229,653) | 176/6 | 5229 | 270187 | 3212/41756 | 65748 |
| 10 | [622,744) | (229,659)–(229,1523) | 122/0 | 10773 | 299679 | 1690/18590 | 67288 |
| 11 | [744,789) | (229,1531)–(229,1871) | 45/0 | 6608 | 296691 | 2125/23375 | 64300 |
| 12 | [789,828) | (229,1873)–(229,2153) | 39/0 | 5930 | 293466 | 2214/26568 | 62696 |
| 13 | [828,858) | (229,2161)–(229,2389) | 30/0 | 4397 | 291266 | 2816/33792 | 62092 |
| 14 | [858,887) | (229,2393)–(229,2657) | 29/0 | 3328 | 291518 | 2992/35904 | 61468 |
| 15 | [887,920) | (229,2659)–(229,2879) | 33/0 | 2670 | 299516 | 3143/37716 | 58476 |
| 16 | [920,978) | (229,2887)–(229,3371) | 58/0 | 2820 | 297942 | 3137/37644 | 62896 |
| 17 | [978,1154) | (229,3373)–(233,1049) | 176/6 | 7376 | 155127 | 3159/37908 | 66408 |
| 18 | [1154,1218) | (233,1051)–(233,1511) | 64/0 | 7844 | 295528 | 2046/22506 | 65756 |
| 19 | [1218,1260) | (233,1523)–(233,1831) | 42/0 | 6257 | 294646 | 2084/22924 | 64900 |
| 20 | [1260,1291) | (233,1847)–(233,2081) | 31/0 | 4371 | 294974 | 2949/35388 | 62236 |
| 21 | [1291,1322) | (233,2083)–(233,2311) | 31/0 | 2989 | 297398 | 3072/36864 | 60128 |
| 22 | [1322,1446) | (233,2333)–(239,503) | 124/5 | 4373 | 299929 | 3030/36360 | 64452 |
| 23 | [1446,1557) | (239,509)–(239,1279) | 111/0 | 10070 | 296371 | 1902/20922 | 66580 |
| 24 | [1557,1597) | (239,1283)–(239,1567) | 40/0 | 5993 | 296860 | 2159/23749 | 62740 |
| 25 | [1597,1627) | (239,1571)–(239,1787) | 30/0 | 3735 | 291102 | 2762/30382 | 62324 |
| 26 | [1627,1770) | (239,1789)–(241,821) | 143/4 | 6707 | 298920 | 2962/35544 | 66580 |
| 27 | [1770,1839) | (241,823)–(241,1297) | 69/0 | 8324 | 297918 | 1916/21076 | 67696 |
| 28 | [1839,1875) | (241,1301)–(241,1567) | 36/0 | 5319 | 299429 | 2598/28578 | 62068 |
| 29 | [1875,1909) | (241,1571)–(241,1823) | 34/0 | 3030 | 295756 | 2933/32263 | 59572 |
| 30 | [1909,2057) | (241,1831)–(251,1019) | 148/3 | 9562 | 299962 | 2869/34428 | 68728 |
| 31 | [2057,2094) | (251,1021)–(251,1283) | 37/0 | 5170 | 291363 | 2736/30096 | 63632 |
| 32 | [2094,2220) | (251,1289)–(257,853) | 126/2 | 7811 | 299595 | 2828/31108 | 66804 |
| 33 | [2220,2260) | (257,857)–(257,1117) | 40/0 | 5819 | 297670 | 2667/29337 | 64844 |
| 34 | [2260,2376) | (257,1123)–(263,821) | 116/1 | 7629 | 296731 | 2936/32296 | 66384 |
| 35 | [2376,2413) | (263,823)–(263,1063) | 37/0 | 5060 | 296349 | 2855/31405 | 63220 |
| 36 | [2413,2523) | (263,1069)–(269,859) | 110/3 | 8268 | 293002 | 2891/31801 | 65904 |
| 37 | [2523,2622) | (269,863)–(271,683) | 99/2 | 6902 | 298193 | 2855/31405 | 65788 |
| 38 | [2622,2663) | (271,691)–(271,977) | 41/0 | 5319 | 294562 | 2820/28200 | 63000 |
| 39 | [2663,2762) | (271,983)–(277,839) | 99/2 | 8108 | 293190 | 2844/31284 | 68752 |
| 40 | [2762,2856) | (277,853)–(281,761) | 94/3 | 7508 | 297697 | 2809/28090 | 65104 |
| 41 | [2856,2945) | (281,769)–(283,709) | 89/2 | 7212 | 298289 | 2796/27960 | 66528 |
| 42 | [2945,3026) | (283,719)–(293,631) | 81/1 | 6804 | 295571 | 2785/27850 | 65076 |
| 43 | [3026,3100) | (293,641)–(307,607) | 74/2 | 6983 | 298955 | 2703/27030 | 64312 |
| 44 | [3100,3168) | (307,613)–(311,631) | 68/1 | 6570 | 292787 | 2667/26670 | 65900 |
| 45 | [3168,3243) | (311,641)–(317,349) | 75/3 | 6232 | 299490 | 2655/26550 | 65084 |
| 46 | [3243,3326) | (317,353)–(331,521) | 83/1 | 7787 | 298804 | 2643/26430 | 66396 |
| 47 | [3326,3402) | (331,523)–(347,457) | 76/5 | 6744 | 297329 | 2612/26120 | 64772 |
| 48 | [3402,3469) | (347,461)–(353,461) | 67/4 | 7029 | 293992 | 2625/26250 | 63604 |
| 49 | [3469,3525) | (353,463)–(367,463) | 56/1 | 6558 | 297303 | 2628/26280 | 62872 |
| 50 | [3525,3579) | (367,467)–(383,397) | 54/4 | 5653 | 299725 | 2549/25490 | 64124 |
| 51 | [3579,3625) | (383,401)–(401,419) | 46/4 | 5083 | 298706 | 2526/22734 | 62124 |
| 52 | [3625,3650) | (401,421)–(421,439) | 25/7 | 1509 | 132451 | 2468/22212 | 53908 |

The allocation model holds the exact planned first-prefix records and simulates only the local-power cache keys after merging second-axis exponent intervals for the same prime. It neither forms two-fixed-coordinate terminal coefficients nor loops over planned last-prime rays. Peak cache 9,469 entries. Advisory runtime forecast uses 2.5 seconds plus 20 microseconds per slot (at most 8.500 s); advisory RSS adds 32 MiB to allocation RSS (at most 101,520 KiB). Neither is an execution guarantee. Any separately authorized exact replay should enforce one process at a time, 45s/64 MiB old heap/150 MiB measured RSS, plus exact per-support and selector caps, stopping on mismatch.

**Smallest proposed pilot: selector 52 only.** Exact rows \([3625,3650)\), endpoints \((401,421)\)–\((421,439)\), 25 supports with 7 analytic-only, 1,198 first slices and zero H-only cuts, 1,509 second windows and 132,451 prospective slots. Per-support ceiling 9,610; \(Z\)/power caps 2,468/22,212 bits, first/second exclusive caps 59/272. Allocation-only model: 0.157 s / 53,908 KiB, with provisional forecasts 5.150 s / 86,676 KiB. No terminal pilot ran.

## Bounds-only replay
```sh
set -e
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p43_preflight.js catalog > v2-thirtyfive-fixed-p43-plan.json
for j in $(seq 1 52); do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p43_preflight.js model "$j"
done
```
The original arithmetic catalog measured 7.234 s /77,216 KiB; the final asserted canonical catalog took 7.250 s. The 52 modeled shards were separate consecutive processes, all within heap 64 MiB/RSS 150 MiB, taking 0.157–0.466 s each with peak RSS 53,908–68,752 KiB. SHA-256 including final newline: source `e45749fc08ae7f53d16c2e4af0506e39c16806d7cfffc0ebbdc9ff0ac4a2eea3`; complete packed plan `f2198dfcbb26f1c7ca862b3e40a780e38c03bd80dc142750c625f71ba89b3ee9`. The asserted catalog canonical JSON SHA-256 without final newline is `6db783a4adb358a2c7e15a6eb6ee733dc732bc805b94b53ae373c98c98440945`.

## Independent catalog replay

The root independently regenerated the exact canonical JSON (SHA-256 given above) in 7.244 seconds and ran model 52 with a 64 MiB old-heap cap (52,196 KiB peak RSS). The committed preflight source regenerates the JSON on demand; the packed fragments are not needed.
