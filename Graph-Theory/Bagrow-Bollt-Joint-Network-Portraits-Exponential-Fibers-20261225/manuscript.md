# Joint vertex and edge portraits are maximally non-injective for dense graphs

## Theorem answering a published network-isomorphism conjecture

**Verification status (25 December 2026): two internal mathematical audits have passed.** This is an internally audited mathematical manuscript, not independently human-reviewed, peer-reviewed, or Lean-formalized. The original mathematical source was frozen as 15560 bytes, SHA256 `de01d9359312d1db401fd4f236bb090ca346ec7660cb4f1ac05356a54bcaabca`; this version changes verification wording only.

Source: James P. Bagrow, Erik M. Bollt, Joseph D. Skufca and Daniel ben-Avraham, *Portraits of complex networks*, EPL **81** (2008), 68004, DOI [10.1209/0295-5075/81/68004](https://doi.org/10.1209/0295-5075/81/68004), [arXiv:cond-mat/0703470](https://arxiv.org/abs/cond-mat/0703470). The [author-hosted final version](https://www.bagrow.com/pdf/PortraitsNetworks_EPL_final.pdf), pp. 5–6, defines the edge portrait using the **arithmetic mean of the shortest-path distances from a root vertex to the two endpoints of an edge**, not the minimum distance to an edge, and explicitly conjectures that the original vertex and edge matrices together uniquely identify graphs. It gives the dodecahedral and Desargues graphs as a collision for the vertex portrait alone, while noting their distinct edge matrices.

We disprove the joint conjecture and quantify the extent of the failure. For connected simple undirected graphs on n vertices, the joint portrait has an isomorphism fiber of size

    2^{binom(n,2) - O(n log n)}.

In fact almost every labeled uniform random graph belongs to a fiber of at least this size (where size counts nonisomorphic graphs). This is optimal at leading quadratic exponential order. Almost all the original random-graph entropy is lost even if the complete **labeled root-by-root** vectors rather than the portraits are retained. Furthermore, we exhibit an explicit single-portrait class of dense regular graphs with at least 2^{n²/16}/n! nonisomorphic members when n is divisible by four. Within that class are sequences of graphs that stay a positive cut distance apart. Thus collisions do not merely reflect relabeling or tiny graph perturbations.

These are deterministic and probabilistic statements about exact finite integer portraits, not numerical estimates, and not a claim that portraits are ineffective for their intended descriptive and empirical uses.

## 1. Definitions and strengthening

For a connected graph G with n vertices, write d_G(v,w) for shortest-path distance. For a root v define

    a_v(j) = #{w in V(G): d_G(v,w)=j}, j=0,1,...
    b_v(k/2) = #{xy in E(G): d_G(v,x)+d_G(v,y)=k}, k=0,1,...

The source vertex portrait is B_{j,t}=#{v:a_v(j)=t}; the edge portrait analogously counts b_v values. The zero rows beyond the diameter can be appended without changing anything. Let S(G) denote the multiset of the complete ordered pairs of root vectors (a_v,b_v), a strictly more informative isomorphism-invariant signature than the separate row histograms. Let S_lab(G) be the ordered list of these vectors in a fixed labeling of [n]. All the explicit equalities below hold even for S_lab, so in particular they hold for both source portraits and S.

## 2. Exact class from complements of triangle-free regular graphs

Let H be any r-regular triangle-free graph of order n, where 1≤r<n/2. Set G=the complement of H. Then G is connected of diameter exactly two: for a nonadjacent pair in G, it is an H-edge, and the union of the two closed obstruction sets in H is contained in their union of H-neighborhoods (which contains the two endpoints) of size at most 2r<n. A vertex outside that union is adjacent to both in G.

Fix v. Put U=N_H(v), of size r, and W=V(H) minus ({v} union U), of size s=n−1−r. In G these are respectively the distance-two and distance-one shells. Triangle-freeness of H gives e_H(U)=0. Each u in U has exactly r−1 neighbors in W, so e_H(U,W)=r(r−1). Since H has nr/2 edges and exactly r incident with v, e_H(W)=nr/2−r². It follows that the complete per-root vertex and edge distances in G are

| distance | vertex count |
|---|---:|
| 0 | 1 |
| 1 | s |
| 2 | r |

| arithmetic edge distance | edge count |
|---|---:|
| 1/2 | s |
| 1 | binom(s,2)−nr/2+r² |
| 3/2 | rs−r(r−1)=r(n−2r) |
| 2 | binom(r,2) |

All remaining counts are zero. Indeed the four rows respectively count v–W edges, edges inside W, W–U edges, and edges inside U. Their sum is n(n−1−r)/2, the number of G-edges. These formulas depend only on (n,r), not on H or v. Hence all such complements have exactly the same S_lab and both original portraits.

For example n=8 and r=2, compare H=C_8 and H'=C_4 disjoint union C_4. These are nonisomorphic because one is connected and the other disconnected. Complementation preserves isomorphism and each complement is connected of diameter two. Their vertex counts are (1,5,2); the half-edge-distance counts in order (1/2,1,3/2,2) are (5,6,8,1). This already disproves the conjecture with eight vertices. No minimal-order claim is made.

A broader classical observation (independently pointed out by the prior-work reviewer) is that distance-regular graphs with the same intersection array have identical per-root edge and vertex shell counts. In a distance-regular graph, for fixed v every j-shell vertex has a_j neighbors in its own shell and b_j neighbors in the next shell, and the shell size k_j is determined by the intersection array. Thus the arithmetic edge rows j and j+1/2 have counts k_j a_j/2 and k_j b_j. This yields, for example, the familiar nonisomorphic Shrikhande and 4-by-4 rook strongly regular graphs with the same parameters (16,6,2,2). That distance-regular counting observation and these classical examples are not claimed as new graph theory.

## 3. Explicit exponentially large regular fibers

Let n=4m for m≥1, and r=m. On two labeled sides of 2m vertices each, partition each side into m labeled pairs. Independently for each of the m² pair-of-pairs choose one of the two 2-by-2 permutation matrices as its adjacency block. The resulting bipartite simple graph H is m-regular, because each vertex has exactly one neighbor in each pair on the other side. It is triangle-free. Each of the 2^{m²} distinct choices gives a distinct labeled graph (and distinct complement). By Section 2 these graphs all have identically equal S_lab. Each isomorphism class contains at most (4m)! labeled graphs. The number of pairwise nonisomorphic connected regular diameter-two graphs with the common signature is therefore at least

    2^{m²}/(4m)! = 2^{n²/16−O(n log n)}.

This is an explicit construction rather than an existence result from counting all graphs.

## 4. Sharp leading exponential size and typical entropy loss

Set M=binom(n,2). For diameter-two graphs the vertex vector has at most three entries from {0,...,n}; the edge vector has at most four potentially nonzero entries from {0,...,M}, because a simple graph has no edge whose two endpoints both equal the root. Consequently the number R_n of possible labeled full root signatures is at most

    R_n ≤ [(n+1)^3 (M+1)^4]^n = 2^{O(n log n)}.

The number of possible S or original joint portraits is no larger. A uniform labeled graph G(n,1/2) has a particular distinct pair with no edge and no common neighbor with probability (1/2)(3/4)^{n−2}; independence follows from disjoint endpoint-edge pairs across potential common neighbors. The chance that any such pair exists is at most M(1/2)(3/4)^{n−2}. Except on this event the graph has diameter at most two. For the complete graph our four-row signature encoding remains valid after padding by zero, so it may be included. Thus at least

    2^M [1−(M/2)(3/4)^{n−2}]

labeled graphs belong to this diameter-at-most-two family. Pigeonholing among at most R_n exact S_lab values, then quotienting by at most n! labelings, shows that one joint-portrait isomorphism fiber has at least 2^M(1−o(1))/(R_n n!) elements. Its base-two logarithm is ≥M−O(n log n). The upper bound M on the logarithm is the trivial count of all labeled graphs. The leading exponent is therefore exactly M.

There is a stronger typical result. Call a signature small if its diameter-at-most-two labeled preimage has size <2^M/(n R_n). The union of all small preimages has size ≤2^M/n. Hence with probability at least

    1−1/n−(M/2)(3/4)^{n−2}

a uniform labeled graph is in a full labeled signature class with at least 2^M/(n R_n) labeled members. After quotienting by relabelings, the corresponding joint-portrait class has at least 2^{M−O(n log n)} nonisomorphic members. This statement actually applies with the same lower bound to the stronger multiset full-root signature S. Restricting to equality of S_lab only makes the counted class smaller, so all these lower bounds follow directly.

For entropy, let the random variable X be the M independent uniform edge indicator bits of G(n,1/2). Extend the signature to disconnected graphs by treating infinite distances as an extra symbol; any deterministic definition of the exceptional signatures suffices. On the diameter-at-most-two event its entropy is at most log₂R_n, while on the exceptional event it is at most M. Conditioning on this event adds at most one bit. Therefore

    H(S_lab(X)) ≤ 1+log₂R_n+M·(M/2)(3/4)^{n−2}=O(n log n).
    H(X | S_lab(X)) = M−H(S_lab(X)) ≥ M−O(n log n).

The ordinary joint portrait is a deterministic function of this stronger vector, so the same upper entropy and lower conditional entropy hold for it. These are exact finite entropy bounds with universal constants, for the uniform labeled graph model, not assertions about a particular network ensemble.

## 5. Collisions can remain far in edit distance

An n-vertex graph within δ M edge edits of a fixed labeled graph, for fixed 0<δ<1/2, belongs to a Hamming ball with at most 2^{M h₂(δ)} labelings, where h₂ is binary entropy (the standard binomial-tail bound follows by comparing the sum against the Bernoulli-δ probability weights). Thus the number of labeled graphs within δ M edits **after any relabeling** is at most n! 2^{M h₂(δ)}. Since h₂(δ)<1, this is smaller than 2^M/(n R_n) for all sufficiently large n. Every graph in a typical large signature class from Section 4 therefore has another graph in that same full labeled signature class whose edit distance after every possible vertex bijection is >δ M. The two graphs are necessarily nonisomorphic. This applies for every fixed δ<1/2, with the threshold allowed to depend on δ. No probabilistic or spectral approximation is used for equality of portraits.

## 6. Explicit nonvanishing cut separation even among regular graphs

For n divisible by eight, put q=n/8. Let H_1 be the q-fold independent blow-up of C_8 and H_2 the q-fold independent blow-up of C_4 disjoint union C_4: each base vertex is replaced by q independent twins, and each base edge by all q² cross edges. Both are triangle-free n/4-regular graphs. Their complements G_1,G_2 have exactly the same signature as the family of Section 3 (indeed, both H_i are bipartite of equal side sizes and regular, although membership in the particular permutation-block subfamily is not needed).

Write t(C_4,H)=hom(C_4,H)/n⁴ for the ordered homomorphism density. For C_8 there are exactly six length-four closed walks from each vertex: four steps of ±1 return modulo 8 exactly when two are positive and two negative; hence 48 total. For C_4 there are eight from each vertex: in addition to the six walks with net zero, the two walks with net ±4 return. Thus two disjoint C_4s have 64 such walks. Under independent blow-up every base homomorphism has q⁴ lifts, and so

    t(C_4,H_1)=48/8⁴=3/256,
    t(C_4,H_2)=64/8⁴=1/64.

The difference is exactly 1/256 for every q. Changing one graph edge affects at most 8n² ordered homomorphisms from C_4: select one of the four oriented cycle-edge positions, choose one of two orientations for the changed undirected edge, and assign the other two vertices arbitrarily. The complements G_1,G_2 therefore have edit distance at least n²/2048 after every relabeling, since editing one complement edits the corresponding original edge.

For a stronger graphon statement let W_H be the usual n-step adjacency graphon with zero diagonal blocks, and use the cut norm sup_{A,B}|∫_{A×B} U| and cut distance δ_square (infimum over measure-preserving rearrangements, or common pullbacks). The elementary counting lemma for C_4 states |t(C_4,U)−t(C_4,V)|≤4||U−V||_square for [0,1]-valued symmetric graphons. Indeed telescope its four edge factors; fixing the other two vertex variables in each term leaves the distinguished difference factor multiplied by two single-variable functions valued in [0,1], and possibly an independent factor in [0,1]. Layer-cake integration bounds that term by the cut norm. The bound passes to the rearrangement infimum. Thus δ_square(W_H1,W_H2)≥1/1024. The step adjacency graphon of the complement differs from 1−W_H by the diagonal blocks of total area 1/n, so the triangle inequality and invariance under complementary graphons give

    δ_square(W_G1,W_G2) ≥ 1/1024−2/n.

In particular their asymptotic cut distance is bounded below by a positive constant, notwithstanding exactly equal portraits. This is stronger than merely having many distinct discrete labelings, because it separates macroscopic graph structure.

## 7. Scope and prior-work record

The 2008 source's explicit joint conjecture is fully answered in the negative by Section 2; Sections 3–6 establish quantitative limitations even in the adjacent network-comparison setting. The source's dodecahedral/Desargues vertex-portrait example is credited as prior. The 2019 follow-up J. P. Bagrow and E. M. Bollt, *An information-theoretic, all-scales approach to comparing networks*, Applied Network Science 4:45, DOI [10.1007/s41109-019-0156-x](https://doi.org/10.1007/s41109-019-0156-x), Theorem 1 and subsequent paragraph, establishes ordinary portrait invariance and repeats the prior noninjectivity example; it makes no joint-completeness claim in that paragraph. We do not describe the vertex-only collision as new. Empirical comparisons such as the 2019 study *Comparing methods for comparing networks*, Scientific Reports DOI [10.1038/s41598-019-53708-y](https://doi.org/10.1038/s41598-019-53708-y), recognize its summary nature and do not assert graph-isomorphism completeness.

Prior checks (Dec 25, 2026): exact internal repository search cond-mat/0703470 returned zero; the concurrent independent reviewer previously examined source and portrait-inverse literature and independently saw the classical distance-regular pair and entropy pigeonhole argument, but has not authored a competing manuscript. Conventional searches using exact source ID, authors, title, joint edge-matrix/nonisomorphism, Shrikhande, and exponential collision queries found source and vertex-only follow-up but no exact joint quantitative theorem. Direct Hexagon search for 'network portrait', 'Bagrow Bollt', '0703470' each returned zero; direct Left to Solve search for '0703470' and 'Bagrow Bollt' found no problem, while 'network portrait edge matrix' returned fuzzy partial-title matches unrelated to the subject. The independent reviewer confirms direct WRS exact 0703470 and network-portrait phrase searches returned zero; their direct EvidencePress catalogue 454 records title/summary search returned zero. Indexed EvidencePress exact network portrait query likewise found no match. These are provisional screens, not proof of novelty. The elementary distance-regular identities, entropy chain rule, Hamming-ball bound and graphon counting/telescoping are classical tools. No external reviewer, peer review, or Lean formalization is claimed, and no new efficient graph-isomorphism method is suggested.
