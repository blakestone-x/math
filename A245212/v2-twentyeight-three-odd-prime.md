# No solutions at dyadic exponent twenty-eight with exactly three odd primes

**Theorem.** No integer \(268435456p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted theorem only for \(v_2(n)=28\) and three distinct odd prime factors.

Use the [normalized ordered support inequality](three-odd-prime.md), with \(H(n)=\sum_{d\mid n}d\tau(d)\), \(S(n)=\sigma(n)\), \(U(n)=n\tau(n)\), and
\[
 A=29,\quad t=536870912,\quad G=15032385537,\quad J=536870911,\quad U(2^{28})=7784628224 .
\]
The identity is \(H+S=2U\). The dyadic factor is \(2^{28}\), not \(t\). The necessary vertex condition \((G/t)L_p L_q L_r>A\) bounds \(p\le79\), because the ordered triple \((83,89,97)\) gives \(3590430166765481/123969936031744<29\).

## Nonresonant complement \(p\ne29\)

By strict monotonicity of \(h_p(b)\), the necessary \(\alpha h_p(b)<A\) excludes \(p=3,5,7,11,13\) and leaves \(p=17,b=1\), \(p=19,b=1\) and \(p=23,b\le3\) on the prescribed side. The rest of this complement has \(p\ge31\) and \(\alpha L_p<A\). For the prescribed rows, combine the [parity product floor](v2-twentyfour-parity.md) and the [known-\(q\) unit window](v2-twentyfive-window.md) with moduli \(3,5,7,9,11,13,25,27\) for finite product cap \(CD\le64\). These are the largest admissible integer \(q\) caps; the checker logs the largest odd integer at or below each cap.

| \(p,b\) | \(F_2\) | Integer \(q\) cap | Prime inputs | Retained |
|---|---:|---:|---:|---:|
| 17, 1 | 14 | 416 | 73 | 61 |
| 19, 1 | 9 | 281 | 52 | 43 |
| 23, 1 | 21 | 156 | 27 | 26 |
| 23, 2 | 6 | 513 | 88 | 80 |
| 23, 3 | 21 | 1,220 | 190 | 172 |
| **Total** | | | **430** | **382** |

For \(p\ge31\), retain \(q>p\) only while \(\alpha L_pL_q^2>A\). The mixed limit \(\alpha L_pL_q\) cannot equal \(A\), since \(Gpq\) is odd and \(At(p-1)(q-1)\) is even. When it equals \(g/h<A\), the last integer base is at most \(R=\lfloor(Ah-1)/(Ah-g)\rfloor\). For \(R<5000\), enumerate the ordered fixed supports; for \(R\ge5000\), use the negative table below. With positive limit, double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\); at least one exponent is below \(E_0\). Use the ordinary mixed routine when \(E_0\le64\) and the positive table below otherwise. The separate `support` mode asserts this entire partition before the exact replays.

For the 17 positive pairs use [monotone mixed endpoints](v2-twentyone-three-odd-prime.md) and [the signed two-tail freeze](v2-eighteen-near.md) to exclude \(b\ge b_0,c\ge c_0\). The exact retained threshold tests are part of the certificate. A possible exceptional \(r\mid2U_0\) divides the fixed exponent factor, since \(r>q\ge37\) exceeds both fixed primes and the factors of \(A=29\). The prefix ratio \(H_0/S_0\) exceeds that exponent factor, as required by the uniform bound. There are 1,723 remaining positive thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 31, 353 | 50, 43 | 128 | 128; 462; 544 | 245, 236 |
| 31, 359 | 50, 43 | 128 | 128; 594; 676 | 248, 238 |
| 31, 367 | 50, 43 | 128 | 128; 547; 628 | 247, 238 |
| 31, 373 | 55, 46 | 128 | 128; 638; 719 | 248, 239 |
| 31, 379 | 55, 46 | 128 | 128; 8,302; 8,383 | 270, 257 |
| 31, 383 | 55, 46 | 128 | 129; 2,000; 2,081 | 258, 247 |
| 31, 389 | 55, 46 | 256 | 256; 1,756; 1,911 | 259, 249 |
| 31, 397 | 55, 46 | 256 | 256; 2,019; 2,173 | 261, 250 |
| 31, 401 | 55, 46 | 256 | 256; 5,780; 5,934 | 270, 258 |
| 31, 409 | 60, 49 | 256 | 342; 8,906; 9,060 | 274, 262 |
| 31, 419 | 60, 49 | 512 | 830; 66,713; 67,012 | 295, 281 |
| 31, 421 | 60, 49 | 512 | 1,149; 14,008; 14,307 | 282, 271 |
| 31, 431 | 70, 55 | 2,048 | 685,058; 765,366; 766,534 | 335, 328 |
| 31, 433 | 70, 55 | 4,096 | 1,368,157; 690,928; 1,375,411 | 339, 333 |
| 37, 127 | 55, 46 | 256 | 631; 10,342; 10,542 | 268, 261 |
| 47, 73 | 55, 46 | 256 | 24,446; 12,110; 24,742 | 280, 280 |
| 53, 61 | 50, 43 | 128 | 179; 152; 321 | 227, 227 |

