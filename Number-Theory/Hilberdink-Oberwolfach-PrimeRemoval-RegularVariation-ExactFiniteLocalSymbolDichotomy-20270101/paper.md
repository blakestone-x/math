# The local-symbol obstruction in Hilberdink's prime-removal problem

Blake Stone — January 1, 2027

## Abstract

In the natural index-one reformulation of Hilberdink's Oberwolfach 2017 prime-removal question, regular variation of the full summatory function does not force convergence of the odd-part proportion. We construct a bounded nonnegative multiplicative function \(f\) with \(F(x)\sim Cx/(\log x)^3\) whose odd-part ratio oscillates with a nonzero amplitude. More generally, fix a prime \(p\), a positive regular-variation index \(\alpha\), and a prescribed finite nonnegative local profile \(f(p^k)\). The implication from regular variation of the full sum to convergence of the prime-free ratio holds for every such multiplicative function if and only if the normalized local polynomial \(C(z)=\sum_k f(p^k)p^{-k\alpha}z^k\) has no zero on the unit circle. In the zero-free case the limit is \(1/C(1)\). Every unit-circle zero admits a concrete nonnegative counterexample. The original printed problem has a different, slowly varying hypothesis and its positive limit-existence answer is prior; we explicitly distinguish that statement from the possible index-one reformulation.

## 1. Source, distinction, and theorem

Titus Hilberdink's Problem 3 in the open problems session of *Interplay between Number Theory and Analysis for Dirichlet Series*, Oberwolfach Report 51/2017, printed p.32, https://publications.mfo.de/bitstream/handle/mfo/3615/OWR_2017_51.pdf?isAllowed=y&sequence=1, concerns a nonnegative multiplicative function \(f\), its summatory function \(F(x)\), and odd-part sum \(F_2(x)\). The displayed hypothesis is \(F(\lambda x)=(1+o(1))F(x)\) for each fixed positive \(\lambda\), but the predicted ratio is \(1/\sum_{k\ge0}f(2^k)/2^k\), and the subsequent completely multiplicative calculation uses the limit \(F(x/2)/F(x)=1/2\). These are inconsistent with the literal printed hypothesis. We do not assert that a particular alternate wording was intended by Hilberdink.

The exact literal slow-variation limit-existence problem was addressed by Alec Kriebel, *The odd-part ratio under slow variation: a note on the printed Hilberdink problem*, September 23, 2026, version 1.0.1, https://aleckriebel.com/research/odd-part-ratio-slow-variation/. Kriebel proves the limit \(1/\sum_{k\ge0} f(2^k)\), with \(1/\infty=0\), exhibits the discrepancy with the printed prediction, and explicitly leaves the possible index-one reformulation unaddressed. That is the distinct question studied here, beginning with a full counterexample.

Throughout \(f\) is nonnegative multiplicative, normalized \(f(1)=1\); for any prime \(p\), put
\[
F(x)=\sum_{n\le x}f(n),\qquad
G(x)=\sum_{\substack{n\le x\\p\nmid n}}f(n).
\tag{1}
\]
All sums over integers \(n\) are over positive integers. We say that \(F\) is regularly varying of index \(\alpha\) if \(F(\lambda x)/F(x)\to\lambda^\alpha\) as \(x\to\infty\) for each fixed \(\lambda>0\).

**Theorem.** Fix a prime \(p\), a real \(\alpha>0\), an integer \(K\ge0\), and real coefficients \(a_0=1,\ a_k\ge0\) for \(1\le k\le K\). Prescribe the local values \(f(p^k)=a_k\) for \(0\le k\le K\), and \(f(p^k)=0\) for \(k>K\). Define
\[
C(z)=\sum_{k=0}^K c_kz^k,\qquad c_k=a_kp^{-k\alpha}.
\tag{2}
\]
Then:

* If \(C(z)\ne0\) for every \(|z|=1\), every nonnegative multiplicative \(f\) with this prescribed profile and regularly varying \(F\) of index \(\alpha\) satisfies
\[
\lim_{x\to\infty}\frac{G(x)}{F(x)}=\frac1{C(1)}.
\tag{3}
\]
* If \(C(z)=0\) for some \(|z|=1\), there exists a nonnegative multiplicative \(f\) with exactly that prescribed profile, satisfying \(F(x)\sim D x^\alpha/(\log x)^3\) with \(D>0\), for which \(G(x)/F(x)\) has no limit. The counterexample can be taken squarefree-supported away from \(p\). When \(\alpha=1\) it can be bounded on the positive integers.

