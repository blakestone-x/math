# The DP color function need not be eventually polynomial: a 13-vertex counterexample

Dec22. **Complete negative resolution (internally audited)** of Kaul and Mudrock's Question 7 in *On the chromatic polynomial and counting DP-colorings of graphs*, Advances in Applied Mathematics 123 (2021), 102131, and restated as Question 2 in Kaul–Mudrock–Sharma–Ullyot, *The DP Color Function of Bipartite Graphs*, arXiv:2608.02335v1, https://arxiv.org/html/2608.02335v1 (August 2026). This is the main general eventual-polynomial question, distinct from the already-established bipartite case and the separate threshold question solved negatively in the [companion threshold theorem](bipartite-threshold.md).

**Theorem.** There exists a finite simple graph G on 13 vertices for which the DP color function has two different eventual polynomials, one on even q and one on odd q. In particular P_DP(G,q) is not eventually polynomial. More precisely take the 1-skeleton of the antipodal quotient of the barycentric subdivision of the octahedron boundary (a flag triangulation of RP²). For all sufficiently large integers q, its DP color function equals P(q,0) for even q and P(q,1) for odd q, with explicit integer polynomials of degree 13 below. Their difference is 33 q^9+O(q^8), nonzero. This proof applies to all permutation-matching covers, not a signed/translation-only minimization.

## 1. Explicit graph and topology

Let e_1,e_2,e_3 be coordinate unit vectors. The octahedron boundary's nonempty faces are sets S of signed coordinate vertices {±e_i}, with no opposite pair and at most one representative per coordinate index. Face ranks |S|=1,2,3 have 6,12,8 faces respectively. Its barycentric subdivision has vertices these 26 faces and simplices the chains of inclusions. Antipodal map S→−S is free and acts simplicially. Define G vertices [S]={S,−S}, 13 total, and adjacency iff some representatives of the two distinct orbits are comparable by strict inclusion.

Each edge of G lifts uniquely to a comparability edge starting with either specified representative. Indeed one face cannot be comparable to both a nonempty T and −T: containment of both in it would contain opposite vertices, being contained in both would mean empty, and mixed comparability also impossible. Thus the original comparability graph is a two-sheet graph cover of G. A triangle in G lifts to three steps from S to either S or −S. There cannot be a path of length ≤3 from S to −S in the original graph. Length1 impossible because S,−S disjoint and equally sized; length2 would force a common nonempty subface, common overface containing opposites, or inclusion of one in the other. For length3 S–A–B–(−S), if A,B both lie below their end faces they are disjoint and not comparable; if both lie above, comparability would imply one contains both S and −S; if mixed, comparability forces a larger face to contain a nonempty opposite pair (e.g. A⊂S, B⊃−S, A⊂B implies A and −A⊂B; B⊂A impossible). These exhaust cases.

Hence every triangle lifts closed and is the chain simplex of the barycentric subdivision (pairwise comparable faces form a chain). Conversely each such chain projects to a triangle. Thus the triangle-filled graph complex K is exactly the simplicial antipodal quotient of the barycentric octahedral sphere, homeomorphic to RP². The antipodal sphere double covering is its universal cover (S² simply connected), so π1(K)≅Z/2. The shortest noncontractible graph cycle has length four: lengths≤3 are contractible by the lifting argument, whereas
 \[
 \{e_1\}\to\{e_1,e_2\}\to\{e_2\}\to\{-e_1,e_2\}\to\{-e_1\}
 \]
 projects to a simple four-cycle, and its lift ends at opposite vertex, hence represents the nontrivial class. Every noncontractible four-cycle is chordless (a chord would split it into two filled triangles, making it contractible).

For exact reproducibility, represent S by vector in {-1,0,1}³ and pick the representative whose first nonzero coordinate is +1. The adjacency test is ordinary inclusion of support with signed coordinates, either between selected representatives or after negating one. Define s_e∈{0,1}: s_e=0 if selected reps themselves comparable, 1 if one must be negated. This is the double-cover transition sign and records the mod-2 homotopy class of any closed path. An independent exact checker enumerates n=13, m=36, 24 triangles (all sign sum0), 75 simple unoriented four-cycles, exactly 33 noncontractible (sign sum1), all chordless. Topology proof, not enumeration, establishes π1 and shortest essential parity.

## 2. Full covers and triangle-defect repair

