# Improved finite separable lower transfer by half-size weighting

**Theorem.** For the same constant as the [finite prefactor theorem](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/theorem.md),
\[
q_n=\frac{C_{\rm sep}}{(\log n)^2}\bigl[1+O((\log n)^{-2/5})\bigr].
\]
The opposite upper side has a sharper logarithmic error by the previously proved stopped-first-hit comparison. This proof improves the previous two-sided power \(1/4\) via the exact finite tilt and a cancellation, but it is not a matching second-order result and supplies no numeric evaluation.

## 1. Exact weight and the zero-integral tilt

Use the alternating spine records, \(A_H,L,D\), and signed conditional root law of 3663. Here \(L\) is the total side leaves of the first \(H\) positive units and \(D\) their accumulated negative displacement. With \(L<n/2\) the terminal subtree has more leaves than every sibling along the recorded path, so the finite prefix is realized at the unique largest-child path. Every negative side subtree misses because \(n-2L_{\rm consumed}+1>0\) at all prior records. On \(A_H\) the positive sides miss by definition. Uniformly for integer \(l<n/2\), the finite prefix ratio is now retained as
\[
\frac{s_{n-l}\rho^{-l}}{s_n}=(1-l/n)^{-3/2}(1+O(n^{-1})).
\]
Let \(f(x)=(1-x)^{-3/2}{\bf1}_{0\le x<1/2}\) for \(x\ge0\), and \(F=f-1\). A cancellation, crucially at cutoff \(1/2\), is
\[
\int_0^\infty F(x)x^{-3/2}\,dx=0.
\]
Indeed integrate from \(\varepsilon\) and use \(2(2x-1)/\sqrt{x(1-x)}\) as an antiderivative of \([x(1-x)]^{-3/2}\). Its value at \(1/2\) is zero, while the divergent term at \(\varepsilon\) exactly cancels \(\int_\varepsilon^\infty x^{-3/2}dx\). The difference is \(O(\sqrt{\varepsilon})\). We have \(|F(x)|\le C\min(x,1)\), with a single jump at \(1/2\).

## 2. A conditional side-count estimate