In particular choose \(p=2,\alpha=1,\ a_0=1,\ a_1=2,\ a_k=0\) for \(k\ge2\). Then \(C(z)=1+z\) vanishes at \(-1\). This gives a bounded nonnegative multiplicative \(f\le2\) with \(F\) regularly varying of index 1 but with no limiting odd-part ratio, disproving the universal assertion in the natural index-one reformulation. The theorem concerns finite local profiles; no classification for arbitrary infinite profiles is asserted.

## 2. The zero-free implication

Every positive integer decomposes uniquely as \(p^km\) with \(p\nmid m\), and multiplicativity gives the exact finite identity
\[
F(x)=\sum_{k=0}^K a_kG(x/p^k).
\tag{4}
\]
Assume \(F\) is regularly varying of index \(\alpha\). Let \(x_\ell\to\infty\) be any sequence. For each integer \(j\), define
\[
h_\ell(j)=\frac{G(x_\ell p^{-j})}{p^{-j\alpha}F(x_\ell)} .
\tag{5}
\]
The nonnegativity of \(f\) implies \(0\le G\le F\). By regular variation, for each fixed \(j\),
\[
0\le h_\ell(j)\le
\frac{F(x_\ell p^{-j})}{p^{-j\alpha}F(x_\ell)}\longrightarrow1.
\tag{6}
\]
Here the right-hand quotient tends to one; no limit for the left-hand quantity is assumed. Diagonal subsequence selection over the countable set of integers gives a subsequence on which every \(h_\ell(j)\) converges to a value \(h(j)\in[0,1]\), simultaneously for all \(j\in\mathbb Z\).

Applying (4) at \(x_\ell p^{-j}\) and dividing by \(p^{-j\alpha}F(x_\ell)\) gives on that subsequence
\[
\sum_{k=0}^K c_k h(j+k)=1\qquad(j\in\mathbb Z).
\tag{7}
\]
The two-sided domain matters, because some zeros of \(C\) may be inside the unit disk and some outside it.

If \(C\) is zero-free on the unit circle, the inverse \(1/C(z)\) has a Laurent expansion \(\sum_{\ell\in\mathbb Z}b_\ell z^\ell\) on \(|z|=1\) with \(\sum|b_\ell|<\infty\). Indeed \(C(0)=1\) implies it factors as a product of \(1-z/r\) over its nonzero complex roots \(r\). For \(|r|>1\) the corresponding inverse is \(\sum_{m\ge0}(z/r)^m\); for \(|r|<1\) it is \(-\sum_{m\ge1}(r/z)^m\). Both expansions are absolutely convergent Laurent series on the circle. A finite convolution of their coefficient sequences is absolutely summable, giving the inverse. In the constant-polynomial case the assertion is immediate with inverse 1. Coefficient multiplication and evaluation at \(z=1\) give
\[
\sum_{\ell+k=m} b_\ell c_k=\mathbf1_{m=0},
\qquad
\sum_{\ell}b_\ell=\frac1{C(1)}.
\tag{8}
\]
Multiply (7) at \(j+\ell\) by \(b_\ell\) and sum over \(\ell\). Boundedness of \(h\) and the absolute summability in (8) justify exchanging sums. The convolution identity (8) forces \(h(j)=1/C(1)\) for all integers \(j\). In particular any diagonal subsequential limit of \(h_\ell(0)=G(x_\ell)/F(x_\ell)\) equals \(1/C(1)\). Since this ratio is bounded and the original sequence \(x_\ell\) was arbitrary, it converges, proving (3).

This argument is the elementary finite-polynomial instance of the classical Wiener inverse principle, and we claim no novelty for the Fourier inversion itself. The new necessity direction is to realize every unit-circle obstruction by an actual nonnegative multiplicative function, rather than by arbitrary bounded oscillatory sequences.

## 3. Building a multiplicative function with a prescribed leading oscillation

Let \(p\) be fixed and let \(\tau\ne0\) be any real frequency. Write \(b=1/4\), \(\epsilon=1/10\). Define a multiplicative function \(g\) supported on squarefree \(p\)-free integers by
\[
g(1)=1,\qquad
g(q)=\frac{b}{(\log q)^2}(1+\epsilon\cos(\tau\log q))
\quad(q\text{ prime},\ q\ne p),
\tag{9}
\]
\(g(q^j)=0\) for \(q\ne p,\ j\ge2\), and \(g(p^j)=0\) for \(j\ge1\). All logarithms in (9) and throughout the analytic proof are natural. Every value at an allowed prime is strictly positive and at most one: \(q\ge2\) implies \(\log q\ge\log2>3/5\), so \(b(1+\epsilon)/(\log q)^2<1\). Hence \(0\le g(n)\le1\) for all \(n\).

