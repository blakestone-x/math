# The next valuation layer in cancelling Franel exponent classes

This extends the [aligned-block calculation](https://github.com/blakestone-x/math/blob/01639b0508937940ff8815a2e5badfb0eaa4f31a/Franel-prime-power-rows/aligned-blocks.md). Write \(F_n(r)=\sum_{k=0}^n\binom nk^r\), let \(p\) be an odd prime and \(P=p^q\), \(q\ge1\). For \(1\le a<p\) and even \(r\ge0\),
\[
 \frac{F_{aP-1}(r)}P
 \equiv (1-ar)(1+arP) F_{a-1}(r) \pmod {p^2}. \tag{1}
\]
For \(p\ge5\) we prove the stronger coefficientwise statement needed to lift roots in cancelling exponent classes.

## Block congruence and transfer

Use \(L=jP\), \(X_i=aP/(L+i)\), \(E_i=i/(L+i)=1-(j/a)X_i\), and \(U_b=\prod_{i=1}^b(1-X_i)\). In the aligned range \(1\le i<P\), each \(X_i\) is in \(p\mathbb Z_p\). Discrete summation by parts gives
\[
 H_j(z)=P^{-1}\sum_{b=0}^{P-1}U_b^z
 =U_{P-1}^z+a\sum_{i=1}^{P-1}
 E_i U_{i-1}^z\frac{1-(1-X_i)^z}{X_i}.
\]
Here and below, a congruence of power series means coefficientwise divisibility in the ring of restricted analytic series over \(\mathbb Z_p\). For \(p\ge5\), the final factor is
\(z-\binom z2 X_i\pmod{p^2}\) coefficientwise, because each term of degree index \(h\ge3\) has coefficient valuation at least \(h-1-v_p(h!)\ge2\), tending to infinity. Also \(U_{i-1}^z\equiv1-z\sum_{\ell<i}X_\ell\pmod{p^2}\), by the same binomial coefficient estimates. Both congruences hold pointwise at nonnegative integer \(z\) for every odd \(p\), where ordinary binomial coefficients are integers.

Only \(i=hP/p\) with \(1\le h<p\) have \(v_p(X_i)=1\), and then \(X_i\equiv ap/h\pmod{p^2}\). Pairing reciprocal residues gives \(\sum_i X_i\equiv0\pmod{p^2}\). Thus \(U_{P-1}^z\equiv1\), and the terms with a single \(X_i\) summed over \(i\) vanish. The remaining double sum is
\[
 \sum_i\sum_{\ell<i}X_\ell
  =(P-1)\sum_\ell X_\ell-\sum_\ell \ell X_\ell
  \equiv-aP(P-1)\equiv aP\pmod{p^2},
\]
since \(\ell X_\ell=aP E_\ell\equiv aP\pmod{p^2}\). Hence
\[
 H_j(z)\equiv 1+az(P-1)-a^2z^2P=(1-az)(1+azP)\pmod{p^2},
\]
independently of the block. The block proof works more generally for \(a\ge1\) prime to \(p\).

Write \(b_j=\binom{a-1}j\), \(B_j=\binom{aP-1}{jP}\). These anchors satisfy \(B_j\equiv b_j\pmod{p^2}\). Indeed \(\binom{pA}{pB}/\binom AB\) is the product of \((i+p(A-B))/i\) over \(1\le i\le pB\) prime to \(p\), and is \(1\pmod {p^2}\): the reciprocal sum modulo \(p\) vanishes in every block of \(p\) positions. Iterate this fact on \(\binom{aP}{jP}\) and multiply by \((a-j)/a\). For even \(r\) the block signs disappear and \(F_{aP-1}(r)/P=\sum_j B_j^rH_j(r)\). This proves (1).

## Cancelling classes and the two-root case

Fix \(p\ge5\) and an even \(e\in\{0,\ldots,p-2\}\). Let \(r=e+(p-1)t\), and assume the cancellation \(F_{a-1}(e)\equiv0\pmod p\). Put
\[
 A_e=\frac{F_{a-1}(e)}p\bmod p,\qquad
 B_e=\sum_j b_j^e\frac{b_j^{p-1}-1}{p}\bmod p .
\]
The function \(G(t)=p^{-(q+1)}F_{aP-1}(e+(p-1)t)\) extends as an integral restricted analytic series, with reduction
\[
  G(t)\equiv (1-ae+at)(A_e+B_e t)\pmod p. \tag{2}
\]
To see this, analytically extend each anchor weight as \(B_j^e(B_j^{p-1})^t\), and expand it coefficientwise modulo \(p^2\) as \(b_j^e(1+t(b_j^{p-1}-1))\). Use the block congruence just proved and divide by \(p\); its higher factor \(1+arP\) reduces to one. This gives (2) and proves integrality after division.

On nonroot residue classes of (2), the valuation is exactly \(q+1\). Each simple root \(t_0\bmod p\) lifts to a unique \(\theta\in t_0+p\mathbb Z_p\); on that disc the divided difference of \(G\) is a unit, so the exact valuation is \(q+1+v_p(t-\theta)\). In particular, if \(B_e\ne0\) and the two roots of (2) are distinct, these rules classify the entire exponent class. Repeated roots and the identically zero reduction are not claimed to be classified.

For example, \(p=5,a=4,e=2\) gives \(A_e=4\) and \(B_e=3\). The two simple roots are \(2\) and \(3\bmod5\). For \(q=1,2\) the direct replay lifts them to 62 and 73 modulo 125. Here the exact valuation for each positive exponent on the class is \(q+1+v_5((t-\theta_{q,2})(t-\theta_{q,3}))\). The roots are not asserted to be independent of \(q\).

## One root is explicit in the quadratic-character branch

If \(p\equiv1\pmod4\) and \(e=(p-1)/2\), cancellation means \(\sum_j\chi(b_j)=0\) as an ordinary integer: the sum has absolute value \(\le a<p\), and reduces to \(C_e\) modulo \(p\). At the analytic point \(t=-1/2\), the exponent coordinate is zero and \(H_j(0)=1\). The analytic anchor \(B_j^e(B_j^{p-1})^{-1/2}\) is exactly \(\chi(b_j)\), since its square is one and it has that residue. Thus \(t=-1/2\) is an exact root for every \(q\). In the exponent coordinate \(r\), the normalized restricted series is therefore divisible by \(r\), giving \(v_p(F)\ge q+1+v_p(r)\) throughout this branch. If \(B_e\ne0\), the explicit root is simple because the first factor of (2) equals one there. The other root lifts in the disjoint disc \(r\equiv a^{-1}\pmod p\). Thus in that case the exact valuation is \(q+1+v_p(r)+v_p(r-\rho_q)\), where \(\rho_q\equiv a^{-1}\pmod p\).

In the example \(p=5,a=4,e=2\), the root \(62\bmod125\) is therefore exactly \(-1/2\); the other root corresponds to one \(\rho_q\in4+5\mathbb Z_5\). Equivalently, for positive \(r\equiv2\bmod4\),
\[
  v_5(F_{4\cdot 5^q-1}(r))=q+1+v_5(r)+v_5(r-\rho_q).
\]

## Verification and prior scope

[Exact modular replay](verify_cancellation.js) checks 2,844 normalized blocks, 736 full transfers, and 610 residues in 54 cancelling branches, with 96 simple roots lifted to three digits. [Shen–Cai, Theorem 1](https://doi.org/10.7169/facm/1694) gives stronger fixed-even-exponent block congruences at \(q=1\) for \(p\ge7\); this note uses the all-\(q\), coefficientwise transfer to classify simple roots. No priority or formal-verification claim is made.
