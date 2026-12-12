# The only rational zeros of the multiplier-two Franel transfer are 0 and 1

Let \(P=3^q,U=P/3,R=2^{2(P-U)}\), and
\[
 H_q(z)=\sum_{k=0}^{P-1}(-1)^k\left\langle\binom{2P-1}k\right\rangle^z,\qquad
 D_q(z)=H_q(z)-R^zH_{q-1}(z).
\]
The \(k\)th signed binomial \((-1)^k\binom{2P-1}k\) is principal by Lucas. This half-row transfer is half of the literal multiplier-two discrepancy at positive odd integers; at even integers it is a signed half-row transfer. Its rational zero set in \(\mathbb Z_3\) is precisely \(\{0,1\}\), at **every** depth \(q\ge1\). In particular the two other roots verified to lie in \(\mathbb Z_3\) in [the exact classification at depths 4 through 12](three-multiplier-two-splitting-752.md) are irrational, rather than just unrecognized rational values.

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

Depth one has only the two roots \(0,1\) already by its normalized leading polynomial \(z-z^2\bmod3\) and Hensel. For \(q\ge2\), choose a prime \(\ell\) with \(2P/3<\ell<P\). Use 7 and 19 at \(q=2,3\) respectively, and for larger \(q\) use [Nagura's prime-interval theorem](https://doi.org/10.3792/pja/1195570997) at \(x=2P/3\). Then \(\ell\) is absent from the parent and normalization. Since \(\ell^2>2P-1\) and \(2\ell\le2P-1<3\ell\), the first-half child binomial has \(\ell\)-adic valuation 1 exactly on
\[
 [2P-2\ell,\ \ell-1],
\]
and valuation 0 elsewhere. Indeed for \(k<\ell\) the second factorial floor drops to 1 exactly at the indicated starting point; for \(k\ge\ell\) one has \(k/\ell\) and \((2P-1-k)/\ell\) both in \([1,2)\). The interval starts even and has odd length \(3\ell-2P\). Its summands in the interpolation hence have total \(1\bmod3\) for every \(z\in\mathbb Z_3\).

For \(z=m/d\) in lowest terms with \(d>1\) and \(3\nmid d\), put \(K=\mathbb Q(\mu_d)\) in a fixed algebraic closure in \(\mathbb C_3\). For every prime \(\lambda\) in the rows and normalization, put \(x_\lambda=\langle\lambda\rangle^{1/d}\), choosing the principal-unit root, and let \(E_0=K(x_\lambda:\lambda\ne\ell)\). Then \(D_q(z)=L_0+x_\ell^mL_1\) where \(L_0,L_1\in E_0\) and \(L_1\ne0\) by the interval's signed residue. A zero would put \(x_\ell^m\in E_0\). Both radical fields are Kummer extensions over \(K\); the monomial eigenvectors span \(E_0\), so there is a monomial \(B\) in the other radicals with the same Galois character as \(x_\ell^m\), which implies \(x_\ell^m/B\in K\). Applying an integer-normalized valuation of \(K\) above \(\ell\) to its \(d\)th power yields \(d\mid m e_\ell\), where \(e_\ell\) is the cyclotomic ramification index. Thus \(d\mid e_\ell\). If \(\ell\nmid d\), this index is 1. If \(\ell\mid d\), it is \((\ell-1)\ell^{v_\ell(d)-1}\), which has strictly smaller \(\ell\)-adic valuation than \(d\). Both are impossible. This excludes all nonintegral rational arguments.


The [exact checker](verify-three-multiplier-two-rational-753.js) verifies the valuation interval on 88,569 entries and checks the real strict inequality at 50 integer fixtures; see its [output](verify-three-multiplier-two-rational-753.out). The theorem itself rests on the all-depth arguments above.
