# Exact Gaussian graph-range domination and the Benjamini–Schechtman conjecture
January 2, 2027. Complete mathematical proof, independently reconstructed and source-screened.

## 1. Theorems and source

Benjamini–Schechtman, *Upper bounds on the height difference of the Gaussian random field and the range of random graph homomorphisms into Z*, Random Structures & Algorithms 17 (2000), 1–8, Proposition 1 and Remark 1, actual author manuscript https://citeseerx.ist.psu.edu/document?doi=405befdafceeaab995eb45560af0a54c5221a778&repid=rep1&type=pdf#page=3 (printed p.2, physical p.3), gave an increasing-convex functional comparison with a Gaussian walk of length 2n and explicitly conjectured replacing 2n by n. We prove the stronger stochastic order with n−1 steps exactly. We credit Berger–Ji–Metz (BJM), *On the distribution of range for tree-indexed random walks*, arXiv:1808.04261v2, European Journal of Combinatorics 81 (2019), 256–264, https://arxiv.org/pdf/1808.04261, Lemma 9, Lemmas 13–15 and Theorem 4, for their discrete bare-arm merge and interval-count differences in the lazy nearest-neighbor case. The continuous symmetric kernel reflection identity below generalizes that approach.

**Theorem 1.** For every finite connected simple unweighted graph G on n vertices, let its pinned Gaussian free field have density proportional to exp(−(1/2)Σ_edges(x_u−x_v)^2) on the root-deleted coordinates. Its span R_G=max x_v−min x_v is stochastically dominated by the span of a standard Gaussian walk of n−1 independent steps, including the initial zero. Equality in law occurs precisely on the path (including singleton).

**Theorem 2.** Let μ be any probability law on ℝ with an even density k nonincreasing on [0,∞). Independent copies of μ on all edges of any n-vertex tree, summed along root paths, have label span stochastically dominated by the ordinary (n−1)-step μ-walk span. No moments required. The analogous statement holds for every symmetric unimodal mass function on ℤ, with span not number of distinct visited labels. Weak limits of the real laws are also allowed. The ordinary ±1 standard BHM law is NOT unimodal in this sense and is not asserted. We do not claim a finite comparator for heterogeneous edge increments.

**Theorem 3.** For a connected electrical graph with positive edge resistances l_e, the pinned weighted GFF vertex span is stochastically dominated by the full Brownian range \(\mathcal R_{L_*}\) over an interval of length L_*, the minimum total resistance of an original spanning tree. For a finite connected cable/metric graph, the full continuous field span is similarly dominated by \(\mathcal R_L\), where L is total edge length. For vertex GFF only, if \(L_{\rm eff}\) is the MST weight in the complete graph on its vertices with weights effective resistances, then \(\mathbb E R_G\le\sqrt{8L_{\rm eff}/\pi}\), and \(L_{\rm eff}\le L_*\). This last assertion is a mean bound only.

## 2. Rooted survival and reflection