Let \(B(x)=\sum_{n\le x}g(n)\); here \(B\) denotes a summatory function, not a local polynomial. We will prove
\[
 B(x)=\frac{b x}{(\log x)^3}
 \left[A+\epsilon\Re\left(\frac{A_\tau x^{i\tau}}{1+i\tau}\right)+o(1)\right],
\tag{10}
\]
where
\[
 A=\sum_{n\ge1}\frac{g(n)}n,\qquad
 A_\tau=\sum_{n\ge1}\frac{g(n)}{n^{1+i\tau}}.
\tag{11}
\]
Both series converge absolutely, since
\[
A=\prod_{q\ne p}(1+g(q)/q)<\infty,\qquad
\sum_{q\ne p}\frac{g(q)\log q}{q}<\infty.
\tag{12}
\]
The first follows from \(g(q)\ll(\log q)^{-2}\) and the second from \(g(q)\log q\ll(\log q)^{-1}\), together with the elementary convergent prime sums \(\sum_q [q(\log q)^2]^{-1}\) and \(\sum_q [q\log q]^{-1}\). These follow, for example, by grouping primes in exponential intervals and using the Chebyshev bound \(\pi(y)\ll y/\log y\). Moreover
\[
A_\tau=\prod_{q\ne p}(1+g(q)/q^{1+i\tau})\ne0 .
\tag{13}
\]
Each factor differs from 1 by at most \(g(q)/q<1\), and the sum of these differences in modulus is finite, so the infinite product is nonzero. Also \(|A_\tau|\le A\) and \(A\ge1\).

### 3.1. The weighted prime sum

Write
\[
\mathcal P(y)=\sum_{\substack{q\le y\\q\text{ prime}}}g(q)\log q.
\tag{14}
\]
The fixed \(p\)-exclusion changes no leading term. The prime number theorem \(\vartheta(y)=y+o(y)\), applied by partial summation to the weights \((\log t)^{-2}\) and \(t^{i\tau}(\log t)^{-2}\), gives
\[
\mathcal P(y)=
\frac{by}{(\log y)^2}\left[1+\epsilon\Re\left(\frac{y^{i\tau}}{1+i\tau}\right)+o(1)\right].
\tag{15}
\]
For clarity, the derivative of each weight has modulus \(O_\tau(1/(t(\log t)^2))\) for \(t\ge2\), so replacing \(d\vartheta(t)\) by \(dt\) in the Stieltjes integrals gives an error \(o(y/(\log y)^2)\): fix a sufficiently large cutoff where \(|\vartheta(t)-t|\le\delta t\), bound the initial part by a constant and apply integration by parts beyond it, then take \(\delta\downarrow0\). The resulting integrals have main terms \(y/(\log y)^2\) and \(y^{1+i\tau}/[(1+i\tau)(\log y)^2]\), respectively, by one further integration by parts. In particular there is a finite \(C_0>0\) with
\[
0\le\mathcal P(y)\le C_0 y/(\log y)^2\qquad(y\ge2).
\tag{16}
\]

### 3.2. A uniform upper bound for the full odd-prime sum

Let \(B_{\log}(x)=\sum_{n\le x}g(n)\log n\). Since \(g\) is supported on squarefree integers, using \(\log n=\sum_{q\mid n}\log q\) and factoring \(n=qm\) gives the exact identity
\[
 B_{\log}(x)=
 \sum_{q\le x}g(q)\log q
 \sum_{\substack{m\le x/q\\q\nmid m}}g(m),
\tag{17}
\]
where the outer sum is over primes. The excluded cases have no contribution because the corresponding \(g(n)\) is zero. All terms are nonnegative.

