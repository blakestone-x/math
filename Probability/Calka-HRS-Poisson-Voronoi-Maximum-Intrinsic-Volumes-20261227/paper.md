# Maximum intrinsic volumes of Poisson–Voronoi cells: exact fixed-scale tail ratio and extremal Poisson process

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed on mathematically identical text; subsequent attribution-only revision verified by line comparison. Priority provisional. No claim of explicit second-order centering. Otto's prior Poisson approximation for quantile-level exceedances of all intrinsic volumes is essential: the distinct contribution here is the exact marginal affine tail scale and consequent affine-mark law, not the first quantile-level Poisson limit.

## 1. Statement
Let d≥2, and let Φ be a unit-intensity homogeneous PPP on R^d. Write C_x for its Voronoi cell at x∈Φ, translated by −x. Let κ=κ_d be the unit ball volume. For k=1,...,d use the mixed-volume normalization v_k(K)=V(K[k],B^d[d−k]); in particular v_k(B_r)=κr^k and v_d=volume. All ordinary intrinsic-volume conventions differ by a fixed positive factor. Define the degree-d score T(K)=κ(v_k(K)/κ)^{d/k} and τ=2^d. Let C be the Palm typical cell at 0, F(t)=P(T(C)>t), and choose b_n with n F(b_n)=1.

**Theorem.** For every such d,k, F is continuous, strictly decreasing on (0,∞), and
\[
 \log F(t)/t\to-\tau,\qquad F(t+h)/F(t)\to e^{-\tau h}
\]
for all real h, locally uniformly in h. Consequently b_n∼τ^{-1}log n. For any bounded Borel W⊂R^d of volume 1, put W_n=n^{1/d}W. The marked point process
\[
 \sum_{x\in\Phi\cap W_n}\delta_{(x/n^{1/d},\,\tau(T(C_x)-b_n))}
\]
converges on W×R (equivalently as measures on R^d×R supported on W in the intensity sense) to a PPP of intensity 1_W(u)du e^{-z}dz. In particular, writing M_n=max_{x∈Φ∩W_n}T(C_x) (0 if empty),
\[
 P(\tau(M_n-b_n)\le z)\to \exp(-e^{-z}).
\]
For the original v_k maximum, the affine centering and scale are
\[
 c_n=\kappa(b_n/\kappa)^{k/d},\qquad s_n={k c_n\over d\tau b_n}.
\]
The maximum centered by c_n and divided by s_n has the same standard Gumbel limit. The maximum divided by c_n converges to 1 also in every finite positive moment, and in L^p for every p>0. There is no claimed joint process across differing k, no explicit log-log correction to b_n, and no assertion of centered-moment convergence.

Intensity λ in a fixed unit-volume observation window is exactly this setting with n=λ after spatial dilation by λ^{1/d}; multiply the score T by λ, v_k by λ^{k/d}.

## 2. Marginal tail and shape

Write r(C),R(C) for inradius/circumradius centered at 0; let Δ=(R−r)/(R+r). We invoke the precise shape theorem of Hug–Reitzner–Schneider (HRS), Large Poisson–Voronoi Cells and Crofton Cells, Ann. Appl. Probab. 14 (2004), 126–148, Theorem 1, https://home.mathematik.uni-freiburg.de/rschnei/LargePoissonVoronoi.pdf : for fixed ε∈(0,1), conditionally on v_k(C)≥a, the probability Δ≥ε tends exponentially to zero as a→∞. Their theorem is for the nucleus-centered roundness and all k∈{1,...,d}, with upper exponent −c ε^{(d+3)/2} a^{d/k} at unit intensity. We use only convergence to zero. They also give the logarithmic marginal tail via their Lemmas 2 and 10; the elementary derivation below identifies the normalization.

Put q=(1−ε)/(1+ε). On Δ≤ε, r≥qR. By mixed-volume monotonicity κr^k≤v_k≤κR^k. The exact inner void law gives P(r>a)=exp(−τκ a^d), since no other PPP point lies in B(0,2a). Hence F(t)≥exp(−τ t) by the ball inclusion. On T>t and Δ≤ε, necessarily r≥q(t/κ)^{1/d}; by the shape theorem, F(t)≤2 exp(−τq^d t) eventually. This uses conditioning on ≥, but absence of atoms follows independently in §4. Sending ε↓0 gives log F(t)/t→−τ. In particular T/t→1 in probability under T>t, since for every η>0 the conditional overshoot probability F((1+η)t)/F(t) decays exponentially. 