A full q-fold DP cover can be represented by a bijection π_e∈S_q for each oriented edge e (reverse π_e^{-1}), matching colors at its endpoints. Changing the color labels independently at each vertex does not change its numbers of proper or anti-colorings. Choose a spanning tree T and re-label successively so that all its edge bijections are identity. Non-tree oriented edge permutations form the images of free generators g_e of the graph's fundamental group (based paths along the spanning tree). Imposing each triangle loop as a relation presents π1(K)=Z/2. This is the usual attaching-2-cell presentation of a CW complex; a triangle relator under the gauge is exactly the corresponding product of edge permutations, with possible conjugation depending on basepoint.

Let σ_f be each triangle's holonomy, and define defect Δ=Σ_f(q−Fix(σ_f)). A full cover is triangle-flat iff Δ=0, i.e. all triangle holonomies identity. We prove a **repair lemma**: for this fixed finite graph there is C<∞ independent of q and cover, so any full cover can be replaced by a triangle-flat full cover whose total changed edge-matching entries is ≤CΔ (in the fixed gauge).

Proof. In the finite presentation fix a word w representing the nontrivial group element, and let ε_e∈{0,1} be the class of each free generator. In the free group, words g_e w^{−ε_e} and w² belong to the normal closure of the finitely many triangle relators. By definition of normal closure each is a finite product of conjugates of a triangle relator or its inverse; fix such expressions once for this graph. No bound depending on q is needed, and the lengths are finite constants.

Use the unnormalized Hamming distance d(σ,τ)=#{a:σ(a)≠τ(a)} in S_q. It is bi-invariant, invariant under conjugation, and d(product of permutations,id)≤sum of individual distances, by triangle inequality and bi-invariance. Inverses have same distance to identity. Let ρ be the map from free group to S_q defined by the gauged permutations, and σ=ρ(w). Every triangle relation image has Hamming distance ≤Δ from identity; hence the fixed normal-closure expressions give d(ρ(g_e),σ^{ε_e})≤C_eΔ and d(σ²,id)≤C_0Δ. 