We first prove the uniform bound
\[
B(x)\ll x/(\log x)^3\qquad(x\ge2).
\tag{18}
\]
Set \(C_1=\sum_q g(q)\log q/q<\infty\) as in (12). Suppose inductively \(B(y)\le K_0 y/(\log y)^3\) for the smaller integer cutoffs, and take a sufficiently large integer \(x\). For \(q\le\sqrt x\) we may apply this bound at \(x/q\) since \(x/q<x\) and \(x/q\ge\sqrt x\). Extension from integer to real cutoffs here is valid because \(B(y)=B(\lfloor y\rfloor)\) and \(y/(\log y)^3\) is increasing for \(y>e^3\). Dropping the divisibility exclusion in (17), the small-prime portion is bounded by
\[
\sum_{q\le\sqrt x}g(q)\log q B(x/q)
\le 8K_0 C_1\, \frac{x}{(\log x)^3}.
\tag{19}
\]
The large-prime portion, after interchanging prime and \(m\) sums and dropping exclusions, is bounded by
\[
\sum_{m\le\sqrt x}g(m)\mathcal P(x/m)
\le4C_0 A\,\frac{x}{(\log x)^2},
\tag{20}
\]
using (16) and \(x/m\ge\sqrt x\). Also \(B(x)\le B(\sqrt x)+2B_{\log}(x)/\log x\), by the lower bound \(\log n>\tfrac12\log x\) for \(n>\sqrt x\). Combining the inductive estimates gives
\[
 B(x)\le
 \frac{x}{(\log x)^3}
 \left[K_0\left(\frac8{\sqrt x}+
 \frac{16C_1}{\log x}\right)+8C_0A\right].
\tag{21}
\]
Choose a threshold \(X_0\) sufficiently large that the factor in parentheses is at most \(1/2\) for \(x\ge X_0\), with \(\sqrt x>e^3+1\). Choose \(K_0\ge16C_0A\) and sufficiently large to cover every integer cutoff below \(X_0\) with cutoff at least 2. This closes induction on integer \(x\); real cutoffs follow by the same monotonic extension for large \(x\) and enlargement of the bound on the compact remaining range. This proves (18) without assuming the desired asymptotic.

### 3.3. The leading contribution and exact oscillation

The estimate (19), now using the proved (18), is \(O(x/(\log x)^3)=o(x/(\log x)^2)\), so the small primes make a negligible contribution to (17) at its leading scale.

For \(q>\sqrt x\), one has \(m\le x/q<\sqrt x<q\), so the exclusion \(q\nmid m\) in (17) disappears. Interchanging sums therefore gives exactly
\[
 B_{\log}(x)=
 \sum_{m\le\sqrt x} g(m)\bigl[\mathcal P(x/m)-\mathcal P(\sqrt x)\bigr]
 +o(x/(\log x)^2).
\tag{22}
\]
If \(\sqrt x\) is an integer its possible endpoint contributes zero to the displayed difference. The term involving \(\mathcal P(\sqrt x)B(\sqrt x)\) is \(O(x/(\log x)^5)\) by (16) and (18). For each fixed \(m\) the remaining summand has, by (15), the leading expression at scale \(x/(\log x)^2\) equal to
\[
\frac{b\,g(m)}{m}\left[1+\epsilon\Re\left(\frac{x^{i\tau}m^{-i\tau}}{1+i\tau}\right)\right]+o(1).
\]
Indeed \((\log(x/m))/\log x\to1\) for fixed \(m\), and the phases are bounded. For \(m\le\sqrt x\) both the normalized actual summand and the stated leading expression are bounded by a constant times \(g(m)/m\), by (16), and that is summable by (12). This permits summing the individual asymptotic differences by dominated convergence with the rotating factor \(x^{i\tau}\) retained. Accordingly
\[
B_{\log}(x)=
\frac{b x}{(\log x)^2}
\left[A+\epsilon\Re\left(\frac{A_\tau x^{i\tau}}{1+i\tau}\right)+o(1)\right].
\tag{23}
\]

Finally partial summation gives, accounting for \(g(1)=1\),
\[
 B(x)=1+B_{\log}(x)/\log x+
 \int_2^x\frac{B_{\log}(t)}{t(\log t)^2}\,dt\qquad(x\ge2).
\tag{24}
\]
The integral has order \(O(x/(\log x)^4)\): use (23) for large \(t\) and split the integral at \(\sqrt x\), bounding the smaller part by \(O(\sqrt x)\) and the larger by \(O(x/(\log x)^4)\). Thus (23)–(24) prove (10). The oscillatory coefficient is genuinely nonzero by (13).

## 4. Realizing every local spectral zero

For any \(\alpha>0\), define the multiplicative \(p\)-free part \(g_\alpha(n)=n^{\alpha-1}g(n)\). Its summatory function \(B_\alpha(x)\) satisfies
\[
 B_\alpha(x)=\frac{b x^\alpha}{(\log x)^3}
 \left[\frac A\alpha+
 \epsilon\Re\left(\frac{A_\tau x^{i\tau}}{\alpha+i\tau}\right)+o(1)\right].
\tag{25}
\]
To see this, apply partial summation in the form
\(B_\alpha(x)=x^{\alpha-1}B(x)-(\alpha-1)\int_1^x t^{\alpha-2}B(t)\,dt\)
and substitute (10). The principal and oscillatory integrals have leading terms \(x^\alpha/[\alpha(\log x)^3]\) and \(x^{\alpha+i\tau}/[(\alpha+i\tau)(\log x)^3]\), respectively, by the same elementary integration by parts as in (15). The remainder is \(o(x^\alpha/(\log x)^3)\): split at an arbitrary large fixed cutoff, bound its tail by an arbitrary small constant times \(\int t^{\alpha-1}/(\log t)^3\,dt\), and note that the finite initial part is negligible since \(\alpha>0\). Algebra of the coefficients gives the denominators in (25). Since \(|A_\tau|\le A\) and \(|\alpha+i\tau|\ge\alpha\), the bracket's leading real expression is bounded below by \((1-\epsilon)A/\alpha>0\), as is consistent with positivity.

