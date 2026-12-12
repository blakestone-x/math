# Dyadic exponent three: reduction to the two smaller bases 5 and 23

**Theorem.** If \(8p^bq^cr^d\) belongs to [OEIS A245212](https://oeis.org/A245212), where \(p<q<r\) are distinct odd primes and \(b,c,d\ge1\), then \(p=5\) and \(q=23\). This is a computer-assisted exclusion of the complementary class. It does not exclude \((p,q)=(5,23)\).

Write \(A=4,\ t=16,\ \alpha=49/16,\ \beta=15/16\), and \(h_v,S_v,L_v\) as in the [three-prime proof](three-odd-prime.md). Since the normalized equation is \(A=\alpha\prod h_v+\beta\prod S_v\), the same unit-cube sign test as in the [dyadic exponent two proof](v2-two-three-primes.md) gives the necessary condition \(\alpha L_pL_qL_r>A\). For \(p\ge11\) the ordered upper bound is \(\alpha L_{11}L_{13}L_{17}=119119/30720<4\); thus \(p=3,5,7\).

For \(p=3\), positivity in the normalized equation and \(\alpha h_3(3)>4\) imply \(b\le2\). Apply the uniform penultimate-prime bound: with \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\), require \((\lambda+\nu/D_0)L_q^2>A\). This gives odd-integer caps \(q\le29,259\) and respectively 8 and 53 allowed primes. For \(p=5,7\), \(\alpha L_p<A\) so \(\alpha L_pL_q^2>A\) bounds \(q\). Leave \((5,23)\) out. If \(\alpha L_p L_q<A\), then \(\alpha L_p L_q L_r>A\) bounds \(r\) and the support is fixed. If \(\alpha L_pL_q>A\), double \(E\) until \(\alpha h_p(E)h_q(E)>A\), so one exponent is below \(E\), and fix it in either orientation. The limiting equality \(\alpha L_p L_q=A\) is precluded by the full dyadic parity argument.

After fixing one lower odd power \(u^e\) with the other lower prime \(v\) still having unknown exponent \(f\), write \(\gamma=\alpha h_u(e)L_v\), \(B=\beta S_u(e)\). The mixed nonresonance ensures \(\gamma\ne A\). If \(\gamma>A\), the strict inequality \(A>\gamma(1-S_v(f)/v)\) gives
\[
 f+1<\frac{\gamma L_v}{v(\gamma-A)}.
\]
The bounded \(f\) cases use the same last-base ceiling and exact prime-ray tests as the dyadic exponent two proof. If \(\gamma<A\), apply its split at \(R=1+\lfloor2\gamma/(A-\gamma)\rfloor\), its exact fixed-support checks for \(r\le R\), and its frozen-ceiling screens on the unbounded \(r>R\) part. All definitions and modular/composite policies there apply with cofactor \(8u^e\) in place of \(4u^e\). This handles the 61 possible \((b,q)\) choices for \(p=3\), together with the fixed-support and mixed branches for \(p=5,7\) in the stated scope.

## Two refinements to fixed support

### Nonzero coefficient without parity

For a fixed cofactor \(m\) and remaining odd primes \(q<r\) distinct and coprime to \(m\), let \(H=H(m),S=\sigma(m),U=U(m),R=q-1,T=r-1\). Retain the notation of the [last-two-exponent cutoff](last-two-exponents.md), with \(X=q^f,Y=r^d,B=f+1,C=d+1\) and \(IXY+LX+NY+E=0\). If \(H>SR\) and \(r\nmid 2U\), then \(I\ne0\) in any solution. For if \(I=0\), reduction modulo \(r\) gives \(r\mid BC\), while \(N>0\) and \(E>0\) force \(L<0\). The latter gives \(B<1/R+(S/H)T<r\); hence \(C\ge r\). Now \(f<d\) and \(q<r\), so \(X<Y\). The positive \(N=r[H(TC-1)-SRT]\) is greater than \(r SRT\), whereas \(|L|\le q SRT\), a contradiction. In this case the logarithmic cutoff applies even if all straightforward 2-adic tests tie.

### Oddness after freezing all three odd tails

