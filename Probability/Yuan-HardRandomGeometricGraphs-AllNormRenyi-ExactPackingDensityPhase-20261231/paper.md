# The packing-density threshold for Rényi entropies of hard random geometric graphs in arbitrary normed spaces

## Abstract

For independently uniform vertices in a unit cube or torus, joined at distance at most r_n in any fixed finite-dimensional norm, we determine the leading Rényi entropies of every fixed order α>1, including infinity, for all shrinking-radius regimes away from the critical packing density. The threshold in the thermodynamic regime is the maximal translative packing density expressed in units of center intensity: Λ=2^d Δ(K)/|K| for norm unit ball K. Above it, every Rényi entropy has the leading coefficient 1−Λ/λ on the n log n scale, where λ=lim n r_n^d. Below it, the scale is n and the exact coefficient is a hard-core free-energy constant times α/(α−1), with factor one at infinity. In the sparse and dense regimes there are explicit equivalent formulas for every such α. At λ=Λ we obtain o(n log n) and Ω(n), without a finer critical-scale claim. A single spanning-forest grouping inequality for the full Rényi power sum is central, and the matching above-threshold construction uses balanced clique partitions supported by dense packings of separated neighborhoods. We provide a direct proof of the required general-norm canonical hard-core free-energy limit.

## 1. Setting and primary source

Fix d≥1 and a norm N on R^d with compact convex centrally symmetric unit ball K. Let v=|K|>0 denote ordinary Lebesgue volume. Let G_n be the labeled undirected simple graph on n independent uniform points in either the unit cube [0,1]^d with distance N(x−y), or the flat unit torus R^d/Z^d with quotient distance min_{z∈Z^d} N(x−y+z). Distinct labels are adjacent exactly when their distance is at most r_n>0. All radii below satisfy r_n→0. Write p_g=P(G_n=g). Use natural logarithms (divide by log 2 to obtain bits):

H_α(G_n)=(1−α)^−1 log Σ_g p_g^α for α∈(1,∞), 
H_∞(G_n)=−log max_g p_g.

Set μ_n=binom(n,2) v r_n^d. On the torus an individual edge has probability v r_n^d for all sufficiently small r_n; in the cube its probability is (1+O(r_n))v r_n^d, since all centers outside an O(r_n) boundary strip have their whole norm ball in the cube. In both geometries, conditional on any center, the probability that another point belongs to its r_n-ball is at most p=v r_n^d. Thus μ_n is asymptotic to the actual expected edge count.

Primary prior: Mingao Yuan, *Asymptotic Shannon and Rényi entropies of hard random geometric graphs*, arXiv:2612.29593v1, December 17, 2026, https://arxiv.org/pdf/2612.29593. Its Theorems 6–9 prove the shrinking-radius collision and min-entropy asymptotics for the ℓ∞ unit torus, including much finer critical-scale estimates than asserted here. Its Theorem 5 concerns fixed r. In particular the ℓ∞ threshold λ=1, dense, sparse and below/above-thermodynamic formulas for α=2,∞ are prior, as are its hard-core and spanning-forest methods. Vippathalla–Coon–Badiu arXiv:2601.10778v1 asks about variable radii in §V and studies Shannon entropy. The earlier general-norm Shannon result in Stone's repository, *Vippathalla-Coon-Badiu-Random-Geometric-Graph-Entropy-All-Fixed-Radii-Exact-Universal-Region-20261226*, shrinking.md, explicitly credits Yuan and does not claim Rényi. We address general norm geometry and all α>1, rather than first discovery of the three scales or the original Shannon formulas.

## 2. Exact statement

Let Δ(K) be the supremal density of packings of translates of K in R^d (interiors disjoint; packing density defined using large cubes and upper limits). Put

Λ=2^d Δ(K)/v.

Equivalently, as proved below, Λ is the maximal asymptotic number of centers per unit volume with pairwise norm distance at least one (or strictly greater than one). It is positive and finite. For the ℓ∞ unit ball K=[−1,1]^d, Δ(K)=1, v=2^d, and Λ=1.

