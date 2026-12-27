# Exact limiting optimum packing density: a continuous geometric linear program

## Source and relation to the preceding criterion

Bennett–Cushman–Dudek–Pérez-Giménez, Almost-perfect packings and Tuza's conjecture in the random geometric graph, arXiv:2606.09736v1, §6 Question 2; https://arxiv.org/html/2606.09736v1#S6 . Their Theorem 4 and Corollary 5 give sufficient dimensions for almost-perfect packing. The preceding same-program companion, Bennett-Cushman-Dudek-PerezGimenez-RGG-AllFixedGraphs-Exact-Geometric-EdgeLaw-Criterion-OneDimensional-FiveClique-Threshold-K4-Suspicion-Disproof-Companion-20261228.md, generalized the source geometric fractional matching procedure into an if-and-only-if criterion based on averaged edge-length laws, and applied it to K5 on a line. The present theorem strengthens the criterion from perfect-limit feasibility to the exact optimum coverage fraction, even where almost-perfect packing is impossible. It does not claim a closed formula for every F,d or solve sparse Tuza Question 1.

## Theorem

Fix a finite connected simple graph F with v vertices and m≥1 edges, and d≥1. In the Euclidean unit cube or flat unit torus, let G_n be the geometric graph of n independent uniform points, with radius r_n→0 and n r_n^d→∞. Let P_n=mν_F(G_n)/|E(G_n)| be the optimal fraction of covered edges in an edge-disjoint F-packing, with P_n=0 if no edges. Define the compact drawing space

D={x∈(R^d)^v : x_root=0, |x_i−x_j|≤1 for every ij∈E(F)}.

Connectedness gives |x_i|≤v−1. For x∈D let L_x be the probability measure giving equal mass 1/m to all its used edge lengths. Let U_d be the radial unit-ball probability on [0,1], with distribution function t^d.

For positive finite measures ξ on D write Tξ=∫_D L_x ξ(dx). Define

p*=max { ξ(D): ξ≥0, Tξ≤U_d }.

Here domination is measure domination, equivalently the inequality on every continuous nonnegative test function. Then, in probability,

P_n → p*.

A compact primal maximizer always exists. Moreover the exact dual is

p* = inf { ∫ f dU_d : f∈C([0,1]), f≥0, min_{x∈D}∫ f dL_x≥1 }.

No assertion of dual attainment. In particular p*=1 precisely when the earlier probability-mixture criterion holds, while if p*<1 the deficit is necessarily asymptotically exactly 1−p* for the given F,d and every local dense radius sequence. The same conclusion holds on the torus for sequences 0<r_n≤r0<min(1/2,1/v) and n r_n^d→∞, not necessarily r_n→0. The sufficient direction alone extends to torus r0<1/2. Noninduced copies, not induced packings.

## 1. Compact primal and upper bound

Since Tξ([0,1])=ξ(D), any feasible ξ is a subprobability. The space K of subprobabilities on compact D is compact convex in the weak topology. The map T is continuous affine in weak topology, because for each continuous f, x↦∫f dL_x is continuous. Domination Tξ≤U_d is closed by continuous nonnegative tests, and the mass functional is continuous. Hence a maximizer exists.

For each host choose a maximum packing measurably (finite graphs and lexicographic tie rule suffice). Normalize each packed drawing by translating the root and dividing its coordinates by r. In the torus lift along a spanning tree of F by the minimal displacement representatives. Every non-tree F edge agrees with the lift because the discrepancy is an integer vector of norm at most v r<1. Thus each drawing lies in D. Put mass m/|E(G_n)| at each such drawing, obtaining ξ_n of mass P_n. For zero host edges use ξ_n=0. Let U_n be the pooled empirical normalized lengths of all host edges (arbitrary probability if none). Then Tξ_n≤U_n exactly, by edge-disjointness.

The empirical law U_n converges weakly in probability to U_d. Indeed each bounded continuous test sum has variance O(n²r^d+n³r^{2d}), by independence for disjoint vertex pairs and conditional adjacency bounds for overlapping pairs. Its denominator, host edge count, is asymptotic in probability to θ_d n²r^d/2, where θ_d is the volume of the Euclidean unit ball. The normalized conditional pair displacement has exactly the uniform-ball law on torus r<1/2. On shrinking-radius cube its density before normalization is ∏_j(1−|z_j|)_+; dividing z by r and applying dominated convergence gives the same radial law asymptotically. Variance divided by squared mean scale vanishes. A countable dense family of continuous tests yields weak convergence in probability on compact [0,1].