Replace σ by an involution τ by leaving its cycles of lengths1,2 unchanged and fixing each label within every cycle of length≥3. The number of labels changed equals exactly d(σ²,id), since a σ-cycle's points are fixed by σ² iff its length divides2. Thus d(σ,τ)≤C_0Δ. Define repaired permutations π'_e=τ^{ε_e} on non-tree edges, identity on T, with inverse for reverse edge. This factors through π1(K) and so is triangle-flat. Each distance d(π_e,π'_e)≤(C_e+C_0)Δ, and their sum gives required fixed C. This repairs an arbitrary near-flat *or far-from-flat* cover without any assumption on small normalized defect. QED.

## 3. For all large q, every minimizer must be triangle-flat

For A⊂E(G), let F_H(A) be the number of transversals (one color per vertex) satisfying each edge matching in A, with no restriction on other edges. Standard inclusion-exclusion:
 \[
 P_{DP}(G,H)=\sum_{A\subseteq E(G)}(-1)^{|A|}F_H(A).
 \]
 For any forest A, F_H(A)=q^{c(A)}, c(A) components including isolates, independent of full cover. If A is exactly a triangle's three edges, with other vertices isolated, F_H(A)=Fix(σ_f) q^{n−3}. Rank r(A)=n−c(A). The only cyclic edge sets of rank≤2 in a simple graph are exactly triangles with isolates.

If H,H' are compared on labelled fibers and their edge distances are d_e, the absolute anti-count difference for any A is at most
 \[
 2\left(\sum_{e∈A} d_e\right)q^{c(A)-1}.
 \]
 To see this, a transversal present under H but not H' violates at least one new matching, while satisfying that edge under H. For such an edge e there are at most d_e choices of its old tail color that make the two matching images different. Once this tail color is fixed, at most one anti-assignment of its connected A-component exists, by propagation along a spanning tree; every other A-component has at most q choices. Union bound sums over e. The same for H' but not H (Hamming distance symmetric) gives displayed inequality. No dependence on rank of local cycles or cover structure.

Let H' be the repaired cover. Triangle terms have negative sign and improve by Δ q^{n−3}, so their contribution to P_DP(G,H)−P_DP(G,H') is exactly +Δ q^{n−3}. Forest terms unchanged. Every other cyclic A has rank≥3 and hence c(A)−1≤n−4, giving total possible negative remainder ≤KΔ q^{n−4} with K=2C·2^{|E(G)|} fixed, by previous estimate. Therefore
 \[
 P_{DP}(G,H)-P_{DP}(G,H')\ge \Delta q^{n−4}(q-K).
 \]
 For q>K any nonflat cover is strictly worse. Full covers suffice for the overall minimum since partial matching can be extended to perfect matching on every edge without increasing proper count. Thus all full minimizers are triangle-flat for all sufficiently large q. This quantitative repair is the main optimality step, not merely a formal comparison of a few signed covers.

## 4. Among flat covers, parity of q determines the optimal holonomy

For a flat cover the gauged free group action factors through π1(K)=Z/2. Thus π_e is identity or a common involution τ according to ε_e; conversely every involution gives such a cover. Let f=Fix τ. The possible f are exactly integers 0≤f≤q with f≡q mod2.

For a spanning edge set A, define j(A) as number of its connected components containing a noncontractible loop in K. Each such component has exactly f anti-assignments (a color at root must be fixed by τ); all other components have q choices. This follows by tree propagation: a root color extends iff every holonomy of the component fixes it, and the subgroup of Z/2 generated by its loops is either trivial or entire Z2. Hence the proper-count polynomial is exactly
 \[
 P(q,f)=\sum_{A⊂E(G)}(-1)^{|A|}q^{c(A)-j(A)}f^{j(A)}.
 \]
 Dependence on f occurs only when A contains an essential simple cycle (any closed loop is a product of simple cycles after conjugating, so if every simple cycle is contractible all loops are trivial). Minimum essential length is4. Thus no rank≤2 terms depend on f. If rank3 and j>0, an essential cycle lies in a connected component of at least4 vertices, forcing exactly4 vertices and isolates elsewhere. The essential 4-cycle is chordless, so A consists of its four edges and isolates. Its sign is positive; total rank3 f-dependent term is t f q^{n−4}, where t>0 counts essential 4-cycles (t=33).

Choose f0=0 for even q and f0=1 for odd q. For every term with j≥1 and rank≥4, and any f0≤f≤q, the absolute change satisfies
 \[
 q^{c-j}|f^j-f_0^j|\le j(f-f_0)q^{c-1}\le j(f-f_0)q^{n−5},
 \]
 by factorization, including f0=0. Thus
 \[
 P(q,f)-P(q,f_0)\ge(f-f_0)q^{n−5}(t q-K')
 \]
 with some fixed K' (sum of relevant j). For large q this is strictly positive if f>f0. Combined with previous section, the DP color function equals P(q,0) eventually on even q and P(q,1) eventually on odd q. Their difference is t q^{n−4}+O(q^{n−5}) with t=33 and n=13. Distinct polynomials on infinitely many q of each parity cannot equal one polynomial eventually (any such polynomial agreeing on all large even q must equal P(q,0), then cannot agree on all large odd q). QED.

## 5. Exact polynomial check (optional explicit values)

Compute both flat polynomials by involution orbits, without enumerating all 2^36 edge sets. The double-cover signs s_e of Section1 determine the same flat action up to switching. If a set B of vertices is colored within one specified transposition orbit, there are W(B)=2^{c(G[B])} proper assignments when the binary equations x_v=x_u+s_e+1 mod2 on induced edges are consistent, and zero otherwise. A breadth-first propagation computes W(B). Define a_k(X) as sum over all partitions of X into k nonempty unordered blocks of ∏W(block). Recurrence a_0(∅)=1, a_k(X)=Σ_{B⊂X, smallest vertex of X∈B} W(B) a_{k−1}(X\B). If f=0 and q even, assign distinct transposition orbits to blocks: P(q,0)=Σ_k a_k(V)(q/2)_k. If f=1 and q odd, select independent subset I for the lone fixed color, then assign orbits to the rest: P(q,1)=Σ_I independent Σ_k a_k(V\I)((q−1)/2)_k. Here (t)_k falling factorial. These formulas apply to every relevant parity q and give polynomial expressions identically, so exact rational conversion is valid.

Exact checker has n=13, 8192 subsets, 129 independent subsets including empty. Falling factorial coefficient arrays k=0,…,13:
 even [0,0,0,1183472,114155616,1286442848,3984402880,4851625472,2781645824,826079232,132528128,11423744,491520,8192].
 odd [0,0,62208,33890632,1032421808,6327638144,13191369664,12046761088,5521848320,1366719488,188127232,14213120,544768,8192].
Convert exactly to coefficients of q^0,…,q^13 (all integers):
 P_even [0,2223440,-7147644,10624674,-9697322,6075769,-2761713,936092,-238756,45504,-6318,606,-36,1].
 P_odd [-1391094,5992737,-11684987,13816682,-11146459,6516856,-2851886,948053,-239692,45537,-6318,606,-36,1].
Thus P_odd−P_even=33 q^9−936 q^8+11961 q^7−90173 q^6+441087 q^5−1449137 q^4+3192008 q^3−4537343 q²+3769297 q−1391094. These exact checks corroborate but do not replace the topology and asymptotic optimization arguments.

## Prior and limitations
The primary 2026 bipartite paper explicitly leaves the general Question 2 open; targeted December22 searches for DP color function eventually polynomial, parity, projective-plane triangulations, involution covers, and recent counterexamples found no subsuming proof. Known dual (maximum DP-color function) counterexample parity of K4 is a different quantity. Standard triangle-presentation topology, Hamming metric, and inclusion-exclusion are credited. The new contribution is the repair argument prioritizing all shortest odd triangle relations, combined with a finite torsion group and even essential girth that forces parity. This is a complete negative answer to the original ordinary minimum DP eventual-polynomial question, subject to external review. Independent cold audits reconstructed the graph topology, triangle-relator repair, strict asymptotic comparison of all covers, and parity minimization. Three independent exact enumerations agreed on the graph data and both integer polynomials. No exhaustive novelty, formal verification, external peer-review or smallest-counterexample claim.
## 6. Reproducible graph and an explicit sufficient threshold

The attached [graph-check.js](graph-check.js) checks 13 vertices, 36 edges, 24 triangles, 75 four-cycles and 33 essential four-cycles; [polynomial-check.js](polynomial-check.js) independently evaluates the two polynomials by the subset partition recurrence. Run each with Node.js. We also give an optional exact free-group presentation checker [presentation-check.js](presentation-check.js), not needed for the conceptual proof: it takes the lexicographically indexed signed-face quotient, a deterministic breadth-first tree, and the 24 triangle words in the 24 non-tree edge generators. It repeatedly eliminates a generator occurring exactly once in a chosen relator, substituting the solved word into every remaining relator and every original edge word. Free cancellation only removes inverse pairs. The reduced presentation is one generator g22 with sole relator g22⁻². This independently certifies C2, without relying on a drawing or numerical search.

For the approximate-permutation repair, initialize each relator's Hamming error coefficient by 1 and each original edge-word error by zero, in units of Δ. If a relator of cost c contains a generator once, solving for that generator gives Hamming error at most cΔ; each substitution into a word adds c times its number of occurrences to that word's bound, by bi-invariance and triangle inequality. The exact replay leaves g22⁻² of cost 24 and the original edge-word discrepancies from powers of g22 whose total, after replacing g22 by an involution, is at most 334Δ. Tree-edge repairs cost zero. Thus C=334 is a certified bound in Section 2. Taking K=2C·2³⁶=45,904,610,459,648 in Section 3 and K'≤13·2³⁶ in Section 4, the stated two polynomials apply for every integer q≥45,904,610,459,649. This bound is deliberately conservative, not an optimal onset. The explicit finite presentation replay and exact coefficient checks require only integer arithmetic.

**Prior distinction.** [Mudrock–Sharbel, arXiv:2407.04807](https://arxiv.org/abs/2407.04807) proved nonpolynomial behavior for the *dual maximum* DP color function, related to Zaslavsky's signed chromatic polynomials. This theorem concerns the ordinary *minimum* DP color function, as in Question 7 of [Kaul–Mudrock arXiv:1904.07697v3](https://arxiv.org/abs/1904.07697) and Question 2 of [Kaul–Mudrock–Sharma–Ullyot arXiv:2608.02335v1](https://arxiv.org/html/2608.02335v1). The new point is rigorous optimality over arbitrary permutation covers via triangle-defect repair, not the known period-two behavior of signed chromatic counts. Primary-source and targeted prior-art checks on 22 December 2026 found no subsuming ordinary minimum solution; priority remains subject to wider review.
