# No solutions at dyadic exponent twenty-nine with exactly three odd primes

**Theorem.** No integer \(536870912p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is a computer-assisted exclusion at \(v_2(n)=29\) with exactly three distinct odd prime factors.

Let \(H(n)=\sum_{e\mid n}e\tau(e)\), \(S(n)=\sigma(n)\), \(U(n)=n\tau(n)\). The equation is \(H+S=2U\). Use the [normalized ordered support](three-odd-prime.md) with
\[
 A=30,\quad t=1073741824,\quad G=31138512897,\quad J=1073741823,\quad U(2^{29})=16106127360,\qquad \alpha=G/t.
\]
The original dyadic factor is \(2^{29}=536870912\). The strict ordered condition \(\alpha L_pL_qL_r>A\) bounds \(p\le79\); at the next triple \((83,89,97)\) the exact product is \(7437319630901161/247939872063488<30\). The resonance \(p=A\) is absent. The prime-top row \(p=b=29\) is covered by the [separate two-integer fringe proof](v2-twentynine-top.md), needing 130,297 ordered exponent patterns but no long scan of either prime.

## Prescribed first-prime rows outside the top row

The necessary \(\alpha h_p(b)<A\) excludes \(p=3,5,7,11,13\) and leaves \(b\le1\) at \(p=17,19\), \(b\le3\) at \(p=23\), and \(b\le29\) at \(p=29\) by the [top spacing lemma](top-prime-spacing.md). The direct first-forbidden endpoint tests are also replayed. For the rows in the following table, combine the [pair parity floor \(F_2\)](v2-twentyfour-parity.md) with the [known-\(q\) window](v2-twentyfive-window.md) on finite \(CD\)-caps at most 64, using prime-unit congruences. The column \(q\) cap is the largest **odd integer** satisfying the strict ordered inequality; the checker also recovers the full integer cap. Exactly 37,650 of 155,745 prime inputs survive these necessary startup tests. There is no loop over the full top-row cap.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 14 | 547 | 94 | 89 |
| 19 | 1 | 9 | 333 | 59 | 47 |
| 23 | 1 | 21 | 171 | 30 | 29 |
| 23 | 2 | 6 | 719 | 119 | 90 |
| 23 | 3 | 21 | 4,315 | 581 | 380 |
| 29 | 1 | 14 | 127 | 21 | 21 |
| 29 | 2 | 6 | 225 | 38 | 36 |
| 29 | 3 | 14 | 277 | 49 | 48 |
| 29 | 4 | 6 | 413 | 70 | 59 |
| 29 | 5 | 14 | 457 | 78 | 76 |
| 29 | 6 | 4 | 743 | 122 | 98 |
| 29 | 7 | 14 | 671 | 111 | 110 |
| 29 | 8 | 6 | 931 | 148 | 138 |
| 29 | 9 | 14 | 933 | 148 | 148 |
| 29 | 10 | 6 | 1,299 | 201 | 169 |
| 29 | 11 | 14 | 1,261 | 195 | 192 |
| 29 | 12 | 6 | 1,787 | 267 | 204 |
| 29 | 13 | 14 | 1,681 | 253 | 253 |
| 29 | 14 | 4 | 3,235 | 447 | 262 |
| 29 | 15 | 14 | 2,245 | 324 | 321 |
| 29 | 16 | 6 | 3,479 | 477 | 358 |
| 29 | 17 | 14 | 3,033 | 424 | 409 |
| 29 | 18 | 6 | 5,143 | 675 | 534 |
| 29 | 19 | 14 | 4,217 | 567 | 541 |
| 29 | 20 | 6 | 8,393 | 1,041 | 756 |
| 29 | 21 | 14 | 6,195 | 794 | 783 |
| 29 | 22 | 6 | 17,543 | 2,007 | 761 |
| 29 | 23 | 14 | 10,169 | 1,239 | 1,201 |
| 29 | 24 | 6 | 207,527 | 18,586 | 2,731 |
| 29 | 25 | 14 | 22,235 | 2,480 | 2,400 |
| 29 | 26 | 10 | 334,231 | 28,726 | 2,646 |
| 29 | 27 | 15 | 459,461 | 38,415 | 4,485 |
| 29 | 28 | 30 | 705,605 | 56,959 | 17,275 |

## Upper mixed partition \(p\ge31\)

In this range \(\alpha L_p<A\). Enumerate \(q>p\) while \(\alpha L_pL_q^2>A\). The mixed limit \(\alpha L_pL_q\ne A\) because \(Gpq\) is odd and \(At(p-1)(q-1)\) is even. When that limit is \(g/h<A\), use \(R=\lfloor(Ah-1)/(Ah-g)\rfloor\) as last integral base cap. Enumerate fixed ordered supports when \(R<5000\); there are 20,841. For \(R\ge5000\) use the second table. When the mixed limit is \(>A\), double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\). This forces one of \(b,c\) below \(E_0\). Use the ordinary routine if \(E_0\le64\), otherwise use the first table. The `support` selector verifies the entire partition independently of the replays below.

