# The arithmetic second-order mean for four-mark monomial curves

December 19, 2026 UTC. Independently cold-audited. Let \(G_b\) count minimal equations for \(0<p<q<b\) chosen uniformly with \(\gcd(p,q,b)=1\). Let \(c=12/\pi^2\), and use the exact order law \(W_b\) of [3864](../sharp-relative-sublinear-generator-tail-3864/theorem.md):
\[
 P_b=\prod_{\ell\mid b,\ \ell\ {\rm prime}}(1-\ell^{-2}),\qquad
 W_b(g)=\frac{\varphi(g)\varphi(b/g)}{gbP_b},\quad g\mid b.
\]
Then along **all integer degrees** there is a universal finite constant \(C_0\) and a bounded explicit function \(L(g)\), tending to zero as \(g\to\infty\), such that
\[
 \boxed{\mathbb E G_b=c\log b-2c\,\mathbb E_{W_b}\log g
                +C_0+2\,\mathbb E_{W_b}L(g)+o(1).}
\]
Both terms are explicit below. In particular the leading-logarithm error is **not bounded** on all degrees: for primorials it has negative logarithmic-logarithmic divergence with a finite renormalized constant. This extends the [prime-only expansion](../prime-degree-generator-mean-constant-3870/theorem.md), not just the leading equivalent of 3850.

## Exact-level quadrature

Use \(\Phi_v(h)\) and \(w(v)=\int\Phi_v\) of 3870 for nonaxial primitive unoriented directions \(v\) in the physical integer lattice, using the weighted line measure \(d\lambda\) from 3858. Here \(\Phi_v\) is defined on real levels. Reflection with the weights lets us use normalized directions \((A,\pm B)\), \(A\ge B\ge1\); use both reflected directions when \(A>B\), one when \(A=B=1\), for each sign. Define
\[
 L_g(v)=\frac1{\varphi(g)}
     \sum_{\substack{h\in\mathbb Z\\(h,g)=1}}\Phi_v(h/g)-w(v),
 \qquad L(g)=\sum_v L_g(v).
\]
At \(g=1\) the term with \(h=0\) is included in the definition and vanishes by the strict sign. For a compactly supported bounded-variation \(\Phi\), a grid of step \(d/g\) gives
\[
 \left|\sum_j\Phi(jd/g)-(g/d)\int\Phi\right|\le {\rm TV}(\Phi).
\]
Comparison on each adjacent grid interval proves the inequality with the stipulated endpoint values, so the jump at zero in the opposite-sign slice is counted. Inclusion-exclusion over \(d\mid g\) gives \(|L_g(v)|\le(\tau(g)/\varphi(g)){\rm TV}(\Phi_v)\), since \(\sum_{d\mid g}\mu(d)g/d=\varphi(g)\). The plus slice has variation \(1/(AB(A+B))\); the minus slice has variation \(2/(A^2B)\). Both bounds are summable over the primitive directions. Thus \(L(g)=O(\tau(g)/\varphi(g))\) and tends to zero, with uniform absolutely summable tails in \(v\). For opposite sign \(L_1(v)=-1/(2A^2B)\) as in 3870. For \(g>1\) it is exactly zero: the \(B\varphi(g)\) eligible points in \(-Bg<h<0\) pair by \(h\mapsto-Bg-h\); the linear slice averages to its midpoint value, including any self-paired point.

## Averaging the finite cusp

The selected shortest vector in the congruence lattice has the form \(g v\), where \(g\) is the exact order of \(p v_1+qv_2\bmod b\). In the cusp \(g\|v\|<\sqrt b\) such a direction is automatically unique up to sign, by the determinant test. Axial directions give zero strict split; no order-one-prime restriction is used. On the exact level \(v\cdot(x,y)=h/g\), put \(n=b/g\) and choose integers \(w\) with \(v\cdot w=1\). Then
\[
 (p,q)=nh\,w+j(-v_2,v_1),\qquad j\in\mathbb Z.
\]
The basis is unimodular, so \(\gcd(p,q,b)=1\) is precisely \((j,n)=1\), since \((h,g)=1\). On the line \(K_v=\ell/\|v\|^2\) is affine or constant on its eligible segment, and its zero-extended variation is \(O(1/(AB))\) by its pointwise bound. The primitive grid sum of \(K_v\) is \(b\,\varphi(n)\Phi_v(h/g)/n+O(\tau(n)/(AB))\) by the step-\(d/b\) estimate for \(d\mid n\).