Suppose \(C(z)=0\) at a unit-circle value \(z_0\). Since \(c_0=1\) and \(c_k\ge0\), \(C(1)>0\), hence \(z_0\ne1\). Choose a real \(\tau\ne0\) such that \(z_0=e^{-i\tau\log p}\), and use that frequency throughout (9)–(25).

Define \(f\) by setting its prime-local values at \(p\) to the prescribed \(a_k\) for \(0\le k\le K\), and zero for \(k>K\); away from \(p\) set them equal to those of \(g_\alpha\). This defines a nonnegative multiplicative function with exactly the required profile and \(f(1)=1\). Its prime-free sum equals \(B_\alpha(x)\). The exact finite sum (4), applied to (25) at every fixed \(k\), gives
\[
 F(x)=\frac{b x^\alpha}{(\log x)^3}
 \left[
 \frac A\alpha\sum_{k=0}^K c_k+
 \epsilon\Re\left(
 \frac{A_\tau x^{i\tau}}{\alpha+i\tau}
 \sum_{k=0}^K c_k e^{-i\tau k\log p}
 \right)+o(1)\right].
\tag{26}
\]
Here for fixed \(k\) the difference between \(\log(x/p^k)\) and \(\log x\) changes the asymptotic by \(o(1)\) relative to its scale. As the final sum is \(C(z_0)=0\), the entire leading oscillation cancels from the full sum:
\[
 F(x)\sim \frac{b A C(1)}{\alpha}\frac{x^\alpha}{(\log x)^3}.
\tag{27}
\]
This proves regular variation of index \(\alpha\) exactly. Equations (25) and (27) further give
\[
\frac{G(x)}{F(x)}
=\frac1{C(1)}
\left[1+\epsilon\frac{\alpha}{A}
\Re\left(\frac{A_\tau x^{i\tau}}{\alpha+i\tau}\right)\right]+o(1).
\tag{28}
\]
The oscillating amplitude is strictly positive by (13) and \(\tau\ne0\). Choosing real \(x\to\infty\) along each of the appropriate two logarithmic phases makes the oscillatory real part approach its positive and negative extrema, proving that this ratio has no limit. Integer cutoffs would give the same result, because rounding these real sequences to integers changes their logarithms by \(o(1)\). This completes the converse.

For \(\alpha=1\), \(g_\alpha=g\le1\) outside \(p\), so \(f\) is bounded by \(\max_{0\le k\le K}a_k<\infty\). With \(p=2,a_1=2\) and all higher \(a_k=0\), this gives \(f\le2\), \(\tau=\pi/\log 2\), \(C(1)=2\), and the expected constant \(1/2\) becomes the center of a nondegenerate limiting oscillation rather than a limit. The construction uses only the ordinary prime number theorem, not a prime-distribution hypothesis on oscillating short intervals.

## 5. Scope and priorities

This theorem separates the actual printed slow-variation question, already settled by Kriebel, from the natural positive-index reformulation consistent with the displayed weighted local factor. We do not infer the originally intended wording from the typo. The exact finite-local-symbol zero criterion and the realization of every obstruction by a bounded nonnegative multiplicative counterexample at index one are the new claims. Classical multiplicativity, the prime number theorem, elementary log-weighted summation, and the finite Laurent/Wiener inverse principle are credited as ingredients. Nothing here implies an oscillation counterexample in the literal index-zero problem, or in all completely multiplicative special cases. Infinite local profiles are not classified by the stated theorem.

Current direct source and prior screening included the actual OP3 statement and Kriebel's September 2026 primary note, which explicitly leaves the possible index-one reformulation unresolved, as well as historical/current searches for Hilberdink, regular variation, odd-part ratios, local Euler weights, and multiplicative mean-value counterexamples. No matching exact finite local-symbol characterization was identified. This is a scoped priority comparison, not a claim to originate all prime-supported oscillation constructions.