This avoids extreme box thresholds on fixed supports very close to the top normalized limit. For a fixed support \(J\) of three odd primes let
\[
 C_\infty=\frac{H(8)}{U(8)}\prod_{w\in J}L_w,\qquad \Delta=C_\infty-2>0,\qquad K_w=\frac{C_\infty}{w-1}.
\]
Here the target is 2 after normalization by \(U(8)\), rather than \(A=4\) after normalization by \(2^3\). Let \(m\) denote the least odd exponent, attained at \(u\), and write \(B=m+1\). A previously proved lower bound \(B_0\le B\) can come from the floor propagation of the [dyadic exponent one proof](v2-one-three-primes.md). Let \(L\) be a common denominator of \(\Delta\) and all \(K_w\). If no \(K_w/\Delta\) is an integer \(\ge B_0\), then
\[
 \left|K_u/B-\Delta\right|\ge1/(LB).
\]
This is the gap obtained by freezing the other two \(h\)-factors at \(L_v,L_r\), up to the actual exponential correction \(K_u u^{-B}/B\) from \(h_u\). If \(p^{B_0}\ge2L\max K_w\), where \(p\) is the least prime, then the true gap has absolute value at least \(1/(2LB)\). But comparing the actual other two exponents \(f,d\) to their infinite-exponent limits bounds it above by
\[
 16A\left(\frac1{f+1}+\frac1{d+1}\right).
\]
Indeed each \(h\)-difference is \(S_w/(w-1)\le2/(e_w+1)\), the other local \(h\)-factors are below \(3/2\), and the normalized sigma product is no larger than \(2/(e_w+1)\) for either selected exponent. Thus the second-smallest exponent plus one is at most \(KB\), where \(K=64AL\).

The largest exponent, say \(j\), satisfies ray divisibility using the cofactor formed from \(2^3\) and the two smaller exponents. Geometric estimates as above, with \(r\) the greatest prime, give
\[
 r_\text{ray}^{\,j}\le 8At r\, B\,(f+1)\,r^{m+f}.
\]
Here \(r_\text{ray}\) is the prime actually carrying \(j\) and \(f\) now denotes the second-smallest exponent; both may be unrelated to the ordering of the primes. With bit length \(\ell(x)=\lfloor\log_2 x\rfloor+1\) this implies
\[
 j+1\le K_2 B,\qquad K_2=\ell(8At r)+2+K+(1+K)\ell(r).
\]
Hence the product of the three exponent factors is at most \(KK_2 B^3\).

After clearing all three odd local denominators and freezing their exponentially small parts, the full coefficient of the product of the odd prime powers is odd. Indeed the product from \(H\) is \(H(8)\prod w((w-1)(e_w+1)-1)\), all factors odd; the sigma and target terms are even. By the exact prime-power formulas and a telescoping bound, its absolute value in a solution is at most
\[
 16tA\cdot KK_2 B^3 r^6/p^{B-1}.
\]
For example each local \(H\)-difference is at most \(1/w^{e_w}\) multiplying other normalized \(H\)-factors bounded by \(3(e_z+1)/2\), and each sigma difference is at most \(1/w^{e_w}\) multiplying factors bounded by \(3/2\). The cleared denominator from the three local factors is at most \(r^6\); the stated constant covers every term. The ratio decreases as \(B\) increases for \(B\ge3\). If the check at \(B_0\) is below 1, the odd coefficient cannot exist. This exact analytic pruning applies to three fixed supports in this replay.

## Exact replay and scope

The [checker](verify_v2_three_except_5_23.js) defaults to the claimed scope and asserts the following counters.

| Stage | Count |
|---|---:|
| Fully fixed prime supports, of which three excluded by the new analytic test | 58 |
| Partially fixed supports | 7,500 |
| Recursive nodes | 22,568 |
| Modular pair-ray screens | 2,288,542 |
| Exact final-ray exponent recoveries / equality tests | 4,164 / 15 |
| Fixed smaller-prime-power pairs | 4,516 |
| Bounded last-prime screens / larger ceiling candidates | 18,029,194 / 4,863 |
| Last-prime terminal equality tests | 3,913 |
| Unbounded-tail exponent pairs / exact tail recoveries | 441 / 288 |
| Equalities | 0 |

The exact run took 6.333 seconds before adding the counter assertions. The only omitted pair of lower prime bases is explicitly \((5,23)\), with \(r>23\) and all odd exponents arbitrary.