If P_n>p*+ε occurs with probability bounded below by c>0 along some subsequence, choose deterministic outcomes along a further subsequence with both this event and U_n→U_d weakly. This is possible by the convergence in probability just proved. Compactness extracts a weak limit ξ_n→ξ in K, whose mass is at least p*+ε and whose domination persists by continuous nonnegative tests. This contradicts primal definition. Thus limsup P_n≤p* in probability.

## 2. Lower bound by exact dominated pair marginals

Let ξ be any feasible measure of mass p>0; the p=0 case needs no construction. Draw x from ξ/p. The averaged edge radial law μ=Tξ/p satisfies μ≤U_d/p. Work on a torus with 0<r≤r0<1/2, n r^d→∞. Fix small η>0, partition into equal cubic cells with side s=1/ceil(1/(ηr)), and set N=ceil(ns^d). Then s≤ηr and s≥ηr/(1+ηr), so ns^d→∞. Balanced graph G' has N distinct vertices per cell, produced by removing excessive original points and adding dummies to deficient cells. With M=s^{-d} cells and mean occupancy λ=ns^d, expected total edits at most M(√λ+1)=o(n), so o_P(n) actual edits. G' retains exactly pairs of vertices in distinct cells whose centers have torus distance ≤r−√d s. All its retained original edges are valid torus edges. Each point has degree O_d(n r^d), by comparing the union of neighboring cells to the ball of radius r+√d s and using N/(ns^d)→1.

Independently choose Haar orthogonal map O and uniform translation W on torus, and transform Y_i=W+r O x_i mod 1. Choose a uniformly random oriented F-edge, independently of all other variables. Its displacement is rotation-invariant, and the normalized radius law is μ. The domination μ≤U_d/p implies domination of the displacement distribution by 1/p times the uniform law in the ball of radius r. This is immediate by integrating the nonnegative test over the uniform angular law for each radius; domination also excludes an atom at zero. Translation W ensures the first endpoint uniform independent of displacement. Hence the averaged ordered edge pair distribution is dominated by density 1/(p θ_d r^d) on the toroidal adjacency region.

For every distinct cell independently choose uniformly without replacement the actual vertices for all F-roles landing there. N≥v eventually; all roles remain distinct, even when nonadjacent geometric positions coincide. Let E be the unordered host edge corresponding to the selected oriented F-edge if present in G', and a failure symbol otherwise. Let T0 be the full sampled F-copy edge set when all its edges belong to G', and failure otherwise. Conditional T0=t valid, E uniform on the m edges of t, as oriented F-edge selection independent of coordinate and role sampling.

For any fixed G' edge e={u,w} the endpoint cells are distinct and every point pair in them adjacent. Ordered geometric pair domination and uniform role injections imply

P(E=e) ≤ c0/p,    c0=2s^{2d}/(θ_d r^d N²).