For λ∈(0,Λ), let τ_K(λ) be the hard-core no-edge probability rate: if k→∞, s→0, k s^d→λ, then

−(1/k)log Z_k(s)→τ_K(λ),

where Z_k(s) is the probability that k independent uniform points in the unit cube (or torus) are pairwise at distance >s. The limit exists, is independent of the choice of cube or torus and continuous, strictly positive and finite for 0<λ<Λ. We define and prove it in §4.

Let α∈(1,∞] be fixed, and write c_α=α/(α−1) for finite α and c_∞=1. Then:

(i) If n r_n^d→0, H_α(G_n)∼c_α μ_n. This includes μ_n→0 and μ_n bounded away from both zero and infinity (the equivalence is relative, not merely an additive o(1) assertion).

(ii) If n r_n^d→λ∈(0,Λ), H_α(G_n)∼c_α τ_K(λ)n.

(iii) If n r_n^d→λ∈(Λ,∞), H_α(G_n)∼(1−Λ/λ)n log n.

(iv) If n r_n^d→∞, H_α(G_n)∼n log(1/r_n^d).

(v) If n r_n^d→Λ, H_α(G_n)/(n log n)→0 and liminf H_α(G_n)/n>0. No finer scale is asserted at criticality. In particular, for every λ∈(0,∞), the normalized n log n limit equals max(0,1−Λ/λ).

Thus every fixed Rényi order strictly above one determines the same packing threshold from its normalized leading term; for example for a Euclidean disk in d=2, Λ=2/√3, and for ℓ∞ in every d, Λ=1. (The disk example uses the classical planar circle-packing density π/(2√3), not a new packing theorem.)

## 3. Packing numbers and separated neighborhoods

Fix constants a,b>0 with a||x||_∞≤N(x)≤b||x||_∞. Let P(L) be the maximum cardinality of a subset of [0,L]^d with pairwise norm distances ≥1. It is finite by disjoint interiors of the translates of K/2 centered at these points, all lying in a cube enlarged by a fixed constant. It is at least a positive multiple of L^d for large L, by a sufficiently coarse grid. Choose a fixed g>1/a. Cubes of side M spaced by coordinate gaps g can each contain a copy of a maximal packing from [0,M]^d; centers in different cubes differ in at least one coordinate by ≥g, hence have norm distance >1. Fitting floor(L/(M+g))^d such cubes gives

liminf_{L→∞} P(L)/L^d ≥ P(M)/(M+g)^d.

Taking M→∞ along a sequence achieving the limsup proves existence of lim_{L→∞}P(L)/L^d, finite positive, denoted Λ. This equals 2^d Δ(K)/v: each center translates K/2, disjoint interiors exactly when pair distances ≥1 by central symmetry and convexity; lower density bound is attained arbitrarily closely by periodically repeating a finite packing with the same gaps g. Conversely in any packing the count of centers in a cube of side L is at most P(L); the contributions of centers within a fixed-width boundary strip to covered volume are O(L^{d−1}) by disjoint-volume bounds in the enlarged strip. Hence the maximal upper density of K/2 packings is (v/2^d)Λ. Dilations identify this density with Δ(K). The same finite-box limit holds for pair distances strictly greater than one: dilate a packing of distances ≥1 by 1+ε (fixed), obtaining asymptotic density at least Λ/(1+ε)^d, then let ε↓0; the opposite bound is immediate.

For periodic distance on [0,L)^d modulo LZ^d, packing numbers are bounded above by P(L), since periodic distance no greater than nonperiodic. Conversely pack a Euclidean-coordinate interior cube of side L−2g translated by (g,…,g). For any two centers inside this cube and any nonzero z∈Z^d, the shifted difference x−y+Lz has some coordinate of magnitude ≥2g, and hence norm >1. Thus an ordinary strict packing there is a periodic strict packing. The limiting density is again Λ.

