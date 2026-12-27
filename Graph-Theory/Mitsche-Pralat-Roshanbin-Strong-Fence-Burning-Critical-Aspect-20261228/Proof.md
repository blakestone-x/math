# Exact burning number of critical strong fences: slice-configuration limit and closed first phase

Independently internally audited mathematical result (28 Dec 2026). Ordinary graph burning, not the adversarial liminal game. Every fixed critical fence aspect has an exact limiting constant given by a convergent configuration linear program. In the first critical phase the answer is a closed formula, sqrt(1+c²/8), through c=√8.

## 1. Source and prior

D. Mitsche, P. Prałat, E. Roshanbin, Burning number of graph products, Theoretical Computer Science 746 (2018), 124–135, DOI https://doi.org/10.1016/j.tcs.2018.06.036; primary author PDF https://math.ryerson.ca/~pralat/papers/2018_graph_products.pdf, Section 3 strong grid theorem, gives b(P_m⊠P_n)~(3mn/4)^{1/3} if m≫√n, but only Θ(√n) for m=O(√n). The primary survey A survey of graph burning https://cdm.ucalgary.ca/article/download/71194/54778, Section 3.1, Theorem 3.4 and following text, explicitly identifies the lack of explicit bounds on strong fences (m∼c√n). The distinct Bonato et al. Improved Bounds for Burning Fence Graphs, https://arxiv.org/abs/1911.01342, DOI10.1007/s00373-021-02390-x, concerns Cartesian grids (L1), not strong grids (L∞). Ambrose et al., Burning games on strong path products, https://arxiv.org/html/2509.20572v2, Conj2.7 concerns only the order of equal-side d-fold strong products; d=2 thick asymptotic is already MPR. No priority over those results. Targeted current direct searches (including WRS, Hexagon) found the same strong-fence gap and no matching critical-aspect formula/configuration limit. Public repository broad searches for strong fence and source titles found no such proof; there is extensive separate liminal burning work, explicitly not the present ordinary metric-cover problem. Priority remains provisional.

## 2. Statement

For fixed 0<c<∞ and integer m=m(n) with m/√n→c as n→∞,

b(P_m⊠P_n)/√n → B(c).

Define B(c) exactly by the following continuous fractional configuration problem. For τ>0 put μ_τ(ds)=(s/2)1_{0<s<2τ} ds. A configuration is a nonempty finite multiset (s_1,...,s_j) of positive real sizes ≤2τ with sum≥c. Sort the multiset to define its Borel structure as the countable disjoint union of the corresponding closed/sorted tuple spaces with zero excluded. A finite positive measure η on configurations is feasible if its item-intensity measure

M_η(E)=∫ ∑_i 1_{s_i∈E} η(d configuration)

is dominated by μ_τ for every Borel E. Let K(c,τ) be the supremum of η mass. Then

B(c)=inf{τ>0: K(c,τ)≥1}.                                  (1)

This is an effective exact characterization: finite configuration LPs with controlled rounding converge to this threshold, detailed below. It is not a claim of an elementary formula for all c. Explicitly,

B(c)=sqrt(1+c²/8) for 0<c≤√8.                              (2)

For c>√8, (1) still determines the leading constant to arbitrary precision. For completeness, if m=o(√n) then b/√n→1 by the ordinary path lower bound and one centered row plus at most m additional propagation steps (MPR elementary thin regime). The thick m≫√n leading law is MPR prior and not a new theorem here.

## 3. Graph burning = integer square cover

In t rounds, source chosen in round i has final graph-distance radius t−i. Strong path product distance equals maximum coordinate distance, so the final ball is an axis-aligned lattice square of side 2(t−i)+1 clipped to the m×n rectangle. Thus a burning schedule gives a cover by one square at each available radius 0,...,t−1, with centers in the graph. Conversely, any such cover gives a legal schedule: process the assigned centers in descending radius order; if a planned center already burns at its designated round, then its entire planned final ball is already contained in the earlier source's final ball (triangle inequality). Ignite any unburned vertex instead if possible; if no vertex remains, finish. Unused radii can likewise use arbitrary filler sources. Thus no separation constraints on planned centers are needed.

Any axis-aligned integer subrectangle with width and height at most an odd number L=2r+1 lies in a radius-r square centered at a lattice vertex inside it: choose an integer midpoint in each coordinate. This handles even side lengths, truncated edge cells, and center feasibility.

## 4. Lower bound for the continuum problem

Suppose t_n rounds suffice and t_n/√n→τ along a subsequence. At each horizontal column x, list all square balls meeting that column (clipped to the graph), using each ball's nominal side L_j=2j+1, j=0,...,t_n−1 (omit unused balls). Their vertical intervals cover m lattice points; hence the sum of nominal side lengths is at least m. Give each horizontal column mass 1/n, obtaining a probability measure on configurations with sizes s_j=L_j/√n and sum≥c_n=m/√n. Each item j appears in at most L_j columns, so its aggregate marginal mass is at most L_j/n=s_j/√n.

