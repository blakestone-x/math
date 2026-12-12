# The only rational zeros of the multiplier-two Franel transfer are 0 and 1

Let \(p\) be an odd prime, \(P=p^q,U=P/p,R=2^{2(P-U)}\), and
\[
 H_q(z)=\sum_{k=0}^{P-1}(-1)^k\left\langle\binom{2P-1}k\right\rangle^z,\qquad
 D_q(z)=H_q(z)-R^zH_{q-1}(z).
\]
The \(k\)th signed binomial \((-1)^k\binom{2P-1}k\) is principal by Lucas. This half-row transfer is half of the literal multiplier-two discrepancy at positive odd integers; at even integers it is a signed half-row transfer. Its rational zero set in \(\mathbb Z_p\) is precisely \(\{0,1\}\), at **every** depth \(q\ge1\). In particular at \(p=3\), the two other roots [verified to lie in \(\mathbb Z_3\) at depths 4 through 12](three-multiplier-two-splitting-752.md) are irrational, rather than just unrecognized rational values.

The exact roots \(0,1\) follow from the alternating sign sum and half of the ordinary binomial row sum.

## Positive integer arguments by a positive convolution operator

For odd positive \(n\), put
\[
 F_n(t)=\cos(t/2)^n=\sum_{k=0}^n c_{n,k}\exp(i(k-n/2)t),\qquad
 c_{n,k}=2^{-n}\binom nk .
\]
Work on the \(4\pi\)-circle with normalized measure. This is an even function and is antiperiodic under a \(2\pi\) shift. Convolution by \(F_n\) preserves even antiperiodic functions. It is positivity preserving on the set of those functions nonnegative on \([0,\pi]\): after evenness and antiperiodicity, the integral there has a positive constant times the kernel
\[
 K_n(t,u)=F_n(t-u)+F_n(t+u).
\]
For \(t+u\le\pi\) the claim is immediate. Otherwise the second term equals \(-F_n(2\pi-t-u)\); because \(|t-u|\le2\pi-t-u\) and \(F_n\) strictly decreases on \([0,\pi]\), the kernel is nonnegative. In both cases it is strictly positive when \(0\le t<\pi\) and \(0<u<\pi\). Consequently if \(n>n'\) are both odd then \(F_n^{*m}<F_{n'}^{*m}\) at every \(0\le t<\pi\) for \(m\ge2\). Indeed \(F_{n'}-F_n\) is nonnegative on the interval and strictly positive on its interior, and each term of the telescoping convolution-power difference applies \(m-1\) positivity-preserving convolutions to it.

Fourier coefficients of \(F_n^{*m}\) are \(c_{n,k}^{m}\). For odd \(m>1\), its value at zero is twice the normalized unsigned half sum since both halves are reflections. For even \(m\ge2\), take \(n=2P-1\) and set \(j=P-1-k\) on the first half. Since \(P-1\) is even, the normalized signed half sum is \(\sum_{j=0}^{P-1}(-1)^j c_{n,P-1-j}^{m}\). This equals
\[
 \int_{-\pi}^{\pi}\frac{F_n^{*m}(t)}{2\cos(t/2)}\,\frac{dt}{2\pi}.
\]
To see this, pair the Fourier frequencies \(\pm(j+1/2)\). The normalized integral of \(\cos((j+1/2)t)/\cos(t/2)\) is \((-1)^j\): it is 1 at \(j=0\), and the sum of adjacent unintegrated ratios is \(2\cos(jt)\). Each ratio has removable endpoint values. The strict convolution comparison therefore gives strict comparison of the normalized signed half sums as well. For the parent use \(n'=2U-1\); multiplying by \(R^m\) exactly aligns the powers of 2 in the normalizations. Thus \(D_q(m)<0\) for all integers \(m\ge2\).

## Negative integer arguments

For \(m\ge1\) the reciprocal powers \(\binom{2P-1}k^{-m}\) strictly decrease on the first half. If \(m\) is odd, \(H_q(-m)\) is unsigned and is at least 1. If \(m\) is even, pair the decreasing terms in its alternating sum, leaving a positive last term, to get a lower bound of \(1-(2P-1)^{-m}\). In both cases the parent contribution in absolute value is at most \(U/R^m<1/2\). Hence \(D_q(-m)>0\).

## Nonintegral rational arguments

When \(P=3\), the depth-one result has only the two roots \(0,1\) by the normalized leading polynomial \(z-z^2\bmod3\) and Hensel. Otherwise, except at \(P=5,11\) handled below, choose a prime \(\ell\) with \(2P/3<\ell<P\). For \(P\ge41\) apply [Nagura's prime-interval theorem](https://doi.org/10.3792/pja/1195570997) at \(x=2P/3\). The remaining relevant \(P=7,9,13,17,19,23,25,27,29,31,37\) permit \(\ell=5,7,11,13,13,17,17,19,23,23,29\), respectively. In this range \(\ell\) is absent from the parent and normalization, and \(\ell\nmid p-1\): if \(q\ge2\) then \(\ell>p-1\), and at depth one \(\ell>(p-1)/2\) and \(p-1\) is even. Since \(\ell^2>2P-1\) and \(2\ell\le2P-1<3\ell\), the first-half child binomial has \(\ell\)-adic valuation 1 exactly on
\[
 [2P-2\ell,\ \ell-1],
\]
and valuation 0 elsewhere. Indeed for \(k<\ell\) the second factorial floor drops to 1 exactly at the indicated starting point; for \(k\ge\ell\) one has \(k/\ell\) and \((2P-1-k)/\ell\) both in \([1,2)\). The interval starts even and has odd length \(3\ell-2P\). Its summands in the interpolation hence have total \(1\bmod p\) for every \(z\in\mathbb Z_p\).

For \(P=11\) take \(\ell=7\). The valuation is 0 at \(k=0,7\) and 1 elsewhere in the first half; the two exceptional signs cancel, so the total on the valuation-one support is again \(1\bmod p\). For \(P=5\) take \(\ell=3\). The valuation sequence on the first half is \(0,2,2,1,2\), by direct inspection of \(1,9,36,84,126\). The single valuation-one term at \(k=3\) is nonzero. In both cases the prime is absent from the parent and normalization and does not divide \(p-1\).

For \(z=m/d\) in lowest terms with \(d>1\) and \(p\nmid d\), put \(K=\mathbb Q(\mu_{\operatorname{lcm}(d,p-1)})\) in a fixed algebraic closure in \(\mathbb C_p\). For every prime \(\lambda\) in the rows and normalization, put \(x_\lambda=\langle\lambda\rangle^{1/d}\), choosing the principal-unit root, and let \(E_0=K(x_\lambda:\lambda\ne\ell)\). I claim \(x_\ell^m\not\in E_0\). If it did belong, the monomial eigenvectors spanning the Kummer extension \(E_0/K\) would give a monomial \(B\) in the other radicals of its Galois character. This implies \(x_\ell^m/B\in K\). Applying an integer-normalized valuation of \(K\) above \(\ell\) to its \(d\)th power yields \(d\mid m e_\ell\), hence \(d\mid e_\ell\), where \(e_\ell\) is the cyclotomic ramification index at \(\ell\). Since \(\ell\nmid p-1\), this index is 1 if \(\ell\nmid d\), and \((\ell-1)\ell^{v_\ell(d)-1}\) if \(\ell\mid d\). Both make the divisibility impossible.

Now \(D_q(z)\) is a polynomial in \(x_\ell^m\) of degree at most one in all cases except \(P=5\), where its degree is at most two. The coefficients lie in \(E_0\), and the coefficient of degree one is nonzero by the signed-support check. Over \(E_0\) the Kummer character of \(x_\ell^m\) is nontrivial. It differs both from the trivial character and from its own square, so projection to this character isolates the nonzero degree-one term even at \(P=5\). Thus \(D_q(z)\ne0\), completing the rational-zero theorem.


This extends the [prime-three theorem](three-multiplier-two-rational-753.md). The [checker](verify-multiplier-two-rational-all-odd-754.js) corroborates the small-prime exceptions and the signed inequality, including 1,260 tests at arbitrary odd half lengths. The proof does not rely on a finite depth cutoff.