For the 50 positive pairs with \(E_0>64\), use the [monotone mixed endpoints](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tails](v2-eighteen-near.md). The exact retained powers exclude \(b\ge b_0,c\ge c_0\). A possible exceptional last prime dividing \(2U_0\) divides the fixed exponent factor, which is smaller than \(H_0/S_0\), as required in the uniform bound; the other prime factors of \(2U_0\) are below the last prime. The remaining 5,206 positive thin prefixes are replayed exactly.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 31, 607 | 50, 43 | 128 | 128; 210; 314 | 247, 238 |
| 31, 613 | 50, 43 | 128 | 128; 204; 317 | 247, 238 |
| 31, 617 | 55, 46 | 128 | 128; 315; 390 | 250, 240 |
| 31, 619 | 50, 43 | 128 | 128; 217; 320 | 248, 238 |
| 31, 631 | 55, 46 | 128 | 128; 336; 411 | 251, 241 |
| 31, 641 | 55, 46 | 128 | 128; 311; 385 | 250, 240 |
| 31, 643 | 60, 49 | 128 | 128; 10,489; 10,564 | 280, 265 |
| 31, 647 | 55, 46 | 128 | 128; 748; 822 | 258, 246 |
| 31, 653 | 55, 46 | 128 | 128; 375; 449 | 252, 242 |
| 31, 659 | 60, 49 | 128 | 128; 5,283; 5,358 | 274, 260 |
| 31, 661 | 55, 46 | 128 | 128; 2,572; 2,646 | 268, 255 |
| 31, 673 | 55, 46 | 128 | 128; 2,260; 2,334 | 267, 254 |
| 31, 677 | 60, 49 | 128 | 128; 14,707; 14,781 | 283, 268 |
| 31, 683 | 55, 46 | 128 | 128; 578; 652 | 256, 245 |
| 31, 691 | 55, 46 | 128 | 128; 466; 540 | 254, 243 |
| 31, 701 | 55, 46 | 128 | 128; 1,091; 1,165 | 261, 249 |
| 31, 709 | 55, 46 | 128 | 128; 692; 765 | 258, 246 |
| 31, 719 | 55, 46 | 128 | 133; 620; 693 | 257, 246 |
| 31, 727 | 60, 49 | 256 | 256; 9,267; 9,407 | 282, 268 |
| 31, 733 | 55, 46 | 256 | 256; 1,514; 1,654 | 267, 255 |
| 31, 739 | 55, 46 | 256 | 256; 1,709; 1,849 | 268, 256 |
| 31, 743 | 60, 49 | 256 | 256; 4,442; 4,582 | 276, 263 |
| 31, 751 | 55, 46 | 256 | 256; 956; 1,095 | 263, 252 |
| 31, 757 | 55, 46 | 256 | 256; 2,739; 2,878 | 272, 259 |
| 31, 761 | 55, 46 | 256 | 256; 1,139; 1,278 | 265, 253 |
| 31, 769 | 60, 49 | 256 | 256; 13,611; 13,750 | 286, 271 |
| 31, 773 | 55, 46 | 256 | 256; 2,145; 2,284 | 270, 258 |
| 31, 787 | 60, 49 | 256 | 256; 5,659; 5,798 | 279, 265 |
| 31, 797 | 60, 49 | 256 | 280; 16,608; 16,747 | 288, 273 |
| 31, 809 | 60, 49 | 512 | 512; 4,452; 4,721 | 279, 266 |
| 31, 811 | 60, 49 | 512 | 512; 2,969; 3,238 | 275, 264 |
| 31, 821 | 60, 49 | 512 | 512; 6,188; 6,457 | 282, 269 |
| 31, 823 | 60, 49 | 512 | 512; 5,306; 5,575 | 280, 268 |
| 31, 827 | 60, 49 | 512 | 512; 8,143; 8,412 | 284, 271 |
| 31, 829 | 65, 52 | 512 | 512; 41,221; 41,490 | 298, 282 |
| 31, 839 | 60, 49 | 512 | 584; 7,291; 7,559 | 284, 271 |
| 31, 853 | 65, 52 | 1,024 | 1,024; 75,945; 76,473 | 306, 290 |
| 31, 857 | 60, 49 | 1,024 | 1,027; 16,518; 17,046 | 293, 279 |
| 31, 859 | 65, 52 | 1,024 | 1,071; 85,006; 85,534 | 307, 291 |
| 31, 863 | 65, 52 | 1,024 | 1,291; 352,618; 353,146 | 320, 302 |
| 31, 877 | 65, 52 | 2,048 | 4,366; 124,505; 125,550 | 314, 300 |
| 31, 881 | 65, 52 | 2,048 | 13,079; 133,056; 134,101 | 318, 305 |
| 31, 883 | 70, 55 | 2,048 | 28,505; 165,383; 166,427 | 322, 310 |
| 31, 887 | 70, 55 | 4,096 | 186,299; 398,459; 400,539 | 335, 325 |
| 37, 149 | 55, 46 | 256 | 316; 3,632; 3,825 | 262, 254 |
| 37, 151 | 60, 49 | 256 | 3,221; 28,752; 28,945 | 287, 279 |
| 41, 107 | 55, 46 | 256 | 8,972; 10,154; 10,367 | 278, 275 |
| 41, 109 | 65, 52 | 8,192 | 3,907,890; 3,934,489; 3,940,985 | 347, 345 |
| 47, 79 | 50, 43 | 128 | 415; 3,247; 3,369 | 258, 253 |
| 53, 67 | 55, 46 | 256 | 9,833; 11,192; 11,444 | 277, 276 |