Scaling by r identifies packing numbers in the unit domain at separation >r with those in the cube or torus of side L=1/r at separation >1. In both cases the maximal number P_r satisfies

P_r r^d→Λ. (3.1)

A robust lower construction will be useful. Fix ε>0, small enough that ε<1. Take a maximal ordinary packing with non-strict separation 1 in a cube of side (L−2g−2)/ (1+ε), slightly reducing the cube further by an arbitrarily fixed constant if needed. Dilate by 1+ε and translate to lie inside [g,L−g]^d. This gives M_r centers with separations ≥1+ε and

M_r r^d→Λ/(1+ε)^d.

There is no wrap-around problem for large L since the margin is g, and g can be chosen > (2+ε)/a throughout. At each center use a norm ball of radius η=ε/4 (or any fixed smaller radius if desired). It is inside the domain, because coordinate size ≤η/a<g. Within each such ball, any pair has distance ≤2η<1. Between distinct balls, even for the periodic metric, distance is ≥1+ε−2η>1. Return to the unit domain by scaling r. We have M_r disjoint equal-volume neighborhoods of volume c_ε r^d with c_ε=vη^d>0. Points in one neighborhood form a clique, points in distinct neighborhoods have no edges. The same construction with any desired separation 1+ε and arbitrarily large L will also give exponentially positive hard-core partition volumes at every density strictly below Λ.

## 4. Canonical hard-core free energy: elementary proof

Let L>0 and k≥0 integer. Define

Q(L,k)=1/k! ∫_{([0,L]^d)^k} 1{N(x_i−x_j)>1 for i≠j} dx_1⋯dx_k,

with Q(L,0)=1. Define Q_per(L,k) similarly using the side-L quotient torus. Use log 0=−∞. All boundaries of norm balls have Lebesgue measure zero (convex body); strict separation is the actual nonedge constraint, and no equality boundary ambiguity arises.

For λ∈(0,Λ) we prove there is a finite s(λ) such that, along every sequence L→∞ and k/L^d→λ,

L^−d log Q(L,k)→s(λ). (4.1)

Upper bound: Q(L,k)≤L^{dk}/k!, so Stirling gives limsup at most λ(1−log λ). Lower bound: fix λ_+ with λ<λ_+<Λ and choose ε>0 such that Λ/(1+ε)^d>λ_+. By §3 robust centers, for all sufficiently large L there are at least ceil(λ_+ L^d) disjoint radius-η neighborhoods with cross separation >1, each of equal volume c=vη^d. To realize k≤ceil(λ_+ L^d), choose k distinct such neighborhoods. All k! assignments of the k labels give disjoint regions of volume c^k; the factorial in Q cancels these assignments. In particular Q(L,k)≥c^k, so L^−d log Q is uniformly bounded below at these densities, and all k≤ceil(λ_+ L^d) are feasible.

Let s_+(λ) be the supremum of subsequential limit superiors of L^−d log Q(L,k) over sequences L→∞, k/L^d→λ; it is equivalently the joint upper limit with these two constraints. It is finite by the preceding bounds. Choose a sequence L_j→∞, k_j/L_j^d→λ with L_j^−d log Q(L_j,k_j)→s_+(λ). This follows from the upper-limit definition by diagonal choices in successively smaller density windows and larger L. For large j fix an auxiliary robust occupancy b_j=ceil(λ_+ L_j^d) with Q(L_j,b_j)≥c^{b_j}, and b_j>k_j.