Define the flower Q(K)=|\bigcup_{z∈K} B(z,|z|)|; balls can be open, and boundaries here have zero volume. The radial reach of this star-shaped flower in direction u is 2 h_K(u), hence Q(B_r)=τκ r^d. Inclusion-monotonicity, the roundness theorem and overshoot show
\[
 Q(C)/t\ \longrightarrow\ \tau\quad\text{in probability conditional on }T(C)>t.
\]
Indeed when Δ≤ε and t<T≤(1+ε)t,
\[
 q(t/\kappa)^{1/d}\le r\le R\le q^{-1}((1+\varepsilon)t/\kappa)^{1/d},
\]
and the deterministic flower bounds follow.

## 3. Conditional vanishing facet density and UI

Let N(C) be the number of facets (effective neighboring nuclei). Unconditionally it has an exponential upper tail. To see this, if R(C)>a, some au lies in C for a unit u by convexity. The open ball B(au,a) has no other PPP point. Choose a fixed finite 1/2-net of the sphere; for some v in it B(av,a/2)⊂B(au,a). Thus P(R>a)≤C exp(−c a^d). This also proves boundedness a.s. All effective nuclei y satisfy |y|≤2R, by taking a point z of their defining face and using z·y=|y|²/2. For a small fixed β>0 split R^d>βm versus R^d≤βm. On the latter N is bounded by the Poisson count of the deterministic ball of radius 2(βm)^{1/d}, of mean τκβm≤m/4. Chernoff bounds give
\[
 P(N\ge m)\le C e^{-c m}\qquad(m\ge1).
\]

We next prove the stronger conditional sparsity N/t→0 given T>t. On Δ≤ε and t<T≤(1+ε)t the inequalities in §2 apply. The ball of radius 2q(t/κ)^{1/d} must be empty of other nuclei, while every effective nucleus lies in the deterministic outer ball of radius 2q^{-1}((1+ε)t/κ)^{1/d}. Thus, for η>0, writing A_ε=τ[q^{-d}(1+ε)−q^d]→0,
\[
 P(T>t,N\ge\eta t,\Delta\le\varepsilon,T\le(1+\varepsilon)t)
 \le e^{-\tau q^d t}\,P(\operatorname{Poi}(A_\varepsilon t)\ge\eta t).
\]
The inner void and annular count are independent; deterministic spheres have zero PPP mass. Divide by F(t)≥e^{-τt}. Choose ε small, so that A_ε<η and η log(η/A_ε)−η+A_ε>τ(1−q^d). The Chernoff bound makes this ratio vanish. The complementary conditional bad-shape/overshoot probabilities vanish for any fixed ε. This proves the assertion.

Uniform integrability needed below follows from the unconditional exponential bound and lower F(t):
\[
 P(N/t>u\mid T>t)\le\min(1,C e^{(\tau-cu)t}).
\]
For any fixed H>0, for u≥max(1,2τ/c) and t sufficiently large this is ≤C exp(−(c/2)ut). Integrating the exponential tail yields sup_{t≥t_0(H)} E[e^{2HN/t}|T>t]<∞. In fact the same bound with 4H in place of 2H is available. No dependence on h in a fixed bounded interval is hidden.

## 4. Effective-facet integral and exact dilation identity