For the 32 negative near pairs, use the [endpoint-spaced negative proof](v2-twenty-negative.md) and the [uniform last-two-prime bounds](uniform-last-two.md). The exact thresholds exclude \(b\ge b_*,c\ge c_*\); the other 5,148 negative thin prefixes are processed by the affine last-base inversion, without a last-prime scan.

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | Short retained \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 31, 907 | 116,486 | 115, 57 | 280,342,021,999 | 146 | 38 |
| 31, 911 | 74,454 | 114, 57 | 23,752,547,473 | 144 | 38 |
| 31, 919 | 43,484 | 112, 56 | 21,609,470,789 | 141 | 37 |
| 31, 929 | 28,800 | 111, 55 | 96,529,389,978 | 140 | 37 |
| 31, 937 | 22,767 | 111, 55 | 2,750,385,350 | 139 | 36 |
| 31, 941 | 20,634 | 110, 55 | 8,248,071,790 | 138 | 36 |
| 31, 947 | 18,114 | 110, 54 | 1,124,981,340 | 138 | 36 |
| 31, 953 | 16,166 | 110, 54 | 17,562,036,868 | 137 | 36 |
| 31, 967 | 12,976 | 109, 54 | 4,181,813,406 | 136 | 36 |
| 31, 971 | 12,295 | 109, 54 | 601,164,472 | 136 | 36 |
| 31, 977 | 11,407 | 109, 54 | 506,492,244 | 136 | 35 |
| 31, 983 | 10,648 | 109, 53 | 1,789,356,741 | 135 | 35 |
| 31, 991 | 9,791 | 108, 53 | 1,402,529,774 | 135 | 35 |
| 31, 997 | 9,241 | 108, 53 | 1,103,605,495 | 135 | 35 |
| 31, 1009 | 8,322 | 108, 53 | 228,880,666 | 134 | 35 |
| 31, 1013 | 8,060 | 108, 53 | 1,124,467,985 | 134 | 35 |
| 31, 1019 | 7,699 | 108, 53 | 1,137,181,094 | 134 | 35 |
| 31, 1021 | 7,586 | 108, 53 | 229,086,871 | 134 | 35 |
| 31, 1031 | 7,076 | 108, 53 | 459,876,509 | 134 | 35 |
| 31, 1033 | 6,983 | 108, 52 | 328,438,241 | 133 | 35 |
| 31, 1039 | 6,720 | 108, 52 | 161,881,054 | 133 | 35 |
| 31, 1049 | 6,330 | 107, 52 | 612,932,845 | 133 | 35 |
| 31, 1051 | 6,258 | 107, 52 | 434,461,476 | 133 | 35 |
| 31, 1061 | 5,925 | 107, 52 | 233,031,247 | 133 | 35 |
| 31, 1063 | 5,863 | 107, 52 | 132,405,835 | 133 | 35 |
| 31, 1069 | 5,687 | 107, 52 | 174,351,403 | 133 | 35 |
| 31, 1087 | 5,226 | 107, 52 | 114,584,377 | 132 | 34 |
| 31, 1091 | 5,136 | 107, 52 | 646,312,138 | 132 | 34 |
| 31, 1093 | 5,092 | 107, 52 | 351,232,064 | 132 | 34 |
| 31, 1097 | 5,007 | 107, 52 | 723,467,628 | 132 | 34 |
| 37, 157 | 8,867 | 98, 69 | 657,012,558 | 129 | 45 |
| 43, 97 | 120,960 | 99, 81 | 96,529,389,978 | 139 | 53 |

## Complementary exact replay