For nine negative pairs use [endpoint spacing and the shorter last-power bound](v2-twenty-negative.md) to exclude \(b\ge b_*,c\ge c_*\) and keep 1,471 thin prefixes for the [uniform last-two and inverse replay](uniform-last-two.md).

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 31, 439 | 47,632 | 109, 61 | 10,816,972,144 | 138 | 40 |
| 31, 443 | 24,033 | 107, 60 | 2,273,510,988 | 135 | 39 |
| 31, 449 | 13,920 | 105, 59 | 46,652,230,974 | 132 | 39 |
| 31, 457 | 9,016 | 104, 58 | 683,540,219 | 130 | 38 |
| 31, 461 | 7,696 | 104, 57 | 1,164,820,564 | 129 | 38 |
| 31, 463 | 7,177 | 104, 57 | 317,514,986 | 129 | 38 |
| 31, 467 | 6,334 | 103, 57 | 180,394,756 | 129 | 38 |
| 37, 131 | 33,930 | 99, 73 | 46,652,230,974 | 132 | 48 |
| 41, 97 | 27,840 | 95, 77 | 46,652,230,974 | 130 | 50 |

Run [the nonresonant checker](verify_v2_twentyeight_other.js) with Node.js 18+, first `support` and then each selector below. Here `upper1` is \(p=31\) and `upper2` is \(p\ge37\). Both use the [fixed and ordinary mixed routines](v2-five-three-odd-prime.md), [positive tail cut](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic exponent jump](periodic-exponent-mask.md), and [normalized modulo 32 filter](normalized-two-adic-mask.md).

| Selector | Scope | Ordinary mixed pairs | Executed ceilings | Terminal tests |
|---|---|---:|---:|---:|
| `lower` | 382 low prefixes | 13,163 | 707 | 0 |
| `upper1` | 7,177 fixed supports and ordinary mixed | 3,409,753 | 39,732 | 2,667 |
| `upper2` | 5,225 fixed supports and ordinary mixed | 2,445,662 | 28,589 | 914 |
| `near 1` | 471 positive thin prefixes | 1,953,772 | 24,994 | 31 |
| `near 2` | 503 positive thin prefixes | 4,482,589 | 30,654 | 69 |
| `near 3` | 559 positive thin prefixes | 2,262,830 | 201,486 | 46 |
| `near 4` | 190 positive thin prefixes | 398,128 | 33,672 | 5 |
| `negative 1` | 495 negative thin prefixes | 0 | 272,835 | 12 |
| `negative 2` | 478 negative thin prefixes | 0 | 266,513 | 11 |
| `negative 3` | 498 negative thin prefixes | 0 | 273,174 | 14 |
| **Total** | Nonresonant complement | **14,965,897** | **1,172,356** | **3,769** |

The nonresonant proof also checks 5,098 late patterns; its intervals have 26,829,962 integer \(D\) values, 24,636,743 skipped before affine division. All terminal checks fail.

## Resonant prime \(p=29\)

