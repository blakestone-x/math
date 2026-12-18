# Shin's critical active-direction process and the sharp beta regime

18 December 2026. Independently cold audited. We address the two joint-limit questions in [Shin, Remark 11.13](https://arxiv.org/html/2609.01690v1). He previously proved the conditional first-relation beta law in the **iterated** limit, as well as the fixed-order section-volume counts and their aggregate coefficient asymptotic (Theorem 11.6, Proposition 11.8 and Corollary 11.10). Here the scale is joint.

Keep the notation of the [critical-window lattice theorem](theorem.md). For a nonzero balanced integer relation \(v\) on \(A\), its degree \(\rho_k(v)\) is the sum of its positive coordinates. In the deleted-coordinate parametrization \(v=(-\sum_i w_i,w)\) it equals \(\rho(w)=\max(\sum w_i^+,\sum w_i^-)\). A primitive line means a pair of primitive vectors \(\pm v\), where primitivity excludes integer multiples. Let \(D(A)\) be the smallest nonzero relation degree; \(A\) is not \(B_h\) exactly when \(D(A)\le h\).

**Theorem.**

1. At \(h^m/q\to\lambda\in(0,\infty)\), the point process of all primitive active directions modulo sign, marked by degree divided by \(h\), converges to the primitive lattice vectors in \(\mathcal L\cap(\Delta-\Delta)\setminus\{0\}\) modulo sign, marked by \(\rho\). Here \(\tau=\lambda^{1/m}\), and directions can equivalently be mapped back by \(w\mapsto(-\sum_i w_i,w)\). This full marked-direction process is **not Poisson**.
2. For every fixed \(k\ge3\) and every joint sequence \(q,h\to\infty\), conditional on \(D(A)\le h\), the variable \(D(A)/h\) tends to the \(\operatorname{Beta}(m,1)\) law **if and only if** \(h^m=o(q)\). At positive finite critical parameter \(\lambda\) its conditional limiting CDF is \(p_k(\lambda t^m)/p_k(\lambda)\) for \(0\le t\le1\), where \(p_k(\lambda)=\mathbb P(\mathcal L\cap(\Delta-\Delta)\ne\{0\})\) and \(p_k(0)=0\). At \(h^m/q\to\infty\) the conditional limit is the point mass at zero.

## 1. Critical point process and non-Poisson dependence

A scaled primitive relation is primitive in the scaled lattice: the unscaled integer kernel is saturated, so divisibility there is equivalent to divisibility in the ambient integer lattice. In local convergent bases, primitivity of the integer coefficient vector is unchanged. The finitely many vectors in a compact ball around the gauge unit ball thus give continuously varying marked points unless some vector meets the gauge-one boundary. The latter event has probability zero by radial continuity, established in the companion theorem. This proves convergence as finite point measures (and convergence of total count). The marks and directions recover the vectors modulo sign.

For \(m=1\), the number of primitive lines is at most one and has positive chance to be nonzero, which is not a Poisson count. For \(m\ge2\), the total intensity is finite and absolutely continuous in ambient projective vector coordinates away from zero after selecting a representative of each sign class. Indeed the [primitive Siegel mean-value formula](https://www.aimsciences.org/article/doi/10.3934/jmd.2025015) makes the conditional intensity proportional to ordinary \(m\)-dimensional measure on \(X^\perp\). The plane normal has a spherical density. Averaging measures in these planes charges no ambient Lebesgue null set: by polar coordinates, averaging uniform spherical directions in each plane over all uniformly sampled plane normals yields uniform ambient spherical directions; the radial weights \(r^{d-2}\) and \(r^{d-1}\) are mutually absolutely continuous on \(r>0\). The finite mean also follows explicitly below.

All points lie in a single random hyperplane, yet there is positive probability of at least \(d=m+1\) distinct primitive classes: take \(G\) sufficiently large to make the scale small, and choose a Haar neighborhood of the standard lattice with basis vectors and the sum of the first two all inside the gauge ball under scaling. The Haar neighborhood has positive measure, the ball contains a Euclidean neighborhood of zero, and the vectors are distinct and primitive. A Poisson process with the same absolutely continuous intensity almost surely has no linearly dependent \(d\)-tuple of distinct points, by its product factorial moment measure. Thus this lattice process cannot be Poisson. We do not infer this for an arbitrary projection that forgets directions.

## 2. Critical conditional law and why it is never beta

For each \(0<t\le1\), the event \(D(A)/h\le t\) is exactly failure of \(B_{\lfloor th\rfloor}\). The critical collision limit therefore gives the stated ratio, with a positive denominator. Equivalently this counts primitive vectors of gauge at most \(t\) by radial rescaling. Continuity in the parameter follows from the same radial null-boundary argument. In the dilute joint regime \(\lambda\to0\), the uniform counts of [3811](https://github.com/blakestone-x/math/blob/67cd7f007c917e3cd707a7f5cb2e407b6bb432ce/Additive-Sumsets/rank-two-incidence-and-thresholds-3811/theorem.md) give the ratio \(t^m\) for each \(t>0\); the endpoints follow by monotonicity. In addition those uniform error bounds imply
\[
 p_k(s)=C_k s+O_k(s^2)\qquad(s\downarrow0).
\]
Indeed the main term uses \(c_{h,k}\sim C_k h^m\) and the uniform probability error is \(O_k((h^m/q)^2)\). For \(k=4\) the condition \(q\ge C h^2\) on that error holds for sufficiently small \(s\), and for higher \(k\) it follows eventually. For \(k=3\) the bound follows from the rank-one uniform error \(O(h^2q)\) for raw counts and can also be read directly from the explicit CDF.

We show strictly \(p_k(\lambda)<C_k\lambda\) for every \(\lambda>0\). For \(m\ge2\), apply the primitive Siegel formula with signs paired:
\[
 \mathbb E\,\#\{\text{primitive active classes of }\mathcal L\}
 =\frac{\lambda}{2\zeta(m)}
     \mathbb E G\ \mathbb E_X
     \frac{\operatorname{vol}_m((\Delta-\Delta)\cap X^\perp)}{\|X\|}.
\]
Here \(\mathbb E G=\zeta(m)/\zeta(d)\), and the remaining expectation is finite by the integrable radial factor \(1/\|X\|\). This equals \(C_k\lambda\). To see the identification exactly, translate the first coordinate in the ordered chamber, writing the others as a gap vector \(x\). The unimodular change of coordinates leaves the relation equation \(w\cdot x=0\); the free translation interval has length \(1-x_d\). Thus the section weight for a primitive projected normal \(w\) is
\[
 \int_{\{0<x_1<\cdots<x_d<1\}\cap w^\perp}
     \frac{1-x_d}{\|w\|}\,dS_x .
\]
The primitive normal Riemann sum for the sparse coefficient integrates this weight over \(w\in\Delta-\Delta\) with prefactor \(k!/(2\zeta(d))\). Interchange the two section integrations by applying coarea to \(w\cdot x\) in either variable, first with a nonnegative smooth approximate delta. The bounded slices give integrable majorants \(O(1/\|w\|)\) and \(O(1/\|x\|)\), so the same limit is \((2\zeta(d))^{-1}\mathbb E_X[\operatorname{vol}_m((\Delta-\Delta)\cap X^\perp)/\|X\|]\). This is the same \(C_k\) as in the earlier sparse theorem. There is positive chance of multiple primitive classes as proved above, so the probability of at least one is strictly less than its mean.

For \(k=3\), \(m=1\), the explicit formula instead gives
\[
 \frac{p_3(\lambda)}{\lambda}
 =\frac{\lambda}{\zeta(2)}\sum_{g\ge1} f(g\lambda),\qquad
 f(x)=\begin{cases}3-2x,&0<x\le1,\\x^{-2},&x\ge1.\end{cases}
\]
The function is strictly decreasing and has integral 3, so this right Riemann sum is strictly less than \(3/\zeta(2)=C_3\). This handles every \(\lambda>0\), including the range in which collision probability is one.

Consequently at any finite positive critical parameter the conditional CDF near zero is asymptotic to \((C_k\lambda/p_k(\lambda))t^m\), whose coefficient is strictly larger than one. It is never the beta CDF. In the supercritical regime, for each fixed large critical parameter \(\lambda_0\) choose \(H\sim(\lambda_0 q)^{1/m}\); eventually \(H\le th\) for every fixed \(t>0\). As \(\lambda_0\to\infty\), the limiting lattice scale tends to zero for each outcome, so \(p_k(\lambda_0)\to1\). Thus \(D(A)\le th\) with probability tending to one, establishing the degenerate limit. Finally any non-dilute joint sequence has a subsequence with positive finite or infinite limiting parameter, on which beta convergence is impossible. This proves the iff claim.

This is the sharp range for the conditional first degree in the joint limit with \(h,q\to\infty\). It is not a theorem about which sumset cardinalities have the highest frequency, nor about the support of the four-point spectrum. No external review or historical priority claim.