Multiply by the continuous cusp count factor \(b/g^2\), divide by the sorted primitive-pair count \(b^2P_b/2+O(b)\), and sum over levels and directions. The leading level coefficient without the factor two from sorting is \(\varphi(n)/(n g^2P_b)=W_b(g)/\varphi(g)\). There are \(O(g(A+B))\) possible levels. The total counting error is bounded by a constant times
\[
 \frac{\tau(b)}{b}\sum_{g\mid b}\frac1g
   \sum_{1\le B\le A<\sqrt b/g}\frac{A+B}{AB}
   =O\!\left(\frac{\tau(b)\log(2b)}{\sqrt b}\right)=o(1).
\]
Here \(P_b\ge1/\zeta(2)\); the \(O(1/b)\) relative normalization error is negligible since the summable \(L_g\) and harmonic estimate from 3870 bound the main term by \(O(\log b)\). Thus the continuous cusp mean equals
\[
 2\sum_{g\mid b}W_b(g)
       \sum_{\|v\|<\sqrt b/g}\bigl(w(v)+L_g(v)\bigr)+o(1).
\]
For a fixed \(0<\epsilon<1/2\), the order law has \(\mathbb E_{W_b}g^\alpha=b^{o(1)}\) for each fixed \(0<\alpha<1\) by the local prime-power formula in 3850. The discarded mass \(g>b^\epsilon\) therefore costs \(o(1)\), even times \(\log b\); the discarded contribution to \(\mathbb E\log g\) is also \(o(1)\) since \(g\le b\). Uniformly on the retained set the radius tends to infinity. Apply the harmonic estimate of 3870 and the uniform directional tails for \(L_g\). The continuous cusp contributes \(c\log b-2c\mathbb E\log g+2H_*+2\mathbb E L(g)+o(1)\), with \(H_*\) defined in 3870.

The rounding error on \(r<1\), the annulus mean and the complementary expected equations converge just as in 3870, and their arguments do not require primality. In detail, rounding is bounded by two and its generic Haar average is zero by unit shear. On the annulus the 3850 summable angular bound applies uniformly after exact-order conditioning, since the radial interval has endpoints in a constant ratio; the normalized \(W_b\) weights sum to one. Remove weight-angle neighborhoods by this bound and the weak generic convergence of 3835. The complementary expectation converges by the uniform \(L^s\) bound of 3862 for \(1<s<2\) and joint local stability. In the notation of 3870, \(X={\bf1}_{r<1}\ell/r^2\) in the Haar model; \(G-X\) is integrable. Thus
\[
 C_0=2H_*+\mathbb E(G-X)
\]
has the absolutely convergent atom-series and angular representation in 3870. For primes the formula recovers \(C_{\rm pr}=C_0+2L(1)\).

## Explicit prime-power term and primorial drift

For \(\ell^a\parallel b\), the exponent \(J=v_\ell(g)\) has tail
\[
 \Pr(J\ge j)=\frac{\ell}{\ell+1}\,\ell^{-j},\qquad 1\le j\le a.
\]
Indeed sum the local weights in 3850, whose interior probabilities are \((\ell-1)\ell^{-j}/(\ell+1)\) and whose final weight is \(\ell^{1-a}/(\ell+1)\). Therefore
\[
 \mathbb E_{W_b}\log g
   =\sum_{\ell^a\parallel b}
       \frac{\ell(1-\ell^{-a})}{\ell^2-1}\log\ell .
\]
Uniformly, this is between zero and \(\log\log b+O(1)\): split primes at \(\log b\), use the prime harmonic log sum below that cutoff and \(\sum_{\ell\mid b}\log\ell\le\log b\) above it. Hence \(\mathbb E G_b=c\log b+O(\log\log b)\), and the amount by which this exceeds \(c\log b\) is bounded above.

