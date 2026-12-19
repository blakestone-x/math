# Sharp relative generator tails at every growing sublinear threshold

December 19, 2026 UTC. Independently cold-audited. For the four-mark projective monomial-curve ensemble of [3863](../all-sublinear-generator-tail-profile-3863/theorem.md), let \(G_b\) count the minimal equations. For **every** \(b\to\infty,\ N=N_b\to\infty,\ N/b\to0\),
\[
 \boxed{\displaystyle
    N\,\Pr(G_b>N)
       \sim\frac{12}{\pi^2}\Pr_{W_b}\!\left(g<\sqrt{b/N}\right),\qquad
       W_b(g)=\frac{\varphi(g)\varphi(b/g)}
             {g b\prod_{p\mid b}(1-p^{-2})}\quad(g\mid b).}
\]
The equivalent is **relative even when the divisor probability tends to zero**. This strengthens the additive \(o(1)\) result of 3863. One can replace \(<\) by \(\le\). It does not cover constant thresholds or ones proportional to the degree.

## Controlling a moving cutoff band relative to the probability below it

Use \(X=\log g/L\) for any \(L\to\infty\), and fix \(\lambda>0\) (we will take \(\lambda=1/2\)). Under \(W_b\) the prime exponents \(J_p\) are independent; \(\mathbb E J_p\ll1/p\), \(q_{p,a}:=\Pr(J_p=a)\ll p^{-a}\) for \(a\ge1\), and \(q_{p,0}\ge1-C/p\), uniformly, by the local formula in [3843](../finite-degree-logarithmic-generator-lower-bound-3843/theorem.md). We claim
\[
 \lim_{\delta\downarrow0}\limsup_{b\to\infty}
 \frac{\Pr_{W_b}(\lambda-\delta\le X\le\lambda+\delta)}
      {\Pr_{W_b}(X<\lambda-\delta)}=0. \tag{1}
\]
The denominator is positive because it contains \(g=1\) once \(\delta<\lambda\).

Fix \(0<\epsilon<\lambda/4\) and \(0<2\delta<\epsilon\); call \(p>e^{\epsilon L}\) large. The expected contribution of small primes to \(X\) is \(O(\epsilon)\), by the same factorial bound as in 3863. On no large prime having positive exponent, independence factors out the probability of this event. Thus the band mass from it divided by \(\Pr(X<\lambda-\delta)\) is at most
\(\Pr(X_{\rm small}\ge\lambda-\delta)/\Pr(X_{\rm small}<\lambda-\delta)=O_\lambda(\epsilon)\) for small \(\epsilon\), by Markov.

For the remaining band mass, let \(I=[\lambda-\delta,\lambda+\delta]\), \(x_p=\log p/L\), and \(X_{-p}=X-J_p x_p\). By the union bound over \(p\) large and \(a\ge1\), it is bounded by
\[
 \sum_{p,a\ge1} q_{p,a}\Pr(X_{-p}\in I-a x_p)
 \ \le\ \sum_{p,a\ge1}\frac{q_{p,a}}{q_{p,0}}\Pr(X\in I-a x_p).
\]
The inequality follows by including just the event \(J_p=0\) in the probability on the right before dividing. All shifted intervals lie strictly below \(\lambda-\delta\) because \(x_p>\epsilon>2\delta\). Exchange the sum with expectation for \(X<\lambda-\delta\). The pointwise weight for \(a=1\) on such an \(X\) is at most a constant times the reciprocal-prime sum in an interval of \(\log p/L\)-length \(2\delta\) above \(\epsilon\), which is \(O(\log(1+2\delta/\epsilon)+1/(\epsilon L))\) by the Chebyshev and partial-summation estimate in 3863. The sum for \(a\ge2\), without restricting intervals, is at most \(C\sum_{p>e^{\epsilon L}}p^{-2}=o(1)\). These bounds are already relative to the lower CDF. Together with the no-large-prime term they prove (1) by \(\epsilon=\sqrt\delta\) and \(\delta\downarrow0\).

## Relative comparison of the split count and the remainder

