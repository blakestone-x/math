# A polynomially long chain in the normalized tree homomorphism-domination poset

Companion to the exponential-width result. The primary problem direction is Behague–Crudele–Noel–Simbaqueba, *Sidorenko-Type Inequalities for Pairs of Trees*, arXiv:2305.16542v2 §8 lines1030–1031, asks for asymptotic estimates of height and width. This theorem gives a constructive superlinear height lower, not sharp height asymptotics.

**Theorem.** Let H_n be the largest chain size in the normalized homomorphism-domination poset of n-vertex trees. Then
H_n ≥ (sqrt(2)/3−o(1)) n^(3/2).
All trees in the chain have radius at most two; no general upper beyond trivial number of trees is claimed.

**Monotonicity.** For d≥2 and nonincreasing nonnegative integer vector λ=(λ_1,…,λ_d), form radius-two tree T_λ with central vertex, d branch neighbors, and λ_i private leaf neighbors at branch i. Its order is 1+d+Σ λ_i. For any finite simple host graph G and vertex v write
M_k(v)=Σ_{w∼v} deg_G(w)^k.
Counting homomorphisms conditioned on center v gives
hom(T_λ,G)=Σ_v ∏_{i=1}^d M_(λ_i)(v).
For v isolated all these moments are zero; otherwise every neighbor has positive degree, so the moments are positive and log-convex by Cauchy–Schwarz, M_k²≤M_(k−1)M_(k+1) for k≥1. In particular for a≥b≥1,
M_(a+1) M_(b−1)≥M_a M_b
by monotone consecutive ratios. Thus replacing λ_i by λ_i+1 and λ_j by λ_j−1 whenever λ_i≥λ_j≥1 preserves or increases the count on every finite host. Since order and edge number fixed this is normalized domination. It is strict on host P4: at vertex v with two neighbors of degrees 1 and 2, moment log-convexity is strict by strict Cauchy–Schwarz; all other factors positive. Therefore every such unit transfer increases domination strictly (hence gives nonisomorphic trees).

This is a direct homomorphism version of majorization for radius-two branch vectors. BCNS §6.2 Lemma6.3 credits Leontovich's general necessary degree-sequence majorization (not a sufficient condition for general trees). Integer partition dominance chain length has been studied by Brylawski and Early; the following explicit restricted-length chain requires no asymptotic theorem from that literature.

**Chain construction.** Take d maximal with 1+d+d(d+1)/2≤n. Let leftover r=n−[1+d+d(d+1)/2]≥0, and start λ=(d+r,d−1,d−2,…,1). Drain row j from j=d down to j=2. For each of its initial d−j+1 units, route that unit left from position j to j−1, then j−1 to j−2, and so on until position 1; each is a separate allowed unit transfer. At the beginning of every unit shipment, intermediate positions 2,…,j−1 still equal their original staircase values, position1 only increased, while later positions j+1,…,d are zero. During shipment an intermediate position is increased by one only, then restored when it passes the unit further left. Its predecessor originally exceeds it by one (position1 possibly more), so nonincreasingness never fails. The original donor remains nonnegative and at least as large as the later zero positions. At every move receiver value before the move is ≥ donor value, since the vector remains ordered. Thus all comparisons are strict by the preceding argument.

Number of transfers:
Σ_{j=2}^d (j−1)(d−j+1) = Σ_{i=1}^{d−1} i(d−i)=d(d²−1)/6.
Add one for the initial tree. Since d=sqrt(2n)+O(1), the lower bound follows with coefficient sqrt(2)/3. The strict homomorphism inequality certifies all unlabeled trees distinct; no separate uniqueness of the designated center is required.

**Prior and scope.** BCNS arXiv:2305.16542v2 §8 and §6.2 checked; classical moments/log-convexity/majorization arguments credited, as is integer partition dominance chain literature (Brylawski DOI10.1016/0012-365X(73)90094-0; Early, Chain lengths in the dominance lattice, 2013). Targeted search for height of this specific normalized homomorphism-domination poset and radius-two chain found no matching result; novelty provisional. No claim H_n=Θ(n^(3/2)), because comparable trees may share degree sequences and the general necessary degree-majorization alone does not bound length of those portions of a chain. Independent internal cold proof audit passed.