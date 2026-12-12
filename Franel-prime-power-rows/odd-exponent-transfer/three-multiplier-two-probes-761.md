# Two power probes extend three-adic splitting through depth 15

Use \(P=3^q,\ U=P/3,\ R=2^{2(P-U)}\), \(C_{P,k}=(-1)^k\binom{2P-1}{k}\), and the half-row functions
\[
 H_P(z)=\sum_{k<P}(-1)^k C_{P,k}^z,\qquad
 D_q(z)=H_P(z)-R^z H_U(z),\qquad f_q(z)=D_q(z)/3^{3q-1}.
\]
By [batch 752](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/three-multiplier-two-splitting-752.md), \(f_q\) is an integral restricted series with \(f_q(z)\equiv z-z^4\bmod3\) for \(q\ge2\), and exact zeros 0 and 1. The first digit counts four roots on the closed unit disk over \(\mathbb C_3\), with multiplicity.

**Criterion.** All four roots are distinct in \(\mathbb Z_3\), with residues \(0,1,4,7\bmod9\), if and only if
\[
                    f_q(4)\equiv f_q(7)\equiv0\bmod81.
\]
For sufficiency, expand \(f_q(1+h)=a_1h+a_2h^2+a_3h^3+\cdots\), with \(a_3\equiv-1\bmod3\). Subtract twice the probe at 4 from the probe at 7: the result modulo 81 is \(18a_2\), forcing \(a_2\equiv0\bmod9\). The first probe then gives \(a_1\equiv9\bmod27\). Thus \(f_q(1+3t)/27\) is an integral restricted series reducing to \(t-t^3\bmod3\), with three simple roots. For necessity, factor the four roots out by Weierstrass preparation. At either probe, the factor from the root with the same residue modulo 9 is divisible by 9; the other two factors from the \(1\bmod3\) cluster are divisible by 3. This gives divisibility by \(81\). The root \(0\bmod3\) is the exact zero at 0.

The [checker](verify-three-multiplier-two-probes-761.js) evaluates the two integer powers modulo \(81\cdot3^{3q-1}\) without using logarithms. It updates \(C_{P,k}\) by \(1-2(P/3^{v_3(k)})/(k/3^{v_3(k)})\) with batch inverses of the denominators. All inverses are of units. At depths **13, 14 and 15**, both probes vanish; at comparison depth 3 the probes are \(54,27\bmod81\), and at depth 4 both vanish. An independent logarithmic calculation gave \([a_1,a_2]\equiv[9,18]\bmod27\) at depths 13 and 14. Combined with batch 752, splitting is certified at all depths **4 through 15**. By [batch 754](https://github.com/blakestone-x/math/blob/2842b82090ec7154510a305da6c8c7026d315dc1/Franel-prime-power-rows/odd-exponent-transfer/multiplier-two-rational-all-odd-754.md), the roots at \(4,7\bmod9\) are irrational. There is no claim of splitting at every depth.

## An all-depth third probe: \(f_q(-1)\equiv4\bmod27\)

This statement holds for all \(q\ge3\), independently of the finite calculation.

Put \(L=\log(-2)\) and \(S(N;t)=\sum_{j=1}^{2N}(-1)^{j-1}e^{jt}/j\). The reciprocal-binomial identity
\[
 \sum_{k=0}^n \binom nk^{-1}=(n+1)2^{-(n+1)}\sum_{j=1}^{n+1}2^j/j
\]
follows from the recurrence \(S_n=(n+1)S_{n-1}/(2n)+1\) for the sum on the left: pair the terms with indices \(k,n-1-k\) after writing \(1/\binom nk=(n-k)/(n\binom{n-1}k)\) for \(k<n\). The value \(H_P(-1)\) is the unsigned reciprocal half-row sum by the signs in \(C_{P,k}\). Therefore
\(2^{2P} D_q(-1)=-P S(P;L)+U S(U;L)\).

Define \(F_j(X)=\sum_{1\le u<X,\,3\nmid u}u^{-j}\) for \(X=P\) or \(3P\). At \(t=0\), \(S(N;0)=H_{2N}-H_N\) for ordinary harmonic numbers; the multiples of 3 in \(S(P;0)\) cancel the parent contribution. What remains is \(-P T\) for \(T=\sum_{3\nmid u,\ 1\le u<P}(P+u)^{-1}\). Pairing \(u\) with \(P-u\) gives \(F_3(P)\equiv0\bmod P\) and \(F_1(P)\equiv-PF_2(P)/2\bmod9P^2\). Expanding the reciprocal in \(T\) consequently gives \(T\equiv-3PF_2(P)/2\bmod9P^2\). This step works already for \(q\ge2\). Also
\[
 F_2(3P)-3F_2(P)\equiv-6PF_3(P)+15P^2F_4(P)\equiv0\bmod27P
\]
by expanding over \(u,u+P,u+2P\); neglected terms are divisible by \(P^3\), and \(q\ge2\) suffices for each displayed modulus. The six units \(1,2,4,5,7,8\bmod9\) give \(F_2(9)\equiv51\bmod81\). Hence \(F_2(P)/(P/3)\equiv17\bmod27\) and the harmonic contribution, divided by \(3^{3q-1}=P^3/3\), is \(12\bmod27\).

For the integral contribution, \(\partial_t S=e^t(1-e^{2Nt})/(1+e^t)\). Write
\[
 J_m=\frac{2^m}{m!}\int_0^L t^m\frac{e^t}{1+e^t}\,dt .
\]
Integration here is termwise on \(3\mathbb Z_3\). In the exponential basis \(t^n/n!\), the coefficients of \(e^t/(1+e^t)\) are 3-integral, by the binomial convolution and the unit constant 2. Each contribution to \(J_m\) indexed by \(n\) has valuation at least \(T'-v_3(T'!)\), \(T'=m+n+1\), because \(m!n!T'\) divides \(T'!\) and \(v_3(L)=1\). The integrated discrepancy is \(\sum_{m\ge1}(P^{m+1}-U^{m+1})J_m\). For \(m\ge3\) its normalized terms have valuation at least
\[
 (m-2)q-m+\min_{T'\ge m+1}(T'-v_3(T'!))\ \ge3
 \qquad(q\ge3);
\]
the bound follows from \(v_3(T'!)\le(T'-1)/2\). The \(m=2\) term has normalized coefficient \(26J_2/9\) and is integral by the same estimate on \(J_2\). The \(m=1\) coefficient \(J_1\) must be zero: if not, its valuation plus \(2q-2\) would eventually be less than \(3q-1\), whereas the harmonic part and every other term are divisible by \(3^{3q-1}\), as is \(D_q(-1)\) by the integral series bound.

For \(J_2\bmod243\) it suffices to keep \(1/2+t/4-t^3/48\) from the kernel (the quadratic coefficient is zero). Terms with \(T'\ge7\) have valuations at least 5, using \(v_3(7!)=2\) at the first possible index. Thus
\(J_2\equiv L^3/3+L^4/8-L^6/144\equiv72\bmod243\), with \(L\equiv24\bmod27\) sufficient in these powers. The normalized integral therefore contributes \(19\bmod27\). Adding the harmonic contribution and using \(2^{-2P}\equiv1\bmod27\) gives \(f_q(-1)\equiv4\bmod27\) as claimed. This does not assert that either of the two splitting probes is stable.
