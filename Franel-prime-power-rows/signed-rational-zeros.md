# The only rational zeros of a corrected signed Franel increment

For a prime \(p\ge5\), a level \(q\ge1\), and \(N=p^q,\ M=p^{q-1}\), put
\[
 T_K(r)=\sum_{k=0}^{K-1}\exp_p\!\left(r\log_p\left((-1)^k\binom{K-1}k\right)\right),
 \qquad
 D_K(r)=(1/K-r)T_K(r) \qquad(K=N,M).
\]
Every signed base here is in \(1+p\mathbb Z_p\) by Lucas' theorem; in row \(K=1\) the only base is 1. This is the **signed** single-digit interpolation, not an ordinary even Teichmüller branch at odd integer arguments. At every integer \(r\), positive, zero or negative, each analytic power agrees with the usual rational integer power of its signed base.

**Theorem.** The zeros of \(D_N-D_M\) in \(\mathbb Q\cap\mathbb Z_p\) are exactly \(-1,0,1\), at every such \(p,q\). All three are simple. In particular every additional root of the normalized corrected increment \(p^{-3q}(D_N-D_M)\) in \(\mathbb Z_p\) is irrational over \(\mathbb Q\), including the additional \(5\)-adic root for every \(q\ge2\). No transcendence assertion about the additional roots, and no assertion that roots from different levels coincide or converge, is made.

## 1. Nonintegral rational exponents

Write \(r=m/n\) in lowest terms, with \(n>1\) and \(p\nmid n\). Use the primitive prime and degree argument in Sections 1–2 of [the companion on ordinary Franel branches](ordinary-rational-exponents.md), in the signed variant specified there. In brief, choose \(N/2<\ell<N\). The \(\ell\)-valuation of a signed binomial entry is 1 on the central interval \(N-\ell\le k\le\ell-1\), and 0 outside. No term of the lower row contains \(\ell\). All the analytic weights reduce to 1 modulo \(p\), so the central sum reduces to \(2\ell-N\equiv2\ell\ne0\bmod p\).

In the fixed algebraic closure inside \(\mathbb C_p\), let \(K_0=\mathbb Q(\mu_{\operatorname{lcm}(n,p-1)})\) and let \(E_0\) adjoin to \(K_0\) the chosen principal-unit \(n\)-th roots of \(\langle\lambda\rangle=\lambda/\omega(\lambda)\) for the finitely many rational primes \(\lambda\ne \ell,p\) in the two rows. Then
\[
 D_N(r)-D_M(r)=A+\alpha B,\qquad
 \alpha=\exp_p\bigl(m\log_p\langle\ell\rangle/n\bigr),\qquad
 A,B\in E_0,\quad B\ne0.
\]
The middle interval gives \(\alpha B\), since \((1/N-r)\) is nonzero. The Kummer character argument establishes \(\alpha\notin E_0\): otherwise its character would agree with the character of a monomial in the other radicals, and the quotient would lie in \(K_0\). Taking its \(n\)-th power and the integral valuation at \(\ell\) would give \(n\mid m e_\ell\), where \(e_\ell\) is the ramification index in \(K_0\). This is impossible: \((m,n)=1\), and \(e_\ell=1\) if \(\ell\nmid n\), whereas \(v_\ell(e_\ell)=v_\ell(n)-1\) if \(\ell\mid n\). Thus the displayed difference is nonzero. The companion's logarithmic proof, using the same nonzero central coefficient, also proves directly that \((D_N-D_M)'(r)\) is transcendental at every rational \(r\in\mathbb Z_p\), including integers and \(q=1\). The row \(M=1\) contributes only a rational constant to the derivative, not an \(\ell\)-logarithm.

## 2. Positive integer exponents \(r\ge2\)

All comparisons in this section and the next are in the real numbers. They imply inequality of the original \(p\)-adic values because all these integer-exponent quantities are rational.

For even \(r\), \(T_K(r)=\sum_k\binom{K-1}k^r>0\) is strictly increasing with \(K\): the existing entries do not decrease when the row grows, and new positive entries are added. This includes \(M=1\).

