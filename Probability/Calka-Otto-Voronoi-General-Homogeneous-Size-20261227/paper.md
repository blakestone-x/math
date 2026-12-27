# Universal affine tail scale for homogeneous Poisson–Voronoi cell size: all marginal tail derivatives and marked extremes in the nondegenerate-shape class

Internally audited companion to the fixed-dimensional intrinsic-volume and diameter maximum results, December 27 2026. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. Same Calka–Chenavier / Otto size-functional program, not an additional named solve. 

## Source and exact prior distinction

Calka–Chenavier, arXiv:1304.0170, printed p.2, asks maximum Voronoi-cell geometric size with nondegenerate affine normalization. Hug and Schneider, Asymptotic Shapes of Large Cells in Random Tessellations, general Theorems 1 and 2 (https://home.mathematik.uni-freiburg.de/rschnei/Asymp.Shapes.pdf), already establish logarithmic asymptotic and conditional shape for the general continuous homogeneous inclusion-monotone size class, using extremizers of a geometric inequality for the hyperplane parameter functional. The typical Poisson–Voronoi case is explicit in their framework. Otto, Poisson approximation of Poisson-driven point processes and extreme values in stochastic geometry, Bernoulli 31 (2025), 30–54, arXiv:2005.10116, direct PDF physical pp.10–13, Theorem 4.1, proves quantitative TV Poisson approximation for positions of large Voronoi cells above a size threshold chosen by the *implicit probability quantile*, provided extremal shapes satisfy the positive centered inradius/circumradius condition (4.7). Example 4.2(b) includes all intrinsic volumes. His result does not itself determine the fixed-additive-shift asymptotic of the single-cell tail, and Example 4.2(b) does not specify its exact affine scale. Our companion establishes that missing marginal tail scale, in a general geometric size class, and hence the affine maximum law. We also give a direct affine marked process proof in the nondegenerate case; quantile-level spatial Poisson approximation is prior. For degenerate shapes we assert only the marginal law in this theorem; the earlier diameter-specific thin-cylinder companion treats one important degenerate case. HRS 2004 Lemmas 7,9 and Shi–Xia arXiv:2607.20680 Proposition 1/Theorem 1 explicitly give the atom-free active-facet representation and scale-shape/radial dilation ingredients; these are prior, including classical Cowan–Quine–Zuyev complementary-theorem ideas.

## Theorem

Fix d≥2 and let Φ be a unit intensity homogeneous PPP on R^d. Let C be the cell at zero in Φ∪{0}. Write \mathcal K_o for all nonempty compact convex subsets of R^d containing zero, including lower-dimensional members. Let Σ:\mathcal K_o→[0,∞) be finite-valued, Hausdorff-continuous on this entire space, not identically zero, increasing under inclusion, and positively homogeneous of degree k>0. Thus \Sigma(0)=0, and every K containing zero as an interior point has positive Σ, because it contains a sufficiently small dilate of any fixed bounded test body with positive Σ. In particular Σ(B^d)>0. No strict inclusion monotonicity or unique extremizer required. The continuity on lower-dimensional bodies is an explicit assumption; this includes all standard geometric functionals here and is not a claim about arbitrary nonextending functions defined only on the interior class.

For K∈\mathcal K_o define its flower volume
\[
 Q(K)=\left|\bigcup_{z\in K}B(z,|z|)\right|
      ={2^d\over d}\int_{S^{d-1}}h_K(u)^d\,d\sigma(u),
\]
where balls open and σ spherical area measure. Put
\[
 \tau=\min_{\Sigma(K)=1}Q(K),\quad
 T(K)=\tau\Sigma(K)^{d/k},\quad
 \mathcal E=\{K:T(K)=Q(K)=1\},\quad F(t)=P(T(C)>t).
\]
Then τ>0, the minimum is attained, \mathcal E is nonempty compact, T≤Q, and F is strictly decreasing continuous on (0,∞) with limits 1 at 0, 0 at infinity. More precisely:

1. For every such Σ, whether or not extremizers are degenerate,
\[
 e^{-t}\le F(t),\qquad \lim_{t\to\infty}t^{-1}\log F(t)=-1,\qquad
 {F(t+h)\over F(t)}\to e^{-h}
\tag{1}
\]
for all real h, locally uniformly in h. Furthermore F is real analytic on (0,∞) and for every fixed integer j≥0,
\[
 \boxed{\lim_{t\to\infty}{F^{(j)}(t)\over F(t)}=(-1)^j.}
\tag{2}
\]
In particular the hazard rate tends to 1. The constant scale here is in normalized degree-d score T; the corresponding level-dependent affine scale for Σ follows by elementary transformation.

2. Assume in addition every K∈\mathcal E contains zero in its interior. Let b_n be the unique solution nF(b_n)=1, n>1, so b_n∼log n. For bounded Borel W⊂R^d of volume1, W_n=n^{1/d}W, write C_x for the Voronoi cell at x∈Φ translated by −x. Then
\[
 \sum_{x\in\Phi\cap W_n}\delta_{(x/n^{1/d},\,T(C_x)-b_n)}
 \ \Rightarrow\ \mathrm{PPP}(1_W(u)\,du\,e^{-z}dz)
\tag{3}
\]
in the vague topology of locally finite measures on R^d×R. In particular max_{x∈Φ∩W_n} T(C_x)−b_n converges to standard Gumbel. Equivalently if M_n^Σ is the unnormalized size maximum, then
\[
 c_n=(b_n/\tau)^{k/d},\quad s_n={k c_n\over d b_n},\qquad
 (M_n^\Sigma-c_n)/s_n\Rightarrow\mathrm{Gumbel}.
\tag{4}
\]
Raw ratios M_n^Σ/c_n→1 in probability, in L^p and in each finite positive moment (p>0). No centered-moment assertion. By scaling, replace n by intensity γ in a fixed unit-volume window and multiply size Σ by γ^{k/d}. 

The proof is given self-containedly below. We do not assert that all size functionals with degenerate minimizers admit index 1 or any universal maximum law. Nucleus circumradius provides a warning: one-sided-segment limit shape and known clustering.

## 1. Compact extremizers and elementary void-net estimates

For a body containing zero write R_0(K)=max_{z∈K}|z|. Since the flower contains the open ball centered at any farthest point of radius R_0(K), we have Q(K)≥κ_d R_0(K)^d. By monotonicity Σ(K)≤Σ(B) R_0(K)^k, so Q/Σ^{d/k}≥κ_d/Σ(B)^{d/k}>0 for Σ>0. Finiteness follows by choosing any K with Σ>0 and dilating to Σ=1. A minimizing sequence on Σ=1 has bounded Q and hence bounded R_0. The Blaschke selection theorem (or compactness of support functions on uniform bounded convex bodies) provides a convergent subsequence; Σ and Q continuous by hypothesis and the displayed support formula. Thus τ attained and equality class compact after normalization T=Q=1. For Σ=0 inequality T≤Q is trivial, and otherwise follows by dilation. For all compact K, the flower except for zero is given radially by 0<r<2h_K(u), with boundary of volume zero. 

For fixed K_0 and positive integer j, uniformly over unions of at most j balls centered in B(0,K_0R), radii at most K_0R, the event that such a union is empty of the base PPP and has volume≥v has probability ≤C R^A e^{-v+1} for all large R. To see this, discretize centers/radii on mesh R^{-d}, round/shrink radii by ≳ center+radius rounding error to ensure containment in each original ball. Total union-volume loss ≤sum of each ball loss O(j R^{d−1}R^{-d})<1. There are polynomially many discretized possibilities; each void of volume≥v−1 has probability ≤e^{-v+1}; use a union bound. This applies to randomly chosen voids because the net is deterministic.

We also need a finite-support approximation of an arbitrary flower uniformly on R^{-1}K⊂B(0,K_0). For unit mesh directions u_i forming a finite δ-net of the sphere, choose in K a maximizer z_i of u_i·z. Then h_{\operatorname{conv}(0,z_i)}≤h_K and their normalized difference is everywhere ≤2K_0δ by the support Lipschitz bound. The flower of this inscribed convex hull equals the union of the balls centered at the z_i of radii |z_i|: their radial maxima give its support formula (including 0 adds no ball). Its volume differs from Q(K) by O_{K_0,d}(δ R^d) by radial power integration, and it is contained. Thus, for any fixed tolerance η>0, all such flowers can be approximated from inside by a uniform finite number j(η,d,K_0) of balls with volume loss ≤η R^d. We need no polynomial bound on j as η→0: tolerances fixed before R→∞. Combination with the void-net lemma gives a polynomial factor in R for any fixed tolerance.

The unconditional Palm radius tail is P(R_0(C)>a)≤C e^{-c a^d}: existence of au∈C for a unit u implies B(au,a) empty; approximate u by a fixed finite 1/2-net of v and use the contained B(av,a/2). Hence C a.s. bounded; its inner radius is a.s. positive by local finiteness, and therefore 0<T(C)<∞. The same bound gives an exponential tail for Q(C)≤κ_d(2R_0(C))^d. We write N for effective facets, all generated by nuclei within radius 2R_0; splitting R_0^d>βm and complement, with β sufficiently small, bounds P(N≥m)≤C e^{-c m} by the radius tail and a Poisson count of mean≤m/4. In particular N and Q have finite exponential moments at some small positive parameter.

## 2. Tail log, normalized shape and sublinear facets

The inclusion event K⊂C is exactly emptiness of its open flower of all *other* points of Φ: distance inequalities are equivalent pointwise to not lying in the balls B(z,|z|). This remains true for lower-dimensional test K. Choose any K∗∈\mathcal E and dilate by (t+h)^{1/d}, h>0. Inclusion implies T(C)≥t+h, and the void probability is e^{-(t+h)}; send h↓0 to get F(t)≥e^{-t}.

For upper bounds use R=t^{1/d}. Discard R_0(C)>K_0R with K_0 fixed large enough that the unconditional radius bound is ≤C e^{-2t}, or any desired fixed exponential rate by increasing K_0. If T(C)>t then Q(C)>t. For any fixed η∈(0,1), finite-support approximation gives an empty union of at most j(η) balls with volume≥(1−η)t, centers/radii at most K_0R. Void-net bound gives F(t)≤C e^{-2t}+C_η t^{A_η}e^{-(1−η)t+1}. Together with lower e^-t and η↓0 this yields the logarithmic rate in (1).

If Q(C)>(1+ε)t, use the same approximation with tolerance ε/2, radius cutoff, and divide the resulting bound by F(t)≥e^-t. Thus conditionally on T>t, Q(C)/t→1, indeed for each ε>0 fixed the excess probability is exponentially small. Since t<T≤Q, we also get T/t→1. On normalized bounded K=R^-1 C, compactness then gives
\[
 \operatorname{dist}_H(R^{-1}C,\mathcal E)\to0\quad\text{in probability given }T>t.
\tag{5}
\]
Otherwise some compact subsequential limit outside a fixed neighborhood of \mathcal E would have Q=T=1 by continuity, contradiction. The rare radius complement has already been controlled. This direct void proof recovers the relevant part of the prior Hug–Schneider general conditional shape theorem, with no claim of a new quantitative optimal deviation exponent.

Now prove conditional facet count N/t→0. Fix small ε>0, cover compact \mathcal E by a finite Hausdorff ε-net of bodies M_1,...,M_l∈\mathcal E. On (5)'s ε-good shape event the normalized supports of C are within 2ε of some h_{M_i}. Define deterministic inner/outer radial sets with reaches 2R(h_{M_i}−2ε)_+ and 2R(h_{M_i}+2ε), respectively. Inner open radial intervals are empty of Φ; the outer set/its boundary contains every effective nucleus since for an active facet from w one has h_C(w/|w|)=|w|/2. Thus all effective nuclei lie in the deterministic shell; its boundary null by polar integration. Uniformly over i, inner volume ≥(1−Cε)t and shell volume ≤Cεt (compact R_0 bounds, radial power difference, Q(M_i)=1). With any fixed η>0, the joint probability of this good event and N≥ηt is bounded by
\[
 l\exp[-(1-C\varepsilon)t]\,P(\mathrm{Poi}(C\varepsilon t)\ge\eta t).
\]
By deterministic disjoint-region independence and Chernoff, divide by F(t)≥e^{-t} and choose ε sufficiently small so the Poisson rate η log(η/(Cε))−η+Cε exceeds Cε. This tends to zero. Bad conditional shape tends to zero by (5). This proves N/t→0 regardless of whether extremal shapes are degenerate.

Unconditional exponential tails of N and Q give, for Z=N+Q, P(Z≥v)≤C e^{-c v}. Dividing by F(t) gives P(Z/t>v|T>t)≤min(1,C e^{(1-cv)t}). For every finite H>0, integration over v≥2/c and smaller v shows
\[
 \sup_{t\ge t_0(H)}E[\exp(H(N+Q)/t)\mid T>t]<\infty.
\tag{6}
\]
For example the integrand tail for v≥2/c is ≤C exp(−ctv/2), so choose t_0>2H/c+1. In particular all fixed polynomial powers of the conditional normalized variables are uniformly integrable.

## 3. Exact facet representation, analyticity and tail derivatives

For an ordered tuple y_1,...,y_m∈R^d distinct and nonzero, put K(y)=∩{z:2z·y_i≤|y_i|²}. Let A_m consist of tuples for which this is bounded and every inequality supports a true facet. The Mecke representation for the typical cell is the prior formula
\[
 F(t)=\sum_{m\ge d+1}\frac1{m!}\int_{A_m}
     1_{\{T(K(y))>t\}}e^{-Q(K(y))}\,dy.
\tag{7}
\]
Indeed the cell's finite irredundant facet set determines it, and remaining Poisson points do not cut this intersection precisely when none lie in its open flower. The boundary is volume-zero; nonzero active nuclei correspond uniquely to facet bisectors. Summation over ordered tuples and division by m! gives (7) by nonnegative Mecke. Same representation valid for nonnegative measurable symmetric marked integrands. As noted, HRS Lemma7 and Shi–Xia Prop1/Thm1 specifically cover the underlying facet integral.

For positive t and real h>−t substitute y→(1+h/t)^{1/d} y in (7). Both T,Q homogeneous of degree d, A_m invariant, Jacobian (1+h/t)^m. Exactly,
\[
 {F(t+h)\over F(t)}
    =E[(1+h/t)^N e^{-h Q/t}\mid T>t].
\tag{8}
\]
It applies for negative as well as positive h as written. At h≥0 bounded, conditional N/t→0, Q/t→1 and (6) give ratio e^{-h}. Negative fixed shifts follow by reciprocal, or by (6) directly. Since each ratio is nonincreasing in h, pointwise convergence to continuous exponential is locally uniform.

At any fixed t>0 extend the right side of (8) to complex h in a small disk about0. Each integrand is entire in h because N nonnegative integer; on |h|≤a its modulus is ≤exp[a(N+Q)/t] using |1+z|≤e^{|z|}. Choose a<t and a/t smaller than the unconditional exponential moment parameter for N+Q. The conditional dominating expectation is finite because F(t)>0. Dominated holomorphic integration (or locally uniform differentiated power series via Cauchy bounds on a smaller disk) proves analytic in h; on real h the identity is exact. Thus F real analytic on (0,∞). It is nonincreasing, with F(0+)=1, F(∞)=0, and cannot be constant on a nonempty interval by analyticity, hence strictly decreasing. This avoids any additional absolute continuity assumption on Σ. 

Differentiating (8) j times at 0 gives exactly
\[
 {F^{(j)}(t)\over F(t)}=\sum_{a=0}^j {j\choose a}
 E\left[\frac{(N)_a}{t^a}\left(-\frac Q t\right)^{j-a}\mid T>t\right],
\tag{9}
\]
where (N)_a is falling factorial, (N)_0=1. At each fixed t the preceding local analytic domination justifies differentiation. As t→∞ each a≥1 term tends to zero because N/t→0, Q/t→1 and (6) yields uniform integrability of the polynomial integrand; the a=0 term tends to (−1)^j (including j=0). This proves the entire derivative claim (2). The new ingredient relative to the general shape theorem is N/t→0 with exponential UI, which controls the exact radial tilt. No derivative regularity of Σ was required.

## 4. Nondegenerate equality class and uniform two-cell union gap

Suppose now every M∈\mathcal E contains zero in its interior. Compactness and the continuity of r_0(M)=min_{|u|=1}h_M(u) give r_0(M)≥r_∗>0 uniformly, and R_0 bounded uniformly. For a fixed small shape tolerance ε>0, call an exceedance at level T>t good if dist_H(t^-1/d C_x,\mathcal E)≤ε. Then almost all conditional exceedances are good by (5); in particular expected discarded count is nF(t) times o(1) in the extreme regime. Each good cell automatically has radius≤K R, inradius≥(r_∗/2)R for ε chosen small and R=t^{1/d}, with K independent. Its goodness and score are determined within a deterministic radius 2L with L>K R: local halfspace intersection inside radius L cannot be cut by further points, and if true cell is inside radius L then any extra point of the local intersection would by convexity create an extra point inside L, contradiction. Reject if local radius≥L. This gives exact good test, even though the discarded radius bound only holds on good event.

We claim, for every fixed L/R and fixed distance multiplier C_0, sufficiently small ε yields a fixed γ>0 with the following deterministic conclusion for two good cells at x=0,y where |y|≤C_0 L, both forced nuclei present:
\[
 |F(C_0)\cup(y+F(C_y))|\ \ge (1+\gamma)t
\tag{10}
\]
where in this equation F(K) denotes the flower *set* (not the marginal survival F(t)), and C_0 denotes the translated cell at the first nucleus (not the distance multiplier). To avoid notation overlap equivalently use \mathcal F(K)=union of open balls and write |\mathcal F(C_0)\cup(y+\mathcal F(C_y))|. Proof is solely geometric and uses each forced nucleus outside the other's flower. 

Suppose (10) fails along ε→0 and γ→0. Normalize scale R=1; both translated cells approach compact \mathcal E and y lies in a compact ball. Extract convergent shapes K,L∈\mathcal E and displacement y. Each original counterpart nucleus is outside the other's open flower (true by cell halfspace inequalities), and positive inradius gives |y|≥r_∗>0 eventually: each flower contains the punctured ball of radius at least r_∗ and counterpart y≠0. This inequality is preserved in the limit. Moreover y remains outside the open flower of K (if some strict ball inequality held, Hausdorff convergence and y convergence preserve it eventually); similarly 0 outside y+flower of L. The flower volumes of each compact limit equal 1, and their union volume equals1 by continuity: bounded radial reaches converge uniformly, positive inradius gives a continuous strictly positive radial graph around each reference nucleus, whose boundary has zero volume, and indicators under translations converge a.e. except these boundaries and the individual puncture. Thus their *closed* flowers agree: both are closures of their interiors, and any different interior neighborhood would give positive symmetric-difference volume. Each closed flower contains an open neighborhood of its own reference nucleus. Therefore y lies in the interior of the closed flower of K. Since y≠0 and the radial reach of K is continuous positive, every nonzero interior point of this closed star set belongs to the original open flower (\mathcal F is precisely 0<r<2h_K). This contradicts the forced exclusion. Compactness thus gives a uniform positive gap (10) for some small fixed ε.

Under double Palm the two flowers are void of the unconditioned base PPP, though they may depend on it and each other. Approximate both from inside by finitely many balls via §1 with total volume loss≤γt/2. Their combined empty union has volume≥(1+γ/2)t. All centers/radii within O(R) from x=0 (y bounded), so the polynomial void-net bound yields uniformly
\[
 P(\text{both good under forced }0,y)\le C t^A e^{-(1+\gamma/2)t+1}
\tag{11}
\]
for |y|≤C_0L. No directional-choice randomness or conditioning on chosen voids appears.

## 5. Marked Poisson/maximum limit and raw moments

Set t=b_n+z_0 with fixed z_0, nF(t)→e^{-z_0} by the tail ratio; b_n∼log n by logarithmic tail and strict continuous F. For sufficiently large n, R=t^{1/d} and deterministic L=K'R. By two-point Mecke, using (11), the expected ordered count of distinct good nuclei in W_n within any fixed multiple of L tends to zero, bounded by
\[
 n\,O(R^d)\, C t^A e^{-(1+\gamma/2)t+1}=o(1).
\]
Here n e^{-t}≤nF(t)=O(1), so extra e^{−γt/2} beats all polynomials. Bad points above z_0 vanish in probability by their mean since (5) holds.

Partition into disjoint cubes of side L. The exact good-score functional in any cube depends only on base PPP within its 2L expansion. The graph joining intersecting expansions has uniformly bounded degree, and full nonneighbor independence. There are O(n/L^d+1) cubes meeting bounded W_n, with maximum expected count ≤L^d F(t)=O(log n/n) and total expected count O(1). The expected distinct good pair count across any same or adjacent cubes tends to zero as just proved.

For continuous g≥0 compactly supported in R^d×R choose z_0 below its mark support. In each cube add independent auxiliary uniform random variable to produce Bernoulli success with conditional probability 1−exp(−sum g over good marked nuclei there). Conditional joint zero probability is the good-process Laplace functional. The indicators have the bounded dependency graph; their aggregate mean differs from mean of sum(1−e^-g) by at most expected same-cube pair count, using the elementary product/Bonferroni inequality for numbers in [0,1]. Replacing good by all marks above z_0 changes expectation by o(1). Mecke and nF(b_n+z)→e^{-z} yield aggregate mean tending to
\[
 \int_W\int_\mathbb R(1-e^{-g(u,z)})e^{-z}dz\,du.
\]
The mark measures converge vaguely by survival differences on compact intervals, and averaging g over bounded Borel W preserves continuity in z by dominated convergence. Arratia–Goldstein–Gordon locally dependent Bernoulli approximation applies: first error term O(maximal expectation times total expectation)→0; second at most adjacent distinct good pair count→0; third zero by nonneighbor independence. Thus zero probability differs from exponential of negative aggregate mean by o(1). This proves (3) by Laplace functionals and discarded count bound. To obtain the maximum, use cube success indicator of any good exceedance above threshold z; same proof yields aggregate mean e^{-z}+o(1), and no escape-to-infinity issue. Taylor delta method gives (4).

Raw normalized moments: union bound P(T_max>v b_n)≤n F(v b_n). For n large, b_n≥0.9 log n and F(s)≤e^{-s/2} for large s by (1). Hence for v≥4 the tail ≤exp[(1−0.45v)log n], uniformly exponentially decreasing in v. Combined with T_max/b_n→1 in probability gives all L^p and moment convergence of ratio and of its k/d power. No centered-moment conclusion or quantitative convergence rate is asserted.

## 6. Examples and boundaries

* Normalized intrinsic volumes v_k(K)=V(K[k],B[d−k]) give τ=2^dκ_d^{1−d/k} and centered balls as extremizers by classical isoperimetric/mean-width inequality (HRS and Otto Ex4.2(b)); affine law and derivatives included. Homogeneous products or positive sums of dimension-matched powers of intrinsic volumes also qualify when their flower inequality is tight only at centered balls. All such standard examples fall under the same theorem; no separate named count.
* Minimum width Σ(K)=min_{|u|=1}(h_K(u)+h_K(−u)), degree1: τ=κ_d (width^d coefficient) and extremizers exactly centered balls. Indeed Q=2^d/d∫h^d, convexity pairs h(u),h(−u) and forces equality precisely at both width/2 by strict convexity d≥2; thus Q≥κ_d width^d. This is an illustration, not a separate discovery.
* Diameter Σ=D has τ=2^{1−d}κ_d and extremizers centered segments, excluded from this general Poisson part but included in marginal (1),(2). The separate diameter companion proves full affine marked process by thin-cylinder pair anti-clustering instead.
* Centered nucleus circumradius Σ=R_0 has one-sided segment equality, so marginal derivative theorem applies, but no index-1 maximum theorem claimed. Existing explicit circumradius tail and nontrivial cluster extremal index are prior.
* Independent searches currently locate H&S general shape/large deviation, Otto quantile approximation, and classical facet representation; no exact uniform all-size tail derivative ratios found in targeted conventional search. Priority provisional. General theorem is distinct from those known ingredients by conditional facet sparsity + exponential UI and analytic dilation derivatives. Any external novelty assessment should compare direct current papers on exact marginal hazard/shape and Otto's latest version. Our proof is complete within the stated fixed-dimensional geometric class, not a claim for every abstract size function on only full-dimensional bodies, arbitrary dependent tessellations, arbitrary degenerate-shape maximum, or exact explicit secondary quantile coefficient.