For distinct nonzero y_1,...,y_m∈R^d let
\[
 K(y)=\bigcap_{i=1}^m\{z:2z\cdot y_i\le |y_i|^2\}.
\]
Let A_m be the measurable set of tuples for which K(y) is bounded and each constraint supports a facet of dimension d−1. The set contains an open neighborhood of the configuration of d+1 nuclei on a regular simplex centered at 0. For such tuples, the origin lies in the interior of K(y). The remaining PPP points do not trim K(y) exactly when none lie in its open flower: z belongs to the halfspace for any further point w iff w∉B(z,|z|). All fixed tuple nuclei lie on flower boundary. The flower boundary is radial graph 2h_K(u)>0 with volume zero. By the same volume-zero argument there are almost surely no additional nuclei on this boundary in the Mecke integral. The actual cell almost surely has a finite irredundant active-facet system: boundedness was proved above; points beyond twice its radius cannot be effective, and the bounded polytope is the intersection of its facet halfspaces. Each facet has a unique generating nucleus (parallel coincident bisectors for nonzero nuclei imply the nuclei coincide). Thus the ordered multivariate Mecke formula, summed over m, yields the exact identity
\[
 F(t)=\sum_{m\ge d+1}{1\over m!}\int_{A_m}1_{\{T(K(y))>t\}}
                e^{-Q(K(y))}\,dy_1\cdots dy_m.
\tag{1}
\]
The same formula holds with any bounded measurable marked integrand of the tuple, symmetric under permutations. Nonnegative terms justify countable summation. This representation is the unrestricted-set form of HRS 2004 Lemma 7 (physical PDF p.15), whose facet-count stratum formula includes the same flower exponential and whose Lemma 9 (p.16) also performs radial dilation in that integral. It and the resulting Gamma scale-shape factorization are classical complementary-theorem ideas, explicitly proved in general configuration coordinates in the recent Shi–Xia primary arXiv:2607.20680 Proposition 1/Theorem 1; we credit them, not claim the representation or radial change of variables as new. Here we exploit the integral on the opposite (large-cell) tail.

The dilation y↦a y maps A_m onto itself, K(ay)=aK(y), Q and T scale by a^d and the Jacobian is a^{dm}. For each fixed t>0 and h≥0 use a=(1+h/t)^{1/d} in (1) for F(t+h). Exactly,
\[
 {F(t+h)\over F(t)}
 = E[(1+h/t)^{N(C)}\exp\{-h Q(C)/t\}\mid T(C)>t].
\tag{2}
\]
Using §2 and §3, N log(1+h/t)→0 and Q/t→τ conditionally, and the integrand is bounded by e^{HN/t} for h∈[0,H]. The uniform L² bound proves expectation convergence to e^{-τh}. For a negative fixed h apply the positive increment −h at t+h and take the reciprocal. Since each tail-ratio function is nonincreasing in h and the limiting exponential continuous, convergence is uniform on every compact h interval (finite mesh argument). This is the key exact constant-scale tail statement.

For absence of atoms take polar coordinates in R^{dm} in each term (1); each positive-measure angular stratum in A_m gives T>0 and the homogeneous radial function hits any t at only one radius. Thus the probability T=t is zero. For strict decrease, the regular-simplex open neighborhood in A_{d+1} contains an angular patch of positive measure; for every 0<t<t' the positive radial interval with t<T<t' contributes strictly positively in (1). Limits at 0 and ∞ equal 1 and 0 by a.s. positive finite T. Hence b_n is uniquely defined for n>1. The first log tail yields b_n∼log n/τ and (2) yields nF(b_n+z/τ)→e^{-z} for every fixed z.

## 5. Localization and pair anti-clustering

Fix lower mark threshold z_0∈R and put t=t_n=b_n+z_0/τ. Pick ε>0 sufficiently small, fixed below. Discard cells with T>t but Δ>ε or T>2t. Their expected number in W_n is nF(t) times a conditional probability tending to zero (Campbell–Mecke and §§2–3). All other exceedances, termed good, have R≤q^{-1}(2t/κ)^{1/d}. Choose L=2q^{-1}(2t/κ)^{1/d}, and test the good event using only points within 2L of the nucleus. Form the intersection of corresponding local halfspaces, reject unless its radius is <L, and apply the exact good tests to that local cell. This is exactly the global good event. Indeed if the true R<L, outside nuclei at distances >2L cannot trim the open radius-L ball. If the local cell contained a point beyond the true radius, convexity and inclusion of 0 would give such a point inside radius L, contradicting equality of local and global sets there. Conversely a local cell inside radius L cannot be trimmed by outside nuclei. Our global radius bound ensures strict <L.

