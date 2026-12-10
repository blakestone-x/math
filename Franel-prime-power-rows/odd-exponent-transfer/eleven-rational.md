# The rational Franel roots at multiplier eleven, all depths

For \(p>11\) prime, \(P=p^q,\ U=P/p,\ q\ge1\), use the [full-row transfer](all-full-row-prime-isolation-775.md). On every branch \(e\), the complete rational zero set in \(\mathbb Z_p\) consists of:
* \(0\) exactly when \(e\) is odd;
* \(1\) exactly when, writing \(r=e-1\), the residues \((-10)^r,45^r,(-120)^r,210^r\) all equal 1 modulo \(p\).

No irrational roots are classified. Noninteger rational and negative integer exponents are excluded by [802](odd-prime-windows-802.md) and [783](three-integer-roots-783.md), and the odd-multiplier test at zero is in [795](general-root-one-795.md). At all depths \(q\ge2\) use [the second-depth classification and its third-depth dependency](second-depth.md). Below is the missing depth-one proof.

### Outer block independence forces real phases, without a conductor bound

Put \(h=(1,10,45,120,210,252), Q=1024\). At \(U=1\) the parent row is \(\binom{10}{k}\), with the first five entries reflected and one central 252. Use the normalized local block moments \(A_j(T)\) and weights \(w_j=\omega(h_j)^{e-m}\) of [805](uniform-integer-depth-two-805.md), with \(s=(e-m)\bmod2\) and \(D_j=A_j(1)-A_j(P)\). The root equation is \(2\sum_{j=1}^5 w_jD_j+w_6D_6=0\).

We use an elementary fact valid for roots of unity of **any** order. If no nonzero \(\epsilon\in\{-1,0,1\}^5\) satisfies \(\sum_{j=1}^5\epsilon_jD_j=0\), all \(w_j/w_6\) must be real signs at a root. In fact in the cyclotomic field of conductor \(n\) containing the phases, tensor the ordinary power bases for its prime-power conductors. This is a basis: the prime-power fields generate the whole field and their degrees multiply to \(\varphi(n)\). Every \(n\)-th root has coordinates only \(0,\pm1\) in this basis. For one prime power \(\ell^d\), exponents from 0 to \(\varphi(\ell^d)-1\) are basis monomials, and any exponent \(\varphi(\ell^d)+v<\ell^d\) reduces to minus the sum of the monomials of exponents \(v+i\ell^{d-1},\ 0\le i<\ell-1\), by the cyclotomic polynomial. Coordinates multiply in the tensor basis. Divide the displayed root equation by \(w_6\) and project onto any basis monomial other than 1. Each relative-phase coordinate is \(0,\pm1\); the signed-subset hypothesis makes all these nonconstant coordinates zero. Thus all relative phases are rational roots of unity. As \(w_1=1\), all phases themselves are real.

For a left block \(j\le5\) write \(c_{T,j}=2^{-(11T-1)}\binom{11T-1}{jT-1}\). These tips decrease with the width \(T\) by the sorted-factorial-offset inequality in 805, and moving left by one index in a block decreases the binomial by ratio at most \(u_j=j/(11-j)\). In unsigned parity at \(m=1\) the child block is bounded by \(c_{13,j}/(1-u_j)<h_j/Q\); all five inequalities are checked exactly. Thus all five differences are positive. Since the ordinary total equals one at both widths, a zero would make a positive convex combination of the outer phases equal the central phase. All are therefore 1 in this parity.

In signed parity at \(m=1\) the alternating-prefix identity gives \(A_j(P)=B_{j-1}(P)+B_j(P)\), where \(B_0=0,\ B_j(T)=2^{-(11T-1)}\binom{11T-2}{jT-1}=c_{T,j}(11-j)T/(11T-1)\). Each term decreases with width. The exact checks \(h_j/Q-B_{j-1}(13)-B_j(13)>\sum_{i<j}h_i/Q\) prove strict superincrease of the five positive differences. This implies the signed-subset condition above. Subtract \(w_6(-1)^5\) times the globally alternating ordinary first-moment difference (zero); the central block cancels. The remaining coefficients on the \(D_j\), up to a common factor, are \(0,\pm1\) since all phases are real. They must vanish one by one. Hence in signed parity the phases are exactly the standard alternating ones; conversely they work identically. In both parities the criterion is \(h_j^{\,r}=(-1)^{(j-1)r}\bmod p\). The last congruence follows from \(120\cdot210=10^2\cdot252\), giving the four tests in the statement.

