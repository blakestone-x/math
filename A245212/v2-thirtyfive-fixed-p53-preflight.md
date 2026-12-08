# A245212 \(v_2=35\): fixed \(p=53\) arithmetic-only catalog and allocation plan

This covers exactly 1,174 fixed negative-mixed supports \((53,q,r)\) from the [nominal-prime support partition](nominal-prime-upper-support.md). The [conditional ordered-prime vertex proof](v2-thirtyfive-fixed-p67-preflight.md) checks the relevant minimum \((53,113,127)\). The [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) justify disjoint caps and give 34 analytic-only supports, 57,644 first slots, 493 H-only cuts, 87,483 nonempty second windows, and 3,376,440 prospective ray slots. The checker enters no ray loop and computes no terminal congruence or exponent equality. It does not enumerate any fixed \(p\le47\) support list.

## Exact arithmetic, including large symbolic floors

The positive odd remainder test from the [intermediate proof](v2-thirtyfive-fixed-intermediate-preflight.md) computes the exact axis exponent floor. With \(C=N/D\), \(g=N-36D>0\), \(m=\lfloor N/((v-1)g)\rfloor\), and remainder \(R=N-(v-1)gm>0\), the sole boundary \(B=m\) passes exactly when \(v^mR<N\). The numerator \(N\) is odd and \(v-1\) is even, making \(R\) positive odd. When \(m\ge\operatorname{bitlength}N\) the test already fails without forming a power. The checker permits an exactly representable symbolic axis floor up to \(10^6\), but every materialized local exponent still has a 20,000 guard. Specifically the only four supports with a floor above 20,000 are \((q,r)=(113,4271),(113,4273),(137,557),(149,419)\), with respective largest floors 44,718, 60,016, 63,306, and 22,959. Each is analytic-only: all its first windows are empty. The checker asserts this distinction before any local exponent loop. No large power corresponding to one of these symbolic floors is formed.

## Packed support list and disjoint selectors

The canonical plan is `v2-thirtyfive-fixed-p53-plan.json`. Store the JSON as one file by regenerating it from the asserted catalog mode or, when using its two staged fragments, concatenating `v2-thirtyfive-fixed-p53-plan.part1` then `v2-thirtyfive-fixed-p53-plan.part2` byte for byte with no intervening newline. The model can also read those adjacent fragments directly. Each row is:
```
[q,r,analyticallyEmpty,firstSlots,HonlyCuts,pairWindows,slotCeiling,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxAxisFloor,maxLocalHbits]
```
The canonical JSON SHA-256 of the ordered \([q,r]\) list projection is `e6dcec14dffd25ff96fe581537bd19375842471da127bb4a308639685498e1fd`. Each shard takes consecutive rows in increasing lexicographic \((q,r)\) order; close a shard before the next row if it would exceed 176 supports, 12,000 nonempty windows, or 300,000 prospective slots. The exact half-open interval endpoints and complete per-shard row digests are packed. The listed intervals are disjoint and exhaustive.