A good nucleus must have inner void radius a=2q(t/κ)^{1/d}. Two good nuclei x,y under the double Palm distribution therefore must be at distance ≥a. Both open balls B(x,a),B(y,a) contain no other PPP points. At any distance ≥a their union has volume at least (1+α)κa^d for a fixed α>0 depending only on dimension. E.g., beyond y along the direction from x to y the open ball of radius a/4 centered 3a/4 further from y lies within B(y,a) and entirely outside B(x,a), giving α=4^{-d}. (Possible tangent boundary points are null.) Choose ε so small (1+α)q^d>1. Under double Palm the probability of joint good exceedances is thus uniformly at most
\[
 \exp[-(1+\alpha)\tau q^d t]\le n^{-1-\gamma}
\tag{3}
\]
for some γ>0 and all sufficiently large n, or zero at smaller forced-point separation. Here t∼log n/τ; no conditional shape theorem for double Palm is needed. Hence the expected ordered number of good-exceedance pairs in W_n within distance cL of each other is at most C n L^d n^{-1-\gamma}=o(1) for every fixed c, by the two-point Mecke formula.

## 6. Full marked Poisson limit

Partition R^d into disjoint half-open cubes of side L and retain those meeting W_n. There are O(n/L^d+1) since W is bounded; each is associated with the good exceedances of nuclei in its intersection with W_n. The corresponding functional depends only on PPP points in its deterministic 2L-neighborhood. The graph joining cubes whose such neighborhoods meet has uniformly bounded degree. Variables in a cube independent of all nonneighboring cube variables (from disjoint PPP regions).

Take any nonnegative continuous compactly supported test g(u,z) on R^d×R; choose z_0 below its mark support. In each cube D add an independent auxiliary U_D uniform on [0,1] and define the success indicator with conditional probability
\[
 s_D=1-\exp[-\sum_{x\in D\cap W_n:\,good}g(x/n^{1/d},\tau(T(C_x)-b_n))].
\]
Conditional on the PPP these indicators are independent; their joint zero probability equals the Laplace functional of the good process. They have the same bounded dependency graph. Their expectations satisfy max_D E s_D≤L^d F(t)=O(log n/n), ∑ E s_D=O(1). The sum of their joint expectations over adjacent distinct cubes tends to zero by (3): both successes require distinct good nuclei within a fixed multiple of L. The standard finite locally dependent Bernoulli Poisson approximation (Arratia–Goldstein–Gordon; third term zero by the full nonneighbor independence) gives zero probability differing from exp(−∑E s_D) by o(1): its first error sum is bounded by C max_D E s_D ∑E s_D; its second is the just proved pair sum. 

For the total mean, 1−∏(1−u_i) differs from ∑u_i for u_i∈[0,1] by at most ∑_{i<j}u_i u_j. Take u_i=1−exp(−g) for the good nuclei in a cube. Same-cube pair expectation o(1) again by (3); replacing the good process with the full exceedance process changes expectation by o(1). Campbell–Mecke then gives
\[
 \sum_D E s_D = \int_Wdu\int_\mathbb R (1-e^{-g(u,z)})\,n P(\tau(T(C)-b_n)\in dz)+o(1).
\]
The mark measures converge vaguely to e^{-z}dz by the marginal survival ratio and continuity of the limiting distribution on every bounded interval. The function integrated against the mark measure after averaging over W is continuous compactly supported by dominated convergence (W need only be bounded Borel). Thus the limit is ∫_W∫(1−e^{-g}) e^{-z} dz du. Discarded bad exceedances vanish in probability by their mean. This proves the asserted Poisson point process by Laplace functionals. 

For maximum CDF no escape-to-∞ issue is needed: repeat the same cube proof with s_D equal to the indicator that at least one good exceedance above z occurs in D, no upper mark cutoff on the test. Its aggregate mean is nF(b_n+z/τ)+o(1) by same-block pair and discarded bad estimates; gives exp(−e^{-z}) for the probability no exceedances anywhere. The affine transform for v_k follows by the ordinary Taylor formula at b_n, since M_n−b_n=O_P(1) and b_n→∞.

## 7. Raw moments

