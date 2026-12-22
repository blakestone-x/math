# Fractional absolute walk inequality and exact equal-arm spider threshold

**Analytic theorem.** Let μ be a probability measure on a finite set with strictly positive point masses, and let B be an integral operator with a finite symmetric entrywise-nonnegative kernel B(x,y). Write d=B1, and define |B|=(B²)^{1/2} by spectral calculus in L²(μ). For every real r≥2,
\[
\boxed{\langle1,|B|^r1\rangle_\mu\le \int d(x)^r\,d\mu(x).}
\]
At r=2 equality always holds. For r>2 equality holds precisely when d(x)=d(y) on every positive-kernel adjacency B(x,y)>0 (so each positive-support connected component is degree-regular; isolated zero-degree vertices allowed). The result extends to bounded symmetric nonnegative kernels on arbitrary probability spaces, with equality criterion interpreted almost everywhere if desired; proof below is stated finite, and the bounded general inequality follows from the same bounded-operator/power functional calculus and probability conditional expectations, or finite step-kernel approximation.

## Prior gate

Classical integer (signed walk) upper bound: M. A. Fiol and E. Garriga, *Number of walks and degree powers in a graph*, Discrete Mathematics 309 (2009), 2613–2614, https://arxiv.org/abs/1206.0860, https://doi.org/10.1016/j.disc.2008.03.025. They bound integer-length walk totals by degree powers. Related general integer walk products: Chase Wilson, *A General Inequality for Walks in Graphs*, https://arxiv.org/abs/2609.11846v2. Blekherman et al. *A path forward: tropicalization in extremal combinatorics*, Adv. Math. 407 (2022), 108561, https://par.nsf.gov/servlets/purl/10408508, determine path exponent comparisons; their unnormalized exponents should not be conflated with the normalized odd-to-odd sweep below. A targeted Dec 22 search for fractional spectral moments on the constant vector, absolute powers, degree-power bounds, and the cited walk inequalities did not identify this precise real-exponent absolute-moment statement. No exhaustive priority claim. The operator-monotonicity ingredient is the classical Löwner–Heinz inequality and is proved directly below for self-containment.

## Proof

If c=∫d=0, nonnegative kernel implies B=0, so all statements trivial. Otherwise take the stationary degree-biased law and transition
\[
 \pi(dx)=d(x)\mu(dx)/c,\qquad K(x,dy)=B(x,y)\mu(dy)/d(x)
\]
for d(x)>0. Give zero-degree rows any arbitrary stochastic choice; those states receive no positive B edge by symmetry and are π-null; paths under π,K never hit them. Detailed balance \(\pi(dx)K(x,dy)=B(x,y)\mu(dx)\mu(dy)/c\) gives stationarity. For any nonnegative f, Bf=d Kf on d>0 and Bf=0 on d=0. In particular Bd=d Kd.

Weighted Cauchy–Schwarz for any real or complex f, pointwise in x, gives
\[
 |Bf(x)|^2\le d(x)\int B(x,y)|f(y)|^2d\mu(y).
\]
Integrate and use symmetry to obtain
\[
 \|Bf\|_2^2 \le\int (Bd)(y)|f(y)|^2\,d\mu(y).
\]
Self-adjointness therefore gives the positive operator inequality \(0\le B^2\le M_{Bd}\), where \(M_{Bd}\) is multiplication by the nonnegative function Bd.

For 0<s<1, fractional powers preserve positive operator order: for a positive semidefinite matrix X,
\[
 X^s=C_s\int_0^\infty t^{s-1}X(X+tI)^{-1}\,dt,
 \quad C_s=\left(\int_0^\infty u^{s-1}/(1+u)\,du\right)^{-1}>0.
\]
This follows eigenvalue-by-eigenvalue from substitution t=xu for x>0, and zero for x=0. The scalar integrals converge for 0<s<1. If 0≤X≤Y then (X+tI)^{-1}≥(Y+tI)^{-1} for t>0: conjugate by (X+tI)^{−1/2}, invert the matrix ≥I, and conjugate back. Thus X(X+tI)^{-1}=I−t(X+tI)^{-1}≤Y(Y+tI)^{-1}; integrate to derive the Löwner–Heinz step. At s=0 use identity on the entire space. We get \((B^2)^s\le M_{(Bd)^s}\).