Let \(S_r\) be the sum of \(r\) independent Boltzmann Schröder leaf counts. Use the local Lagrange formula of the [local-density transfer](https://github.com/blakestone-x/math/blob/7b5814257a9372dc8e11df8dc3689e930c45b443/Derangement-limits/separable-local-density-transfer-3693/theorem.md):
\[
\Pr(S_r=\ell)=\frac r\ell\Pr\!\left(\sum_{i=1}^{\ell} X_i=\ell-r\right),\qquad \ell\ge1.
\]
The critical offspring coefficient law \(X\) therein satisfies \(\mathbb E X=1\), has span one, nonzero variance \(\sigma^2\), and a finite exponential moment. The mean identity is \(s\Phi'(s)=\Phi(s)\) with \(s=1-1/\sqrt2,\ \Phi(w)=(1-w)/(1-2w)\); one can check it by differentiation. Fourier inversion gives a uniform local Gaussian approximation with error \(O(\ell^{-1})\). To see this, center \(X\), whose characteristic function near zero is \(1-\sigma^2t^2/2+O(|t|^3)\). For \(|t|\le\ell^{-2/5}\), the difference of its \(\ell\)-th power from \(e^{-\ell\sigma^2t^2/2}\) is at most \(C\ell |t|^3e^{-c\ell t^2}\), whose integral is \(O(\ell^{-1})\); outside use the Gaussian bound near zero and aperiodicity off zero. Uniformity follows because the Fourier factor at the target has modulus one. Therefore
\[
\Pr(S_r=\ell)
=\frac{r}{\sigma\sqrt{2\pi}}\,\ell^{-3/2}e^{-r^2/(2\sigma^2\ell)}
+O(r\ell^{-2}),
\qquad
\Pr(S_r=\ell)\le Cr\ell^{-3/2}.
\]
The probabilities vanish when \(\ell<r\), as also follows from the Lagrange identity.

Uniformly for \(1\le r\le\sqrt n\), this gives
\[
\big|\mathbb E F(S_r/n)\big|\le C(r^2/n+r\log n/n).
\]
For \(\ell\le r^2\), the error in replacing the probability by \(r(\sigma\sqrt{2\pi})^{-1}\ell^{-3/2}\), weighted by \(|F(\ell/n)|\le C\ell/n\), has total \(O(r^2/n)\). Beyond \(r^2\), the error is \(O(r^3\ell^{-5/2}+r\ell^{-2})\), using \(1-e^{-x}\le x\). Weight the small sizes by \(C\ell/n\) and the large sizes by \(C\); summation gives \(O(r^2/n+r\log n/n)\). The remaining main sum is \(r(\sigma\sqrt{2\pi n})^{-1}\) times the Riemann sum for \(x^{-3/2}F(x)\). Its integral is zero and its mesh error is \(O(n^{-1/2})\): remove the first mesh cell near zero costing \(O(n^{-1/2})\), bound the smooth-piece derivative by \(O(x^{-3/2})\) there and by an integrable function away from zero, and treat the jump at \(1/2\) by an \(O(n^{-1})\) error. This proves the estimate.

## 3. Retained weight under survival

Take \(H=\lfloor\sqrt n/(\log n)^{1/5}\rfloor\), \(m=\lfloor H/(\log H)^5\rfloor\), and let \(L_m\) be the early side mass through unit \(m\). The infinite time law at least in its earlier \(O(\log\log H/\log H)\) relative form (uniform for each of the two fixed initial laws, aggregated over the first negative jump as in 3663) gives
\[
S_m/S_H=1+O(\log\log H/\log H),\qquad S_H=\Pr(A_H).
\]
The test \(F\) is bounded. Replacing \(A_H\) with \(A_m\) when computing \(\mathbb E[1_{A_H}F(L/n)]\) costs at most \(O(S_H\log\log H/\log H)\), because \(A_H\subset A_m\).

Under \(A_m\), discard early mass larger than \(u=H^2/(\log H)^4\) at conditional cost \(O((\log H)^{-1})\). Indeed the unconditional probability is \(O(m/\sqrt u)=O((\log H)^{-3})\) by the raw critical record tail, and \(S_m\asymp(\log H)^{-2}\). Conditional on this fixed early history, late raw records are independent and ordinary. Conditional further on their arities and continuation labels, the raw late side mass is \(S_r\), where \(r\le C H\) and \(r\gg H\) outside an exponentially small arity exception: each arity is at least two with an exponential tail, and there are \(\Theta(H)\) records. On this good event \(r\le\sqrt n\) eventually. The value of \(F((L_m+S_r)/n)\) differs from \(F(S_r/n)\) by \(O(u/n)\) unless the shift crosses \(1/2\), since \(F\) has bounded derivative on the two sides there. The exceptional interval just below \(n/2\) has at most \(u+2\) integer sites and probability \(O(H(u+2)/n^{3/2})\) by the crude pointwise bound above. A jump occurring exactly at an integer cutoff is included. Thus, with the side-count estimate,
\[
\mathbb E[1_{A_H} f(L/n)]
=S_H\left[
1+O\left(H^2/n+H\log n/n+\log\log H/\log H\right)
\right].
\]
The \(u/n\), cutoff, arity, and early exceptional errors are absorbed. This estimate concerns the exact tilted quantity; no independence of \(L\) and the full survival event is used.

## 4. Terminal correction and conclusion

The local-density shell estimate in 3693 is unchanged if its cutoff \(n/3\) is replaced by \(n/2\): the terminal size \(n-l\) is then still between \(n/2\) and \(n\), so the Boltzmann weights are bounded below by \(c n^{-3/2}\), giving exactly the same occupation-envelope argument. The signed displacement remains bounded by total side mass in each shell. Thus the absolute terminal-hit expectation on \(A_H,L<n/2\) is
\[
O(H^{-1/2}+e^{-cH})+O\left(\frac{n^{3/2}}{H^3\log^3 H}\right).
\]
It remains of this order with the retained prefactor \(f(L/n)\le 2^{3/2}\). The uniform \(O(1/n)\) error in the finite record ratio is negligible. Consequently
\[
q_{n,\pm}\ge S_{H,\pm}\left[1-O\left(\frac{H^2}{n}+
 \frac{n^{3/2}}{H^3\log H}+\frac{\log\log H}{\log H}\right)\right].
\]
Our choice of \(H\) makes the first two errors \(O((\log n)^{-2/5})\). The infinite time equivalent has its usual \(O(\log\log n/\log n)\) error after substituting this \(H\). Averaging the signs gives the stated improved lower bound. The previous stopped-hit upper bound is sufficient for the two-sided conclusion.

Attribution: the critical Schröder representation, exact record weights and occupation envelope are inputs from Davis, 3663, and the later local-density theorem. The addition is using the exact finite likelihood at the maximal strict half-size cutoff, where its first-order heavy-tail loss cancels in the scalar size law. This does not improve the finite result to second-order log-log accuracy.
