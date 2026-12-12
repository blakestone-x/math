# Dyadic exponent nineteen: exact complement of the \(p=b=19\) top row

**Theorem.** No integer \(524288p^bq^cr^d\) with distinct odd primes \(p<q<r\), positive \(b,c,d\), and \((p,b)\ne(19,19)\) belongs to [OEIS A245212](https://oeis.org/A245212). The top row has [separate low](v2-nineteen-top-lower.md) and [high](v2-nineteen-high.md) proofs.

Use the [usual normalization and ordered sign](three-odd-prime.md) with \(A=20,\alpha=19922945/1048576,\beta=1048575/1048576\). The necessary \(\alpha L_pL_qL_r>A\) restricts \(p\le53\): the next ordered triple \(59,61,67\) gives a value below 20. The individual condition \(\alpha h_p(b)<20\) excludes \(p=3,5,7\), limits \(p=11,13\) to \(b=1\), \(p=17\) to \(b\le5\), and \(p=19\) to \(b\le19\). The exact \(\alpha h_p\) values at the first excluded exponent for those seven primes are, respectively,
\[
 139460615/6291456,\quad43830479/2097152,\quad42692025/2097152,\quad
 3845128385/190316544,\quad1773142105/88604672,\quad
 126596286875585/6327518887936,\quad
 788417401667204267768841898714495/39415944008219710658556042674176,
\]
all greater than 20. There is no resonance \(p=A=20\), since 20 is not prime.

For a fixed first factor put \(\lambda=\alpha h_p(b),\ \nu=\beta S_p(b),\ D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The [penultimate-prime condition](three-odd-prime.md) \((\lambda+\nu/D_0)L_q^2>A\) yields these exact starts, not including the separately proved top row. The integer cap is found by monotone binary search and its prime scan stops there, using a common sieve through 250,000.

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Admissible primes \(q\) |
|---:|---:|---:|---:|---:|
| 11 | 1 | 5 | 1,465 | 227 |
| 13 | 1 | 4 | 295 | 56 |
| 17 | 1 | 4 | 129 | 24 |
| 17 | 2 | 4 | 275 | 51 |
| 17 | 3 | 4 | 649 | 111 |
| 17 | 4 | 4 | 3,413 | 473 |
| 17 | 5 | 8 | 61,533 | 6,182 |
| 19 | 1 | 4 | 107 | 20 |
| 19 | 2 | 4 | 175 | 32 |
| 19 | 3 | 4 | 253 | 46 |
| 19 | 4 | 4 | 347 | 61 |
| 19 | 5 | 4 | 463 | 82 |
| 19 | 6 | 4 | 605 | 102 |
| 19 | 7 | 4 | 787 | 130 |
| 19 | 8 | 4 | 1,027 | 164 |
| 19 | 9 | 4 | 1,355 | 209 |
| 19 | 10 | 4 | 1,839 | 274 |
| 19 | 11 | 4 | 2,613 | 371 |
| 19 | 12 | 4 | 4,059 | 552 |
| 19 | 13 | 4 | 7,721 | 971 |
| 19 | 14 | 4 | 35,375 | 3,759 |
| 19 | 15 | 5 | 45,127 | 4,676 |
| 19 | 16 | 7 | 35,897 | 3,805 |
| 19 | 17 | 10 | 83,487 | 8,143 |
| 19 | 18 | 19 | 247,765 | 21,847 |

For \(p\ge23\), \(\alpha L_p<20\), so the condition \(\alpha L_pL_q^2>20\) bounds the second prime. If \(\alpha L_pL_q<20\), the ordered sign bounds \(r\) as well and the primes are all fixed. If \(\alpha L_pL_q>20\), double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>20\), then fix one of the first exponents below \(E_0\). Equality at the mixed limit is impossible: its cleared left numerator \(19922945pq\) is odd and the right numerator \(20\cdot1048576(p-1)(q-1)\) is even. Only five positive-limit supports have \(E_0>64\), and these use the following sharper restriction.

## Five doubly frozen near pairs

The [doubly frozen proof at exponent 18](v2-eighteen-near.md) applies unchanged to these five pairs with the exact multipliers \(G=19922945,J=1048575,t=1048576\). More explicitly, for each pair fix either base at an exponent \(e<E_0\); in the region \(b\ge b_0,c\ge c_0\), use exactly the positive mixed \(F\) and negative bounded \(F\) envelopes of that proof to bound \(B,C,D\). For a negative mixed prefix the verifier checks \(S_0(v-1)\le2H_0\), so there is no late branch. The exceptional possibility \(r\mid2U_0\) would imply \(r\mid e+1\) (or \(r=5\), which is impossible here). In that case \(H_0/S_0>e+1\) proves the same logarithmic envelope by positive residual coefficients. With \(w=p-1,z=q-1\), the later two-threshold tail proof needs
\[
 G(z(c_0+1)-1)>Jwz,\quad G(w(b_0+1)-1)>Jwz,\quad p^{b_0}>T_X,\quad q^{c_0}>T_Y,
\]
where \((T_X,T_Y)\) are its explicit bounds derived from the maximum exponent factors. These are all checked exactly. The two signed lower gap corrections make the frozen gap positive, giving a uniform last-base ceiling; for a small final power one retains \(r\) and uses the positive lower tail, and for a large final power one freezes all three factors and uses oddness. In both regimes the absolute error is less than 1 against the nonzero frozen integer. The only residual prefixes have \(b<b_0\) or \(c<c_0\).

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 23,137 | 55,48 | 128 | 135,8331,8398 | 231,220 |
| 23,139 | 50,45 | 256 | 205,2384,2468 | 222,213 |
| 29,61 | 55,48 | 256 | 67798,6290,67870 | 251,253 |
| 31,53 | 50,45 | 128 | 263,2749,2811 | 217,212 |
| 37,41 | 50,45 | 128 | 109,98,164 | 187,187 |

## Exact replay

[The checker](verify_v2_nineteen_other.js) uses the [fixed-support and mixed procedures](v2-five-three-odd-prime.md), the [positive prefix tail cut](v2-eighteen-other.md), and the [bounded ceiling-run inverse](v2-sixteen-p17.md). In the ordinary late branch it limits \(D\) simultaneously by its own local bound and the product bound \(CD<K\); since \(C\ge2\), it is sufficient to inspect \(D\le\lfloor K/2\rfloor\) before applying the original \(C\)-dependent limit. This removes no pair that would otherwise reach an exact test. If a composite integer survives the last-base congruences, it is allowed into the algebraic terminal equality test.

Run Node.js 18+ with modes `lower`, `upper`, and `near`; the last has optional single-pair selectors row by row (e.g. `near 23,137`). Each asserted scope gives:

| Mode | Coverage | Ordinary mixed pairs | Late pairs | Bounded ceiling runs | Exact equality tests |
|---|---|---:|---:|---:|---:|
| Lower regular | 52,368 prescribed \((p,b,q)\) prefixes | 782,306 | 2,644,910 | 702,971 | 324 |
| Upper regular | 4,708 fully fixed supports plus ordinary positive-limit pairs | 1,839,435 | 0 | 462,496 | 2,175 |
| Five near pairs | 481 thin prefixes | 2,054,463 | 0 | 1,257,514 | 1,316 |
| **Total** | Entire complement of the top row | **4,676,204** | **2,644,910** | **2,422,981** | **3,815** |

All exact equality tests fail. Upper regular checks comprise 1,419 fixed, 391 ordinary mixed and 365 bounded inverse equality tests. Near checks comprise 568 ordinary mixed and 748 bounded inverse tests.