Write r=2k+2s with k≥1 integer and 0≤s<1, and f_k=B^k1. The spectral theorem gives
\[
 \langle1,|B|^r1\rangle
 =\langle f_k,(B^2)^s f_k\rangle
 \le\int f_k^2(Bd)^s\,d\mu.
\]
This identity holds also at s=0 (f_k has already annihilated the kernel of B). On zero-degree rows f_k=0, and at s=0 set the multiplier (Bd)^0=1, so no undefined ratio is involved.

Repeated rooted integration under K yields, on d(x)>0,
\[
 f_k(x)=d(x)\mathbb E\left[\prod_{i=1}^{k-1}d(X_i)\mid X_0=x\right].
\]
Empty product for k=1 equals1; induction follows from B=dK. Conditional Jensen bounds its square by \(d(x)^2 \mathbb E[\prod_{i=1}^{k-1}d(X_i)^2\mid X_0=x]\). Since Bd=dKd and d dμ=c dπ on positive support, we obtain
\[
 \int f_k^2(Bd)^s\,d\mu
 \le c\mathbb E_{\pi,K}\!\left[
 d(X_0)^{1+s}(Kd(X_0))^s
 \prod_{i=1}^{k-1}d(X_i)^2\right].
\]
Omit the Kd factor when s=0. The sum of exponents is (1+s)+s+2(k−1)=r−1. Generalized Hölder with exponents (r−1) divided by these positive powers bounds the expectation by the product of respective L^{r−1} norms raised to those powers. By stationarity all d(X_i) have the same law, and \(\|Kd\|_{L^{r-1}(\pi)}\le\|d\|_{L^{r-1}(\pi)}\) by Jensen for the stochastic K and π stationarity. Hence the product is at most \(\int d^{r-1}\,d\pi\). Multiplying by c gives exactly ∫d^r dμ. No sign assumptions on B's eigenvalues were used, just self-adjointness and nonnegative entries for the Markov argument.

## Equality

At r=2, k=1,s=0, equality is immediate \(\langle1,B²1\rangle=\|B1\|²\).

For r>2, if k≥2, equality in the final generalized Hölder requires d(X0) and d(X1) proportional almost surely under the stationary Markov path law: their positive exponent factors raised to their Hölder exponents are proportional. Both marginals identical, hence the proportionality constant is1 (c>0 and finite positive d moments on π support). Thus d(X0)=d(X1), implying equal positive degrees across every positive-kernel adjacency by detailed balance and positive point masses. If k=1 then s>0 and Hölder equality gives d(X0) proportional to Kd(X0). Equality in the subsequent L^{r−1} Jensen contraction (r−1>1) makes their norms equal, so the proportionality is1. The same strict-convex Jensen equality requires d(y)=Kd(x) for all y with K(x,y)>0. Thus again degrees equal on every positive edge. Conversely if each positive support component has constant degree, constant vector1 on that component is a B-eigenvector with its nonnegative degree; |B|^r then acts by the corresponding d^r on 1, and summing components proves equality. Zero-degree isolated vertices contribute zero. (This equality assertion concerns the fractional bound, not equality of the later spider domination in all parameter regimes.)

## Corollary: complete equal-arm spider theorem

