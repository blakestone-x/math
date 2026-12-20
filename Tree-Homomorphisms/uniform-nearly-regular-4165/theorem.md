# An effective degree-regular neighborhood for even-path domination

**Theorem.** Fix an odd integer m≥3 and a real number K≥1. Let W be a bounded nonnegative symmetric kernel on a probability space, with mean c>0 and ||W/c||∞≤K. Put σ=||W1/c−1||₂ and N=8(m+2)²−18(m+2). A sufficient condition is
$$
\sigma\le \varepsilon(m,K):=[16m(m+1)(100K)^{10N}]^{-2}.
$$
Then every tree H with E≥m+1 edges has t(H,W)^(1/E) ≥ t(P_{m+1},W)^(1/m), with a per-edge log-density gap at least σ²/[8m(m+1)] (in particular, strict if σ>0). Here P_{m+1} has m edges. At σ=0 all per-edge tree densities equal c. Neither host connectedness, an eigenvalue gap, the simplicity of any eigenvalue, nor a pointwise degree-regularity condition is needed.

In particular, for \(0<c_*\le1\) put K=2/c_* and ε=ε(m,K). Every [0,1]-valued graphon at cut distance <min(c_*/2,c_*²ε²/8) from any regular [0,1]-valued graphon of mean at least c_* satisfies the theorem. This includes arbitrary perturbations (within the stated distance) of disconnected regular graphons, and the radius is uniform over all such bases. The normalized theorem also permits arbitrarily small global kernel scaling. For sparse simple graphs with no uniform normalized entry bound it does not provide a uniform radius.

## Finite-source comparison

