# An exact bias law and two-radius normalization for the separable Dirichlet solver

Let \(X\) be the killed separable spine of 3663, with transition \(Kf(x)=P(x)\mathbb E f(x+J)\), \(L(y)=\log(2+|y|)\), and normalized positive harmonic \(V\). For integer \(R\ge2\), let \(T_R\) be the first alive exit from \(\{|x|<R\}\), and define the bare finite Dirichlet solution
\[
u_R(x)=\mathbb E_x[L(X_{T_R})^2;T_R<\infty],\qquad |x|<R .
\]
Use \(c,B\) from 3692 and \(d=-\pi-4\log2\). The estimates below are uniform over the starting point \(x\) in the entire interior, even when \(x\) depends on \(R\).

**Theorem.** With \(\lambda=\log R\),
\[
 \frac{u_R(x)}{V(x)}
 =1-\frac{2d\log\lambda+2B/c}{\lambda}
   +O\!\left(\frac{(\log\lambda)^2}{\lambda^2}\right).
\]
In particular the bare boundary is biased high for all sufficiently large \(R\), with the exact positive leading relative bias \(2(\pi+4\log2)\log\log R/\log R\). This is a normalization error, not a numerical matrix-error issue. The leading bias cannot be removed by making the bare finite Dirichlet solve more accurate at the same radius.

Define \(w_R(x)=(1+2d\log\lambda/\lambda)u_R(x)\). Then a two-radius formula independent of the unknown occupation constant \(B\) is
\[
 V(x)=\bigl(2w_{R^2}(x)-w_R(x)\bigr)
 \left[1+O\!\left(\frac{(\log\lambda)^2}{\lambda^2}\right)\right].
\]
More generally replace \(R^2\) by \(\lfloor R^a\rfloor\) for fixed \(a>1\), and replace the combination by \((a w_{\lfloor R^a\rfloor}-w_R)/(a-1)\). This has the same relative accuracy order as the one-radius 3692 boundary corrected with \(B_R\), but uses two interior solves and no evaluation of \(B_R\). Constants remain effective starting from the estimates of 3679/3692. No practical fixed-radius error or particular numerical interval for \(C_{\rm sep}\) is asserted.

## 1. Uniform bounded log-overshoot

Condition on exit, which has positive probability from every interior state. Let \(Z=L(X_{T_R})-\lambda\ge0\). For \(t\ge\log4\), an exit from \(|z|<R\) with next landing satisfying \(L(z+J)-\lambda>t\) requires \(|J|\ge R e^t/2\), since \(|z|<R\), \(R\ge2\) and \(Re^t-2-R\ge Re^t/2\). The unconditional jump tail upper bound \(\Pr(|J|\ge u)\le C/\sqrt u\) is effective, for example from the elementary side-count bound in 3672. The one-step exit probability \(\Pr(|z+J|\ge R)\) is at least \(\Pr(|J|\ge2R)\ge c_0/\sqrt R\), with explicit \(c_0=4/(27\pi\sqrt2)\) from the [positive jump moment bound in 3720](https://github.com/blakestone-x/math/blob/83fcf20cccfb515ae86f90e87f55a7eaab3709e7/Derangement-limits/separable-spatial-occupation-certificate-3720/theorem.md) (a smaller constant also suffices). Therefore uniformly in \(z\) the conditional exit-tail ratio is bounded by \(C_0e^{-t/2}\). The same holds conditional on first live exit under any interior start: sum these step inequalities over all live pre-exit visits, with common weights including the pre-jump survival factor \(P(z)\). The sum of denominator contributions is exactly the probability of eventual live exit. Enlarge \(C_0\) for \(0\le t<\log4\).

Thus \(Z\) has uniformly bounded moments of every fixed order, with \(j\)th moment at most \(C_0\,2^j j!\). It also has uniformly bounded first moment under the \(L(X_{T_R})^2\)-weighted exit law, since
\[
 \frac{\mathbb E[(\lambda+Z)^2 Z\mid\mathrm{exit}]}
      {\mathbb E[(\lambda+Z)^2\mid\mathrm{exit}]}
 \le \mathbb E[(1+Z/\lambda)^2 Z\mid\mathrm{exit}]
\]
and \(\lambda\ge\log2\).

## 2. Bias and cancellation

By the matching expansion of 3692, uniformly on \(|y|\ge R\) for sufficiently large \(R\),
\[
 \frac{V(y)}{L(y)^2}=1+g(L(y))
       +O\!\left(\frac{(\log L(y))^2}{L(y)^2}\right),\qquad
 g(l)=\frac{2d\log l+2B/c}{l}.
\]
The error envelope decreases for \(l\ge e\). Also \(\sup_{l\ge\lambda}|g'(l)|\) is \(O((1+\log\lambda)/\lambda^2)\), by the explicit derivative. Alive exit stopping for \(V\) says that \(V(x)/u_R(x)\) is the average of the displayed ratio under the \(L^2\)-weighted exit law. The bounded weighted log-overshoot now replaces \(g(L)\) by \(g(\lambda)\) at error \(O((1+\log\lambda)/\lambda^2)\), uniformly over all starts. Hence \(V(x)/u_R(x)=1+g(\lambda)+O((\log\lambda)^2/\lambda^2)\). Inversion proves the bias law, retaining the coefficient \(2B/c\) as well as the universal logarithmic correction. In particular it is legitimate to claim the leading signed bias (not a pointwise sign for small radii). Using only a cutoff bracket \(R\le |X_T|\le R(\log R)^k\) would lose the sharp averaging and obscure this normalization term.

Multiplication by \(1+2d\log\lambda/\lambda\) leaves \(w_R(x)=V(x)(1-2B/(c\lambda)+O((\log\lambda)^2/\lambda^2))\). Apply the same with \(\log R^2=2\lambda\), whose linear inverse-log correction is half as large, giving the result. For fixed real \(a>1\) the floor changes \(\log R'\) by \(O(R^{-a})\), harmless at this order.

For explicit error control, 3692 supplies a finite threshold and constant for its exterior envelope, and 3692/3679 an enclosure for \(B\) when desired for an error majorant (its value is not used in the approximant). Bound the derivative of \(g\) using \(|2B/c|\) at that enclosure and the elementary monotonicity of \(\log l/l^2\) for \(l\ge e\). Insert the explicit overshoot moment bounds above, and for inversion choose \(\lambda\) with the relative preliminary error \(<1/2\). Linear combination of the two finite certified solves propagates interval widths by the sum of absolute coefficients. The finite solves themselves can use the polynomial norm of the spatial occupation work. This is a normalization accelerator but does not prove that the available effective thresholds are practical.

Proof inputs: [3663 harmonic exit identity](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/spine.md), [3692 exterior expansion](https://github.com/blakestone-x/math/tree/ffa0d2c5a357b7894ddee42f6d7be6216094bb17/Derangement-limits/separable-second-order-matching-3692), [3672 elementary tails](https://github.com/blakestone-x/math/tree/44388c7228fe18150a7b6fd408df93f1b9e1f5bc/Derangement-limits/separable-certified-ancestry-bias-3672). No historical priority or certified numerical value of \(C_{\rm sep}\) is claimed.
