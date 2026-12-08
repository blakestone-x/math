# No solutions at dyadic exponent twenty-six with exactly three odd primes

**Theorem.** No integer \(67108864p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted exclusion for \(v_2(n)=26\), not a statement for higher exponents or more odd prime factors.

## Exact ordered support

Use the [normalization and ordered vertex sign](three-odd-prime.md) with
\[
 A=27,\quad t=134217728,\quad G=3489660929,\quad J=134217727,\quad U(2^{26})=1811939328.
\]
The dyadic factor in the integer is \(2^{26}=67108864\), not \(t\). With \(\alpha=G/t\), the necessary \(\alpha L_pL_qL_r>A\) limits \(p\le73\): the next ordered triple \((79,83,89)\) gives \(2036471897319317/75544179769344<27\). There is no resonance \(p=A=27\). The strict \(\alpha h_p(b)<27\) excludes \(p=3,5,7,11,13\), limits \(p=17\) to \(b=1\), \(p=19\) to \(b\le2\), and \(p=23\) to \(b\le5\). Its left sides at the respective first excluded exponents are
\[
 24427626503/805306368,\quad38386270219/1342177280,\quad52344913935/1879048192,\quad
 80262201367/2952790016,\quad94220845083/3489660928,\quad
 1573837078979/58183385088,\quad49828868405191/1841198792704,\quad
 938996905408058513/34770821197070336 .
\]
All exceed 27.

For these prescribed first factors use the [2-adic product floor \(F_2\)](v2-twentyfour-parity.md), then the [finite known-\(q\) unit window](v2-twentyfive-window.md). The strict ordered comparison gives the following second-prime caps. When the resulting upper \(CD\)-window is at most 64, test possible ordered exponent factors by the known-\(q\) parity and moduli \(3,5,7,9,11,13,25,27\). Every possible last prime exceeds the prime factors of these moduli. The [standalone startup checker](verify_v2_twentysix_window.js) verifies the exact input and excluded supports. At the support level, all 1,222 additional exclusions are due to the odd residues, not the known-\(q\) parity alone. The full lower replay uses the following strict integer caps in row order: 271, 207, 10,631, 129, 311, 469, 1,771, 3,413. The standalone startup rounds some caps one integer higher, without adding any primes; both enumerate the same support rows.

| \(p\) | \(b\) | \(F_2\) | Standalone upper bound on \(q\) | Parity-capped prime inputs | Unit-window exclusions | Retained supports |
|---:|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 14 | 271 | 51 | 4 | 47 |
| 19 | 1 | 9 | 208 | 38 | 6 | 32 |
| 19 | 2 | 6 | 10,631 | 1,289 | 1,013 | 276 |
| 23 | 1 | 21 | 130 | 22 | 1 | 21 |
| 23 | 2 | 6 | 312 | 55 | 9 | 46 |
| 23 | 3 | 21 | 469 | 82 | 5 | 77 |
| 23 | 4 | 6 | 1,772 | 265 | 80 | 185 |
| 23 | 5 | 21 | 3,414 | 471 | 104 | 367 |
| **Total** | | | | **2,273** | **1,222** | **1,051** |

## Upper mixed-limit partition

For \(p\ge29\), \(\alpha L_p<A\) and \(\alpha L_pL_q^2>A\) bounds \(q\). If \(\alpha L_pL_q<A\), the full ordered sign bounds \(r\); if \(\alpha L_pL_q>A\), doubling \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\) forces at least one of the first two exponents below \(E_0\). Equality at the limiting pair is impossible because \(Gpq\) is odd while \(At(p-1)(q-1)\) is even. The ordinary fixed or mixed checks handle all but the indicated thin-prefix pairs.

For the 18 positive pairs with \(E_0>64\), apply [the monotone mixed endpoint bounds](v2-twentyone-three-odd-prime.md) and [the signed doubly frozen tail proof](v2-eighteen-near.md) with the exact constants above. The first positive endpoint gives the largest free exponent bound and the last negative endpoint the largest last-prime cap. The negative-slope verification holds throughout the interval by monotonicity of \(H/\sigma\). An exceptional \(r\mid2U_0\) divides the fixed exponent factor (the other prefix prime factors and the factors of 27 are smaller than \(r\)); the ratio \(H_0/\sigma_0\) exceeds that factor, as required for the uniform bound. The exact retained signs and threshold comparisons exclude the indicated \(b\ge b_0,c\ge c_0\) quadrants. The complement contains 1,822 positive thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 29,311 | 50,43 | 128 | 128; 708; 790 | 241,232 |
| 29,313 | 55,46 | 128 | 128; 2,300; 2,382 | 251,240 |
| 29,317 | 55,46 | 128 | 128; 14,507; 14,589 | 267,253 |
| 29,331 | 55,46 | 128 | 128; 4,313; 4,394 | 257,245 |
| 29,337 | 55,46 | 128 | 137; 3,098; 3,179 | 254,243 |
| 29,347 | 55,46 | 256 | 256; 6,414; 6,569 | 263,251 |
| 29,349 | 55,46 | 256 | 256; 2,202; 2,356 | 254,243 |
| 29,353 | 55,46 | 256 | 280; 3,264; 3,418 | 257,247 |
| 29,359 | 55,46 | 512 | 512; 8,506; 8,806 | 267,256 |
| 29,367 | 60,49 | 512 | 1,436; 19,721; 20,020 | 278,267 |
| 29,373 | 65,52 | 2,048 | 191,831; 132,739; 195,445 | 310,303 |
| 31,181 | 50,43 | 128 | 128; 1,179; 1,271 | 241,233 |
| 31,191 | 55,46 | 256 | 256; 4,431; 4,606 | 255,245 |
| 31,193 | 55,46 | 256 | 256; 5,350; 5,525 | 256,247 |
| 31,197 | 55,46 | 512 | 1,110; 21,040; 21,381 | 273,263 |
| 31,199 | 65,52 | 512 | 160,494; 199,511; 199,852 | 306,301 |
| 37,97 | 65,52 | 2,048 | 633,626; 636,990; 638,617 | 315,312 |
| 47,61 | 55,46 | 256 | 7,936; 12,216; 12,465 | 266,264 |