We show that for every sequence T→∞, n/T^d→λ the lower limit of T^−d log Q(T,n) is at least s_+(λ), by tiling with finite blocks. Fix a large j and place m_T=floor(T/(L_j+g))^d disjoint copies of the side-L_j cube in [0,T]^d with coordinate gaps g as in §3. Then m_T/T^d→(L_j+g)^−d and the mean target occupancy n/m_T tends to u_j=λ(L_j+g)^d. For sufficiently large j, 0<u_j<b_j. If n≥m_T k_j, use copies of type b_j in t=floor((n−m_T k_j)/(b_j−k_j)) blocks, type k_j in all remaining blocks, and if the remainder is nonzero use one remaining block with occupancy k_j+remainder instead of k_j. This is possible for T sufficiently large since n<m_T b_j. If n<m_T k_j, use empty blocks in t=floor((m_T k_j−n)/k_j) blocks, type k_j in all remaining blocks, and when needed use one block of type k_j−remainder. Thus the exact occupancy n is attained in every sufficiently large T, with at most one exceptional block and other blocks either good type k_j or a corrective type b_j or zero. All these occupancies are feasible and their log Q values finite, including the possible exceptional block (at most b_j).

Because cross-block norm distances exceed one, the canonical Q(T,n) is at least the product of the individual block partition functions: distributing labeled particles in prescribed block occupancies gives multinomial n!/∏ k_i! disjoint label assignments; after division by n! and integration this is exactly ∏ Q(L_j,k_i). The unused domain is irrelevant. For fixed j, let T→∞. The limiting fraction of corrective blocks is θ_j=(u_j−k_j)/(b_j−k_j) if u_j≥k_j, and θ_j=(k_j−u_j)/k_j otherwise (when equality the fraction tends zero regardless of actual sign). These fractions tend zero as j→∞ since k_j/L_j^d→λ, u_j/L_j^d→λ, b_j/L_j^d→λ_+>λ. The exceptional block contributes o(T^d) in logarithm for fixed j, being from a finite list of possible occupancies. The corrective block logarithm per block volume is uniformly bounded below (robust c lower bound for b_j, zero for empty). Therefore the lower limit along the given sequence is at least

(1−θ_j) log Q(L_j,k_j)/(L_j+g)^d − O(θ_j),

where the constant is independent of large j. Let j→∞. This gives s_+(λ), proving (4.1) and s=s_+.

The function s is concave on (0,Λ). Indeed fix λ_1<λ_2 and λ=tλ_1+(1−t)λ_2 with 0<t<1. Use a common large block side M with k_1≈λ_1 M^d, k_2≈λ_2 M^d (integer rounding). Equation (4.1) applies to each. Place m_T blocks with gaps g and distribute exact n with n/T^d→λ: choose a number of blocks of type k_2 and of type k_1, plus one intermediate occupancy if needed, by the same integer division construction. For M large, λ(M+g)^d is strictly between k_1,k_2, and the intermediate occupancy is feasible by the robust packing bound at any fixed λ_+>λ_2. For fixed M and T→∞ the proportions are chosen according to the target λ(M+g)^d; as M→∞ they tend t and 1−t. The product inequality then proves s(λ)≥t s(λ_1)+(1−t)s(λ_2). A finite concave function on an open interval is continuous there.

The periodic result follows by sandwich:

Q(L−2g,k)≤Q_per(L,k)≤Q(L,k)

for L>2g, interpreting the lower ordinary cube translated to the interior of the side-L cube. The margin g prevents all possible wrapped pairs from being within norm distance one, as in §3. Since (L−2g)/L→1, both bounds give the same limit (4.1), by the already-proved arbitrary approach to density λ.

Returning to the unit cube or torus by scaling L=1/s, the exact no-edge probability is Z_k(s)=k! Q(L,k)/L^{dk} (or Q_per). Stirling and (4.1) show

τ_K(λ)=1−log λ − s(λ)/λ = lim −k^−1 log Z_k(s).

It is nonnegative and finite, and continuous on (0,Λ).

