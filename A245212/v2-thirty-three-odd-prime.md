# No solutions at dyadic exponent thirty with exactly three odd primes

**Theorem.** No integer \(1073741824p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted exclusion for \(v_2(n)=30\), limited to three distinct odd prime factors.

Use \(H(n)=\sum_{e\mid n}e\tau(e),\ S(n)=\sigma(n),\ U(n)=n\tau(n)\). The identity is \(H+S=2U\). In the [ordered normalization](three-odd-prime.md) write
\[
 A=31,\quad t=2147483648,\quad G=64424509441,\quad J=2147483647,\quad U(2^{30})=33285996544,\qquad \alpha=G/t.
\]
The necessary \(\alpha L_pL_qL_r>A\) limits \(p\le83\): the first excluded ordered triple \((89,97,101)\) gives \(56173855790419453/1814194185830400<31\). The dyadic factor of the original integer is \(2^{30}=1073741824\). The resonance is \(p=A=31\), not \(p=30\).

## Nonresonant complement \(p\ne31\)

The necessary strict \(\alpha h_p(b)<A\) eliminates \(p=3,5,7,11,13\) and bounds \(b\le1,1,2,14\) for \(p=17,19,23,29\), respectively. The [one-below spacing lemma](one-below-spacing.md) explains the \(p=29\) endpoint \(b=14\) structurally: \(W/(W-H)\) lies between 12,152 and \(12,152+1/100\), and the necessary product is \(CD\ge28\). The checker checks these rational comparisons on that row before the exact window. The [parity product floor](v2-twentyfour-parity.md) and [known-\(q\) unit window](v2-twentyfive-window.md) use odd moduli \(3,5,7,9,11,13,25,27\) for finite window cap \(CD\le64\). The \(q\) cap displayed is the largest odd integer satisfying the strict ordered bound (when the integer cap is even, it is reduced by one). These rows retain 35,495 of 73,344 prime inputs.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 14 | 775 | 130 | 105 |
| 19 | 1 | 9 | 405 | 71 | 56 |
| 23 | 1 | 21 | 189 | 33 | 32 |
| 23 | 2 | 6 | 1,157 | 182 | 120 |
| 29 | 1 | 14 | 137 | 23 | 22 |
| 29 | 2 | 6 | 255 | 44 | 39 |
| 29 | 3 | 14 | 329 | 56 | 53 |
| 29 | 4 | 6 | 533 | 89 | 81 |
| 29 | 5 | 14 | 611 | 101 | 95 |
| 29 | 6 | 4 | 1,235 | 192 | 138 |
| 29 | 7 | 14 | 1,065 | 169 | 157 |
| 29 | 8 | 6 | 1,895 | 280 | 213 |
| 29 | 9 | 14 | 1,927 | 283 | 255 |
| 29 | 10 | 6 | 4,503 | 600 | 448 |
| 29 | 11 | 14 | 4,163 | 563 | 467 |
| 29 | 12 | 6 | 94,783 | 9,128 | 1,546 |
| 29 | 13 | 14 | 24,301 | 2,690 | 1,479 |
| 29 | 14 | 28 | 729,121 | 58,710 | 30,189 |

For \(p\ge37\) one has \(\alpha L_p<A\), and \(\alpha L_pL_q^2>A\) bounds \(q\). Equality \(\alpha L_pL_q=A\) is impossible because \(Gpq\) is odd but \(At(p-1)(q-1)\) is even. For a negative mixed limit \(g/h<A\), the last integer prime cap is \(R=\lfloor(Ah-1)/(Ah-g)\rfloor\). Enumerate fixed ordered supports for \(R<5000\); the others use the negative table. For a positive limit, double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\), forcing \(b<E_0\) or \(c<E_0\). When \(E_0>64\) use the positive table. The `support` selector checks this entire partition, including the 6,814 fixed ordered supports.