For odd \(r\ge3\), write \(K=2L+1\). Define
\[
 f_L(\theta)=(2+2\cos\theta)^L
  =\sum_{j=-L}^{L}\binom{2L}{L+j}e^{ij\theta}.
\]
Use normalized Lebesgue measure on the circle \(\mathbb R/(2\pi\mathbb Z)\). Let \(\theta_1,\ldots,\theta_{r-1}\) vary independently with that measure and put \(\theta_r=\pi-\sum_{i=1}^{r-1}\theta_i\) modulo \(2\pi\). Set
\[
 X=\prod_{i=1}^{r}(2+2\cos\theta_i)\ge0,\qquad A_L=\int X^L,
\]
with \(A_0=1\). Expanding each \(f_L(\theta_i)\) and integrating eliminates every term except when all Fourier indices are equal to a single index \(j\); the last angle then contributes a factor \((-1)^j\). Thus
\[
 A_L=\sum_{j=-L}^L(-1)^j\binom{2L}{L+j}^r=(-1)^L T_{2L+1}(r).
\]
In particular \(A_1=2^r-2>1\). For \(L\ge1\), Cauchy–Schwarz applied to \(X^{(L-1)/2}\) and \(X^{(L+1)/2}\) gives \(A_L^2\le A_{L-1}A_{L+1}\). All moments are positive because \(A_1>0\). Hence each ratio \(A_{L+1}/A_L\) is at least \(A_1/A_0>1\), and \(|T_K(r)|=A_L\) is strictly increasing with odd \(K\), starting at \(K=1\). This comparison is valid regardless of whether the two signed sums have the same sign.

In both parities \(r-1/N>r-1/M>0\) and \(|T_N(r)|>|T_M(r)|>0\), so
\[
             |D_N(r)|=(r-1/N)|T_N(r)|>(r-1/M)|T_M(r)|=|D_M(r)|.
\]
Thus none of these exponents gives a zero.

## 3. Negative integer exponents \(r=-m\le-2\)

For each odd \(K\ge5\) both endpoints of \(T_K(-m)\) are 1. All \(K-2\) interior binomial coefficients are at least \(K-1\), by symmetry and unimodality of the binomial row. Therefore
\[
 |T_K(-m)-2|\le \frac{K-2}{(K-1)^m},\qquad D_K(-m)=(m+1/K)T_K(-m).
 \tag{1}
\]

* If \(m\) is even, every term is positive, so \(D_K(-m)\ge2m+2/K\). For \(m\ge2\),
\[
 (m+1/K)\frac{K-2}{(K-1)^m}
 \le 3\frac{K-2}{(K-1)^2}<\frac3K.
\]
Indeed \((m+1)/(K-1)^{m-2}\) is at most its value 3 at \(m=2\), as each successive ratio is \((m+2)/[(m+1)(K-1)]<1\); also \(K(K-2)<(K-1)^2\). Thus \(D_K(-m)<2m+5/K\). If \(M\ge5\), \(5/N\le1/M<2/M\) since \(N=pM\), so \(D_N(-m)<D_M(-m)\). If \(M=1\), then \(D_1(-m)=m+1<2m<D_N(-m)\).
* If \(m\) is odd, then \(m\ge3\), and the signs in \(T_K(-m)\) alternate. We use the two-sided bound (1). Now \((m+1)/(K-1)^{m-3}\le4\) by the same successive-ratio argument starting at 3, so
\[
 (m+1/K)\frac{K-2}{(K-1)^m}
 \le 4\frac{K-2}{(K-1)^3}
 <\frac{4}{K(K-1)}\le\frac1K .
\]
Consequently \(2m+1/K<D_K(-m)<2m+3/K\). If \(M\ge5\), then \(3/N<1/M\), so \(D_N(-m)<D_M(-m)\). If \(M=1\), then \(D_1(-m)=m+1<2m+1/N<D_N(-m)\).

Therefore no exponent \(r\le-2\) gives a zero, with the coarse row \(M=1\) treated in both parities.

## 4. The three exact fixed values

For every odd \(K\), \(D_K(0)=1\) and \(D_K(1)=0\); the latter follows from the alternating binomial theorem for \(K>1\), and \(D_1=1-r\). At \(-1\) the beta integral gives
\[
 T_K(-1)=K\int_0^1\sum_{k=0}^{K-1}(-x)^k(1-x)^{K-1-k}\,dx
 =K\int_0^1\bigl((1-x)^K-(-x)^K\bigr)\,dx=\frac{2K}{K+1}.
\]
The finite geometric identity has denominator \((1-x)-(-x)=1\), and oddness of \(K\) gives the final equality. Hence \(D_K(-1)=2\) for all rows, including \(K=1\). Simplicity follows from the rational derivative assertion in Section 1. For existence of additional roots in the previously identified residue classes, use the [cubic defect digit](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-defect-digit.md) and the companion root classification; the present proof only classifies which roots are rational.

Run the separate `python3 -B verify_signed_rational_zeros.py` for exact bounded checks of the integer comparisons, moment formula ingredients and fixed points. The proof of the all-level statement does not depend on finite tests.