Indeed the geometric ordered cell-pair probability in either direction is bounded by s^{2d}/(p θ_d r^d), and conditioned on all cells and chosen endpoint roles their specified vertex probability is 1/N². Define fractional matching weight on the hypergraph of F-copy edge sets (vertices = G' edges),

a(t)= p P(T0=t)/(m c0).

Then load at e equals (p/c0)P(E=e,T0 valid)≤1. Total weight is p P(T0 valid)/(m c0). For two different G' edges e,e', choose a vertex w' of e' not in e. Conditional E=e and all the cells and the chosen endpoint roles and vertices, all other actual role labels are uniform injections among the remaining cell vertices. A union bound gives probability ≤v/(N−2) of w' appearing, including when w' belongs to an endpoint cell. Thus the pair-codegree weight

Σ_{t⊇{e,e'}}a(t)=(p/c0)P(E=e,T0 valid,e'∈T0)≤v/(N−2),

using P(E=e)≤c0/p (if it is zero, bound immediate). This tends to zero uniformly.

If every drawing edge length lies in [2√dη,1−2√dη], every transformed edge joins distinct adjacent cells: same-cell distance ≤√d s, while cell-center distance is at most original distance+√d s≤r−√d s. Since r<1/2, the transformed minimal displacement length equals the original length times r. By union bound and domination of the average radial law,

p P(T0 invalid)≤m[(2√dη)^d+1−(1−2√dη)^d]=ε(η)→0.

Note the factor p: unlike the exact probability-mixture case, validity probability need not itself have a bound uniform as p→0, which is immaterial for this fixed feasible measure.

Invoke J. Kahn, A linear programming perspective on the Frankl–Rödl–Pippenger theorem, Random Structures Algorithms 8 (1996), 149–157, Theorem 1.2, as stated in source Lemma 9. For fixed uniformity m and δ>0, sufficiently small pair-codegree of a fractional matching gives an ordinary matching of size at least (1−δ) times total fractional weight. Thus for large n, G' admits an edge-disjoint packing covering at least

(1−δ)p P(T0 valid)/c0
≥(1−δ)(p−ε(η))(θ_d/2)r^d N²/s^{2d}
=(1−δ)(p−ε(η))(1+o(1))(θ_d/2)n²r^d,

where choose η small enough that p−ε(η)>0. For m=1 the assertion is immediate (cover all edges); one may assume m≥2 when invoking the matching theorem.

Remove all copies incident to dummy vertices. Each contains at least one used edge incident to such a vertex because F is connected and m≥1. Edges incident to dummies number at most O(nr^d) times o_P(n)=o_P(n²r^d), so by edge-disjointness the covered-edge loss is at most m times this and negligible. Restore removed original points; this packing remains valid on original torus. Divide by host edge count. For fixed η,δ the resulting liminf bound in probability is (1−δ)(p−ε(η)). Take η and δ arbitrarily small to obtain liminf≥p. Apply this to the compact primal maximizer.

For the shrinking-radius cube couple the uniform original points to torus. Any extra toroidal edge requires an endpoint within r of the cube boundary. Expected number of such edges O(n²r^{d+1}) is negligible by Markov, hence dropping all packed copies containing an extra edge loses o_P(n²r^d) covered edges, and cube and torus denominator counts agree asymptotically. Thus the same lower bound holds. Together with Section 1 this proves the limit.

## 3. Strong duality

Weak duality follows by integrating any continuous feasible f: for feasible ξ, ξ(D)≤∫ f dTξ≤∫ f dU_d.

For equality let K be the compact convex subprobability set above, and C_+ the convex cone of nonnegative continuous functions on [0,1], with uniform topology. The functional

L(ξ,f)=ξ(D)+∫ f d(U_d−Tξ)

is continuous affine separately, so the standard compact-convex minimax theorem (Sion) applies to sup_ξ inf_f and inf_f sup_ξ. For fixed ξ, inf_f L equals ξ(D) if dominated, else −∞: a nonnegative continuous test witnesses failed domination and can be multiplied by arbitrarily large positive scalars. Consequently

p*= inf_{f∈C_+} [ I_f + max(0,1−a_f) ],
I_f=∫f dU_d, a_f=min_{x∈D}∫f dL_x.

Here maximizing ∫(1−∫f dL_x)ξ(dx) over subprobabilities allows either mass zero or a unit atom at a maximizer. To recover constrained dual: if a_f≥1 then f feasible with I_f equal to displayed objective. If 0<a_f<1 and I_f<a_f, replace f by f/a_f, now feasible with objective I_f/a_f≤I_f+1−a_f, since (1−a_f)(1−I_f/a_f)≥0. If a_f<1 and I_f≥a_f (including a_f=0), displayed objective ≥1, and constant function 1 is feasible with objective 1. Thus for every f≥0 there exists a feasible constrained dual function with no higher objective. Conversely each feasible function has objective I_f exactly in the minimax expression. The two infima agree.

## Prior and limits

Classical infinite-dimensional compact LP duality, Kahn fractional-matching rounding, source cell experiments and unit-ball distribution, and the same-program exact probability-mixture criterion are explicit dependencies, not new claims. The distinct statement is an exact limiting geometric optimum for arbitrary fixed connected F,d even if no perfect mixture exists. The source §6 asks almost-perfect feasibility, not this entire density function; this theorem is a strengthening, not an additional independent named-conjecture solution count. Conventional priority searches for the preceding criterion and source-specific packing law found the original source but no exact arbitrary-density continuum LP. Direct specialist registry coverage remains incomplete; no first-priority claim. No claim about finite-n exact density, induced packings, general domains, sparse r, or computational complexity of the LP. Three independent internal mathematical/source reviews passed; external priority provisional.