Apply the [endpoint-spaced negative theorem](v2-twenty-negative.md) to the following seven particularly close negative-limit pairs. Its exact vertex spacing at the given integral \(R\) and its short retained last-power bounds apply unchanged with the present \(A,G,J,t\). The remaining 1,132 negative thin prefixes use the global last-base ceiling in the [uniform last-two exponent bound](uniform-last-two.md), never scanning every last prime through \(R\).

| \(p,q\) | Integral last-base ceiling \(R\) | Excluded quadrant \(b\ge b_*,c\ge c_*\) | \(U_0\) | Bit length of \(U\) | Short retained \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 29,379 | 142,889 | 110,62 | 74,679,077,574 | 138 | 41 |
| 29,383 | 28,879 | 106,59 | 5,910,428,726 | 131 | 39 |
| 29,389 | 13,333 | 104,58 | 3,898,709,403 | 127 | 38 |
| 29,397 | 7,878 | 102,57 | 578,787,614 | 125 | 37 |
| 29,401 | 6,573 | 102,56 | 145,243,359 | 124 | 37 |
| 31,211 | 5,002 | 97,62 | 82,078,781 | 121 | 40 |
| 43,71 | 39,690 | 91,80 | 10,856,722,888 | 127 | 52 |

## Periodically masked affine inverse replay

Use the [ordinary fixed-support and mixed routines](v2-five-three-odd-prime.md), [positive-prefix tail cut](v2-eighteen-other.md), and [constant-ceiling inverse](v2-sixteen-p17.md) with [surrogate weights](surrogate-ceiling.md). The global 2-adic product floor applies to each actual mixed cofactor. In the bounded branch, the new [periodic last-exponent masks](periodic-exponent-mask.md) discard incompatible exponent factors using local unit witnesses modulo \(5,7,9,11\). A division is taken only at the next mask-compatible exponent. We then use the full exact ceiling run and, if its unique inverse is compatible, test it with the true cofactor. This preserves coverage despite not dividing at the rejected exponents.

Run [the complete checker](verify_v2_twentysix_three_odd_primes.js) under Node.js 18+, with all nine selectors below. The standalone startup checker has no args. The optional `negative 1 --plain-d` mode disables the periodic exponent masks for a separately asserted comparison, checking the very same affine domain without that reduction.

| Scope | Coverage | Ordinary mixed pairs | Ordinary late pairs | Executed ceiling runs | Terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 1,051 low prefixes | 30,275 | 36,017 | 11,027 | 5 |
| `upper1` | 6,629 fixed supports plus ordinary positive pairs | 2,846,545 | 0 | 130,635 | 2,858 |
| `upper2` | 6,055 fixed supports plus ordinary positive pairs | 3,395,512 | 0 | 176,496 | 1,328 |
| `near 1` | 586 positive thin prefixes | 3,038,008 | 0 | 132,503 | 38 |
| `near 2` | 610 positive thin prefixes | 4,036,721 | 0 | 415,084 | 88 |
| `near 3` | 626 positive thin prefixes | 1,873,337 | 0 | 624,281 | 88 |
| `negative 1` | 493 negative thin prefixes | 0 | 0 | 1,140,229 | 42 |
| `negative 2` | 470 negative thin prefixes | 0 | 0 | 900,124 | 79 |
| `negative 3` | 169 negative thin prefixes | 0 | 0 | 587,735 | 74 |
| **Total** | Entire ordered support | **15,220,398** | **36,017** | **4,118,114** | **4,600** |

There are 23,111,062 integers in the exact affine \(D\) intervals. The masks skip 16,165,558 values before division, separately from the equal-ceiling run jumps. The 4,600 terminal equality tests are 4,001 fully fixed, 239 ordinary mixed and 360 bounded inverse calculations. All fail.