We also need strict positivity and a bound valid at the packing threshold. There is a constant c_0>0 depending only on K,d such that a norm ball of radius r/2 centered anywhere in the unit cube intersects the cube in volume at least c_0 r^d for small r. Indeed K contains a sup-norm cube of some positive radius; for each coordinate choose the sign in which there is at least one-half unit of available space in the unit domain. A small coordinate cube of side proportional to r lies both inside that inward orthant and in the norm ball. On the torus the ball volume is exactly v(r/2)^d for small r. For centers with pair distances >r, their open radius-r/2 balls are disjoint by the triangle inequality. Thus the union of their r-balls (truncated to the domain in the cube case) has volume at least c_0 k r^d for k previous mutually separated centers. Conditioning on those centers being pairwise separated, the next vertex avoids this union with probability at most 1−c_0 k r^d; if a feasible separated configuration does not exist, the probability of that event is already zero. In particular, applying 1−t≤e^−t,

Z_k(r)≤exp(−c_0 r^d k(k−1)/2). (4.2)

Hence τ_K(λ)≥c_0 λ/2>0. This establishes all required properties without any conjecture concerning the fine behavior of hard-core entropy near close packing.

## 5. A forest grouping bound for all Rényi orders

Write r=r_n and p=v r^d. Let Z_k=Z_k(r). For every graph g with k connected components choose a deterministic spanning forest F(g) of g (for instance using a fixed lexicographic edge ordering), each tree rooted at its smallest-labeled vertex. Put j=n−k, the number of forest edges. The event G_n=g implies that all forest edges are present and all roots of the k distinct components are pairwise nonadjacent. Integrate the uniform positions of nonroot vertices one at a time from leaves toward roots. With future retained positions fixed, each integrated vertex must lie in the r-ball of its parent, probability at most p. Ignoring other constraints only enlarges the region of integration. After integrating all j nonroots, the remaining roots have exactly the no-edge constraint, of probability Z_{n−j}. Therefore

p_g≤p^j Z_{n−j}. (5.1)

The same inequality holds for the probability of the union of all outcomes g with the same chosen forest F: such a graph has the same component partition as F, hence the roots and parent constraints are common. Distinct forest classes partition all labeled graphs. For α>1, within a class Σ p_g^α≤(Σ p_g)^α. The number of forests having j edges is at most binom(binom(n,2),j)≤(n²/2)^j/j!, whether or not they can occur. Consequently

S_α:=Σ_g p_g^α ≤ Σ_{j=0}^{n−1} A^j/j! · Z_{n−j}^α,     A=n² p^α/2. (5.2)

Also S_α≥Z_n^α since the empty graph is one outcome. This bound extends the prior Yuan forest estimate to general norm geometry and every real order α>1; in particular no enumeration of all possible connected subgraphs inside a forest class is necessary.

By selecting one vertex from each component we also have k≤P_r for any realizable graph. Thus j≥max(0,n−P_r), and the weaker forest bound p_g≤p^j (p<1 eventually) gives

H_∞≥max(0,n−P_r) log(1/p). (5.3)

Finally H_α≥H_∞ for every α>1, since Σ p_g^α ≤(max p_g)^{α−1}Σ p_g.

## 6. Sparse regime, exact all-order coefficients

Assume n r^d→0, so n p→0. Write μ=binom(n,2)p. For any k≤n, on the cube or torus, a sequential construction of a separated configuration has conditional avoidance probability at least 1−i p after i prior separated points, by the union bound. Hence for n p→0,

Z_n≥∏_{i=0}^{n−1}(1−i p)=exp(−μ+O(n³p²))=exp(−μ(1+O(n p))).

For the matching upper bound we use the general dependency-graph form of Suen's inequality, e.g. Janson, *New versions of Suen's correlation inequality*, Random Structures Algorithms 13 (1998), 467–483; author copy https://www2.math.uu.se/~svantejs/papers/sj121.pdf (also Janson's survey https://www2.math.uu.se/~svantejs/papers/sj126.pdf Eq. (9)). If indicators I_e have dependency graph, M=Σ E I_e, Δ=Σ_{unordered adjacent e,f}E(I_e I_f), δ=max_e Σ_{f adjacent e}E I_f, then P(Σ I_e=0)≤exp(−M+Δ e^{2δ}).