For any integer m≥1, any uniform spider with w≥2 arms length ℓ≥1 and E=wℓ edges dominates the m-edge path **if and only if E≥m**. Let μ uniform on host vertices, T normalized adjacency operator. Put B=T^ℓ (integral kernel obtained integrating the ℓ−1 internal vertices of a walk segment, nonnegative and symmetric). Then d=B1 and spider density ∫d^w dμ by conditioning on its hub. Set r=m/ℓ. If r≥2, the spectral theorem gives |B|^r=|T|^m, and because path count is nonnegative and λ^m≤|λ|^m for every integer m, even for negative eigenvalues,
\[
 t(P_{m+1},G)=\langle1,T^m1\rangle\le \langle1,|B|^r1\rangle
 \le\int d^r\,d\mu\le \left(\int d^w\,d\mu\right)^{r/w}
\]
by the fractional theorem and probability power mean (w≥r since E≥m). This proves normalized domination.

If r<2, then m<2ℓ and w≥2. By the spectral absolute moment power mean on the probability weights of eigenbasis coordinates of 1,
\[
 t(P_{m+1},G)\le \langle1,T^{2\ell}1\rangle^{m/(2\ell)}
 =\left(\int d² d\mu\right)^{m/(2\ell)}
 \le\left(\int d^w d\mu\right)^{r/w}.
\]
This also covers m<ℓ. If E<m, take a finite host on n≥3 vertices consisting of one single edge and n−2 isolated vertices. Any nontrivial connected tree F with a edges has exactly two homomorphisms into this host, since it is bipartite and must map into the edge component, so per-edge density equals \(n^{-1}(2/n)^{1/a}\), strictly increasing with a. Taking a=E and a=m disproves domination. Thus E≥m is necessary and sufficient. The assumption w≥2 matters for a target of arbitrary parity: an odd-edge source path may fail to dominate a shorter even-edge path, for instance on a complete bipartite host with unequal sides. In contrast an odd-edge path of length E does dominate every shorter odd-edge path m: map monotonically from 0 to m and insert (E−m)/2 immediate backtracks at a uniformly chosen target edge. Expected edge loads equal E/m, interior occupancies equal E/m, and endpoint occupancies are (E/m+1)/2≤E/m, giving the exact forest homomorphism certificate. Even source length dominates all shorter targets by the spectral power mean. Thus for odd target paths alone the integer star bound plus the padded path sweep already gives the equal-arm threshold; the fractional theorem proves the full parity-general target result and the real absolute spectral inequality. The E<m counterexample is actually a universal necessary condition for nonempty tree domination.

The fractional bound is a genuine all-real absolute spectral generalization of the classical signed integer walk bound; the resulting exact uniform-spider classification removes the parity gap in the earlier power-kernel argument. No general arbitrary-arm spider theorem or universal linear threshold yet. Independent cold reconstruction verified the weighted Cauchy–Schwarz Loewner order, fractional operator power integral, stationary Markov expansion, Hölder/Jensen step including equality cases, and the weighted-vector unitary transform. The proof works unchanged for every integer path target m≥1, not just odd m. Targeted prior-art comparison included the 2026 equal-arm signed strong-domination work, which studies a different, stronger signed-kernel notion; no exhaustive priority claim.

## Weighted-vector extension

For f strictly positive on a finite probability space and any nonnegative self-adjoint kernel A, conjugate to probability \(\nu(dx)=f(x)^2\mu(dx)/\|f\|_2^2\) by the unitary map \(Ug=f g/\|f\|_2\) from L²(ν) to L²(μ). The transformed operator \(B=U^{-1}AU\) is entrywise nonnegative symmetric with respect to ν (kernel \(\|f\|_2^2 A(x,y)/(f(x)f(y))\)); its degree is Af/f. Applying the proved fractional bound yields
\[
 \langle f,|A|^r f\rangle_\mu
 \le \int f(x)^2\left(\frac{Af(x)}{f(x)}\right)^r d\mu(x),\qquad r\ge2.
\]
This includes arbitrary weighted starting vector and equality whenever Af/f constant on each positive-kernel component, with equality otherwise characterized by transformed degree regularity for r>2. No extension to arbitrary signed f asserted.