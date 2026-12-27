# Exact extremal pseudosimilarity depth: n−7 for every n≥8, with connected asymmetric graphs throughout

Two independent internal mathematical/source audits passed; priority provisional. No publication, first-priority or formal-verification claim.

## Source and precise scope

Sergey Ivanov, *Graphs with Long Pseudosimilarity Chains under Consecutive Vertex Deletions*, arXiv:2609.00394, current unversioned abstract https://arxiv.org/abs/2609.00394 (only v1, submitted 31 August 2026), direct full PDF https://arxiv.org/pdf/2609.00394, §2 Definition 2.1; §8 printed p8 Problem 8.1 asks whether some absolute constant deficit C is possible in infinitely many graphs, and whether the same can hold with connected asymmetric starting graphs and every intermediate graph asymmetric. His universal upper bound (1), Appendix A.1, is PS(n)≤n−7 since eight is the smallest graph admitting a pseudosimilar pair. His Theorems 5.4 and 6.1 prove square-root deficit all sufficiently large n and polylogarithmic deficit on an infinite family respectively using one/two/many cyclic clocks, not constant deficit. He explicitly credits earlier pseudosimilarity work of Harary–Palmer, Kimble–Schwenk–Stockmeyer, Godsil–Kocay and Lauri; we credit these and especially Ivanov's own sliding-gap ambient automorphism lemma as essential prior. The new mechanism is to put edges **inside** the active cyclic orbit. They make a residual path whose orientation is certified by a fixed six-vertex clock. This avoids needing distinct clock signatures for each of arbitrarily many moving vertices. The construction attains the prior universal upper bound, resolves both questions in Problem 8.1, and improves infinite-order existence to exact every order n≥8. We do not claim the bounded-degree, planar, tree or regular classification of Problem 8.2 or structural necessity of Problem 8.3.

Exact live repository search for arXiv ID, title terms and Ivanov+pseudosimilarity returned no matching results. Related source Ivanov's deck-overlap constructions not this parameter. Direct latest source unchanged v1; targeted external searches for title/Problem8.1/constant deficit and specialist indexed WRS, AIProofWatch, LTS, Luminary, certXiv, aiXiv and Hexagon found the original paper and adjacent reconstruction work, not a matching constant-deficit result. Coverage not exhaustive; independent late-priority check required. No claim of new sliding-gap lemma or first pseudosimilarity construction.

## 1. Statement

For a finite simple undirected graph G, vertices u≠v are pseudosimilar if G−u≅G−v but no automorphism sends u to v. An active deletion removes a vertex with a pseudosimilar mate in the graph then present. Let psd(G) be the maximum number of consecutive active deletions from G, and PS(n)=max psd(G) over all n-vertex graphs. This is exactly source Definition 2.1; merely deleting unrelated vertices while preserving a pair does not count.

**Theorem.** For every n≥8,
PS(n)=n−7.
There is an explicit connected asymmetric n-vertex graph G possessing n−7 consecutive active deletions, with every intermediate graph through and including the final seven-vertex graph connected and asymmetric. For n≤7 the depth is zero by the classical minimum order for pseudosimilarity (source bound), so the extremal function is max(0,n−7) for all n≥1.

Construction uses O(n) edges and a fixed auxiliary graph with six vertices. It does not merely attain 1−o(1) normalized depth or O(1) deficit with a nonoptimal constant. It attains the exact extremal upper bound.

## 2. Ambient graph with a six-vertex orientation clock

Write indices of a,b vertices modulo 3. Take six distinct vertices a_0,a_1,a_2,b_0,b_1,b_2. The a-vertices induce K3; the b-vertices are independent; add only the three matching edges a_i b_i between those two triples. This fixed clock is a triangle with one pendant leaf at each vertex before adding the active orbit.

Take L≥6 divisible by 3, and distinct additional vertices x_0,...,x_{L−1} forming an undirected simple cycle in cyclic order. For each j attach x_j to exactly two clock vertices:
    x_j a_{j mod 3},   x_j b_{j+1 mod 3}.             (1)
No other edges. Denote the ambient graph H_L. These two clock neighbors are nonadjacent, since clock matching uses identical residue and j+1 differs modulo3. All vertices/edges are simple, and L≥6 ensures an ordinary simple cycle (no loops or repeated edges). Clock rotation a_i→a_{i+1}, b_i→b_{i+1}, simultaneous with x_j→x_{j+1 mod L}, is an automorphism ρ of H_L. Divisibility L by 3 ensures consistency at wraparound.

For integers 1≤s≤L−1 let G_s=H_L−{x_0,...,x_{s−1}}. Surviving active vertices are x_s,...,x_{L−1} and induce precisely a path, allowing singleton. The six clock vertices are untouched. Every G_s is connected: A triangle connected, each B attached to A, and each surviving X attached to A. We next prove every G_s asymmetric, including L−s=1. This is the substantive new ingredient.

## 3. Asymmetry of every residual path graph

The only triangle of G_s is A={a_0,a_1,a_2}. In the clock itself B independent and each b has only one A-neighbor. No triangle includes any X vertex: its two clock neighbors are nonadjacent; consecutive X vertices have disjoint sets of clock neighbors because consecutive residues differ modulo3; and the induced X path contains no triangle. Also B_i's other neighbors all lie in X at residue i−1, separated by spatial distance at least3, hence not adjacent; this is consistent with the preceding observations. Therefore every automorphism preserves A setwise.

Each vertex outside A has exactly one A-neighbor. Call that neighbor its intrinsic color (identify color i with a_i). Every automorphism induces some permutation π of the three A vertices and sends colors according to π. Outside vertices b_i and x_j have colors i and j mod3 respectively.