For \(m\ge2\), unsigned or signed, the child block magnitude is bounded by \(c_{13,j}^m/(1-u_j^m)\), by geometric tail summation. At signed parity the block is positive by odd-length alternation of increasing terms. Literal squared-binomial inequalities give
\[
 (h_j/Q)^2-2\sum_{i<j}(h_i/Q)^2>c_{13,j}^2/(1-u_j^2).
\]
After division by \((h_j/Q)^2\), all ratios on the right and in the earlier sum decrease with exponent, since \(Q c_{13,j}<h_j\). Thus every \(D_j\) is positive and more than twice the sum of earlier \(D_i\). The cyclotomic-basis observation again forces real phases. It is enough to test 32 sign vectors after normalizing the central phase to \(+1\); this overtests actual branches.

### Higher exponents: the finite edge, including rare large-prime profiles

By [808](linear-integer-ceiling.md) at depth one we need only \(m=2,3,4,5\). The full signed parent at such an exponent has numerator \(h_6^m+2\sum_{i\le5}\epsilon_i h_i^m\) over \(Q^m\). The minimum absolute numerators over the 32 signs are respectively \(144,752756,263360732,149299163780\); none is zero. At \(m\ge3\), for each specific parent value \(M\) the entire absolute child is at most \(x_P^{m-1}\le(11P)^{-(m-1)/2}\), where \(x_P\) is the peak binomial probability. Thus a finite decreasing bound suffices.

For \(m=2,\ P=p\ge1000\), the total exterior correction to the ordinary unsigned moment (after normalizing the center sign to 1) is at most \(20P c_{P,5}^2<P^{-3}\). Indeed there are ten exterior blocks, coefficients differ by at most two, and \(c_{P,5}/x_P\le e^{-P/22},\ x_P^2\le 1/(11P)\) by the central and tip estimates in 808. The bound \((20/11)e^{-P/11}<P^{-3}\) holds from 1000 onward. At signed local parity the ordinary globally alternating moment is bounded by \(2^{-(11P-1)}\) by the alternating Vandermonde identity at \(m=2\); subtracting its unit signed multiple to cancel the center leaves an error also \(<P^{-3}\). Thus the signed child modulus is \(<2P^{-3}<144/Q^2\).

In unsigned parity let \(N=11P-1\). The ordinary second moment is \(S=4^{-N}\binom{2N}{N}\) by Vandermonde, and the twisted one lies in \([S-P^{-3},S]\) since all signs are real and the central phase is \(+1\). The Wallis bounds \(\sqrt{2/[\pi(2N+1)]}\le S\le1/\sqrt{\pi N}\) place it strictly above zero at \(P\ge1000\). A parent value \(M>0\) could match only if
\[
 22P-1\ \ge\ \frac{2}{(355/113)(M+10^{-9})^2},
 \qquad 11P-1\ \le\ \frac{1}{(333/106)M^2}.
\]
Here \(333/106<\pi<355/113\). Testing every prime in these rational intervals leaves only four sign/prime profiles for \(P\ge1000\). All primes \(13\le P<1000\) at \(m=2\) and all bounded profiles at \(m=3,4,5\) are included directly.

The [exact checker](verify-eleven-rational.cjs) verifies the inequalities at width 13 and tests 10,436, 368, 72 and zero sign/prime/parity profiles for \(m=2,3,4,5\). It computes the cleared child-minus-parent moment by two Lucas engines with independently grouped digit prefixes and local signs: 120 profiles survive modulus 101, one survives 103 and none survives 107. [Replay](eleven-rational.out).