For a finite rooted tree T, r≥0, x∈[0,r], denote by \(F_T(r,x)\) the probability that all labels lie in [0,r] when root height is x. By symmetry \(F_T(r,x)=F_T(r,r-x)\). For fixed x the function increases under enlargement r↗. At a root with multiple branches survival is the product of branch survivals. A root with one child and remaining rooted tree T' has
\[
 F_T(r,x)=\int_0^r k(z-x)F_{T'}(r,z)\,dz .
\]
The singleton survival is 1.

**Lemma.** If 0≤x≤y≤r and x+y≤r then for all h≥0
\[
0\le F_T(r,y)-F_T(r,x)\le F_T(r+h,y)-F_T(r+h,x).\tag{1}
\]
By reflection, if x+y≥r then
\[
0\le F_T(r,x)-F_T(r,y)\le F_T(r+h,x+h)-F_T(r+h,y+h).\tag{2}
\]

Induct on the number of vertices. Singleton trivial. For a product A B of branch survivals write \(A_yB_y-A_x B_x=(A_y-A_x)B_y+A_x(B_y-B_x)\). Each factor on the right is nonnegative and nondecreasing with r (differences by induction, raw survivals by inclusion); iterate. Each branch reduces to the one-child convolution, which we handle as follows. Put m=(x+y)/2 and \(a(z)=k(z-y)-k(z-x)\). By evenness \(a(2m-z)=-a(z)\), and by unimodality \(a(z)\ge0\) for z≥m. Pair z∈[0,m] with 2m−z∈[m,2m] in the convolution. As 2m≤r, exactly
\[
\begin{split}
F_T(r,y)-F_T(r,x)
={}&\int_0^m a(2m-z)[F_{T'}(r,2m-z)-F_{T'}(r,z)]dz\\
&+\int_{2m}^r a(z)F_{T'}(r,z)dz .
\end{split}\tag{3}
\]
The paired arguments are ordered and sum to 2m≤r; their survival difference is nonnegative and increases under r enlargement by induction. The unmatched integrand is nonnegative and pointwise increases, and its integration region expands. This proves (1). Reflect the old x,y about r/2 and the enlarged pair x+h,y+h about (r+h)/2 to get (2). All integrals finite (F≤1, signed kernel L1≤2); unbounded densities are allowed with a monotone representative, irrelevant null sets. No strict positivity, differentiability, or moments used.

## 3. Bare arms and exact range CDF

Any nonpath tree contains a vertex v with two positive-length bare arms A,B: temporarily root at a leaf and choose a branching vertex most distant from it, so at least two outward branches have no further branching. Let C be the rest rooted at v, and T=A∪B∪C, with pieces meeting only at v. Move the root of B to the far endpoint of A; obtain T' with a single concatenated arm of lengths a+b and one fewer leaf. Root choice does not affect span: changing root translates all heights and reverses some independent symmetric increments.

Let \(K_a^r(x,y)\) be the killed a-step transition density in [0,r], explicitly the integral of the product of k(z_j−z_{j−1}) along a paths with a−1 internal coordinates in [0,r], z_0=x,z_a=y. It is symmetric by reversing the path and evenness of the common density, and nonnegative. Interval inclusion and translation give
\[
K_a^{r+h}(x,y)\ge K_a^r(x,y),\qquad K_a^{r+h}(x+h,y+h)\ge K_a^r(x,y).\tag{4}
\]
The row mass is at most 1, so the integrated kernel is finite even for unbounded densities; any infinite values on product-null sets do not affect integrals.

Put \(Q_T(r)=\int_0^r F_T(r,x)dx\). For each realization with initial root zero, translation x puts all labels in [0,r] iff x is between minus their minimum and r minus their maximum. This interval lies inside [0,r], has length \((r-R_T)_+\), and hence by Tonelli
\[
 Q_T(r)=\mathbb E(r-R_T)_+ .\tag{5}
\]
Independence and the A-arm kernel give
\[
 Q_T=\int_{[0,r]^2}K_a^r(x,y)F_B(r,x)F_C(r,x)dxdy,\qquad
 Q_{T'}=\int_{[0,r]^2}K_a^r(x,y)F_B(r,y)F_C(r,x)dxdy .
\]
Subtract and interchange x,y on the half x>y, using the symmetric kernel. Thus
\[
 D(r):=Q_T(r)-Q_{T'}(r)=
 \int_{0\le x<y\le r}K_a^r(x,y)
 [F_B(r,y)-F_B(r,x)][F_C(r,y)-F_C(r,x)]dxdy.\tag{6}
\]
The diagonal contributes zero and the two factors have the same sign by the lemma, making the integrand nonnegative.

Crucially D increases in r, not merely D≥0. Split the triangle at x+y=r. Embed the lower half unchanged into the larger triangle for r+h, using (1),(4) to increase each nonnegative factor and the kernel. Embed the upper half by (x,y)↦(x+h,y+h); by (2),(4) this increases the absolute values of both nonpositive factors and the kernel. The two images are disjoint (sums ≤r and >r+2h respectively), lie in the new triangle, and both maps preserve measure. The uncovered part has nonnegative integrand. Hence D(r+h)≥D(r).

For nonnegative R, the right derivative of E(r−R)_+ exists at every r≥0 and equals Pr(R≤r), by bounded convergence of the difference quotients, including atoms. Thus (5),(6) and monotonicity of D give Pr(R_T≤r)≥Pr(R_T'≤r) for every r. Repeat the merge, reducing leaves each time until a path on the same n vertices, and obtain Theorem 2. Singleton and two-vertex trees trivial.

Lattice variant: replace interval integrals by sums and the even unimodal density by the corresponding mass function. The reflection pairs are z and x+y−z, with a possible integer midpoint coefficient zero. The unmatched sum is over z>x+y, since z=x+y already pairs with zero. The product argument and path kernel comparison unchanged. Now \(Q_T(r)=\mathbb E(r+1-R_T)_+\) counts integer translations, so \(Q_T(r)-Q_T(r-1)=\Pr(R_T\le r)\), with \(Q_T(-1)=0\). The same disjoint images when h is an integer give monotone D and CDF inequality for all integer r≥1; r=0 by D(0)≥0. Weak-limit closure in the real case follows from finite product weak convergence, continuity of span and closure of stochastic order (test bounded increasing continuous functions). Kernel symmetry uses common even law on the merged arm, so no heterogeneous finite-comparator claim.

## 4. Gaussian graph theorem and equality

Root-delete the Laplacian L_G. It is positive definite by connectedness/pinning, with GFF covariance L_G^{-1}. For a spanning tree A, \(L_G\succeq L_A>0\), since added edges contribute nonnegative rank-one difference forms. Matrix inversion reverses positive-definite order (congruence by square root and spectral inversion), giving \(L_G^{-1}\preceq L_A^{-1}\). Thus the A-field has law of G-field plus independent centered Gaussian Z of covariance \(L_A^{-1}-L_G^{-1}\), possibly singular. The subset of anchored vertex vectors with span≤r is convex and centrally symmetric, being defined by all ordered pair inequalities \(x_u-x_v\le r\). Anderson's classical inequality on translates of Gaussian symmetric convex sets gives \(\Pr(\eta_G+z\in C_r)\le\Pr(\eta_G\in C_r)\) for each fixed z; integrate Z. Therefore \(R_G\preceq_{\rm st}R_A\). We credit Anderson and the original source's edge-removal monotonicity, rather than claiming that comparison alone as new.

On A, transform from anchored vertex labels to oriented edge differences, a triangular determinant-one linear transformation in a topological order away from root. The energy is the sum of squared differences, so increments are independent standard Gaussians. Theorem 2 yields exact (n−1)-step stochastic domination.

For uniqueness of equality in law, the Gaussian pair difference variance equals effective resistance (solve the grounded Laplacian unit-current dipole). In a unit network effective resistance≤graph distance by Thomson's principle applied to unit flow on a shortest path. If any pair has resistance n−1, graph distance is n−1, its shortest path uses every vertex and any extra edge would shortcut it, so simple G must be that path. Thus for a nonpath \(D_G=\max_{u,v}R_{\rm eff}(u,v)<n-1\). A Gaussian union tail bound gives Pr(R_G>t)≤n(n−1)exp(−t²/(2D_G)). The path range tail is bounded below by the one-sided tail of its endpoint difference N(0,n−1); elementary Mills lower bound and D_G<n−1 give strict smaller G tail for all sufficiently large t. Hence only the path has equality in law (singletons trivial). The stochastic order implies the original convex-increasing functional conjecture, even for extended nonnegative expectations. No standard BHM homomorphism conjecture asserted.

## 5. Weighted networks, cable graphs and effective-resistance MST

The same weighted-Laplacian Anderson argument applies to arbitrary positive edge resistances, deleting to any spanning tree A. Its independent edge Gaussian variances are the resistances, so the vertex span is bounded by the continuous Brownian field span on the metric realization of A. That field is built from independent Brownian motions along oriented edges, with appropriate initial heights. For total tree length L_A its span is dominated by \(\mathcal R_{L_A}\) by our exact Brownian real-tree theorem [P]. It also follows directly here: round each of the finitely many positive lengths to a positive integer multiple of δ→0, couple the independent Brownian edge paths via deterministic time/amplitude rescaling, subdivide all rounded edges into δ segments, and apply Theorem 2 to independent N(0,δ) increments. The sampled tree range converges almost surely to the original Brownian tree span by uniform continuity of the finitely many paths and convergence of scales; the comparator is Brownian motion sampled at spacing δ up to total length approaching L_A and converges to \(\mathcal R_{L_A}\). Stochastic order is closed under weak limits. Choose A minimizing L_A for the weighted vertex bound.

For a finite compact connected cable graph, build its Gaussian field by first sampling the vertex weighted GFF and conditional independent Brownian bridges of lengths l_e along edges with sampled endpoint heights. The edges may include loops or multiple edges. Include the root among subdivision vertices. For nested finite subdivisions with dense vertex union, the restriction law is exactly the refined network GFF: Brownian bridge intermediate density is product of Gaussian segment transition densities divided by the full-length transition density, and multiplication by original vertex Gaussian density cancels these denominators, giving precisely the segment energy. This holds also for a loop whose endpoints coincide (a subdivision can remove all loops as individual edges). Each subdivision's total edge length is the fixed L, so its span is stochastically ≤ \(\mathcal R_L\) by the weighted result and Brownian time monotonicity. Sampled spans increase to continuous cable span almost surely by continuity and density. Pass to the limit.

For the mean MST refinement note effective resistance is a metric. One proof of its triangle inequality: pin at y, then \(\operatorname{Cov}(\eta_x,\eta_z)\ge0\) because the grounded Laplacian inverse is a nonnegative killed random walk Green kernel; consequently \(R(x,z)=R(x,y)+R(z,y)-2\operatorname{Cov}(\eta_x,\eta_z)\le R(x,y)+R(z,y)\). Choose an MST on the complete resistance metric, build an independent Gaussian tree field X with those tree edge variances equal to the corresponding effective resistances. Then its pair variance is the sum of metric weights along that tree path, at least the GFF pair variance by triangle inequality. Classical Sudakov–Fernique comparison gives \(E\max\eta\le E\max X\); centered symmetry doubles both expectations to give span comparison. The weighted Brownian tree comparator gives \(E R_X\le E\mathcal R_{L_{\rm eff}}=\sqrt{8L_{\rm eff}/\pi}\) by Brownian reflection principle. Each original edge's effective resistance≤its resistance by a direct unit-edge flow; the complete metric MST therefore has weight no larger than the original resistance tree minimum. This is expectation only; covariance dominance or stochastic order does not follow here from mere pairwise variance comparison.

## 6. Antecedents and restrictions

Benjamini–Schechtman actual source (author manuscript printed October 2, 2001, journal citation 2000 per institutional record https://weizmann.elsevierpure.com/en/publications/upper-bounds-on-the-height-difference-of-the-gaussian-random-fiel/), Prop.1 and Remark1 explicitly give factor 2n and conjecture n. Their proof (printed p.4, physical p.5) uses removal of edges, resistance monotonicity/Fernique, and double depth-first traversal; it does not prove the n-step comparison. BJM 2019 Theorem 4 proves lazy integer nearest-neighbor tree order; Lemma 9 and Lemmas 13–15 are credited for the path merge and interval-difference scheme. Zhu arXiv:2609.19728 September 2026 solves the separate BHM expectation conjecture on all connected bipartite integer nearest-neighbor graphs. The stronger standard integer stochastic order remains open in our scope. [P] Brownian real-tree and uniform squared-log BHM theorem, own actual main bbb74b178def7f6a93fd6088a0c5922c34f3b27d, proof ef9ee878cefd52b9e43abb4ba93aeb9b6406aee5, folder Probability/BenjaminiHaggstromMossel-BergerJiMetz-Zhu-StrongRangeDominationUniformTreeAsymptotic-SquaredLogCoupling-BrownianRealTrees-20270102. Exact finite Theorems 1–2 here are independent of [P], with alternative direct finite cable proof in §5. Classical Anderson inequality and Sudakov–Fernique credited. Final checks: actual quoted original Prop.1 and Remark1 verified from primary author manuscript. Fresh direct indexed searches 18:20–18:22 for Gaussian graph range and Benjamini–Schechtman conjecture, stochastic path domination and symmetric unimodal tree increments found only the original source, BJM and Zhu cited above and unrelated random-tree asymptotic work. Native dual independent normalized statement-only rankings 18:22 UTC, AIRR 5,413 and WRS 14,045 records, no matching theorem; nearest WRS-P007295 concerns heavy-tail distinct-site range on conditioned random trees, not finite graph Gaussian span, and AIRR hard-wall transient GFF concerns a different model. Exact own current canonical c13d4cdd recursive trees Analysis 4,284, Combinatorics 3,639, Discrete-Mathematics 894, Functional-Analysis 351, Geometry 7,902, Graph-Theory 5,909, Mathematical-Physics 3,771, Probability 14,450, Spectral 88; only intentional Brownian/asymptotic BHM parent found by Schechtman/Gaussian graph height-range/unimodal aliases. Independent cold HARD by director, combinatorics and discovery: paired reflection lemma, monotone interval enlargement, symmetric arm merge and disjoint triangle embeddings, stop-loss right derivative incl atoms and lattice seam, Gaussian covariance Anderson, strict resistance-diameter tail uniqueness, weighted cable subsequences and mean-only metric MST all reconstructed with no gap. Frozen exact proof; no first claim of the classical covariance, Anderson, or BJM lazy nearest-neighbor results.