Turn this discrete feasible measure into a continuous one without losing mass or decreasing any item. Independently for each listed item j replace s_j by a random size in I_j=[(2j+1)/√n,(2j+3)/√n), drawn from the probability law proportional to s ds/2 on that interval. The intervals are disjoint, and

∫_{I_j}s ds/2 = (2j+2)/n ≥ L_j/n.

Thus the new item intensity is bounded by (s/2)ds on [0,(2t_n+1)/√n]. Sorting the random tuple leaves its configuration unchanged as a multiset. Its sum is still≥c_n. Fix arbitrary τ'>τ. Choose a constant λ>1 close enough to1 that λτ<τ' (when τ=0 pick any λ>1). For large n, λ c_n≥c and λ(2t_n+1)/√n<2τ'. Multiplying all sizes by λ preserves mass and feasibility against μ_τ' because the pushed-forward measure has density s/(2λ²)≤s/2. Thus K(c,τ')≥1. The definition implies B(c)≤τ', and then B(c)≤τ by letting τ'↓τ. A finite horizon bound t_n≤ceil(√n)+m from burning one full horizontal row and waiting m steps ensures all subsequences are bounded. Also K≤τ² because each config contains at least one item, and μ_τ has mass τ². So the limit inferior is at least B(c)≥1.

## 5. Constructive upper bound from finite configurations

The feasible set is monotone in τ, and for λ≥1

K(c,λτ)≥λ² K(c,τ).                                      (3)

Indeed multiply sizes by λ and configuration mass by λ²; the item intensity scales exactly with μ, and coverage sums can only increase. The set in (1) is nonempty, since single items s≥c give capacity τ²−c²/4 if 2τ≥c, which eventually exceeds1.

We show that for any τ>B(c) a cover exists in ceil(τ√n) rounds for all sufficiently large n. Choose τ_0<τ with K(c,τ_0)>1. This follows from (1), monotonicity, and strict enlargement (3); attainment of the supremum or threshold is not needed. Choose an actual feasible measure η with total mass H>1, then scale sizes by a fixed λ>1 so λτ_0<τ. The intensity of the scaled measure is now bounded by λ^-2 μ on its support, and all sums are≥λ c>c. We can ignore every configuration containing an item below a positive δ: the discarded mass is at most M_η((0,δ))≤δ²/4. Choose δ small enough that the surviving mass remains >1. No condition on how many items a dropped config had is needed. In every surviving config remove items until it is inclusion-minimal under the condition sum≥λ c. For sizes≥δ, the number remaining is at most floor(λ c/δ)+1: deleting the last item makes the sum below λ c. Deterministically take a minimal tuple by deleting entries in sorted order, a Borel operation. This cannot increase any intensity. Uniform bound on the number of entries is crucial.

Partition an interval containing [δ,2λτ_0] into finitely many half-open size bins [a_j,b_j), with 0<a_j<b_j<2τ and mesh Δ sufficiently small (extend endpoints a little if necessary). Require every configuration's sum of lower bin endpoints ≥c+ε for a fixed ε>0, possible by the uniform cardinal bound and slack λc−c. Round each surviving tuple down to bin lower endpoints, and aggregate identical multiplicity vectors ν=(ν_1,...,ν_J). The resulting finite weights w_ν≥0 have sum H'>1. Their aggregate number demand in bin j satisfies

D_j=∑_ν w_ν ν_j ≤ λ^-2 (b_j²−a_j²)/4.

(If endpoints include zero-measure atoms, the continuous dominating measure excludes them.) By making Δ/a_j uniformly small, ensure λ^-2 (a_j+b_j)/2 < a_j, so that for all bins

D_j < a_j(b_j−a_j)/2                                     (4)

whenever D_j>0; the right side is positive even if D_j=0. Use normalized slab fractions w_ν/H', which sum to 1 and retain strict inequalities (4) with additional slack. Keep w_ν and D_j denoting the raw weights and raw demands in the following formulas.

Partition the n horizontal columns into finitely many contiguous slabs, one for each ν of positive weight, with integer widths W_ν=w_ν n/H'+O(1), sum n. Inside the ν slab reserve ν_j horizontal rows of height floor(a_j√n) for each j, positioned one above another until the m rows are covered; truncating or omitting excess is harmless. Their combined height is ≥(c+ε)√n−O(1)≥m by finite cardinality. Tile each j-type row across its slab using integer horizontal lengths ≤floor(a_j√n). It takes at most ceil(W_ν/floor(a_j√n)) balls per row. Thus across all slabs the required number of bin-j balls is at most

√n [D_j/(H' a_j)] + O(1).

Among available radii j'=0,...,ceil(τ√n)−1, the number whose nominal side (2j'+1)/√n lies in the fixed bin [a_j,b_j) is

√n (b_j−a_j)/2 + O(1),

with uniform O(1) for each fixed bin. By strict (4) the required count is smaller for large n. Assign distinct arbitrary radii from each bin to the corresponding cells; each actual side length is at least floor(a_j√n) and the centers are valid by Section 3. This covers the whole rectangle. Unused balls are harmless, as is a center already burned by an earlier source. Consequently limsup t_n/√n≤τ. Let τ↓B(c), proving (1).

This construction uses neither a perfect tiling with all unequal squares nor a packing assumption. Different upper and lower rows in a slab may have independent horizontal grids. The only loss is controlled finite binning, integer rounding, and finitely many slab boundaries.

## 6. Closed first critical phase

Let 0<c≤2τ. In any configuration, charge weight 1 to an item s≥c and weight 1/2 to an item s<c. Total charge is ≥1: either there is a large item, or at least two small items are needed to reach sum c. Therefore all feasible measures satisfy

K(c,τ) ≤ ∫_c^{2τ} s ds/2 + (1/2)∫_0^c s ds/2
        = τ²−c²/8.                                      (5)

Equality by explicit configuration measure. Allocate every s∈[c,2τ] singly with intensity μ. For smaller items choose u uniform in (0,1) and pair

s=c√u,   t=c√(1−u).

Then s+t≥c, and each marginal has density 2s/c² on (0,c). Give this pair distribution total mass c²/8. Its item intensity is exactly twice c²/8 times the marginal, i.e. s ds/2. Singletons and pairs use all resources. Thus (5) is exact.

For c>2τ, no singleton can cover, so K(c,τ)≤τ²/2 by the item count bound. If 0<c≤√8, define τ_*=sqrt(1+c²/8). Then 2τ_*≥c, so K(c,τ_*)=1 by (5). For τ<τ_* with 2τ≥c, K<1 by (5); for τ<τ_* with 2τ<c, K≤τ²/2<1 since τ_*≤√2. This proves (2), including c=√8 at the endpoint. The formula tends 1 as c↓0, agreeing with the thin prior. For larger c no closed formula claimed.

## 7. Effective finite LP bounds

For a fixed τ and rational c,τ (or rational bracketing values), partition [0,2τ] into finitely many bins [a_j,b_j) of rational endpoints, first bin beginning at0. Each bin mass μ_j=(b_j²−a_j²)/4. Define an upper finite LP with variables w_ν≥0 for multiplicity vectors ν whose upper-rounded sum ∑ν_j b_j≥c and which are coordinatewise inclusion-minimal for that condition. They have finite cardinal bounded by floor(c/min b_j)+1. Maximize ∑ w_ν subject to ∑w_ν ν_j≤μ_j. Rounding any true feasible configuration up and removing unnecessary items proves this upper LP bounds K. Conversely, each such configuration may be realized by independent μ-normalized sizes in its bins, and intensity ≤μ, but the true covering sum may be too small. This issue vanishes with mesh away from0: discard every configuration containing a bin intersecting [0,δ], losing mass ≤μ([0,δ+mesh]); remaining entries have size≥δ and can be reduced to a minimal upper-rounded configuration with at most floor(c/δ)+1 entries. Their true sum is at least c−Δ(floor(c/δ)+1). Hence a fixed dilation λ>1 and small Δ recover sum≥c, while the dilated support lies in [0,2λτ] and resource intensity after scaling by λ² remains feasible. Thus for every τ with λτ<B(c), upper LP at τ eventually has objective <1: otherwise choose δ small enough that λ²(1−μ([0,δ+mesh]))>1, contradicting (1).

For a lower LP take bins with a_j>0, and use lower-rounded sizes a_j with capacities a_j(b_j−a_j)/2. Each underlying bin has μ mass≥ this capacity. Multiplicity vectors minimal for ∑ν_j a_j≥c again finite. A feasible LP can be realized by independently choosing actual sizes within bins, so it is a lower bound for K. Conversely Section 5 proves that for any τ>B(c) sufficiently fine lower LP with positive lower cutoff has objective >1: before normalization its demand obeys strict (4), so weights of mass >1 are feasible. Therefore upper and lower programs give strict certificates respectively at every rational τ strictly below and strictly above the unknown B(c), after refining meshes/cutoffs. Dovetail finite rational LPs and rational horizons to bracket B(c) to any prescribed accuracy; a known finite bracket is [1,1+c+1] by singleton supply or direct row cover. No claim polynomial complexity in the precision or closed formula beyond (2). The characterization is a genuinely effective continuum reduction, not a restatement of a growing graph-cover optimization.

## 8. Scope and review checklist

The only new target is ordinary strong-grid critical fence asymptotic, explicitly identified as missing after prior 2018/2021 work. Do not claim first thick-grid law, Cartesian fence result, or a liminal-burning result. Check exact discrete-to-continuous bin mass, slicing with clipped squares, strict >1 separation under dilation, minimal-config cardinality, row-and-slab integer resource counts, and pairing density. Independent cold audits requested before release. No external priority or acceptance assertion.
