# Reducing an improvement of the cone estimate to a scalar vanishing problem

**Historical reduction, superseded on 27 December 2026.** The [scalar assertion fails](../real-vanishing-counter.tex). The [first-derivative question is resolved](../real-diagonal.tex). The [structured condition](../real-reduction.tex) remains open.


One can avoid any error per input when using a nonexplicit polynomial approximation on the whole finite Boolean cube. For F on the cube let E_m(F) be its uniform distance to total degree at most m. If
\[
 E_m(F)\le C (m/B)^{-\alpha}\qquad(m\ge B),\quad \alpha>2,
\]
and \(\|F\|_\infty\le C\), then
\[
 \left|\sum_i F(e_i)-N F(0)\right|\le C' B^2.
\]
Indeed decompose F as an approximant of degree \(\lceil B\rceil\) plus telescoping differences of approximants at dyadic degrees through the dimension of the cube. The functional on the left is the derivative at zero of the Bernoulli average, of norm at most twice the degree squared on each polynomial space by Markov. Thus this procedure exactly recovers the desired weighted functional without requiring small additive errors on the original list. By finite-dimensional duality E_m is the supremum against signed (or complex) measures of variation one annihilating all monomials of degree at most m.

For the high piece \(F=P(X)\) of real-triples.tex and any such annihilator \(\Lambda\), form
\[
      G(t)=\Lambda\left[P\left(\sum_j 2^j t_j X^{(j)}\right)\right],
 \qquad X^{(j)}=\sum_i S_{ij} l_{ij} T_{ij}^* .
\]
The real polynomial G has degree at most n and is bounded by one on the real cube, by the row contractions. Its value at \(a_j=2^{-j}\) is \(\Lambda(F)\). Every monomial \(t^\beta\) with \(\sum 2^j\beta_j\le m/(C\sqrt d)\) vanishes since the coefficient before applying \(\Lambda\) has degree at most \(C\sqrt d\sum 2^j\beta_j\) in the indicators. One can fix \(t_0=1\) at the outset, losing at most n in the weighted threshold and staying at distances at least one half from all remaining faces.

Thus it would suffice to prove the following analytic statement. For a polynomial g of degree n bounded by one on a real cube with coordinates \(1\le j\le J\), \(2^J\le C_0 n\), having all monomials of weight \(\sum_j2^j\beta_j>\ell\), prove
\[
 |g(1/2,1/4,\ldots,2^{-J})|\le C(n/\ell)^\alpha,
 \qquad \ell\ge C_1 n,\quad \alpha>2 .
\]
The constants may depend on \(C_0,C_1,\alpha\), independently of n,J. In fact one may first aim at any fixed positive power. Passing to trigonometric polynomials by \(t_j=\sin\theta_j\) preserves weighted vanishing, and derivatives have unweighted \(\ell_1\) frequency radius n. Applying the directional derivative along \(x_j(s)=\arcsin(2^{-j})e^{-2^j s}\), one can group derivatives by \(2^j\le b\). Their combination with coefficients \(2^j\arcsin(2^{-j})\) is bounded by \(C n\) by scalar Bernstein and retains weighted vanishing above \(\ell-b\). This differentiation does not raise the frequency bound. The obstruction is that the straightforward Gronwall bound pays \(\int_{1/n}^1 ds/s\), the same missing logarithm as in the Poisson method.

The proposed vanishing statement handles the leading part with cutoff of order \(1/n\). The tiny terms \(k\ge2\) can use the same approach level by level since their indicator degree overhead is \(O(k n\sqrt d)\) and their norms decay geometrically when the cutoff constant is small. When using arbitrary t_j on the real cube one must keep the residual perturbation directions in the interior. One way is to scale the lower real variables by \(3/4\) in G and evaluate at \((4/3)2^{-j}\).

The \(k=1\) term poses an additional challenge. The original Euler mixed derivative costs \(O(\log n)\) at this cutoff. A separate improvement is needed for exact quadratic growth. An interesting model problem is a polynomial \(Q:[-1,1]^N\to\ell_1(S)\) of norm one with \(Q(0)=0\), degree n, and vectors \(r_i\in\ell_\infty(S)\) obeying \(\max_i\|r_i\|\le1/n,\ \sum_i |r_i|^2\le1\) pointwise. Can one show \(\sum_i |\langle Q(e_i),r_i\rangle|\lesssim n\)? This is the linear-low term in the simplest high activation model.