For the eight positive near pairs use the [monotone endpoint proof](v2-twentyone-three-odd-prime.md) and [signed two-tail freeze](v2-eighteen-near.md). If the last prime divides \(2U_0\), it must divide the fixed exponent factor, which is less than \(H_0/S_0\); the other prime factors of \(2U_0\) are all smaller than the last prime. The exact thresholds exclude \(b\ge b_0,c\ge c_0\), leaving 800 positive thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 37, 173 | 50, 43 | 128 | 128; 1,609; 1,707 | 257, 249 |
| 37, 179 | 55, 46 | 256 | 302; 5,931; 6,118 | 271, 262 |
| 37, 181 | 55, 46 | 256 | 892; 7,155; 7,341 | 276, 268 |
| 43, 103 | 50, 43 | 128 | 128; 328; 440 | 240, 237 |
| 43, 107 | 55, 46 | 256 | 20,276; 31,467; 31,683 | 294, 290 |
| 47, 89 | 65, 52 | 4,096 | 984,397; 993,522; 997,047 | 334, 332 |
| 53, 71 | 50, 43 | 128 | 162; 216; 344 | 236, 235 |
| 53, 73 | 65, 52 | 1,024 | 313,177; 102,165; 314,295 | 314, 315 |

For four negative near pairs, the [endpoint-spaced negative proof](v2-twenty-negative.md) gives the following frozen quadrants and shorter last-power bounds. The 666 remaining thin prefixes use the [uniform last-two bound and affine inverse](uniform-last-two.md), not a scan of last primes.

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | Short \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 37, 191 | 7,068 | 99, 68 | 199,508,158,266 | 130 | 44 |
| 37, 193 | 5,101 | 99, 67 | 112,740,096 | 129 | 44 |
| 41, 127 | 5,208 | 95, 72 | 199,508,158,266 | 128 | 47 |
| 43, 109 | 23,436 | 97, 77 | 199,508,158,266 | 134 | 50 |

Run [the nonresonant checker](verify_v2_thirty_other.js) with Node.js 18+, first `support`, then the selectors below. `p29 1`, `p29 2`, `p29 3` cover \(b=1\)–11, 12–13, and 14 respectively; `upper1` is \(p=37\) and `upper2` is \(p\ge41\). Apply the [ordinary mixed bounds](v2-five-three-odd-prime.md), [positive tail remainders](v2-eighteen-other.md), [surrogate weights](surrogate-ceiling.md), [periodic jump](periodic-exponent-mask.md), and [normalized dyadic mask](normalized-two-adic-mask.md).

| Selector | Scope | Ordinary mixed pairs | Late patterns | Executed ceilings | Terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 313 retained low prefixes | 23,908 | 4,579 | 627 | 0 |
| `p29 1` | 1,968 retained low prefixes | 96,557 | 22,433 | 9,278 | 2 |
| `p29 2` | 3,025 retained low prefixes | 82,234 | 169,179 | 7,121 | 1 |
| `p29 3` | 30,189 retained low prefixes | 279,713 | 4,730,419 | 14,435 | 1 |
| `upper1` | 2,253 fixed plus ordinary mixed | 1,218,673 | 0 | 11,989 | 535 |
| `upper2` | 4,561 fixed plus ordinary mixed | 2,006,759 | 0 | 21,994 | 562 |
| `near 1` | 190 positive thin prefixes | 986,021 | 0 | 18,602 | 9 |
| `near 2` | 190 positive thin prefixes | 686,145 | 0 | 25,500 | 7 |
| `near 3` | 214 positive thin prefixes | 0 | 0 | 52,384 | 3 |
| `near 4` | 206 positive thin prefixes | 362,067 | 0 | 48,868 | 7 |
| `negative 1` | 329 negative thin prefixes | 0 | 0 | 166,073 | 11 |
| `negative 2` | 337 negative thin prefixes | 0 | 0 | 194,485 | 15 |
| **Total** | Nonresonant complement | **5,742,077** | **4,926,610** | **571,356** | **1,153** |

