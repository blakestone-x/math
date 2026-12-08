# No solutions at dyadic exponent twenty-four with exactly three odd primes

**Theorem.** No integer \(16777216p^bq^cr^d\) with \(p<q<r\) distinct odd primes and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted proof for \(v_2(n)=24\); it does not assert the result for higher dyadic exponents or more odd prime factors. Together with the preceding exclusions, this forces divisibility by \(2^{25}=33554432\) in the exactly-three-distinct-odd-prime class.

## Ordered support and the parity product floor

Use the [normalized equation and ordered vertex bound](three-odd-prime.md) with
\[
 A=25,\quad t=33554432,\quad G=805306369,\quad J=33554431,\quad U(2^{24})=419430400.
\]
The original dyadic factor is \(2^{24}=16777216\), not \(t\). The strict sign \(\alpha L_pL_qL_r>A\), with \(\alpha=G/t\), limits \(p\le67\), since the next ordered triple \((71,73,79)\) gives \(47105475704519/1884416901120<25\). No resonance \(p=A=25\) is possible. The individual necessary \(\alpha h_p(b)<25\) excludes \(p=3,5,7,11\), limits \(p=13\) to \(b=1\), \(p=17\) to \(b\le2\), \(p=19\) to \(b\le3\), and \(p=23\) to \(b\le11\). At the respective first excluded exponents the exact ratios are
\[
 5637144583/201326592,\quad8858370059/335544320,\quad1725656505/67108864,\quad
 18522046487/738197504,\quad71672266841/2835349504,\quad
 8276133554213/329705848832,\quad547739595858147/21864235663360,\quad
 239013537924344032468272871/9559326079026938286964736 .
\]
Every value exceeds 25.

For \(p<25\) the [new 2-adic product sieve](v2-twentyfour-parity.md) supplies the exact rows of the prescribed second-prime search. It raises the lower exponent-factor product bound from \(F_0\) to \(F_2\), then tests the exact sign \((P+S/F_2)L_q L_{q+2}>W\) for the fixed prefix \(P=H(m),S=\sigma(m),W=2U(m)\). All 17 rows and counts are in the proof and standalone checker. They reduce the prescribed prime/exponent supports from 45,076 to 9,716. In the hardest fixed row \(p=23,b=11\), the floor is \(F_2=62\) instead of 22; the \(q\) cap is 18,333 instead of 290,451.

For each fixed first factor in the ordinary mixed and negative thin-prefix runs, use this same product floor \(CD\ge F_2\) with its own exact \(H,S,W\). In the positive branch this raises the lower \(d\)-bound at a given \(C\); in the ordinary late branch it raises the lower \(c\)-bound at a given \(D\); in the bounded affine branch it intersects the ordinary interval with \(D\ge\lceil F_2/C\rceil\). These are safe one-sided restrictions on the exponent ranges, not congruences on the synthetic cofactor.

## Mixed support at \(p\ge29\)

Since \(\alpha L_p<A\), the necessary \(\alpha L_pL_q^2>A\) bounds \(q\). If \(\alpha L_pL_q<A\), the original ordered sign also bounds \(r\). If that mixed limit exceeds \(A\), double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\) and take one exponent below \(E_0\). Exact equality at the mixed limit is impossible by the odd numerator \(Gpq\) versus the even \(At(p-1)(q-1)\).

For the five positive-limit pairs with \(E_0>64\), use the [binary mixed endpoints](v2-twentyone-three-odd-prime.md) and the [signed doubly frozen comparison](v2-eighteen-near.md) with the exact dyadic constants above. Split the oriented fixed exponent at the first nonnegative mixed gap; the slope and exact crossing checks appear in the verifier. The positive bound on the free lower exponent is largest at the first positive endpoint; the bounded-negative last-prime ceiling is largest at the last negative endpoint. If a last prime divides the fixed-prefix target \(2U_0\), it is larger than 25 and divides that prefix's exponent factor, while \(H_0/\sigma_0\) exceeds that factor. Thus the exceptional case of the logarithmic bound still has a nonzero frozen coefficient. The uniform exponent-factor bounds give the two strict retained signs and the large-power threshold comparisons for the excluded quadrant \(b\ge b_0,c\ge c_0\). The remainder contains 479 thin prefixes:

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 29,163 | 50,43 | 128 | 128; 2,102; 2,194 | 238,229 |
| 29,167 | 55,46 | 256 | 256; 10,252; 10,428 | 254,244 |
| 29,173 | 60,49 | 1,024 | 95,395; 99,243; 99,921 | 291,286 |
| 37,73 | 50,43 | 128 | 508; 2,930; 3,046 | 239,235 |
| 41,61 | 50,43 | 128 | 1,187; 5,524; 5,649 | 246,243 |

For the four closest negative-limit supports, use the [endpoint-spaced negative proof](v2-twenty-negative.md) with the same \(A=25,G,J,t\). Its exact vertex separation gives the first-factor envelope \(U_0\), and the argument gives the sharper \(D_T\) when the last power is retained:

| \(p,q\) | Integral ceiling \(R\) | Excluded quadrant \(b\ge b_*,c\ge c_*\) | \(U_0\) | Bit length of \(U\) | \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 29,179 | 7,787 | 96,62 | 328,835,270 | 118 | 41 |
| 29,181 | 5,250 | 95,61 | 2,512,555,869 | 117 | 40 |
| 31,127 | 7,875 | 93,66 | 2,512,555,869 | 117 | 43 |
| 43,59 | 5,075 | 82,76 | 2,512,555,869 | 113 | 49 |

The resulting 623 thin prefixes use the corresponding global \(R\) in the [uniform last-two exponent bound](uniform-last-two.md); they do not scan last primes.

## Exact replay

Run [the exact checker](verify_v2_twentyfour_three_odd_primes.js) under Node.js 18+ with `lower`, `upper`, `near`, `negative`. The small [independent startup checker](verify_v2_twentyfour_parity.js) takes no arguments. The combined checker uses the [ordinary mixed and fixed routines](v2-five-three-odd-prime.md), [positive prefix tail cut](v2-eighteen-other.md), and [constant-ceiling inverse](v2-sixteen-p17.md) with [exact surrogate weights](surrogate-ceiling.md).

| Scope | Coverage | Ordinary mixed pairs | Ordinary late pairs | Bounded ceiling runs | Terminal checks |
|---|---:|---:|---:|---:|---:|
| Lower | 9,716 prescribed prefixes | 215,641 | 1,014,528 | 292,459 | 84 |
| Upper regular | 5,585 fully fixed supports plus ordinary positive pairs | 3,355,756 | 0 | 802,015 | 1,566 |
| Positive thin | 479 prefixes | 1,414,997 | 0 | 1,638,177 | 475 |
| Negative thin | 623 prefixes | 0 | 0 | 4,757,040 | 954 |
| **Total** | Entire ordered support | **4,986,394** | **1,014,528** | **7,489,691** | **3,079** |

The bounded intervals contain 11,115,989 last-exponent values. The 3,079 exact terminal tests comprise 1,142 fully fixed, 263 ordinary mixed and 1,674 bounded inverse tests, all failing.