Apply to the edge indicators on k vertices. The dependency graph joins pairs of labels having a common vertex, because disjoint underlying position sets are independent. Each marginal mean is p(1+O(r)) or p exactly; for common-vertex events the joint probability ≤p² by conditioning on the common center. Thus Δ=O(k³p²), δ≤2kp, and M=(1+O(r))binom(k,2)p. Uniformly for 2≤k≤n this yields

Z_k≤exp(−(1−e_n)binom(k,2)p),     e_n=O(r+np)→0,

enlarging e_n to a nonnegative quantity if needed. The inequality also holds for k=0,1 by the convention Z_0=Z_1=1. In particular −log Z_n∼μ, a relative asymptotic even if μ→0.

For 0≤j≤n−1, binom(n−j,2)≥binom(n,2)−nj. Equation (5.1) now gives

p_g ≤ exp(−(1−e_n)μ) · (p exp((1−e_n)np))^j.

The last factor is at most one for large n (p→0,np→0), so H_∞≥(1−e_n)μ. The empty outcome gives H_∞≤−log Z_n∼μ. This proves (i) at infinity.

For α finite, (5.2) gives

S_α≤exp(−α(1−e_n)μ) · Σ_{j=0}^{n−1} (A exp(α(1−e_n)np))^j/j!
≤exp(−α(1−e_n)μ + A exp(α(1−e_n)np)).

Here A/μ=(n/(n−1))p^{α−1}→0. Together with S_α≥Z_n^α and the matching empty-event estimate, this proves log S_α=−α μ+o(μ), hence H_α∼c_α μ. No Poisson approximation in total variation is needed.

## 7. Subpacking thermodynamic regime

Suppose n r^d→λ with 0<λ<Λ. Then p~vλ/n and §4 gives −log Z_n=τ_K(λ)n+o(n). The empty outcome yields H_∞≤τ_K(λ)n+o(n) and H_α≤c_α τ_K(λ)n+o(n).

Fix δ∈(0,1) and put k_n=n−floor(δ n). For any g with j≥δ n, the forest bound p_g≤p^j gives log p_g≤−δ n log n+O(n), which is negligible on the n scale. For j<δ n the no-edge probabilities decrease in k (by dropping vertices), so (5.1) gives p_g≤Z_{k_n}. Equation (4.1) in its probability form applies because k_n r^d→(1−δ)λ, giving

−log Z_{k_n}=[(1−δ)τ_K((1−δ)λ)+o(1)]n.

Let δ↓0 and use continuity of τ_K to get the matching H_∞ lower limit.

For finite α, A=n²p^α/2=O(n^{2−α})=o(n). In (5.2), terms j≤floor(δ n) sum to at most e^A Z_{k_n}^α. For j>δ n, j!≥(j/e)^j, so A^j/j!≤(e A/j)^j. Since A/n=O(n^{1−α}), for large n these terms sum to at most exp(−c_{α,δ} n log n); here we used Z_{n−j}≤1, at most n terms, and e A / j≤C n^{1−α}/δ. They are negligible relative to Z_{k_n}^α=exp(−O(n)). It follows that

liminf H_α/n ≥ c_α (1−δ) τ_K((1−δ)λ).

Send δ↓0 to finish (ii).

## 8. Clique partitions and the superpacking and dense regimes

Assume first n r^d→λ≥Λ (finite) or n r^d→∞. Fix ε∈(0,1). By §3 choose M=M_r separated neighborhoods so that M r^d→Λ/(1+ε)^d, each of equal volume c_ε r^d, intraneighborhood edges form cliques, inter-neighborhood edges absent. For all large n, 1≤M≤n in these regimes.

Let s_1,…,s_M be balanced positive integers with sum n, each floor(n/M) or ceil(n/M). Consider every labeled graph that is the disjoint union of M cliques of those sizes (a singleton is a component of size one). Such a graph determines the unordered partition of labels into its components uniquely, including singleton components. For a fixed partition into these groups there are M! bijections of groups to the M distinct spatial neighborhoods, irrespective of whether group sizes coincide. All M! events of the prescribed label placements are disjoint: a different assignment sends at least one label into different disjoint neighborhoods. Every such event realizes the given graph and has probability (c_ε r^d)^n. Hence

