# Dyadic exponent twenty-two: exact complement of smallest prime 23

**Theorem.** No integer \(4194304p^bq^cr^d\) with distinct odd primes \(p<q<r\), \(p\ne23\), and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). The resonant prime 23 is treated separately.

Use the [normalized equation and ordered support theorem](three-odd-prime.md) with \(A=23,t=8388608,G=184549377,J=8388607\), and \(\alpha=G/t\). The necessary \(\alpha L_pL_qL_r>A\) leaves \(p\le61\), since the next ordered triple \((67,71,73)\) gives \(21362267068799/930128855040<23\). The individual requirement \(\alpha h_p(b)<23\) excludes \(p=3,5,7,11\), limits \(p=13\) to \(b=1\), \(p=17\) to \(b\le2\), \(p=19\) to \(b\le4\). The exact values at the first excluded exponents for these seven primes are
\[
 430615213/16777216,\quad2030043147/83886080,\quad2768240655/117440512,\quad
 4244635671/184549376,\quad16424894553/708837376,\quad
 1896613947429/82426462208,\quad955766274983463/41542047760384,
\]
respectively. All exceed 23. The dyadic factor in the integer is \(4194304=2^{22}\), not \(t\).

For a fixed \(p,b\), set \(\lambda=\alpha h_p(b),\ \nu=(J/t)S_p(b),\ D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The strict support sign \((\lambda+\nu/D_0)L_q^2>A\) gives these integer caps:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Admissible prime count |
|---:|---:|---:|---:|---:|
| 13 | 1 | 4 | 2,391 | 349 |
| 17 | 1 | 4 | 207 | 39 |
| 17 | 2 | 4 | 1,967 | 290 |
| 19 | 1 | 4 | 157 | 29 |
| 19 | 2 | 4 | 383 | 68 |
| 19 | 3 | 4 | 1,339 | 209 |
| 19 | 4 | 6 | 74,543 | 7,344 |

For \(p\ge29\), \(\alpha L_p<A\) and \(\alpha L_pL_q^2>A\) bounds the second prime. A negative top mixed pair \(\alpha L_pL_q<A\) supplies a last-prime ceiling from the ordered sign. A positive top mixed pair has a finite doubled cutoff \(E_0\), defined by \(\alpha h_p(E_0)h_q(E_0)>A\), which forces \(b<E_0\) or \(c<E_0\). The numerator \(Gpq\) is odd while \(At(p-1)(q-1)\) is even, excluding exact equality at the pair limit.

For the six heavy positive mixed pairs, use the [monotone endpoint method](v2-twentyone-three-odd-prime.md) and [two-frozen-tail proof](v2-eighteen-near.md) with this exact dyadic cofactor. In each orientation fix the exponent below \(E_0\); locate its exact sign crossing by binary search. In the positive interval the upper bound for the remaining known-base exponent occurs at the first positive prefix; in the negative interval the last-base cap occurs at the last negative prefix. The checked slope condition in the negative interval suffices monotonically, since the ratio \(H/\sigma\) increases with the fixed exponent. For any exceptional last prime dividing \(2U_0\) the exponent factor of the prefix is divisible by that prime, as \(r>23\). The prefix \(H/\sigma\) ratio exceeds that factor, giving the required nonvanishing. The resulting uniform exponent envelopes make both retained signs positive and the actual lower powers exceed the exact freeze thresholds at \(b\ge b_0,c\ge c_0\). This leaves 618 positive thin prefixes:

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 29,101 | 50,43 | 128 | 128; 2,357; 2,458 | 229,221 |
| 29,103 | 50,43 | 128 | 206; 3,067; 3,168 | 232,225 |
| 29,107 | 70,55 | 2,048 | 7,831,685; 2,068,746; 7,834,540 | 325,323 |
| 31,83 | 50,43 | 128 | 182; 4,515; 4,623 | 234,226 |
| 37,59 | 75,58 | 2,048 | 7,539,647; 4,679,781; 7,541,972 | 325,324 |
| 43,47 | 50,43 | 128 | 262; 184; 402 | 207,208 |

The remaining unusually close negative pair \((29,109)\) has \(r\le6955\). The [endpoint-spaced negative proof](v2-twenty-negative.md) here gives \(U_0=327667236\), universal bound \(U\) of bit length 112, and short retained-\(r\) bound \(D_T=42\). The \(X,Y\) threshold bit lengths are 439 and 436, and the exact comparisons certify \(b<91\) or \(c<65\). Its 154 thin prefixes are replayed with a uniform last-two cutoff and the ceiling, not by scanning the last prime.

## Exact replay

Run [the nonresonant checker](verify_v2_twentytwo_other.js) under Node.js 18+ with modes `lower`, `upper`, `near`, `negative`. It uses the [ordinary mixed and fixed routines](v2-five-three-odd-prime.md), [positive prefix cut](v2-eighteen-other.md), and the [surrogate](surrogate-ceiling.md) [ceiling-run inverse](v2-sixteen-p17.md). All scopes and terminal totals are asserted.

| Mode | Coverage | Ordinary mixed pairs | Late pairs | Bounded ceiling runs | Terminal tests |
|---|---:|---:|---:|---:|---:|
| Lower | 8,328 fixed-prefix supports | 29,649 | 108,176 | 36,408 | 20 |
| Upper regular | 3,026 fully fixed supports plus ordinary positive pairs | 1,082,136 | 0 | 254,333 | 886 |
| Positive near | 618 thin prefixes | 1,525,598 | 0 | 2,321,524 | 582 |
| Negative thin | 154 thin prefixes | 0 | 0 | 1,180,076 | 207 |
| **Total** | Entire nonresonant complement | **2,637,383** | **108,176** | **3,792,341** | **1,695** |

None of the terminal tests gives an equality.