Now define W intrinsically to be the set of vertices outside A that have neighbors outside A of at least two DISTINCT colors. Because A is invariant, W is invariant under every automorphism. Compute W exactly:
- For b_i, the neighbors outside A are precisely surviving x_j with j≡i−1 mod3, all one color (possibly no neighbors), so b_i is not in W.
- For every x_j with j>s, its previous path neighbor x_{j−1} and its B-neighbor b_{j+1} lie outside A and have distinct colors j−1 and j+1 modulo3. Hence x_j∈W.
- For x_s, there is no previous path neighbor in the graph. Its B-neighbor b_{s+1}, and its next path neighbor x_{s+1} if present, both have color s+1 modulo3. Thus x_s is not in W.

Consequently W={x_{s+1},...,x_{L−1}}, including W empty when surviving path length1. The invariant complement outside A,
    Y=V(G_s)−A−W={b_0,b_1,b_2,x_s},
induces exactly one edge, namely x_s b_{s+1 mod3}. Within Y exactly one color occurs twice: s mod3, at b_s and x_s; the other two colors occur once. Thus every automorphism must fix that repeated color (the permutation π fixes s mod3). The two endpoints of the unique edge of G_s[Y] have different colors: repeated color for x_s, nonrepeated color for b_{s+1}. Since the edge is invariant and repeated color fixed, its endpoints cannot be interchanged. Therefore x_s itself is fixed by every automorphism.

It follows immediately that the full X set W∪{x_s} is invariant and its induced path is fixed pointwise, because an automorphism of a finite path fixing one endpoint fixes every successive vertex by graph distance from that endpoint. This even covers the singleton path. (There is no need for a separate reflection case, though repeated shifted spokes also obstruct it.)

The remaining B triple is invariant, and a_i-b_i matching forces its permutation to be the same π as on A. Since the fixed vertex x_s has a unique A-neighbor a_s and unique B-neighbor b_{s+1}, π fixes two different residues, hence all three. Every clock vertex is fixed. Thus every automorphism of every G_s is the identity.

This intrinsic-color proof does not depend on clock vertex degrees (which may drop late in the chain), distinguishing large-degree vertices, or uniqueness of repeated adjacency signatures. It proves the two-vertex path (last active deletion) and the one-vertex path (terminal graph) just as well as long paths.

## 4. Active deletions and exact size

For 1≤s≤L−2, there are at least two surviving X vertices, so x_s and x_{L−1} are distinct. Compare their cards:
G_s−x_s = H_L−{x_0,...,x_s},
G_s−x_{L−1}=H_L−{x_{L−1},x_0,...,x_{s−1}}.
Ambient rotation ρ maps the removed set of the second precisely to that of the first, so induces an isomorphism between these cards. This is the source sliding-gap lemma instantiated, with new internal cycle permitted. Since G_s is asymmetric by §3, these distinct vertices cannot be automorphism-equivalent. They are therefore pseudosimilar in the exact source sense. In particular deleting x_s is active. After the deletion the graph is exactly G_{s+1}, and the same proof applies until the last deletion s=L−2. At that step the X path has two vertices; their cards each leave one vertex, remain isomorphic by the same rotation, and the two vertices of G_{L−2} are still pseudosimilar. The terminal G_{L−1} has seven vertices and is asymmetric and connected.

To realize any n≥8, put k=n−6≥2. Choose any L≥6 divisible by3 with L>k (e.g. smallest such multiple; for k=2 choose L=6). Set s=L−k, which satisfies 1≤s≤L−2. Starting G_s has 6+k=n vertices. The chain deletes x_s,...,x_{L−2}, exactly L−1−s=k−1=n−7 vertices, all active. Each intermediate G_i and final G_{L−1} connected and asymmetric. The source Appendix A.1 upper bound PS(n)≤n−7 is based on the classical fact that the smallest graph containing a pseudosimilar pair has order8: just before the last active deletion, at least eight vertices must remain, so at most n−7 deletions. Our construction meets equality. For n≤7 no active deletion can occur.

The graph edge count starts with six clock edges and, for k surviving X vertices, k−1 internal path edges plus exactly 2k attachment edges, a total 3k+5=3n−13. This is linear size even though the A/B degrees can grow with n. The result is for all simple graphs and connected asymmetric subclass, not the bounded-degree subclass. In particular no hidden isolated padding or universal vertices are added to achieve every n.

## 5. Exact finite diagnostic and independent small-order upper verification

A standalone JS checker in companion note
checker.js
contains two independent finite sanity verifications. It constructs the residual graph directly (clock + path) for each k=1,...,30, computes color refinement and exhaustively enumerates all color-preserving adjacency-preserving bijections, confirming exactly one automorphism in each case. It also generates one representative of every simple unlabeled graph of order0,...,7 by inductively adding a vertex with every possible neighborhood and deduplicating via exact degree-block permutation canonical forms. For each graph it compares canonical vertex-deleted graphs and marked-root canonical forms to detect pseudosimilar pairs. Counts by order 0,...,7 are 1,1,2,4,11,34,156,1044, matching classical enumeration; NO pseudosimilar pair appears at any order≤7. This independently checks the source's upper-bound prerequisite in all finite small cases. The canonical key includes root flag and degree group sizes, so equality means exactly isomorphism respecting the marked vertex when present. Numeric adjacency encoding uses ≤21 bits here, exactly represented. The order-k automorphism checker uses explicit booleans, not a lossy numeric graph key, even for larger n. The analytic proof above establishes all sizes without relying on finite checks; the classical order-eight prior remains credited.

No public edits or claim of Lean formalization. Two independent cold mathematical audits and separate exact checker replays passed; specialist priority remains provisional.