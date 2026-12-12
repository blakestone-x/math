# Dyadic exponent thirty-five: completed positive-near thin prefixes

**Scope.** This increment excludes the 80 remaining positive-near pairs in the [a35 ordered support partition](v2-thirtyfive-scoped.md). Together with the earlier verification of \((37,1291)\), it excludes **all 81 positive-near pairs** at \(v_2(n)=35\) with exactly three distinct odd primes. This is not a full exclusion at this dyadic exponent: no ordinary positive mixed pair or fully fixed upper triple is tested in this increment.

The [positive-cuts baseline](verify_v2_thirtyfive_positive_cuts.js) gives exact bounds \((b_*,c_*)\) excluding \(b\ge b_*,\,c\ge c_*\) for all 81 pairs, by the [monotone mixed endpoint](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tail](v2-eighteen-near.md) theorems. These checkers recompute those exact signs, power thresholds and doubling cutoffs before testing all complementary thin orientations. In particular, a “thin call” counts one fixed first or second exponent in those complementary orientations; a prefix can be present in both orientations. The critical pair \((37,1291)\), with 131 calls, is deliberately absent from both checkers below.

## Selectors and predeclared bounds

1. [Away checker](verify_v2_thirtyfive_positive_away.js), selectors `1`–`4`, handles all 13 pairs with \(p\ne37\), in lexicographic groups of at most four.
2. [p37 checker](verify_v2_thirtyfive_positive_p37.js), selectors `1`–`17\), handles every remaining positive-near pair with \(p=37\), in consecutive groups of four ascending \(q\)'s from the exact support list, except for the final group of three. No selector spans two groups.

Use Node.js 18+. Each selector was predeclared with wall ceiling 75 seconds, ordinary mixed cap 10,000,000, rectangular affine and positive-mask rectangle caps 30,000,000, and late pattern cap 20,000,000; the existing per-prefix bounds on last prime and exponents are unchanged, with positive uncompressed first exponent ceiling 100,000. Before any \(p=37\) equality tests, an arithmetic-only preflight bounded each group's ordinary rectangles by at most 7,069,089, affine rectangles by at most 5,859,755, and late patterns by zero. The exact checker also asserts the per-pair work bounds. The preflight was only a workload check, not evidence against any candidate.

The exact replay uses the [ordinary finite mixed routines](v2-five-three-odd-prime.md), [positive tail control](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic masks](periodic-exponent-mask.md), and [normalized modulo 32](normalized-two-adic-mask.md). The two expected arrays independently assert every pair's analytic bounds and replay counters.

| Selector | Pairs or exact-support \(q\) band | Thin calls | Ordinary mixed pairs | Affine \(D\) | Executed ceilings | Terminal tests |
|---|---|---:|---:|---:|---:|---:|
| Away 1 | 41,257; 41,263; 41,269; 41,271 | 396 | 2,117,880 | 744,253 | 193,583 | 126 |
| Away 2 | 41,277; 41,281; 41,283; 43,199 | 428 | 1,577,782 | 2,237,899 | 563,476 | 194 |
| Away 3 | 43,211; 47,149; 53,107; 53,109 | 412 | 473,323 | 2,574,834 | 619,178 | 163 |
| Away 4 | 59,89 | 107 | 0 | 789,454 | 199,017 | 40 |
| p37 1 | (q=823)–(839) | 396 | 1,120,902 | 360,821 | 96,218 | 66 |
| p37 2 | (q=853)–(863) | 396 | 1,280,383 | 347,804 | 91,486 | 73 |
| p37 3 | (q=877)–(887) | 404 | 1,469,735 | 366,335 | 99,078 | 44 |
| p37 4 | (q=907)–(929) | 404 | 1,750,169 | 351,244 | 94,041 | 67 |
| p37 5 | (q=937)–(953) | 412 | 2,081,064 | 362,264 | 97,740 | 65 |
| p37 6 | (q=967)–(983) | 404 | 2,396,119 | 329,066 | 86,815 | 78 |
| p37 7 | (q=991)–(1013) | 420 | 2,932,576 | 363,858 | 98,862 | 117 |
| p37 8 | (q=1019)–(1033) | 412 | 3,297,267 | 331,123 | 89,703 | 102 |
| p37 9 | (q=1039)–(1061) | 428 | 3,987,160 | 370,569 | 102,977 | 164 |
| p37 10 | (q=1063)–(1091) | 420 | 4,595,465 | 338,042 | 92,816 | 205 |
| p37 11 | (q=1093)–(1109) | 428 | 5,374,134 | 351,052 | 93,139 | 118 |
| p37 12 | (q=1117)–(1151) | 428 | 6,029,002 | 345,296 | 93,233 | 136 |
| p37 13 | (q=1153)–(1181) | 436 | 6,548,272 | 381,451 | 103,967 | 224 |
| p37 14 | (q=1187)–(1213) | 452 | 7,069,089 | 463,204 | 125,097 | 264 |
| p37 15 | (q=1217)–(1231) | 452 | 6,873,446 | 600,989 | 160,952 | 264 |
| p37 16 | (q=1237)–(1277) | 476 | 4,903,262 | 2,576,485 | 645,763 | 192 |
| p37 17 | (q=1279)–(1289) | 385 | 0 | 4,990,826 | 1,227,625 | 73 |
| **Total** | 80 positive-near pairs | **8,496** | **65,877,030** | **19,576,869** | **4,974,766** | **2,775** |

No late patterns occur. Residue masks skip 13,248,351 affine \(D\) values before division. All 2,775 exact terminal equality tests fail. The first critical pair's 29 failed terminal tests are not included here.

## Explicit remaining scope

The [prescribed rows and critical pairs](v2-thirtyfive-scoped.md), [all negative-near pairs](v2-thirtyfive-negative-near.md), and this positive-near increment cover only their stated domains. The remaining **245 ordinary positive mixed pairs** and **31,000 fully fixed upper prime triples** are untested here. The already proved symbolic partition is not a proof about those exponents.