Run the [complement checker](verify_v2_twentynine_other.js) under Node.js 18+, with `support` and all 32 selectors below. For \(p=31\), `upper1a` is \(q\le1100\) and `upper1b\) is \(q>1100\), each omitting the exceptional pairs. `upper2` covers \(p\ge37\). The seven `toplow` shards are \(p=29\) at \(b=1\)–15, 16–23, 24, 25, 26, 27, and 28, respectively. Also run the two selectors of the separate top-row checker.

The complement uses the [ordinary routines](v2-five-three-odd-prime.md), [positive tail freeze](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic masks](periodic-exponent-mask.md), and [normalized dyadic filter](normalized-two-adic-mask.md). For a particularly wide positive mixed row, the [new positive affine mask](positive-affine-mask.md) avoids constructing powers at incompatible exponent pairs. It reduces the sole hard \((29,12,641)\) rectangle from 1,628,848 slots to 10,120 ordinary calls. The bounded negative masks are counted separately.

| Selector | Scope | Ordinary mixed pairs | Late patterns | Executed ceilings | Terminal tests |
|---|---|---:|---:|---:|---:|
| `lower` | 635 retained prefixes | 14,540 | 35,841 | 555 | 0 |
| `upper1a` | ordinary mixed | 7,983,497 | 0 | 60,831 | 274 |
| `upper1b` | 14,072 fixed supports and any ordinary mixed | 0 | 0 | 0 | 3,369 |
| `upper2` | 6,769 fixed supports and any ordinary mixed | 2,642,179 | 0 | 30,377 | 1,186 |
| `toplow 1` | 2,135 retained prefixes | 166,847 | 2,443 | 10,276 | 2 |
| `toplow 2` | 5,343 retained prefixes | 348,294 | 113,857 | 34,312 | 1 |
| `toplow 3` | 2,731 retained prefixes | 74,517 | 75,369 | 6,956 | 1 |
| `toplow 4` | 2,400 retained prefixes | 96,392 | 251,147 | 8,682 | 0 |
| `toplow 5` | 2,646 retained prefixes | 107,450 | 343,551 | 9,303 | 0 |
| `toplow 6` | 4,485 retained prefixes | 270,201 | 699,319 | 25,597 | 2 |
| `toplow 7` | 17,275 retained prefixes | 355,722 | 5,567,029 | 31,922 | 0 |
| `near 1` | 471 positive thin prefixes | 1,376,022 | 0 | 16,150 | 31 |
| `near 2` | 511 positive thin prefixes | 1,916,508 | 0 | 20,301 | 50 |
| `near 3` | 503 positive thin prefixes | 2,363,345 | 0 | 18,399 | 48 |
| `near 4` | 503 positive thin prefixes | 3,380,753 | 0 | 17,713 | 68 |
| `near 5` | 503 positive thin prefixes | 4,537,659 | 0 | 17,331 | 76 |
| `near 6` | 527 positive thin prefixes | 6,686,680 | 0 | 19,367 | 116 |
| `near 7` | 543 positive thin prefixes | 7,917,987 | 0 | 22,079 | 144 |
| `near 8` | 559 positive thin prefixes | 8,029,741 | 0 | 38,176 | 173 |
| `near 9` | 575 positive thin prefixes | 2,325,536 | 0 | 213,951 | 45 |
| `near 10` | 511 positive thin prefixes | 281,833 | 0 | 132,681 | 20 |
| `negative 1` | 505 negative thin prefixes | 0 | 0 | 251,261 | 9 |
| `negative 2` | 491 negative thin prefixes | 0 | 0 | 223,402 | 7 |
| `negative 3` | 485 negative thin prefixes | 0 | 0 | 189,964 | 10 |
| `negative 4` | 482 negative thin prefixes | 0 | 0 | 172,504 | 4 |
| `negative 5` | 477 negative thin prefixes | 0 | 0 | 175,740 | 9 |
| `negative 6` | 477 negative thin prefixes | 0 | 0 | 168,894 | 7 |
| `negative 7` | 475 negative thin prefixes | 0 | 0 | 154,499 | 7 |
| `negative 8` | 471 negative thin prefixes | 0 | 0 | 166,251 | 12 |
| `negative 9` | 471 negative thin prefixes | 0 | 0 | 142,741 | 3 |
| `negative 10` | 471 negative thin prefixes | 0 | 0 | 144,178 | 3 |
| `negative 11` | 343 negative thin prefixes | 0 | 0 | 232,809 | 20 |
| **Total** | Complement | **50,875,703** | **7,088,556** | **2,757,202** | **5,697** |

The bounded negative affine intervals contain 71,854,518 integer \(D\) values, with 67,173,433 rejected by modular masks before division. The 5,697 exact terminal checks are 4,496 fixed-support, 1,054 ordinary mixed, and 147 bounded inverse tests. All fail. The separate top row also fails its necessary last-base congruence at all 5,049 odd ordered ceilings.