The Gumbel limit gives M_n/b_n→1 in probability. The union/Mecke bound P(M_n>u b_n)≤n F(u b_n) and the log tail imply, for all sufficiently large n and u≥4, P(M_n/b_n>u)≤n exp(−(τ/2)u b_n). Taking b_n≥0.9 log n/τ gives ≤exp[(1−0.45u)log n], uniformly exponentially decaying in u for n≥n_0>1. Integrate tails to obtain uniform bounds for all positive moments and uniform integrability of any fixed power, hence convergence also of moments and of L^p distances for score ratio. For the maximum of v_k divided by c_n this is just the k/d power of the ratio; the same conclusions follow. These are leading raw moments only.

## 8. Source and priority

Calka–Chenavier, Extreme values for characteristic radii of a Poisson–Voronoi tessellation, arXiv:1304.0170 (https://arxiv.org/pdf/1304.0170), introduction p.2 asks for extremes of other geometric characteristics, including volume/diameter, and affine normalization; the original radius theorem is not new here. The volume/intrinsic-volume direction was subsequently advanced by Otto, Poisson approximation of Poisson-driven point processes and extreme values in stochastic geometry, Bernoulli 31 (2025), 30–54, arXiv:2005.10116, Theorem 4.1 and Example 4.2(b), physical PDF pp.12–13. Those results already prove a quantitative TV Poisson limit for locations of exceedances above implicit quantile levels v_{c,γ}, for each prescribed c>0 and all intrinsic volumes (including ordinary volume and mean width), under the roundness condition (4.7). They do not determine a fixed additive tail ratio for the degree-d score, nor its explicit affine normalization in Example 4.2(b). We determine that missing marginal affine scale and the consequent affine maximum law and affine marked point process. Our localization/anti-clustering rederives a component already available at fixed quantile threshold by Otto, and is not claimed as the first such result. No diameter or minima claim here. The comparison with maximum circumradius is important: d’Errico–Calka–Enriquez arXiv:2511.11189 treats max circumradius and cluster extremal index 1/(2d); round large-volume cells instead have index 1 by (3). Chenavier arXiv:1310.5675 provides a general extreme Poisson framework and earlier examples; Chenavier–Robert studies clusters including large inradius. Those proofs and the general Poisson approximation principle are prior. HRS 2004 already proves conditional roundness and logarithmic marginal decay; the latter alone cannot yield the fixed-shift ratio. In addition their Lemma 7 (physical PDF p.15) gives the active-facet integral in polar coordinates on each stratum, and Lemma 9 (p.16) uses radial dilation to compare small relative-width bad-shape intervals. Equation (1) and radial change of variables are therefore prior methods; the exact conditional tail-ratio limit here follows by controlling the tilt on the whole large-cell tail. Shi–Xia arXiv:2607.20680 explicitly prove the admissible-tuple integral and Gamma independence scale-shape, building on classical complementary-theorem results (Cowan–Quine–Zuyev, Decomposition of gamma-distributed domains, Adv. Appl. Probab. 35 (2003), 56–69); see their Proposition 1, Theorem 1. The distinct candidate contribution is the conditional sublinear number of facets by annulus/void, which controls the exact scale tilt (2), and thus completes the affine extreme law from the already known quantile-level Poisson approximation. The direct block proof supplies the affine marked version in a self-contained way. No novelty asserted for ingredient formulas, conditional shape, or log-tail exponent.

Current repository search of arXiv:1304.0170 found earlier min-volume/Hausdorff-related content, not maximum intrinsic-volume exact Gumbel scale. Search of 2607.20680 on current main bf76c8af47bc3da1e454b13dcee840a4f8b14724 finds December 24 Shi–Xia unconditional lower-tail density/simplex-law papers and high-dimensional typical volume fluctuation audit, distinct from the large fixed-d maximum considered here. Conventional queries for maximum Poisson–Voronoi volume/intrinsic-volume Gumbel, tail ratio, and extremal index returned chiefly radius extremes, HRS large-cell shape, Shi–Xia factorization, and high-dimensional typical-volume results; specialist indexed exact queries did not surface exact overlap. Priority remains provisional; seek fresh independent searches, direct current specialist archives and mathematical review. 