| Selector | Row interval | Endpoints \((q,r)\) | Supports / analytic empty | First slots / H-only | Windows | Slot ceiling | Max slots per support | \(|Z|\) / power bits | Model / forecast RSS KiB | Forecast wall s |
|---:|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | `[0,176)` | `(113,127)`–`(113,1277)` | 176 / 0 | 6416 / 117 | 11186 | 235895 | 4097 | 1262 / 13882 | 65188 / 97956 | 7.218 |
| 2 | `[176,228)` | `(113,1279)`–`(113,1627)` | 52 / 0 | 4516 / 54 | 7370 | 294471 | 7464 | 1714 / 18854 | 61340 / 94108 | 8.390 |
| 3 | `[228,270)` | `(113,1637)`–`(113,1987)` | 42 / 0 | 3633 / 0 | 6370 | 293262 | 7748 | 1933 / 21263 | 62712 / 95480 | 8.366 |
| 4 | `[270,308)` | `(113,1993)`–`(113,2273)` | 38 / 0 | 2865 / 0 | 4883 | 292817 | 7882 | 2398 / 28776 | 60764 / 93532 | 8.357 |
| 5 | `[308,352)` | `(113,2281)`–`(113,2633)` | 44 / 0 | 2796 / 0 | 4335 | 295796 | 7636 | 2398 / 28776 | 60924 / 93692 | 8.416 |
| 6 | `[352,415)` | `(113,2647)`–`(113,3121)` | 63 / 0 | 3497 / 0 | 4094 | 297275 | 5679 | 2582 / 30984 | 61008 / 93776 | 8.446 |
| 7 | `[415,591)` | `(113,3137)`–`(127,313)` | 176 / 12 | 6935 / 11 | 2854 | 111125 | 3005 | 2596 / 33748 | 62576 / 95344 | 4.723 |
| 8 | `[591,719)` | `(127,317)`–`(131,431)` | 128 / 3 | 5610 / 75 | 9533 | 298275 | 7873 | 2013 / 20130 | 64868 / 97636 | 8.466 |
| 9 | `[719,819)` | `(131,433)`–`(137,479)` | 100 / 2 | 4994 / 56 | 8510 | 296750 | 7945 | 2171 / 21710 | 65376 / 98144 | 8.435 |
| 10 | `[819,942)` | `(137,487)`–`(151,163)` | 123 / 5 | 5167 / 69 | 8905 | 299945 | 8154 | 2074 / 20740 | 65780 / 98548 | 8.499 |
| 11 | `[942,1070)` | `(151,167)`–`(167,283)` | 128 / 3 | 5728 / 62 | 9908 | 296272 | 8208 | 1977 / 17793 | 65952 / 98720 | 8.426 |
| 12 | `[1070,1159)` | `(167,293)`–`(197,223)` | 89 / 6 | 4738 / 48 | 8202 | 295738 | 8200 | 1895 / 17055 | 62240 / 95008 | 8.415 |
| 13 | `[1159,1174)` | `(197,227)`–`(211,229)` | 15 / 3 | 749 / 1 | 1333 | 68819 | 8150 | 1813 / 14504 | 49756 / 82524 | 3.877 |

Power size is bounded using the necessary \(B-1<\operatorname{bitlength}|Z|\) and the largest base in that shard. Global maxima are 2,596 bits for \(Z\), 33,748 for a prospective power, and 97/311 for exclusive first/second exponent caps. None of these prospective powers is evaluated by the preflight.

## Resource model and suggested smallest pilot

The allocation model reconstructs each support budget and retains the same window objects and first-prefix \(H,S,D\) integers that would be used in a later execution. Its additional cache simulation merges second-coordinate intervals by base and materializes only distinct local cache keys, with no evaluation of paired coefficients or rays. Maximum cache size was 8,796 entries. Reported forecasts add 32 MiB to measured allocation RSS and use 2.5 s plus 20 microseconds per planned ray slot, not a theorem about execution resources. One process at a time and the hard 45-second / 64 MiB old heap / 150 MiB RSS guards remain necessary on any separately authorized replay.

**Smallest proposed pilot: selector 13 only.** It contains 15 supports (3 analytic), rows \([1159,1174)\) from \((197,227)\) through \((211,229)\), 749 first slots and 1 H-only cut, 1,333 windows, 68,819 prospective rays (max 8,150 per support), and \(Z\)/power caps 1,813/14,504 bits. The allocation model measured 0.124 s / 49,756 KiB, with tentative forecasts 3.877 s / 82,524 KiB. No actual terminal pilot ran.

## Bounds-only replay

```sh
set -e
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p53_preflight.js catalog > v2-thirtyfive-fixed-p53-plan.json
for j in $(seq 1 13); do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p53_preflight.js model "$j"
done
```
Catalog replay measured 2.187 s. Models were separate consecutive processes, 0.124–0.534 s wall, 49,756–65,952 KiB peak RSS, with forecasts peaking at 8.499 s/98,720 KiB. SHA-256 including final newline: source `a7308f3946048abd8374eb2b48cf6aa80ec0f919f1aa44993ab2a6397839b435`; full concatenated plan `aaaf1a0237403d78fe09ab3826cfba07e3601bf213a502c518a24ef053c3666d`. The final source asserted the entire packed plan, row selectors and exact allocation cache counts during the observed replay.