## Resonance \(p=31\)

The [linear-log cutoff](resonant-linear-bound.md) gives \(31^b<2^{5425}\). Exact comparison \(31^{1095}<2^{5425}<31^{1096}\) gives \(b\le1095\). For \(P=H(2^{30}31^b),S_0=\sigma(2^{30}31^b),M=2U(2^{30}31^b)\), the [resonant spacing](resonant-prime-spacing.md) gives
\[
 30B<M/(M-P)<30B+\tfrac16,\qquad q\le60B-1,\quad B=b+1.
\]
The [lifted ceiling theorem](resonant-lifted-ceiling.md) removes the high-slope side \(S_0(q-1)>2P\) and the entire late-negative branch. In the negative mixed branch the exact bound is \(r\le1+\lfloor Pq/[(M-P)q-M]\rfloor\); the necessary strict last-prime comparison is \((q+2)Pq>(q+1)M(q-1)\).

The [row and support bit comparison](v2-sixteen-p17-adaptive.md) now uses \(G<2^{36},J<2^{31},p,p-1<2^5,p^2<2^{10}\) and \(q\ge37\). The positive mixed bound is the reciprocal of a positive concave denominator on the relevant band, so it is maximized at an endpoint. The one-gap negative cap is decreasing at the negative endpoint. These estimates substitute for the looser two-gap and late caps in that proof. Then use the [branchwise residue-scaled freeze](v2-eighteen-p19-adaptive.md), since a nonzero frozen integer supplied by a hypothetical solution is divisible by \(31\).

The [adaptive checker](verify_v2_thirty_p31_adaptive.js) takes no args and asserts 938 whole-row exclusions, 23,292 support-wise bit cuts, and 48,733 branch cuts including 66 strict last-prime failures. It leaves 25,744 supports, namely 14,546 positive and 11,198 negative, with \(b\le142\), negative \(R\le5,476,065\), and integer positive bound at most 4,288. No terminal equality test is needed to remove \(b\ge143\).

Run [the resonant checker](verify_v2_thirty_p31.js) with each of the selectors below. In the bounded branch use the [uniform last-two bound](uniform-last-two.md), then the exact affine inverse with normalized masks and surrogate weights. If \(r\mid2U_0\), then \(r\mid b+1\) and the inequality \(H_0/S_0>b+1\ge r\) handles the nonvanishing clause; the other prime factors of \(2U_0\) are already smaller than \(r\). A bounded ceiling can be an odd composite; allowing all such values in the algebraic terminal test is conservative.

| Selector | \(b\) range | Positive supports | Negative supports | Mixed pairs | Ceilings | Terminal tests |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1–18 | 487 | 876 | 63,615 | 12,774 | 1 |
| 2 | 19–32 | 849 | 1,544 | 182,250 | 56,708 | 4 |
| 3 | 33–46 | 1,230 | 2,229 | 352,157 | 134,177 | 5 |
| 4 | 47–58 | 1,346 | 2,424 | 535,650 | 246,127 | 5 |
| 5 | 59–67 | 1,174 | 2,157 | 493,472 | 289,728 | 2 |
| 6 | 68–75 | 1,148 | 1,966 | 554,508 | 329,494 | 5 |
| 7 | 76–92 | 2,834 | 2 | 1,662,351 | 163 | 0 |
| 8 | 93–109 | 3,325 | 0 | 2,095,973 | 0 | 0 |
| 9 | 110–125 | 2,117 | 0 | 2,654,469 | 0 | 0 |
| 10 | 126–142 | 36 | 0 | 841,121 | 0 | 0 |
| **Total** | Resonant scope | **14,546** | **11,198** | **9,435,566** | **1,069,171** | **22** |

Across both scopes, the 39,617,756 affine exponent values have 37,370,139 modular skips before division, separately from equal-ceiling jumps. All 1,175 exact terminal equality tests fail: 1,051 fixed-support, 50 ordinary mixed, and 74 inverse checks.