Use the fixed-source expansions and signed distance-polynomial gap of [4162](../larger-source-cut-neighborhood-4162/theorem.md), with the scalar extremum attribution in that proof to [Weibel, Lemma 1.5](https://arxiv.org/abs/2403.16505). Here is how to make those estimates uniform and remove the fixed regular base. Write M=W/c, r=M1−1, B(x,y)=r(x)+r(y), S=M−B. The mean of r is zero, so S1=1. The symmetric operator S may have signed kernel, but ||S||∞≤3K as a kernel and ||B||₂→₂≤2σ. Put A={|r|≤√σ}; its complement has measure ≤σ. The symmetric nonnegative kernel 1_A M 1_A has row sums ≤1+√σ and hence operator norm ≤1+√σ by Schur's bound. Its distance from M in Hilbert–Schmidt norm is ≤K√(2σ). Thus ||S||₂→₂≤1+5K√σ≤2.

For a nontrivial tree F with e≤N edges, expansion selecting B on an arbitrary subset of the source edges uses only S1=1 and boundedness, not the sign of S. Integrating unselected pendant branches and then selected leaf edges of the minimal containing subtree gives
$$
\log t(F,M)=\sum_v\int [(1+r)^{d_v}-1-d_vr]
+\sum_{\{a,b\}\text{ disjoint edges}}\langle r,S^{d(a,b)}r\rangle+R_F.
$$
The error obeys |R_F|≤2 L₀² σ³ for L₀=(20K)^{3N}. Here are conservative bounds: one selected edge contributes zero, and star subsets give the exact first sum. On a minimal path, even one intervening B costs ≤2(3K)^N σ³. A minimally connecting subtree that branches and is not a star has leaf-parent multiplicities k_i with sum min(k_i,2)≥3; after integrating those leaves, use ||r^{k_i}||₁≤K^{k_i} σ^{min(k_i,2)} and bound remaining kernels by 3K. All ≤2^N selected subsets therefore give total discarded density ≤(12K)^{2N}σ³. The same product estimates, using only the two terminal r factors on every path and the degree≥2 star expansion, give |t(F,M)-1|≤L₀σ². Thus, since L₀σ²<1/2, passage to log adds error at most L₀²σ⁴. Terms with only the terminal two edges selected along a path contribute exactly the displayed bilinear form; d(a,b) is their closest-endpoint distance.

Next split r=r_s+r_b at |r|=√σ. On r_s replace the star function by binom(d_v,2) r_s², with total error ≤(N+1)2^N√σ σ². On r_b use the one-sided bound (1+t)^d−1−dt≥(d−1)t² for t≥−1 and d≥1, which is exact for degrees 1 and 2. Replacing r by r_s in every bilinear form costs at most 3N²(3K)^N√σ σ² since ||r_b||₁≤σ^(3/2), ||r||₁≤σ and the kernel bound for each S power is at most (3K)^N. Therefore for every source F with m+1≤e≤N, the normalized log-density difference versus the m-edge path is at least
$$
(1/m-1/e)\|r_b\|_2^2
+\langle r_s,[Q_F(S)/e-Q_{P_{m+1}}(S)/m]r_s\rangle
-R\sqrt{\sigma}\,\sigma^2,
$
where R may be taken as (100K)^{5N}. The polynomial Q is the adjacent-edge-pair count plus the disjoint-edge distance terms in 4162. Its normalized difference there is ≥1/(4m(m+1)) on [−1,1] (m odd); the derivative on [−2,2] has absolute value ≤2N³2^N, by counting at most N² pairs of edges for each tree and degree at most N. Under the spectral bound above, this normalized difference is at least 1/(4m(m+1))−10KN³2^N√σ on the spectrum of S. Because 1/m−1/e≥1/[m(m+1)], the chosen ε implies a normalized log gap ≥σ²/[8m(m+1)] whenever σ>0. The same reasoning applies in particular to the fixed source P_{m+3}.

## Uniform large-source tail without any spectral gap

Set m'=m+2 (still odd). [4105](../quadratic-even-path-threshold-4105/theorem.md) shows every tree with E≥N=8m'²−18m' dominates the m'-edge path on every finite simple host. The same inequality holds on bounded nonnegative symmetric kernels: homogeneity reduces to W in [0,1]. Sample n iid vertex locations and use independent edges with the corresponding probabilities, no loops. For every fixed finite F, the mean of the empirical density differs from t(F,W) by at most the probability O_F(1/n) of a repeated index. Its variance is O_F(1/n) since products for vertex-disjoint index tuples are independent, tuples sharing an index have proportion O_F(1/n), and summands are bounded. Thus the two required densities converge jointly in probability to their graphon values; the inequality passes to the limit. This argument needs only the two fixed sources, regardless of E. Alternatively the LP certificate itself extends by density approximation.

For E≥N, combine 4105 with the strict finite-source comparison for the m'-edge path against the m-edge path. This explains why the fixed-source finite neighborhood can be taken uniformly over all source trees without a spectral gap. The only cutoff needed is N, and ε is independent of the shapes of sources and of the regular base.

For the cut-distance form, relabel or couple the graphons so their difference has cut norm <δ (with arbitrary slack), using the cut norm defined by measurable rectangles. The kernel row integral u of their difference has ||u||₁≤2δ by testing its positive and negative row sets, and ||u||∞≤1, so ||u||₂≤√(2δ). Also |c−c_base|≤δ and therefore c≥c_*/2. Centering is orthogonal projection, so ||W1/c−1||₂=||u−∫u||₂/c≤2√(2δ)/c_*. This yields the stated radius. The strict cutoff m+1 is sharp in every such neighborhood: diluting a regular host by a tiny isolated block gives exact equality at E=m and inverse strict comparison below m, as demonstrated in 4162.

## Status and attribution

[Behague, Crudele, Noel and Simbaqueba, arXiv:2305.16542v2, Conjecture 8.1](https://arxiv.org/abs/2305.16542) is the precise qualitative problem; repo batches 4100 and 4105 provide a qualitative proof and a universal quadratic threshold respectively. The universal upper bound O(m) was not found in the checked primary-source search and is not established here. The new result strengthens the known cut-neighborhood theorem by handling nearly degree-regular kernels independently of any fixed base, including nearly reducible dense hosts, with an explicit uniform radius. It does not assert a positive spectral gap, priority, or external review.

**Verification.** Independently reconstructed the signed-row repair, spectral compression and finite-to-kernel tail. The estimates are analytic; there is no finite graph census or numerical proof dependency. This is internal proof checking, not external peer review.
