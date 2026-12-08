# A245212 at dyadic exponent 36: exact support partition and arithmetic envelopes

**Scope.** This is a necessary-support reduction for \(n=2^{36}p^bq^cr^d\) with distinct ordered odd primes \(p<q<r\) and positive exponents. The checkers do **not** test the divisor identity at any terminal exponent tuple. In particular they do not exclude all \(v_2=36\) candidates in this scope. The neighboring \(v_2=35\) conclusion, which has different smallest-prime branches, is not used.

The identity in [A245212](https://oeis.org/A245212) is \(H(n)+\sigma(n)=2U(n)\), where \(H(n)=\sum_{e\mid n}e\tau(e)\), \(U(n)=n\tau(n)\). The three functions are multiplicative. Write \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\); these are \(H(2^{36})=G,\ \sigma(2^{36})=J,\ 2U(2^{36})=At\). For an odd prime \(v\) and \(e\ge1\), let
\[
 L_v=\frac v{v-1},\quad U_v=(e+1)v^e,\quad S_v=\frac{v^{e+1}-1}{v-1},\quad
 H_v=\frac{vU_v-S_v}{v-1},\quad s_v=S_v/U_v,\quad h_v=L_v-s_v/(v-1).
\]
Thus \(s_v\) strictly decreases with \(e\), \(h_v>1\) strictly increases, and
\[
 1/(e+1)<s_v<L_v/(e+1),\qquad
 \mathcal F=(G/t)h_ph_qh_r+(J/t)s_ps_qs_r=A. \tag{1}
\]
The expression is separately affine in the three \(s_v\) on \([0,s_v(1)]\). At a finite triple its multilinear interpolation has strictly positive weight on the all-one-exponent vertex. Here \(h_v(1)=1+1/(2v)\), \(s_v(1)=(v+1)/(2v)\); these and \(L_v\) decrease with \(v\). Any vertex having a zero \(s\) has no sigma contribution and is at most the all-infinite vertex.

## 1. The first-prime cut and the prescribed rows

At the ordered triple \((109,113,127)\), the all-infinite vertex is \(7739644317091225187/209470159230861312<37\). The all-one-exponent vertex is also below 37 by strict cross multiplication. The coordinatewise bounds therefore exclude **all** ordered supports \(p\ge109\), not just the initial triple. Any solution has \(p\le107\).

The necessary condition \((G/t)h_p(b)<A\), by \(h_q,h_r>1\), excludes \(p=3,5,7,11,13,17\). For \(p=19,23,29,31\) it gives \(b\le1,1,3,5\), respectively, by testing the first forbidden exponent. Neither 35 nor 36 is prime; no choice \(p=A-1\) arises. The new \(p=A=37\) resonance is treated in Section 3.

For a prescribed \((p,b)\), use \(P=GH_p,\ S=JS_p,\ M=At\,U_p,\ \Delta=M-P>0\). Then (1) reads \(P h_qh_r+S s_qs_r=M\). Write \(C=c+1,\ D=d+1\). For odd \(b\), the published [odd-first parity lemma](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/odd-first-parity.md) with \(s=\nu_2(p+1)\) applies (\(s<38\)). It rules out two even shifted exponents. Exactly one even forces the odd \(E\) to satisfy \(\nu_2(E+1)\ge s+2\); two odd shifted exponents require \(\nu_2(C+1)+\nu_2(D+1)=s+2\). Consequently \(CD\ge14\) for \(s=1\), and \(CD\ge3(2^s-1)\) for \(s\ge2\). To see the latter, if both valuations are at least 2, the minimum of \((2^i-1)(2^{s+2-i}-1)\) occurs at \(i=2\) or \(i=s\); valuation 1 forces the corresponding shifted exponent to be at least 5 and the other at least \(2^{s+1}-1\). For the even \(b=2,4\) rows, \(CD=4\) would mean \(c=d=1\); \(H_q(1),H_r(1)\) are odd and the checker verifies \(\nu_2(P)<2\), whereas \(S S_q(1)S_r(1)\) and \(M U_q(1)U_r(1)\) are divisible by 4. Thus \(CD\ge6\).

**The exceptional lower edge is \((p,b)=(19,1)\).** The raw floor \(CD\ge9\) is too weak. Here \(s=2\). Exactly one even shifted exponent gives \(CD\ge30\). The two odd valuations either are \(1,3\) in some order, giving \(CD\ge35\), or both are \(2\), giving \(C=D=3\) or \(CD\ge33\). But if \(C=D=3\) then \(P h_qh_r+S s_qs_r>P+S/9>M\), the last strict inequality being an exact integer comparison. Thus **\(CD\ge30\)** in the only remaining portion of this row.

Let \(F_2\) be the proved lower bound on \(CD\), and let \((N_*,D_*)=(F_2P+S,F_2 M)\). The checker verifies \(0<N_*<D_*\) on all ten prescribed rows. Necessarily
\[
 N_*L_q L_r>D_*.
\]
It first replaces \(r\) by \(q+2\), obtaining \(N_*q(q+2)>D_*(q^2-1)\). This is a decreasing multiplicative test on integers \(q\ge2\); the integer bracket endpoint \(2+\lfloor3N_* /(D_*-N_*)\rfloor\) is outside by \(L_q L_{q+2}\le L_q^2\le1+3/(q-1)\). The binary search uses the trivial positive algebraic sign at \(q=1\) only as its lower sentinel. It then replaces \(q+2\) by the least prime strictly greater than \(q\) and retains only the resulting strict tests. These are conservative prefix lists, not existence assertions.

The sign is that of \(M-\Delta q\); this is nonzero on the ten retained prime lists. For positive gap, using \(P h_q<M\), one must have
\[
 C<\frac{Pq}{(q-1)(M-\Delta q)}.
\]
For negative gap use \(R=1+\lfloor2Pq/(\Delta q-M)\rfloor\). Either \(r\le R\), or \(r-1>2\gamma/(1-\gamma)\) for \(\gamma=P L_q/M<1\). In the latter case the H contribution divided by \(M\) is less than \((1+\gamma)/2\) and \(s_qs_r<2L_q/(CD)\). Therefore \(CD<4Sq/(\Delta q-M)\). The floor of each strict rational bound is retained safely as an integer upper bound.

| \(p\) | \(b\) | \(F_2\) | Last integer \(q\) from \(q+2\) | Last retained prime \(q\) | Positive / negative | Largest positive \(C\) cap | Largest bounded-negative \(R\) / late \(CD\) cap |
|---:|---:|---:|---:|---:|:---|---:|:---|
| 19 | 1 | 30 | 2,107 | 2,099 | 118 / 191 | 351 | 165,907 / 4,726 |
| 23 | 1 | 21 | 382 | 379 | 30 / 36 | 53 | 20,909 / 593 |
| 29 | 1 | 14 | 214 | 199 | 15 / 21 | 178 | 5,646 / 159 |
| 29 | 2 | 6 | 734 | 727 | 41 / 78 | 243 | 22,106 / 414 |
| 29 | 3 | 14 | 2,577 | 2,557 | 127 / 238 | 71 | 411,892 / 5,772 |
| 31 | 1 | 93 | 177 | 173 | 12 / 17 | 16 | 20,186 / 569 |
| 31 | 2 | 6 | 473 | 467 | 29 / 51 | 386 | 11,122 / 208 |
| 31 | 3 | 93 | 688 | 683 | 56 / 57 | 62 | 355,773 / 4,982 |
| 31 | 4 | 6 | 5,457 | 5,443 | 125 / 584 | 420 | 549,342 / 6,144 |
| 31 | 5 | 93 | 15,367 | 15,361 | 721 / 1,063 | 292 | 8,810,479 / 82,034 |
| Total | | | | | **1,274 / 2,336** | | |

## 2. Upper nonresonant supports, \(p\ge41\)

Put \(\delta=p-A\), \(B_0=A(p-1)\). Here \(2\le\delta\) is even. The exact upper mixed sign of \((G/t)L_p L_q-A\) is the opposite of the sign of \(D_0=\delta q-B_0\). Indeed its cleared numerator is \(pq-tD_0\); its real crossing is strictly between \(B_0/\delta\) and \(B_0/\delta+1\) since \(p(B_0+1)<\delta t\). A prime \(q>p\) cannot have \(D_0=0\), for then \(q\mid A(p-1)\). On the positive mixed branch the all-infinite vertex is automatically above \(A\).

For \(D_0>0\), let \(q_0\) be the least prime \(>p\) with \(D_0>0\), and \(r_0\) the next prime. At each such \((p,q_0,r_0)\) the all-one-exponent vertex and the three one-infinite/two-one vertices are strictly below \(A\), by four integer tests. All four monotone bounds extend to every negative mixed support with that \(p\). The first pairs \((q_0,r_0)\) for \(p=41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107\) are respectively
\[
 (373,379),(263,269),(173,179),(127,131),(101,103),(97,101),
 (83,89),(79,83),(79,83),(83,89),(89,97),(97,101),(101,103),
 (103,107),(107,109),(109,113).
\]
If the all-infinite vertex is at most \(A\), every other vertex is at most \(A\), and the positive all-one weight rules out a solution. Thus in both mixed branches \((G/t)L_p L_qL_r>A\) is necessary. This argument is conditional on the negative mixed support for the four small vertices; it does not apply to all ordered triples with \(p\ge41\).

It follows that \((G/t)L_p L_q^2>A\). Clear denominators to obtain \(t[\delta q^2-B_0(2q-1)]<p q^2\). Since \(p(B_0+1)<\delta t\), this inequality forces \(\delta q<2(B_0+1)\). On that interval \(p q^2<t\) (for example \(p\le107,\ B_0\le3922,\ \delta\ge4\) here), so the integer quadratic is exactly \(B_0(2q-1)\ge\delta q^2\). The prime loop stops at the first failure: \(L_q^2\) decreases strictly, and the equivalent integer tests are valid on the whole support.

On the positive side let \(E_0\) be the first doubled positive integer exponent satisfying \((G/t)h_p(E_0)h_q(E_0)>A\). At least one of \(b,c\) is less than \(E_0\), by monotonicity and \(h_r>1\). Use \(E_0\le64\) for ordinary pairs, \(E_0>64\) for positive-near pairs. The maximum \(E_0=2048\) occurs at \((41,367)\); there are 5,120 ordinary and 12,766 near two-orientation prefix slots before refinements. These counts need not enumerate disjoint exponent tuples.

On the negative side set \(N_0=B_0(q-1)\). The all-infinite condition is \((tD_0-pq)r<tN_0\). The [upper symbolic floor](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/upper-symbolic-floors.md) applies without its earlier \(A=36,\ \delta=1\) exception. The code directly tests \(t D_0>pq\) and \((N_0+1)pq<tD_0\) at every admitted negative pair; these show the raw integer cap is \(\lfloor N_0/D_0\rfloor\) by testing its first larger integer. Its nominal tie \(D_0r=N_0\) is impossible for a prime \(r>q\), since such an \(r\) cannot divide \(A(p-1)(q-1)\). Thus
\[
 r\le R_0=\lfloor(N_0-1)/D_0\rfloor .
\]
This is the [nominal-prime last bound](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/nominal-prime-upper-support.md), separating \(R_0\ge5000\) (negative-near) and \(R_0<5000\) (explicit fixed triples). At \(A=37\) the smallest prime on this strip is 41, unlike \(A=36\).

| First prime | Largest retained second prime | Ordinary positive | Positive-near | Negative-near | Fixed triples |
|---:|---:|---:|---:|---:|---:|
| 41 | 739 | 53 | 7 | 5 | 6,148 |
| 43 | 509 | 36 | 5 | 3 | 3,684 |
| 47 | 337 | 22 | 2 | 1 | 2,301 |
| 53 | 239 | 14 | 0 | 0 | 1,260 |
| 59 | 193 | 7 | 1 | 0 | 1,284 |
| 61 | 181 | 5 | 1 | 0 | 982 |
| 67 | 157 | 2 | 1 | 0 | 1,033 |
| 71 | 151 | 1 | 0 | 0 | 720 |
| 73 | 139 | 0 | 0 | 0 | 509 |
| 79 | 131 | 0 | 0 | 0 | 200 |
| 83 | 131 | 0 | 0 | 0 | 110 |
| 89 | 113 | 0 | 0 | 0 | 53 |
| 97 | 113 | 0 | 0 | 0 | 20 |
| 101 | 113 | 0 | 0 | 0 | 7 |
| 103 | 113 | 0 | 0 | 0 | 3 |
| 107 | 109 | 0 | 0 | 0 | 1 |
| **Total** | | **140** | **17** | **9** | **18,315** |

The nine negative-near data \((p,q,R_0,\text{greatest prime}\le R_0)\) are
\[
\begin{gathered}
(41,373,45879,45869),(41,379,15539,15527),(41,383,10872,10867),\\
(41,389,7555,7549),(41,397,5426,5419),(43,263,16964,16963),\\
(43,269,6941,6917),(43,271,5827,5827),(47,173,10455,10453).
\end{gathered}
\]
The largest fixed nominal cap is 4,774. The 18,315 fixed ordered lines, each consisting of decimal p,q,r and newline, have SHA-256
 ac58efb663de2eac48bc3798e6e77e38761b23bbbd627a572ca0602d5fdf9db2.

### Fixed-support symbolic floors and a uniform first-slice cutoff

The four strict small vertices imply an axis test: fixing one exponent, the corner of the remaining two-face where both exponents equal one is strictly below \(A\) (interpolate the corresponding all-one and one-infinite vertices). Any other corner of that face has no sigma term and is at most its all-infinite corner. Therefore that face's all-infinite corner must be strictly above \(A\). Let \(W=(p-1)(q-1)(r-1)\), \(N=Gpqr\), \(g=N-AtW=t(N_0-D_0r)+pqr\ge t\). The one-axis test at \(v\) and shifted exponent \(B=e+1\) is
\[
 B>\frac{N}{(v-1)g}(1-v^{-B}).
\]
For \(m=\lfloor N/((v-1)g)\rfloor\), \(B\ge m+1\) passes and \(2\le B\le m-1\) fails, since \(v^B>B+1\). At \(B=m\ge2\), the only remaining test is \(v^m[N-(v-1)gm]<N\), with a positive bracket by oddness. If \(m\ge\operatorname{bitlength}N\), no such power need be made. For every supported triple \(m<3\cdot10^9\) since \(G/t<361/10\), \(v-1\ge40\), and \(pqr\le107\cdot4999^2\). If an axis has \(m\ge20000\), then \(N/g\ge40\cdot20000\); every other axis has symbolic \(m'\ge\lfloor40\cdot20000/4998\rfloor=160\), hence exponent at least \(m'-1\ge159\). Such a support can be discarded analytically by the following uniform bound; there is no need to evaluate a power of symbolic size.

In fact at least one exponent is \(<80\) on any fixed support that could satisfy (1). Here are the constants and proof. Set
\[
 D_1=tW(r-1),\quad D_2=D_1(r-1),\quad D_3=tW^2,\quad
 K_1=\lceil160D_1/(p-1)\rceil,\quad K_2=\lceil80D_2K_1/(p-1)\rceil.
\]
Write the shifted exponents in increasing order \(n\le m\le l\), taking now \(n\ge81\) by contradiction. Freezing the reciprocal \(v^{-B}\) to zero in the H-only approximation with the first one or two shifted exponents fixed gives a nonzero gap from \(A\), of size at least \(1/(D_1 n)\) or \(1/(D_2 nm)\) respectively. The denominators follow by using \(h_v=L_v(1-(1-v^{-B})/((v-1)B))\). The cleared H numerator is odd, whereas the target contains \(t\). For the approximation with all three actual shifted exponents fixed and all three reciprocals frozen, retain the sigma term; the gap is at least \(1/(D_3 nml)\), since the H numerator stays odd and the sigma numerator acquires the even factor \(W\).

The error from restoring the reciprocals in any such approximation is \(<8p^{-n}/n\): the limiting H coefficient is \(<(361/10)(41/40)^3<40\), and restoring each reciprocal changes this product by at most \(40p^{-n}/(40n)\). The sigma coefficient before the shifted exponent factors is \(<(41/40)^3<2\), and \(nml\ge4n\), so the three sigma changes sum to at most \(6p^{-n}/(4n)\). The partial H-only approximations omit sigma. All of these use telescoping with factors in \([0,1]\).

The first exact H-only approximation is strictly above \(A\) by the axis test. The second is also strictly above \(A\) because the slope of the target function in the last \(s_v\) is negative: \(G H_iH_j>J S_iS_j(r-1)\) follows from \(H_v/S_v>B-1/(v-1)>e\) and \(G\cdot80^2>J(r-1)\). The other needed strict inequality is
\[
 p^{81}>16D_3K_1K_2\,81^3 ,
\]
which is verified uniformly by \(p\ge41,\ W\le106\cdot4998^2,\ r-1\le4998\); \(p^n/n^3\) increases for \(n\ge81\). Also \(D_3K_1K_2\ge\max(D_1,D_2K_1)\). The first exact gap is therefore at least \(1/(2D_1 n)\), while the full H part loses at most \(80/((p-1)m)\), implying \(m\le K_1 n\). The second exact gap is then at least \(1/(2D_2 nm)\); losing at most \(40/((p-1)l)\) gives \(l\le K_2 n^2\). The all-frozen gap is consequently at least \(1/(D_3K_1K_2n^4)>8p^{-n}/n\), contradicting (1).

This provides safe symbolic and first-exponent resource bounds, not a per-fixed-support second-window catalog or terminal replay. In particular the argument does not count how many of the 18,315 fixed supports may have zero first windows.

## 3. The new resonant support \(p=A=37\)

Use \(B=b+1,\ X=37^b,\ K=36B\) and the prefix \(P,S,M,\Delta\) as above. The bare \(P<M\) condition gives only \(B<(t+1/36)(1-37^{-B})\) and \(b\le t-1\). The [resonant linear bound](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/resonant-linear-bound.md) gives \(X<2^{175\cdot37}\). Exact adjacent-power comparisons \(37^{1242}<2^{6475}<37^{1243}\) reduce this to \(1\le b\le1242\), in particular \(B<44p\).

The [resonant prime-spacing theorem](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/resonant-prime-spacing.md) gives
\[
 K<M/\Delta<K+1/6,\qquad K-1<P/S<K-1+1/10,\qquad q\le2K-1 .
\]
As \(K\) is even, the sign is positive at odd \(q\le K-1\), negative at odd \(q\ge K+1\); **there is no mixed equality**. This is not the \(\delta=1\) correction from the preceding dyadic exponent. The [lifted ceiling](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/resonant-lifted-ceiling.md) removes the negative late branch: all possible solutions have \(S(q-1)\le2P\), and in the negative case
\[
 r\le R=1+\lfloor Pq/(\Delta q-M)\rfloor,\qquad
 (q+2)Pq>(q+1)M(q-1).
\]
The spacing entails \(R<(6K^2+K)/5\) for possible last bases (the same upper bound on \(R\) follows by substituting the smallest odd \(q=K+1\)); in the positive case \(C<37B\). A finite rational-box sharpening at input uses \((4P+S)L_q^2>4M\), since \(CD\ge4\), with a prime sieve through 89,495. There is no direct loop over possible last primes.

The row-wise and support-wise bit checks use the [adaptive bit envelope](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/v2-twelve-p13-adaptive.md) with bit lengths \((\ell(G),\ell(J),\ell(p-1),\ell(p),\ell(p^2))=(43,37,6,6,11)\), and \(q_{\min}=41\) or known \(q\). They use the maximum positive bound at the least input prime or greatest prime below \(M/\Delta\) (the reciprocal ratio has one minimum), and the maximum negative bound at the least prime above \(M/\Delta\). At a prescribed \(q\) the same bounds apply without these endpoint relaxations. The lifted ceiling uses \(j=1\) uniformly; the checker verifies its gap and slope premises on the generated input.

For supportwise refinements use \(M_1=P+S\). In the positive case \(F=\lfloor Pq/((q-1)(M-\Delta q))\rfloor\) and \(D\le E=F+1+\lceil\log_q(2M_1(F+2))\rceil\) by the standard mutual prime-ray divisibility. In the negative case \(r\le R\), put \(K_*=3+\ell(2M_1(q+R+1))+\ell(R)\) and choose the first \(k\ge1\) with
\[
 q^k>M_1R^2((K_*+1)(k+1)+2R+1).
\]
The [uniform last-two-exponent bound](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/uniform-last-two.md) gives \(\min(c,d)<k\) and the [residue-scaled envelope](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/v2-eighteen-p19-adaptive.md) uses
\[
 C\le F=1+\lceil\log_q(2M_1(q+k+1)R^{k-1})\rceil,\qquad
 D\le E=k+\lceil\log_q(2M_1(R+k+1))\rceil .
\]
The uniform proof's target-divisibility exceptional prime is harmless: \(r\mid M\) implies \(r\mid B\), and \(P/S>B\ge r\), so both lower residual linear coefficients are positive just as in the pinned residue-scaled proof. Its original nonvanishing contradiction still holds. Use \(T=FE\) for the positive and \(T=k\max(F,E)\) for the negative branch as upper bounds on \(CD\). The same residue-scaled freezes apply with \(p=37\) because each frozen gap containing \(p\) is a nonzero integer multiple of \(p\), using the resonant nonvanishing theorem; the admissible tail denominator/error comparisons are exactly the inequalities in the earlier residue-scaled proof with these parameters. No freezing step tests a terminal value of the original identity.

| Stage | Exact count |
|:---|---:|
| Initial possible \(b\) | 1,242 |
| Whole \(b\)-rows removed by bit envelope | 1,076 |
| Prime \((b,q)\) entries visited across the other 166 rows | 127,274 |
| Additional \((b,q)\) removed by bit envelope | 29,629 |
| Additional prefixes removed by branch sharpening | 64,213 |
| Of last removals: \(q+2\) bound / bounded negative freeze / positive freeze | 52 / 34,334 / 29,827 |
| Remaining positive / negative \((b,q)\) | **18,752 / 14,680** |
| Total remaining \((b,q)\) | **33,432** |
| First exponent rows with at least one remaining entry | 141 |

There are 25 rows left by the row stage but made empty afterward; the largest \(b\) entering the support stage is 167. The largest remaining \(b=142\), largest negative \(b=81\), largest \(q=5749\). The largest positive \(C\) cap is 5,147, positive \(D\) cap 5,214; the largest negative \(R\) is 8,714,319, with maxima \(C\le135,\ D\le90,\ k\le47\) on remaining entries. The ordered support stream uses decimal b,q,branch lines, with branch 1 positive and 2 negative; SHA-256
 4bb0b179ef78ab62ab59d0e667d7920979a92a1fd75e5610bd055f3f651b3063.

For resource context, summing \(F-1\) over positive prefixes gives 366,075 prospective \(c\)-slices. The positive \((c,d)\) rectangle sizes \((F-1)(E-1)\) sum to 584,161,426. In the negative case require \(\min(c,d)<k\); with \(u=\min(k-1,F-1)\) and \(v=\min(k-1,E-1)\), the sizes \(u(E-1)+(F-1-u)v\) sum to 44,723,561. These are exact counts of **bounding boxes before any further pruning or \(r\)-recovery**, not counts of tested tuples, support triples, or terminal rays. A separate narrow analytic preflight would be needed before any practical terminal plan.

## 4. Replay and relationship to earlier scopes

Run these separately with Node.js:

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_supports.js
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p37_adaptive.js

- Nonresonant support source SHA-256 (final newline included): 88783817893d6966431300f530fc95d6fc1cbd4b135e0086b5b244cdf4678aab. Observed wall 0.15 s, peak RSS 44,132 KiB.
- Resonant arithmetic source SHA-256 (final newline included): 17356bf41d488f254acdce88bed30619af638ea599b754f41fa03739502b69f0. Observed wall 5.30 s, peak RSS 81,032 KiB.

Both sources assert deterministic arithmetic receipts, not the advisory timings/RSS, and have a 150 MiB measured-process RSS guard. No terminal enumeration was performed. The proof distinguishes disjoint first-prime branches, but the displayed support counts count different objects (prescribed and resonant \((b,q)\) entries, upper prime pairs, and upper prime triples) and should **not** be added. The fixed, mixed and prescribed classes are not closed by this note, and no claim is made for other prime-base counts.

Cross-check against the inspected repository proofs: the [dyadic-34 manuscript](https://github.com/blakestone-x/math/blob/a8969f655ba0c890988cc9614e8a1d7aaff39c54/A245212/v2-thirtyfour-three-odd-prime.md) and [dyadic-35 partition](https://github.com/blakestone-x/math/blob/1d3523648e9d3b15355794a3be873c676aef7734/A245212/v2-thirtyfive-scoped.md) cover different values of \(A\). The published generic upper-strip formulas and earlier resonant envelopes are dependencies, not new claims here. The checked pinned earlier revisions did not contain a dyadic-36 support or \(p=37\) adaptive note under the inspected corresponding filenames; this is not a repository-wide or literature priority claim.

## Independent reproduction

Both canonical sources were independently executed under the documented caps. The deterministic nonresonant and resonant JSON outputs had SHA-256 `b93d0066b462bc8f5fcb60d3593bfcb0757bd869c7aa074f275ec67cb9ad8dc0` and `1f6dec936383e9563aa07da9a51e046091e5bd0fe2991cc8916b92290fa90bbf`, respectively. The checks are arithmetic only; no terminal divisor identity comparison was added.
