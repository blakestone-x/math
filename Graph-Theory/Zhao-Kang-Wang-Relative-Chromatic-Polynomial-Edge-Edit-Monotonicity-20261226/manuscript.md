# Edge-local degree-linear monotonicity for relative chromatic polynomials

Research note, 26 December 2026; independently internally audited, prior solution of Fadnavis's conjecture explicitly credited.

Zhao–Kang–Wang, *A Vertex-Linear Threshold for Eventually Turán good and the Cluster Method*, arXiv:2609.25038v1 (https://arxiv.org/html/2609.25038v1), Theorem 1.4, already proves strict continuous monotonicity of P_G(q)/q^{v(G)} when q≥CΔ(G), and a derivative error O(e(G)Δ(G)/q³), thus settles Fadnavis's 2015 conjecture. The present statement is an edge-local relative refinement; it is not another priority claim for that conjecture. The point is that changing one edge admits the same order of bound as changing just one edge of the empty graph, regardless of the density or size of the common base graph.

## Theorem

Let A and B be finite simple graphs on the same vertex set, E(A)⊆E(B), with Δ(B)≤D and integer D≥1. Let h=|E(B)\E(A)|. For all real q≥1536D both chromatic polynomials are positive and
```
| d/dq log(P_B(q)/P_A(q)) − h/q² | ≤ 1152 hD/q³.
```
If h>0 this proves strict increase of P_B(q)/P_A(q) in q on this whole interval.

In particular, for any distinct nonadjacent vertices u,v of a finite simple graph A with maximum degree at most D−1, the probability that u,v have the same color in a uniformly sampled proper q-coloring is strictly decreasing at integer q≥1536D. Indeed that probability equals 1−P_{A+uv}(q)/P_A(q). It suffices more generally that both A and A+uv have maximum degree at most D.

For arbitrary spanning A,B (not necessarily nested) both of maximum degree at most D, if h=|E(A)△E(B)| and d=|E(B)|−|E(A)|, then
```
|d/dq log(P_B(q)/P_A(q)) − d/q²| ≤1152 hD/q³ .
```
Because both E(A) and E(B) may be large but h small, this statement does not follow from subtracting the two error estimates in the published global theorem. It yields edge-edit stability, in particular after rewiring equal numbers of edges.

A second consequence valid for complex z with |z|≤1/(48D): for nested A⊆B, the analytic zero-normalized logarithm of Z_B(z)/Z_A(z), where Z_G(z)=z^{v(G)}P_G(1/z) and Z_G(0)=1, satisfies
```
|Log(Z_B(z)/Z_A(z))| ≤ 8 h |z|.
```
For arbitrary A,B as above this also holds (with h symmetric difference). Its Taylor coefficients c_j obey |c_j|≤8h(48D)^{j−1}; first c_1=−d exactly. This is an explicit coefficientwise edit-local estimate.

## Proof, part 1: vertex-deletion ratios

For any finite simple graph H and subset S⊆V(H), |S|≥2, write
```
χ_H(S) = Σ_{F⊆E(H[S]), (S,F) connected} (−1)^{|F|},
w_H(S) = z^{|S|−1} χ_H(S).
```
The standard Fortuin–Kasteleyn expansion P_H(q)=Σ_{F⊆E(H)} (−1)^{|F|}q^{k(F)}, with k(F) the number of connected components including isolated vertices, follows directly by inclusion-exclusion on equal endpoint colors and polynomial identity. Decomposing each edge subset F into its nontrivial connected components gives exactly
```
Z_H(z) = Σ_{pairwise disjoint collection C of vertex subsets |S|≥2} ∏_{S∈C} w_H(S),
```
where the empty collection contributes 1. Only induced-subgraph edges matter for each w_H(S).

Whitney's classical broken-circuit theorem (or the Penrose cancellation identity) gives |χ_H(S)|≤τ(H[S]), the number of spanning trees on S. Indeed the coefficient of q in P_{H[S]} is χ_H(S), and its absolute value counts spanning trees which contain no broken circuit, a subset of all spanning trees; for disconnected H[S], both are zero. This exact estimate is also explicitly used by Zhao–Kang–Wang §4 and is not new.

Fix vertex v and integer j≥1. Then
```
Σ_{S∋v, |S|=j+1} τ(H[S]) ≤ (4D)^j
```
if Δ(H)≤D. Each tree counted on the left can be rooted at v and ordered at every vertex using one fixed labeling order on H. Encode by rooted plane tree shape with j edges (there are Catalan number C_j≤4^j possibilities) and by a choice of adjacent vertex at every directed parent-child edge (at most D choices per edge). The encoding is injective: shape and assigned labels determine the tree and S. Counting also encodings that repeat vertices only enlarges the bound.

We prove simultaneously for every graph H with maximum degree at most D, every v∈V(H), and every |z|≤1/(24D),
```
Z_H(z)≠0,      |Z_H(z)/Z_{H−v}(z)−1|≤1/2.
```
Induct on vertex number. Empty graph polynomial 1, singleton likewise. Split the polymer collections according to whether some polymer contains v. At most one can contain it, so
```
Z_H = Z_{H−v} + Σ_{S∋v, |S|≥2} w_H(S) Z_{H−S}.
```
The induction hypothesis implies Z_{H−v} and all intermediate deleted-vertex subgraphs are nonzero. Delete S\{v} one by one from H−v; every individual reverse vertex-deletion ratio has modulus at most 2. Hence |Z_{H−S}/Z_{H−v}|≤2^{|S|−1}. Together with the rooted spanning-tree count,
```
|Z_H/Z_{H−v}−1|
 ≤Σ_{j≥1}(8D|z|)^j
 ≤ (1/3)/(1−1/3)=1/2 .
```
Thus the ratio itself has modulus at least 1/2, Z_H is nonzero, and the induction closes. The estimate is valid on the closed disk (indeed all polynomials involved are analytic and nonzero there). In particular each deletion ratio has modulus between 1/2 and 3/2. All steps used elementary finite combinatorics, geometric series and a classical tree bound.

## Proof, part 2: edge additions

Let H be a finite simple graph of maximum degree at most D containing edge e=uv. Let H−e delete the edge and H/e contract its endpoints, removing any resulting parallel edge multiplicities (which do not affect proper colorings). No loops remain after removing the contracted edge in a simple graph. H/e has maximum degree at most 2D: the merged vertex has degree at most 2D−2 and all other degrees do not increase.

Let J=H−{u,v}; then (H/e)−w=J for the merged vertex w, and H−e differs from J by the two vertices u,v. By the previous lemma, on |z|≤1/(48D),
```
|Z_{H/e}/Z_J|≤3/2,
|Z_{H−e}/Z_J|≥(1/2)^2=1/4,
|Z_{H/e}/Z_{H−e}|≤6.
```
Every ratio well-defined since the degree bound 2D gives the complex disk used in part 1. Deletion-contraction of the chromatic polynomial, normalized by their respective vertex counts, gives the exact identity
```
Z_H/Z_{H−e} = 1 − z Z_{H/e}/Z_{H−e}.
```
Both Z_H and Z_{H−e} nonzero, and |z Z_{H/e}/Z_{H−e}|≤6|z|≤1/8. With the analytic branch of log defined by the power series at 1, write
```
L_e(z)=log(Z_H/Z_{H−e}) = log(1−z Z_{H/e}/Z_{H−e}).
```
It is analytic on a neighborhood of the closed disk R=1/(48D) because the ratio is analytic and the modulus of the subtracted term is uniformly <1. The elementary bound |log(1−t)|≤|t|/(1−|t|) gives
```
|L_e(z)| ≤ 6|z|/(1−6|z|) ≤ 8|z|.
```
All Z at z=0 equal 1, so L_e'(0)=−1 exactly.

For A⊆B, add the h missing edges successively to A, obtaining H_i with maximum degree always ≤D. Sum the h analytic logarithms L_{e_i}(z) of successive ratios. The resulting L(z) is the analytic logarithm of Z_B/Z_A normalized to 0 at z=0; |L(z)|≤8h|z| and L'(0)=−h. For arbitrary A,B instead go through common spanning intersection J' and subtract the logs along two paths, so bound 8h|z| and L'(0)=−d still hold. This subtraction is valid on the same common disk and h counts only edges in symmetric difference.

## Proof, part 3: coefficient and derivative bound

By Cauchy's coefficient estimate on |z|=R,
```
L(z)=−d z + Σ_{j≥2} c_j z^j,    |c_j|≤8h R^{1−j}.
```
The expression d=h for nested A⊆B. For real q≥1536D, put z=1/q, t=z/R=48D/q≤1/32. The polynomial ratios are positive: Z_H is real, continuous, nonzero on [0,R], and Z_H(0)=1. Thus L(z) is the ordinary real logarithm there. From the convergent Taylor series,
```
| L'(z)+d |
 ≤8h Σ_{j≥2} j t^{j−1}
 =8h [(1−t)^{−2}−1]
 ≤24h t.
```
The final inequality follows from ((1−t)^{−2}−1)/t=(2−t)/(1−t)^2≤3 for 0<t≤1/32, also true at zero by continuity. Since graphs have the same vertex set, P_B(q)/P_A(q)=Z_B(1/q)/Z_A(1/q). Differentiate using dz/dq=−q^{−2}:
```
| d/dq log(P_B(q)/P_A(q)) − d/q² |
 ≤ (24h/q²)⋅48D/q =1152 hD/q³ .
```
For nested graphs d=h>0, lower bound h/q²⋅(1−1152D/q)≥h/(4q²)>0. If h=0, ratio is identically 1 as claimed. Finally coloring properly on A and satisfying one extra nonedge inequality uv is counted by P_{A+uv}; hence conditional equality probability 1−ratio decreases. All claims follow.

## Scope, comparison, and priority

- Fadnavis, *A note on the shameful conjecture*, European J. Combin. 47 (2015), 115–122, doi:10.1016/j.ejc.2015.02.001, arXiv:1502.06032, conjectures degree-linear one-step normalized monotonicity. Ning–Yang arXiv:2604.13221 improved the earlier 36Δ^{3/2} to 10Δ^{3/2}.
- Zhao–Kang–Wang, arXiv:2609.25038v1, Theorem 1.4 explicitly settles this conjecture, gives strict continuous monotonicity, and global derivative error O(e(G)Δ/q³); it also uses the classical polymer representation and tree bound in §4, and its §2 develops a related graphon edge-deletion log estimate through a two-activity-system comparison. Those techniques are prior antecedents. The global h=m case is prior, and no constant improvement is asserted. The present proof instead obtains the per-edge logarithm bound through an elementary induction of vertex-deletion ratios, then contraction-deletion. It gives relative estimates for arbitrary graph edits with error proportional to edit distance instead of total edge count. This is the distinct claim.
- Conventional exact-topic searches for relative chromatic polynomial ratio edge-addition monotonicity and conditional color collision with maximum-degree threshold on 26 Dec 2026 recovered deletion-contraction identities and the credited global source, not an explicit equivalent relative derivative theorem. This is provisional, not comprehensive priority certification.
- No assumption of connectedness, regularity, induced subgraph inclusion, planarity, or bounded vertex count. No claim that threshold 1536 is optimal, that exact monotonicity holds at small q, or that this solves a currently open named conjecture after the credited Zhao–Kang–Wang paper.
