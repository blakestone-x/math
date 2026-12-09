# Rational zeros of the multiplier-one Franel transfer

For every odd prime \(p\) and depth \(q\ge1\), put \(P=p^q\), \(U=P/p\), and \(R=2^{P-U}\). Let \(H_q\) be the multiplier-one odd interpolation and \(D_q(z)=H_q(z)-R^zH_{q-1}(z)\). All odd character branches here coincide: Lucas gives \(\omega(\binom{P-1}k)=(-1)^k\), regardless of the odd branch chosen. 

**Theorem.** The rational zero set of \(D_q\) in \(\mathbb Z_p\) is exactly \(\{0,1\}\). In particular, at \(p=7\) the third simple transfer root in \(-1+7\mathbb Z_7\) is irrational at every positive depth. The statement concerns the zeros of the level-transfer discrepancy, not the zeros of either row interpolant alone.

## Positive integer arguments

At integer \(m\), \(H_q(m)=\sum_k(-1)^{k(1-m)}\binom{P-1}k^m\). The points \(m=0,1\) give exact equality by signed counting and the binomial theorem, respectively.

For an odd positive integer \(T\) define the centered, normalized binomial kernel
\[
 f_T(t)=2^{-(T-1)}e^{-i(T-1)t/2}(1+e^{it})^{T-1}
       =\cos(t/2)^{T-1}.
\]
On the circle it is nonnegative and positive almost everywhere. Since \(P>U\), \(f_P<f_U\) almost everywhere. For each \(m\ge2\), the same strict inequality holds everywhere between the corresponding \(m\)-fold normalized circle convolutions. Indeed for a fixed output point use the integral over \(m-1\) independent variables and the last translated input; outside a null set all individual factors are positive and comparison is strict.

Their Fourier coefficients are the \(m\)th powers of the centered, normalized row entries. For odd \(m>1\), evaluation at \(t=0\) is the positive quantity \(2^{-m(T-1)}H(m)\) on the row of length \(T\); for even \(m\ge2\), evaluation at \(t=\pi\) is \(2^{-m(T-1)}(-1)^{(T-1)/2}H(m)\). These latter quantities are positive by convolution. Thus in either parity the absolute values of the two normalized row sums differ, so \(D_q(m)\ne0\).

## Negative integer arguments

Let \(m\ge1\). In the child row the first half of the reciprocal powers \(\binom{P-1}k^{-m}\) is decreasing to the center. If \(m\) is odd the sum \(H_q(-m)\) is unsigned and at least two by its endpoint terms. If \(m\) is even it is alternating with reflection symmetry and at least \(2(1-(P-1)^{-m})>1\). For the latter bound pair successive decreasing terms starting from the endpoint on each half; any unpaired term adjacent to the center, counted twice against a negative center term, still contributes positively. In either case the parent contribution has absolute value at most \(UR^{-m}<1\). This excludes every negative integer.

## Nonintegral rational arguments

For \(p=3,q=1\), the leading polynomial is \(z(1-z)\) by the [depth-one theorem](arbitrary-block-prime-three-digit.md); its two simple Hensel roots are already exactly \(0,1\). For all other \(p,q\), write \(z=m/d\) in lowest terms with \(d>1,\ p\nmid d\). By Bertrand's postulate choose a prime \(P/2<\ell<P\), so \(\ell\ne 2,p\) and \(\ell\nmid p-1\) (when \(q=1\), a prime greater than \(p/2\) cannot divide the even integer \(p-1\)). The prime \(\ell\) is absent from all binomial entries in the parent and from \(R\). The child bins with \(v_\ell(\binom{P-1}k)=1\) are exactly those in \([P-\ell,\ell-1]\), by the factorial valuation formula. The other child bins have valuation zero there. Both excluded tails have even length \(P-\ell\), and the alternating Lucas signs sum to one on the whole odd-length row. Consequently the child central summands in \(H_q(z)\) sum to \(1\bmod p\), and are nonzero, for every \(z\in\mathbb Z_p\).

For clarity, the [Kummer separation used for row zeros](../odd-quadratic-rational-zeros/README.md) applies equally well with the parent and normalization included. Put \(K=\mathbb Q(\mu_{\operatorname{lcm}(d,p-1)})\) in a fixed algebraic closure in \(\mathbb C_p\). For each prime \(\lambda\) involved in either row or \(R\), take the principal-unit root \(x_\lambda=\langle\lambda\rangle^{1/d}\). The parent normalization is a product of powers of \(x_2\), and both row interpolants belong to the finite Kummer field \(E=K(x_\lambda)\). Put \(E_0=K(x_\lambda:\lambda\ne\ell)\). Then \(D_q(z)=L_0+x_\ell^mL_1\) with \(L_0,L_1\in E_0\), and \(L_1\ne0\) by the central residue just proved. If \(D_q(z)=0\), then \(x_\ell^m\in E_0\). Radicals are Galois eigenvectors over \(K\); project the spanning monomials of \(E_0\) to the character of \(x_\ell^m\) to find a monomial \(B\in E_0\) with \(x_\ell^m/B\in K\). An integer-normalized valuation at a prime of \(K\) above \(\ell\), applied to its \(d\)th power, gives \(d\mid m\,e_\ell\) where \(e_\ell\) is the cyclotomic ramification index. Thus \(d\mid e_\ell\). Since \(\ell\nmid p-1\), this index is \(1\) if \(\ell\nmid d\), or \((\ell-1)\ell^{v_\ell(d)-1}\) if \(\ell\mid d\). Neither is divisible by \(d>1\). This contradiction proves nonintegral rational nonvanishing. ∎