p_g≥M! (c_ε r^d)^n. (8.1)

The number B of such graphs is n!/(∏ s_i! ∏_l m_l!), where m_l is the multiplicity of component size l. In particular ∏ m_l!≤M!, so B≥n!/(M!∏ s_i!). Since s_i≤2n/M and n!≥(n/e)^n,

log B≥n log M−log M!−(1+log2)n. (8.2)

This lower bound and (8.1) give

log S_α ≥ log B+α log M! + α n log(c_ε r^d)
≥ n log M+(α−1)log M! − α n log(1/r^d)−O_{ε,α}(n)
= −(α−1)n log(1/r^d)+(α−1)log M!−O_{ε,α}(n), (8.3)

using log M=log(1/r^d)+O_ε(1). Thus

H_α ≤ n log(1/r^d)−log M!+O_{ε,α}(n). (8.4)

At infinity the same bound holds directly by (8.1), without needing a graph count. All logarithms are natural; the 1+log2 constant in (8.2) means 1+log(2).

In the thermodynamic superpacking case λ>Λ, (5.3), (3.1), H_α≥H_∞ and log(1/p)=log n+O(1) show

liminf H_α/(n log n) ≥1−Λ/λ.

Meanwhile M/n→Λ/[(1+ε)^d λ], log(1/r^d)=log n+O(1) and Stirling show from (8.4)

limsup H_α/(n log n) ≤1−Λ/[(1+ε)^d λ].

Let ε↓0. This proves (iii).

If n r^d→∞, then P_r/n=O(1/(n r^d))→0 and log(1/p)=log(1/r^d)+O(1) with log(1/r^d)→∞. Equation (5.3) gives the matching lower bound (1−o(1))n log(1/r^d). Equation (8.4), dropping the nonnegative log M! term, gives upper bound n log(1/r^d)+O_{ε,α}(n). This proves (iv).

At λ=Λ, (8.4) gives limsup H_α/(n log n)≤1−(1+ε)^−d for every fixed ε>0, hence the normalized limit is zero. To see the lower positive linear bound, if a graph has j≥n/4 forest edges its probability is ≤p^{n/4}=exp(−Ω(n log n)). Otherwise its component roots number k>3n/4. By (5.1) and (4.2), p_g≤Z_k≤exp(−c n), with c>0 depending on K and the positive limit Λ. Thus max_g p_g≤exp(−c' n) for all large n and H_α≥H_∞≥c'n. This proves (v).

## 9. Scope and connections

The geometric threshold is the actual optimal translative packing density, not the volume of a single disjoint ball alone nor the numerical threshold one for all norms. A cube-tile ℓ∞ geometry gives threshold one only because its unit ball tiles and has volume 2^d. The cube/torus boundary distinction disappears in the shrinking regimes above, though it matters for some fixed-radius questions.

Yuan's exact ℓ∞ formulas (Thm 6–9) and proof ingredients are essential antecedents; in particular its Prop.35 obtains the canonical hard-core limit and its forest bounds motivate §5. Our elementary block proof and forest grouping treat arbitrary norm and real α>1; the packing construction covers non-tiling norms and gives the exact thermodynamic superpacking coefficient. The actual fine critical-scale formulas in Yuan's ℓ∞ theorem are stronger than the critical assertion here; they are not claimed for general norms. There is no claim about fixed positive r, general anisotropic connection sets not arising from a norm, α≤1, or α varying with n. For Shannon entropy see the earlier source and repository companion. Classical packing-density definitions and the Suen inequality are credited ingredients.

Related work: the December 26 general-norm Shannon extension explicitly excludes Rényi. Current and historical searches for general-norm Rényi entropy and packing thresholds identified Yuan's ℓ∞ results and the credited classical hard-core and packing methods; the general-norm Rényi scope above is distinct.