By the [linear-log theorem](resonant-linear-bound.md), \(29^b<2^{5075}\), so \(b\le1044\), as \(29^{1044}<2^{5075}<29^{1045}\). Put \(P=H(2^{28}29^b), S_0=\sigma(2^{28}29^b), M=2U(2^{28}29^b), \Delta=M-P\) and \(B=b+1\). The [spacing lemma](resonant-prime-spacing.md) separates the mixed gap at the even integer \(28B\): \(28B<M/\Delta<28B+1/6\). It gives \(q\le56B-1\) with no zero gap at any allowed \(q\). The [lifted theorem](resonant-lifted-ceiling.md) rules out every high-slope row (\(S_0(q-1)>2P\)) and the entire late-negative branch. For a negative mixed gap the exact necessary test is
\[
 (q+2)Pq>(q+1)M(q-1),\qquad
 R=\left\lfloor\frac{Pq}{\Delta q-M}\right\rfloor+1
\]
where the inclusive \(R\) bound may harmlessly include an integral equality endpoint. This is the zero-lift case of the expression implemented by the checker.

Use the [row-wise bit bound](v2-sixteen-p17-adaptive.md) with \(G<2^{34}, J<2^{29}, p,p-1<2^5, p^2<2^{10}\), smallest possible \(q=31\), no late bound, and the one-gap \(R\) in place of the original twice-gap ceiling. In the positive branch the maximum of \(Pq/[(q-1)(M-\Delta q)]\) over a support interval is at an endpoint (it is the reciprocal of a positive concave function of \(q\)); in the negative branch the one-gap \(R\) decreases with \(q\). Thus replacing the cap by the computed endpoint bound is safe. The [residue-scaled branch freeze](v2-eighteen-p19-adaptive.md) then uses the fact that a nonzero frozen last gap/discrepancy from a solution is divisible by the first odd prime \(29\). It applies unchanged with the actual \(G,J,p\) and the tighter branch envelopes.

The [adaptive checker](verify_v2_twentyeight_p29_adaptive.js) asserts the full presolved domain. It removes 886 whole rows, then 24,390 support-wise bit cuts and 45,321 branch cuts (including 39 impossible last-prime signs). Exactly 23,491 generated supports remain, namely 13,291 positive and 10,200 negative; the largest \(b\) is 140, and every negative \(R\le4,529,748\). The positive cut is below 3,944 before any further arithmetic. No \(c,d,r\) equality check is used to remove the \(b\ge141\) rows.

Run [the resonant checker](verify_v2_twentyeight_p29.js) with one selector per row. It uses the ordinary mixed bound in the positive branch. The bounded negative branch uses the [uniform last-two bound](uniform-last-two.md), affine interval, constant-ceiling jump, surrogate weights and normalized residue masks. The only possible exceptional \(r\mid2U_0\) divides \(b+1\); since \(H_0/S_0>b+1\ge r\) in that case, the proof of nonvanishing still holds. We may allow all odd composite ceilings at the algebraic terminal test as conservative extra cases. None gives equality.

| Selector | \(b\) range | Positive supports | Negative supports | Mixed pairs | Executed ceilings | Terminal tests |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1–18 | 463 | 826 | 71,911 | 13,458 | 2 |
| 2 | 19–32 | 802 | 1,462 | 196,530 | 51,243 | 4 |
| 3 | 33–46 | 1,162 | 2,093 | 389,791 | 118,189 | 2 |
| 4 | 47–58 | 1,258 | 2,303 | 512,804 | 185,503 | 6 |
| 5 | 59–67 | 1,111 | 2,014 | 516,580 | 301,976 | 9 |
| 6 | 68–75 | 1,090 | 1,502 | 572,580 | 185,167 | 6 |
| 7 | 76–92 | 2,655 | 0 | 1,516,921 | 0 | 0 |
| 8 | 93–109 | 3,153 | 0 | 2,249,960 | 0 | 0 |
| 9 | 110–125 | 1,574 | 0 | 2,211,375 | 0 | 0 |
| 10 | 126–140 | 23 | 0 | 567,302 | 0 | 0 |
| **Total** | Complete resonant scope | **13,291** | **10,200** | **8,805,754** | **855,536** | **29** |

The resonant inverse steps contain 22,134,648 integer \(D\) values in their affine intervals; 21,246,690 are skipped before division, separately from the equal-ceiling jumps. Both sides together test 3,798 exact terminal equalities. All fail.