Let \(b_y=\prod_{\ell\le y}\ell\). The exponent law is independent Bernoulli with probability \(1/(\ell+1)\), so \(\mathbb E\log g=\sum_{\ell\le y}\log\ell/(\ell+1)\). The classical prime number theorem with integrable error gives convergence of \(\sum_{n\le y}\Lambda(n)/n-\log y\) by partial summation; its limit is \(-\gamma\) by the Laurent expansion of \(-\zeta'/\zeta(1+s)\) and the Abelian transform of the centered sum. Removing prime powers subtracts \(\sum_\ell\log\ell/[\ell(\ell-1)]\); replacing \(1/\ell\) by \(1/(\ell+1)\) subtracts \(\sum_\ell\log\ell/[\ell(\ell+1)]\). Both converge absolutely. Thus the exact renormalization is
\[
 \mathbb E_{W_{b_y}}\log g
  =\log y-\gamma-2\sum_{\ell\ {\rm prime}}
       \frac{\log\ell}{\ell^2-1}+o(1).
\]
Also \(g\to\infty\) in \(W_{b_y}\)-probability: \(\Pr(g\le M)\le\prod_{M<\ell\le y}\ell/(\ell+1)\to0\), by divergence of the prime harmonic sum. Hence \(\mathbb E L(g)\to0\). Using \(\log b_y\sim y\) gives the finite constant expansion
\[
 \mathbb E G_{b_y}
  =c\log b_y-2c\log\log b_y
   +C_0+2c\gamma
   +4c\sum_{\ell\ {\rm prime}}\frac{\log\ell}{\ell^2-1}+o(1).
\]
Thus the mean has a constant correction at prime degrees but drops by order \(\log\log b\) at primorial degrees after subtracting the very same leading logarithm. The arithmetic correction in the boxed formula accounts for both.

## Sharp lower envelope over all degrees

Set \(S=\sum_{\ell\ {\rm prime}}\log\ell/(\ell^2-1)=-\zeta'(2)/\zeta(2)\). Then
\[
 \liminf_{b\to\infty}
 \bigl(\mathbb E G_b-c\log b+2c\log\log b\bigr)
 = C_0+2c\gamma+2cS .
\]
The limit is attained along \(b=\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)\); the primorial centered limit in the preceding section is larger by \(2cS\).

For the global lower bound let \(Y=\log b\), \(u(z)=z/(z^2-1)\), decreasing for \(z>1\). The budget \(\sum_{\ell\mid b}\log\ell\le Y\) implies
\[
 \mathbb E_{W_b}\log g\le \sum_{\ell\mid b}u(\ell)\log\ell
 \le U_Y:=\sum_{\ell\le Y}u(\ell)\log\ell+u(Y)(Y-\vartheta(Y)).
\]
For the second inequality, the difference is the sum of the nonnegative budget slack \(u(Y)(Y-\sum_{\ell\mid b}\log\ell)\), the missing-prime costs \((u(\ell)-u(Y))\log\ell\) for \(\ell\le Y\) absent from \(b\), and the added-prime costs \((u(Y)-u(\ell))\log\ell\) for \(\ell>Y\) present in \(b\). Since \(\vartheta(Y)\sim Y\), \(u(Y)(Y-\vartheta(Y))=o(1)\). Relative to \(\sum_{n\le Y}\Lambda(n)/n\), replacing \(1/\ell\) by \(u(\ell)\) after removing prime powers subtracts exactly \(S+o(1)\). Thus \(U_Y=\log Y-\gamma-S+o(1)\).

It suffices to consider subsequences with bounded-above centered residual. For any such sequence the boxed expansion and bounded \(L\) give \(\mathbb E\log g\ge\log Y-O(1)\). The budget difference is then \(O(1)\). For missing primes \(\ell\le\sqrt Y\), \(u(\ell)-u(Y)\ge1/(2\ell)\) for large \(Y\); therefore reciprocal mass of the missing primes there remains bounded. The selected reciprocal mass diverges, and the independent local inclusion probabilities \(1/(\ell+1)\) imply that \(g\to\infty\) in probability. Thus \(\mathbb E L(g)\to0\) on such a subsequence, and the bound \(U_Y\) proves the claimed lower constant.

For \(b=\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)\), \(\log b=\psi(y)\sim y\) and the prime exponent \(a=\lfloor\log y/\log\ell\rfloor\). The loss from using \(u(\ell)(1-\ell^{-a})\) instead of \(u(\ell)\) tends to zero by domination by \(\log\ell/(\ell^2-1)\). Every fixed prime is eventually present, so again \(\mathbb E L(g)\to0\). This gives equality with the lower constant.

**Verification.** Run `node check-arithmetic-second-mean.cjs` for 498,942 exact integer-level coordinate and primitive tests, 150,422 opposite-slice pairings, and 858 exact exponent-tail identities. The mean proof received independent internal audits of the normalization, the variation error, shell truncation, Haar correction, totative pairing and primorial renormalization. No numerical constant, external peer review, or Lean formalization is claimed. Credit the finite problem and logarithmic-growth prediction to [Li and Roberts](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf) and [Roberts (2015)](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf); the second-order arithmetic question is distinct from that prediction.