Set \(t=N/b,\ L=\log(1/t)\), and \(D_b=\Pr_{W_b}(X<1/2)\). Always \(D_b\ge W_b(1)=A_b\), and \(A_b\gg(1+\log\log b)^{-1}\) by the Mertens product bound used in 3860. In the identity \(t S_b(t)=2\,\mathbb E_{W_b}Q_g(g^2t)\) of 3859, on \(X<1/2-\delta\) the functions \(Q_g\) converge uniformly to \(1/\zeta(2)\). On \(X>1/2+\delta\) they vanish. The middle contribution is \(o_\delta(1)D_b\) in the limit by (1) and uniform boundedness of \(Q_g\); here \(o_\delta(1)\) tends to zero as \(\delta\downarrow0\) after taking the limsup in \(b\). Hence \(tS_b(t)\sim2D_b/\zeta(2)\). Also by (1), replacing \(N\) by \(N+O(1)\) or multiplying \(N\) by a fixed positive constant changes \(D_b\) by \(o(D_b)\); this moves the cutoff in \(X\) by \(o(1)\) about \(1/2\).

The capped strict-split tally in [3860](../all-polynomial-scale-generator-tail-3860/theorem.md) incurs scaled unit-count error \(O(\tau(b)/\sqrt b)\), now \(o(D_b)\). For the normalizer the corresponding error is \(O(1/b)\), also \(o(D_b)\). In the omitted angular sector the uniform bound for the near-axis part of \(Q_g\) from 3859 goes to zero; in averaging it only \(g^2t\le1\) contributes, whose total mass is \((1+o(1))D_b\) by (1). Thus the angular loss is \(o(D_b)\), and the two shifted strict-split bounds give \(N\Pr(B_b>N)\sim2D_b/\zeta(2)\).

Finally [3862](../composite-all-low-moving-generator-tails-3862/theorem.md) gives
\[
 N\Pr(G_b-B_b>\eta N)
    \ll_\eta (1+\log N)/N + b^{-1/2+o(1)}
\]
for every fixed \(\eta>0\), using that the event is empty above the deterministic square-root bound when appropriate. If \(N\ge(\log\log b)^2\) this is \(o(D_b)\) by the lower bound on \(A_b\). If \(N<(\log\log b)^2\), then \(L\sim\log b\), so the weighted \(\mathbb E\log g=O(\log\log b)\) estimate of 3859 implies \(D_b\to1\), and again the scaled remainder is \(o(D_b)\). Use \(G_b\ge B_b\) for the lower bound and compare the upper event to \(B_b>(1-\eta)N\) or remainder \(>\eta N\). The latter is negligible, while the shifted divisor mass has the same relative asymptotic and the scaling costs \(1/(1-\eta)\). Letting \(\eta\downarrow0\) proves the equivalent.

## A vanishing-coefficient example where relative precision matters

For a primorial \(b=\prod_{p\le y}p\), write \(f=b/N\). If \(f\to\infty\) and \(f\le y^2\), the cutoff \(\sqrt f\le y\) includes exactly the squarefree \(g<\sqrt f\), and for such \(g\), \(W_b(g)=A_b/g\). The standard Mertens product and the convergent Euler product for \(\zeta(2)\) give \(A_b\sim\zeta(2)e^{-\gamma}/\log y\). Also
\(\sum_{g<x}\mu^2(g)/g=\log x/\zeta(2)+O(1)\), by expanding \(\mu^2(g)=\sum_{d^2\mid g}\mu(d)\) and the harmonic sum. Consequently
\[
 N\Pr(G_b>N)\sim
     \frac{e^{-\gamma}}{\zeta(2)}
             \frac{\log(b/N)}{\log y}.
\]
In particular the scaled probability may vanish, with this explicit rate when \(\log f=o(\log y)\). This sits between the universal inverse-count tail and the degree-scale arithmetic law, without using an exchange of the fixed-law and finite-degree limits.

All probabilistic and geometric inputs are credited in the linked proofs. The statement concerns relative moving-threshold probabilities, not pointwise local atoms at growing indices, degree-scale flat thresholds, or an effective uniform convergence rate. No priority or external peer-review claim is asserted.
