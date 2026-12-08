# No solutions at dyadic exponent twenty-seven with exactly three odd primes

**Theorem.** No integer \(134217728p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [A245212](https://oeis.org/A245212). This is an exact, computer-assisted exclusion for \(v_2(n)=27\) and exactly three distinct odd prime factors.

## Ordered support and the prescribed first exponent

Write \(H=\sum_{d\mid n}d\tau(d)\), \(S=\sigma(n)\), \(U=n\tau(n)\). The equation is \(H+S=2U\). Use the [normalized ordered vertex sign](three-odd-prime.md), with
\[
 A=28,\quad t=268435456,\quad G=7247757313,\quad J=268435455,\quad U(2^{27})=3758096384,\qquad \alpha=G/t.
\]
The integer's dyadic factor is \(2^{27}=134217728\), not \(t\). With \(L_v=v/(v-1)\), \(\alpha L_p L_q L_r>A\). At the first excluded ordered triple \((79,83,89)\), the exact product is \(4229595478419349/151088359538688<28\). Hence \(p\le73\). There is no \(p=A\) resonance, nor a top \(p=27\) prime. The necessary \(\alpha h_p(b)<28\) excludes \(p=3,5,7,11,13\) and caps the other prescribed exponents at \(b\le1,2,4\) for \(p=17,19,23\), respectively. At their first forbidden exponents, the left sides are \(3268738548163/116366770176,\ 103490726672327/3682397585408,\ 96799995747617615/3455485336354816\), respectively, all greater than 28. The support replay independently checks these bounds and the upper partition.

For each prescribed prefix use the [2-adic product floor \(F_2\)](v2-twentyfour-parity.md) and [finite known-\(q\) unit window](v2-twentyfive-window.md). At finite upper \(CD\)-windows of size at most 64, test known-\(q\) parity and moduli \(3,5,7,9,11,13,25,27\); a last prime must exceed their prime factors. The caps below are the largest **integers** satisfying the strict ordered inequality; the full checker reports the largest odd integer instead, which gives the same prime inputs. The [standalone startup checker](verify_v2_twentyseven_window.js) asserts all rows. No support is removed by the known-\(q\) parity alone once the separate starting parity floor has been imposed.

| \(p\) | \(b\) | \(F_2\) | Integer \(q\) cap | Prime inputs | Unit-window exclusions | Retained |
|---:|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 14 | 331 | 60 | 6 | 54 |
| 19 | 1 | 9 | 240 | 44 | 7 | 37 |
| 19 | 2 | 14 | 21,769 | 2,434 | 911 | 1,523 |
| 23 | 1 | 21 | 142 | 25 | 2 | 23 |
| 23 | 2 | 6 | 392 | 68 | 5 | 63 |
| 23 | 3 | 21 | 689 | 115 | 9 | 106 |
| 23 | 4 | 12 | 4,698 | 625 | 294 | 331 |
| **Total** | | | | **3,371** | **1,234** | **2,137** |

## Full upper-support split

For \(p\ge29\), \(\alpha L_p<A\). Enumerate \(q>p\) from \(\alpha L_p L_q^2>A\). Equality \(\alpha L_p L_q=A\) is impossible because \(Gpq\) is odd and \(At(p-1)(q-1)\) is even. With negative limiting gap and \(Gpq/[t(p-1)(q-1)]=g/h\), the necessary last bound is \(r\le R=\lfloor(Ah-1)/(Ah-g)\rfloor\). For \(R<5000\), directly list ordered primes \(r\le R\), totaling 21,404 fixed supports. With positive pair limit, choose the first power of two \(E_0\) with \(\alpha h_p(E_0)h_q(E_0)>A\); at least one exponent is below \(E_0\). The support replay asserts both lists of exceptional pairs, all fixed-support totals, and all ordinary pair counts.

For the 48 positive pairs with \(E_0>64\), use [monotone mixed endpoints](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tails](v2-eighteen-near.md). The first positive endpoint maximizes the free exponent bound; the last negative endpoint maximizes the last-prime cap; the negative-slope condition holds throughout by monotonicity of \(H/S\). A possible exceptional \(r\mid2U_0\) must divide the fixed exponent factor since \(r>q\ge31\) is above both fixed prime factors and the prime factors of 28. However \(H_0/S_0\) exceeds that exponent factor, as required in the uniform last-two bound. The checker verifies the signs and strict \(p^{b_0}>T_X,\ q^{c_0}>T_Y\); it replays the remaining 4,912 thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 29, 541 | 50, 43 | 128 | 128; 273; 348 | 241, 232 |
| 29, 547 | 55, 46 | 128 | 128; 469; 544 | 246, 235 |
| 29, 557 | 55, 46 | 128 | 128; 622; 697 | 248, 237 |
| 29, 563 | 50, 43 | 128 | 128; 335; 409 | 243, 233 |
| 29, 569 | 50, 43 | 128 | 128; 275; 349 | 242, 232 |
| 29, 571 | 60, 49 | 128 | 128; 7,948; 8,023 | 270, 255 |
| 29, 577 | 55, 46 | 128 | 128; 5,762; 5,837 | 267, 253 |
| 29, 587 | 55, 46 | 128 | 128; 495; 569 | 247, 236 |
| 29, 593 | 55, 46 | 128 | 128; 1,995; 2,069 | 258, 246 |
| 29, 599 | 55, 46 | 128 | 128; 845; 919 | 251, 240 |
| 29, 601 | 55, 46 | 128 | 128; 2,447; 2,521 | 260, 247 |
| 29, 607 | 55, 46 | 128 | 128; 4,255; 4,329 | 265, 251 |
| 29, 613 | 55, 46 | 128 | 128; 614; 688 | 249, 238 |
| 29, 617 | 55, 46 | 128 | 128; 714; 787 | 250, 239 |
| 29, 619 | 55, 46 | 128 | 128; 5,446; 5,520 | 267, 253 |
| 29, 631 | 55, 46 | 128 | 129; 886; 959 | 252, 240 |
| 29, 641 | 55, 46 | 256 | 256; 1,063; 1,203 | 256, 245 |
| 29, 643 | 55, 46 | 256 | 256; 1,498; 1,638 | 259, 247 |
| 29, 647 | 55, 46 | 256 | 256; 813; 953 | 254, 243 |
| 29, 653 | 55, 46 | 256 | 256; 1,383; 1,523 | 258, 247 |
| 29, 659 | 55, 46 | 256 | 256; 1,621; 1,760 | 260, 248 |
| 29, 661 | 55, 46 | 256 | 256; 1,335; 1,474 | 258, 247 |
| 29, 673 | 55, 46 | 256 | 256; 2,663; 2,802 | 264, 252 |
| 29, 677 | 60, 49 | 256 | 256; 19,296; 19,435 | 281, 266 |
| 29, 683 | 55, 46 | 256 | 256; 1,647; 1,786 | 260, 248 |
| 29, 691 | 60, 49 | 256 | 256; 7,880; 8,019 | 274, 259 |
| 29, 701 | 55, 46 | 256 | 295; 2,730; 2,868 | 265, 253 |
| 29, 709 | 60, 49 | 512 | 512; 4,297; 4,566 | 271, 258 |
| 29, 719 | 60, 49 | 512 | 512; 5,561; 5,830 | 273, 260 |
| 29, 727 | 60, 49 | 512 | 512; 14,736; 15,005 | 281, 267 |
| 29, 733 | 65, 52 | 512 | 566; 74,854; 75,123 | 296, 279 |
| 29, 739 | 60, 49 | 512 | 704; 10,474; 10,742 | 280, 266 |
| 29, 743 | 65, 52 | 1,024 | 1,024; 41,507; 42,036 | 293, 278 |
| 29, 751 | 60, 49 | 1,024 | 1,212; 25,129; 25,657 | 289, 275 |
| 29, 757 | 60, 49 | 1,024 | 1,870; 23,580; 24,107 | 290, 276 |
| 29, 761 | 65, 52 | 1,024 | 2,592; 42,074; 42,601 | 296, 282 |
| 29, 769 | 70, 55 | 2,048 | 21,509; 201,356; 202,401 | 315, 303 |
| 29, 773 | 70, 55 | 2,048 | 194,744; 157,741; 198,801 | 321, 311 |
| 31, 251 | 55, 46 | 128 | 128; 1,542; 1,629 | 249, 240 |
| 31, 257 | 55, 46 | 128 | 140; 15,318; 15,405 | 269, 256 |
| 31, 263 | 60, 49 | 256 | 256; 19,186; 19,352 | 273, 261 |
| 31, 269 | 55, 46 | 256 | 496; 10,129; 10,294 | 270, 259 |
| 31, 271 | 55, 46 | 512 | 828; 9,040; 9,362 | 270, 261 |
| 31, 277 | 65, 52 | 1,024 | 121,672; 264,552; 265,186 | 314, 307 |
| 37, 107 | 55, 46 | 128 | 128; 88,589; 88,697 | 278, 265 |
| 37, 109 | 50, 43 | 256 | 740; 4,338; 4,544 | 257, 251 |
| 41, 83 | 50, 43 | 128 | 147; 1,596; 1,712 | 242, 237 |
| 47, 67 | 60, 49 | 256 | 89,600; 13,679; 89,890 | 286, 288 |

For the 26 negative pairs with \(R\ge5000\), the [endpoint-spaced negative theorem](v2-twenty-negative.md) gives the following excluded quadrant, and a strictly shorter bound on the last retained power in that proof. The 4,140 prefixes outside these quadrants use the [uniform last-two bounds](uniform-last-two.md) and the exact ceiling rather than listing last primes. The largest \(R\) is 205,413 at \((29,787)\).

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 29, 787 | 205,413 | 115, 57 | 159,574,714,691 | 144 | 38 |
| 29, 797 | 48,005 | 111, 55 | 29,706,938,884 | 137 | 37 |
| 29, 809 | 25,338 | 109, 54 | 2,059,529,560 | 134 | 36 |
| 29, 811 | 23,520 | 109, 54 | 22,519,817,363 | 134 | 36 |
| 29, 821 | 17,375 | 108, 54 | 5,305,682,767 | 133 | 36 |
| 29, 823 | 16,524 | 108, 53 | 2,456,388,476 | 133 | 35 |
| 29, 827 | 15,060 | 108, 53 | 5,668,444,486 | 132 | 35 |
| 29, 829 | 14,425 | 108, 53 | 1,028,327,002 | 132 | 35 |
| 29, 839 | 11,945 | 107, 53 | 1,348,366,438 | 131 | 35 |
| 29, 853 | 9,680 | 107, 52 | 410,874,552 | 130 | 35 |
| 29, 857 | 9,193 | 107, 52 | 1,209,207,467 | 130 | 35 |
| 29, 859 | 8,968 | 107, 52 | 257,328,622 | 130 | 35 |
| 29, 863 | 8,554 | 106, 52 | 419,647,348 | 130 | 35 |
| 29, 877 | 7,384 | 106, 52 | 216,711,642 | 129 | 34 |
| 29, 881 | 7,112 | 106, 52 | 268,958,041 | 129 | 34 |
| 29, 883 | 6,984 | 106, 52 | 206,469,209 | 129 | 34 |
| 29, 887 | 6,743 | 106, 52 | 152,136,090 | 129 | 34 |
| 29, 907 | 5,774 | 105, 51 | 124,223,735 | 128 | 34 |
| 29, 911 | 5,617 | 105, 51 | 152,653,516 | 128 | 34 |
| 29, 919 | 5,331 | 105, 51 | 432,964,594 | 128 | 34 |
| 29, 929 | 5,017 | 105, 51 | 129,585,754 | 128 | 34 |
| 31, 281 | 78,400 | 107, 65 | 22,519,817,363 | 136 | 42 |
| 31, 283 | 26,320 | 104, 63 | 22,519,817,363 | 132 | 41 |
| 31, 293 | 6,289 | 100, 60 | 520,168,756 | 125 | 39 |
| 37, 113 | 12,544 | 95, 72 | 22,519,817,363 | 125 | 47 |
| 43, 79 | 10,192 | 89, 77 | 22,519,817,363 | 123 | 49 |

## Exact replay

Use the [ordinary fixed-support and mixed routines](v2-five-three-odd-prime.md), [positive-prefix tail cut](v2-eighteen-other.md), [constant-ceiling inverse](v2-sixteen-p17.md), and [surrogate weights](surrogate-ceiling.md). Apply the [periodic exponent jump](periodic-exponent-mask.md) in the bounded branch, now also using the [normalized modulo 32 filter](normalized-two-adic-mask.md). It has 64 classes and makes no assumption other than odd last base; see the separate proof and controlled comparison.

Under Node.js 18+, run [the complete checker](verify_v2_twentyseven_three_odd_primes.js) first with `support` and then once per selector below. The separate startup checker takes no arguments. For \(p=29\), `upper1a` covers \(q\le400\), `upper1b` covers \(400<q\le1000\) and `upper1c` covers \(q>1000\), always outside the exceptional lists. `upper2` is \(p=31\) and `upper3` is the rest. The optional comparison `negative 1 --odd-only` is not needed for coverage.

| Selector | Scope | Ordinary mixed pairs | Late patterns | Executed ceilings | Exact terminal tests |
|---|---|---:|---:|---:|---:|
| `lower 1` | 91 retained low prefixes | 1,196 | 621 | 113 | 0 |
| `lower 2` | 1,523 retained low prefixes | 12,644 | 122,573 | 337 | 0 |
| `lower 3` | 523 retained low prefixes | 23,218 | 18,917 | 577 | 1 |
| `upper1a` | ordinary mixed | 979,550 | 0 | 9,198 | 38 |
| `upper1b` | 4,107 fixed supports plus ordinary mixed where present | 5,535,720 | 0 | 34,077 | 2,723 |
| `upper1c` | 9,451 fixed supports plus ordinary mixed where present | 0 | 0 | 0 | 1,989 |
| `upper2` | 3,787 fixed supports plus ordinary mixed where present | 2,676,763 | 0 | 20,748 | 1,583 |
| `upper3` | 4,059 fixed supports plus ordinary mixed where present | 1,608,665 | 0 | 11,550 | 627 |
| `near 1` | 578 positive thin prefixes | 1,853,030 | 0 | 15,758 | 37 |
| `near 2` | 594 positive thin prefixes | 2,648,600 | 0 | 16,208 | 74 |
| `near 3` | 594 positive thin prefixes | 3,742,212 | 0 | 16,372 | 53 |
| `near 4` | 602 positive thin prefixes | 5,569,864 | 0 | 16,749 | 102 |
| `near 5` | 626 positive thin prefixes | 8,335,577 | 0 | 18,425 | 202 |
| `near 6` | 666 positive thin prefixes | 8,820,181 | 0 | 56,688 | 105 |
| `near 7` | 650 positive thin prefixes | 3,171,122 | 0 | 128,953 | 226 |
| `near 8` | 602 positive thin prefixes | 1,564,413 | 0 | 88,464 | 91 |
| `negative 1` | 495 negative thin prefixes | 0 | 0 | 217,225 | 4 |
| `negative 2` | 480 negative thin prefixes | 0 | 0 | 157,122 | 10 |
| `negative 3` | 476 negative thin prefixes | 0 | 0 | 147,972 | 9 |
| `negative 4` | 471 negative thin prefixes | 0 | 0 | 138,550 | 9 |
| `negative 5` | 468 negative thin prefixes | 0 | 0 | 133,007 | 3 |
| `negative 6` | 466 negative thin prefixes | 0 | 0 | 123,873 | 7 |
| `negative 7` | 462 negative thin prefixes | 0 | 0 | 123,971 | 4 |
| `negative 8` | 493 negative thin prefixes | 0 | 0 | 216,433 | 21 |
| `negative 9` | 329 negative thin prefixes | 0 | 0 | 138,726 | 23 |
| **Total** | Entire ordered support | **46,542,755** | **142,111** | **1,831,096** | **7,941** |

The affine intervals contain 58,600,180 integer exponent values; 55,330,723 are skipped before division by the normalized two-adic and odd masks, separate from the equal-ceiling jumps. The terminal total comprises 6,218 fixed-support, 1,590 ordinary mixed and 133 bounded inverse equality checks. All fail.
