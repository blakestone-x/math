# Exact all-budget fault-tolerant power domination of graph joins and P₄-sparse graphs

## Abstract

A fault-tolerant power dominating set continues to monitor a graph after any subset of at most k selected vertices fails. We obtain an exact composition formula for the fault-tolerant power domination number of the join of two arbitrary nonempty graphs, expressed through the power domination profiles of their nonisolated induced subgraphs. We then characterize the sufficient fort-neighborhood constraint families of both thin and thick spiders, including arbitrary heads. These formulas give an explicit bottom-up algorithm on the standard decomposition of P₄-sparse graphs that computes an optimum, or establishes infeasibility, in O(n(k+1)^4) time and O(n(k+1)) space from the decomposition. For cographs the time bound improves to O(n(k+1)^3). The fault budget may be part of the input, so this extends beyond existing generic fixed-budget logical optimization algorithms. The formulas answer the two final future-work directions in Digrazia, Lucci and Tolomei (2026, §6). Supplementary exact enumeration checks 14,557 finite instances.

## Introduction

Power domination models monitoring a network by a small set of sensors. The initial chosen vertices and their neighbors are observed, after which an observed vertex having exactly one unobserved neighbor observes that neighbor. In the fault-tolerant variant, the process must eventually observe every vertex even when any subset of at most k chosen vertices is removed before the process starts.

Digrazia, Lucci and Tolomei [1, Proposition 3.1] characterize these robust sets through the closed neighborhoods of forts. Their Lemma 4.1 and Proposition 4.2 distinguish mixed and nonmixed forts of joins, and their detailed formulas for arbitrary join operands cover k=0,1; special universal-vertex results also cover larger budgets. Their Section 5 gives an explicit linear-time algorithm on P₄-sparse graphs for k=0,1, using the decomposition of Jamison and Olariu [2,3]. The last directions of their Section 6 ask for extending the join formulas and practical decomposition algorithms to higher budgets. Their Proposition 3.11 already establishes generic fixed-k linear-time optimization on bounded-clique-width classes when an expression is available, by the logic theorem of Courcelle, Makowsky and Rotics [4]. We therefore do not claim first fixed-budget linear-time solvability on P₄-sparse graphs or cographs. Our contribution is the explicit arbitrary-budget composition formulas and a polynomial dependence on k even when it is an input.

## 1. Definitions

All graphs finite, undirected, simple. Write q=k+1, and A_q(G) for the least cardinality of a set meeting N_G[F] in at least q vertices for every nonempty fort F of G, where F is a fort if every outside vertex has either zero or at least two neighbors in F. This equals the fault-tolerant power domination number γ_P^k(G) by [1, Proposition 3.1]. For completeness, a chosen set is an ordinary power dominating set iff it meets every fort neighborhood. If it misses N[F], no F vertex is observed initially, and the first observation in F would require an outside vertex with exactly one neighbor in F, impossible. Conversely if the process ends with unobserved set F nonempty, every outside vertex has zero or at least two neighbors in F, since the process cannot advance; and N[F] is disjoint from the initial chosen sensor set. Removing at most k chosen sensors can cause an ordinary fort-neighborhood constraint to fail iff the original chosen set has at most k members in that neighborhood. Thus robust power domination is exactly the stated q-hit condition. Infeasibility means +∞. For the empty graph set A_q(∅)=0, solely for the vacuous internal recurrence, and for demands q≤0 set A_q=0 regardless of graph. For nonempty graphs V itself is a fort, hence A_q≥q whenever feasible. Full graph selected is feasible iff every fort neighborhood has size at least q.

Let I be the isolated vertices of G, r=|I|, H=G−I. Let g_d(G) be the analogous minimum when only forts of size at least two are constrained, with g_d=0 for d≤0. Put

J_d(r)=0 if d≤0 or r≤1;
J_1(r)=r−1 for r≥2;
J_2(r)=r for r≥2;
J_d(r)=+∞ for d≥3, r≥2.

Then for d>0,
g_d(G)=A_d(H)+J_d(r).                                      (1)

Indeed, any fort projects to a fort in each occupied connected component (or empty). Any nonempty fort in H has at least two vertices since H has no isolates: a singleton's neighbor outside sees exactly one. Thus each fort of H by itself, and each isolate pair, is a permitted fort of G, giving necessity. Every constrained fort of G either has nonempty fort projection in H, whose neighborhood is contained in its own, or is a set of at least two isolates containing an isolate pair. Pair constraints require at most one unselected isolate for d=1, all for d=2, and are infeasible for d≥3 when r≥2. This proves (1). A companion identity for the unrestricted quantity is A_d(G)=A_d(H) for r=0; for r>0, A_1(G)=r+A_1(H), and A_d(G)=+∞ when d≥2. These follow from singleton isolated forts. For disjoint union all unrestricted demands are additive, by the same projection argument.

## 2. Exact arbitrary join formula

For any two nonempty graphs U,W, with vertex counts u,w,

A_q(U∨W)=min { a+b : 0≤a≤u, 0≤b≤w, a+b≥q,
                         a≥g_{q−b}(U), b≥g_{q−a}(W) }.      (2)

All variables integer, empty minimum +∞. The functions g are explicitly reduced to A on the isolate-free operands by (1). This is an all-q exact composition law with no structural restrictions on the operands.

Proof. A fort meeting both operands has full closed neighborhood: every vertex outside its operand's chosen subset meets the other nonempty portion, while the fort vertices themselves are included. The whole graph is one such fort, so all mixed forts impose exactly a+b≥q. A nonmixed fort lying in U must be a fort in U and have size at least two, since each W vertex has exactly |F| neighbors in it. Conversely every such U fort is a fort of the join with neighborhood N_U[F]∪W. Hence constraints on a chosen set with a vertices in U and b in W are exactly the restricted U demand q−b and W demand q−a. Necessity follows. Sufficiency: choose separately a minimum restricted hitting set in each operand and add arbitrary vertices up to exact cardinalities a,b; hitting requirements are monotone under addition. This proves equality.

Only O(q²) pairs need be checked with constant-time access to operand profiles g_d, d≤q. Check a,b≤q directly. If a≥q and b≤q, the second restricted demand is vacuous and for each b the least feasible a is max(q,g_{q−b}(U)), subject to a≤u (and b≤w). The case b≥q,a≤q is symmetric. If both exceed q, reduce both to q; this remains feasible, including capacity. Thus these three searches exhaust a minimum, including values larger than q in one operand.

## 3. Exact spider formulas

A P4-sparse spider has disjoint vertex sets S,K,R, S independent of size t≥2, K clique of size t, and head R arbitrary adjacent completely to K and not at all to S. Fix matching labels s_j,k_j. In a thin spider S–K edges are exactly the matched pairs; in a thick spider they are exactly the unmatched pairs. Thick t=2 is isomorphic to thin after relabeling K and is processed as thin. Let r be the number of isolated vertices in the induced head R, H its nonisolated subgraph, h=|H|. Thus |R|=r+h. For any candidate chosen set use counts c in K, s in S, i among isolated head vertices, x in H. Integer bounds are 0≤c,s≤t, 0≤i≤r, 0≤x≤h.

All listed constraints for head demands below are interpreted with A_d(H)=0 and J_d(r)=0 for d≤0. A positive infinite demand makes the candidate infeasible.

### 3.1 Thin spider with empty head

A_q(G)=min {c+s : c+max(0,s−t+2)≥q}.                       (3)

Proof of exact neighborhood family: If k_j∈F, then s_j∈F, since an outside s_j sees exactly one. If F∩K is empty, no nonempty F is a fort because any selected leaf gives its outside matched K vertex exactly one neighbor. If exactly one K vertex is in F, say k_j, every outside k_l sees k_j and must also see s_l, so every leaf is in F. Its full neighborhood contains K and any leaf pair. If at least two K vertices are in F, the neighborhood contains K and a pair of their matched leaves. For every pair j≠l there is an actual fort {k_j,k_l,s_j,s_l}: outside K vertices see at least two, outside S see zero. Its closed neighborhood is precisely K∪{s_j,s_l}. Consequently the exact demand is to meet K together with each leaf pair in at least q vertices. For fixed chosen c,s, the minimum selected over any leaf pair is max(0,s−t+2), proving (3).

### 3.2 Thin spider with nonempty head

A_q is the minimum of c+s+i+x subject to the following necessary and sufficient conditions in addition to the count bounds:

i≥J_{q−c}(r), x≥A_{q−c}(H),                              (4a)
c+s+1_{i=r}≥q if r>0,                                    (4b)
c+i+x+1_{s=t}≥q.                                         (4c)

The head demand in (4a) refers to an actual hitting set on H, not merely an arbitrary set of x vertices. Conversely one can always choose such a set of exactly x by padding a minimum set. The isolated head vertices can be arbitrarily chosen with valid count.

Proof. Again every k_j∈F forces s_j∈F. If F has no K vertices, its head portion must be empty or a fort of R (outside R sees only selected head vertices). Empty head portion is impossible for any nonempty F, as a chosen leaf would give its matched outside K vertex exactly one neighbor. Head portion of size at least two yields N_G[F] containing K∪N_R[F∩R], and every size-two-or-more fort of R alone is a fort of G with just that neighborhood. By (1) these constraints are exactly (4a). If F has exactly one head vertex r_0, that vertex must be isolated in R, and every outside k_j already sees r_0, hence needs s_j in F as well. So N_G[F] contains K∪S∪{r_0}; this is itself the exact neighborhood of fort S∪{r_0}. Minimum over isolated r_0 gives (4b). Finally, if F has at least one K vertex k_j, the neighborhood contains all K, all R and s_j. Each such neighborhood K∪R∪{s_j} occurs for fort {k_j,s_j}∪R, because every outside k_l sees k_j plus all nonempty R and every outside s_l sees zero. Minimum over j gives (4c). Thus the stated subfamily of actual fort neighborhoods is necessary and every fort neighborhood contains one of its members, proving sufficiency.

For each fixed c,s,i satisfying (4b), the minimum possible x is
max(0,A_{q−c}(H),q−c−i−1_{s=t}),                         (5)
provided (4a)'s isolate condition and capacity hold.

### 3.3 Thick spider, t≥3 (head may be empty)

A_q is the minimum of c+s+i+x subject to the count bounds and

c+max(0,s−t+3)≥q,                                       (6a)
i≥J_{q−c}(r), x≥A_{q−c}(H),                             (6b)
c+max(0,s−t+2)+1_{i=r}≥q if r>0,                        (6c)
c+i+x+s−1_{s>0}≥q.                                      (6d)

For the proof classify by |F∩K|.

With no K vertices and no head vertices, any nonempty fort is a leaf set of size at least three. Size one gives some outside K vertex exactly one neighbor; size two gives a matched outside K vertex exactly one neighbor. Size at least three makes every K vertex see at least two. The neighborhood contains K and any triple of its leaves; every such triple is itself a fort, with neighborhood exactly K plus that triple. This gives (6a).

With no K vertices and at least two head vertices, the head portion is a fort in R, and its neighborhood together with K is contained in N_G[F]. Every such head fort alone is a fort of G, since every outer K vertex sees at least two and all S vertices see zero. This gives (6b). With no K and a singleton head vertex r_0, the head vertex must be isolated within R. Each outside k_j sees one from the head plus |F∩S|−1_{s_j∈F} from leaves. Thus the leaf portion has size at least two, and every pair of leaves together with r_0 is indeed a fort. Exact minimal neighborhoods are K∪{r_0}∪any leaf pair. This gives (6c).

With exactly one K vertex k_j in F, all s_l with l≠j must belong to F (otherwise they have exactly one neighbor in F). The neighborhood contains K∪R∪(S−{s_j}), and each such exact neighborhood is realized by fort {k_j}∪R∪(S−{s_j}). In fact every other K vertex sees k_j and at least t−2 leaves, totaling at least two; outside s_j sees zero. The minimum selected over S−{s_j} is s−1_{s>0}, yielding (6d). With at least two K vertices in F, every leaf is adjacent to at least one of those vertices, so N_G[F]=V and already contains one of the listed neighborhoods. This exhausts all cases.

For fixed c,s,i satisfying the non-x conditions, the least x is
max(0,A_{q−c}(H),q−c−i−s+1_{s>0}),                      (7)
subject to capacity. When the head is empty, i=x=0 and (6b),(6c) are vacuous.

### 3.4 Size-independent candidate search for fixed q

All spider neighborhoods in the classified subfamilies contain K; hence if t≥q, selecting q K vertices is optimal (no nonempty graph can cost less than q). In any case c need only run from 0 to min(t,q). For thin spiders it suffices to enumerate s among 0,...,min(t,q+1) and t−1,t. For thick spiders enumerate that small range together with t−3,t−2,t−1,t, filtering negative or duplicate values. For i enumerate 0,...,min(r,q) and r−1,r, similarly filtering.

Proof that these restrictions never increase the optimum: in the thin empty-head formula the pair contribution is zero unless s≥t−1; if a larger interior s is reduced to q+1, the contribution stays zero. For nonempty head the only additional dependence on s is an ordinary threshold at most q in (4b) and the full-selection indicator in (4c). Reducing large interior s to q+1 preserves those tests. In the thick case any s not among the last four positions has zero pair and triple contributions. Reducing a larger such s to q+1 preserves both zero terms and s−1_{s>0}≥q. Full or near-full positions are explicitly kept. Isolate demand is either zero, r−1, r, or impossible. If i>q and i<r−1, feasibility implies its pair demand is zero; reducing to q preserves it, preserves the full-selection indicator and leaves c+i≥q, so cannot newly violate (4c) or (6d) (all other terms in these are nonnegative). All options for x are tested through the explicit least values (5),(7). Consequently O(q³) count triples suffice for every spider, with constant-time access to head profile values.

## 4. All-budget dynamic programming for the P4-sparse class

Use the standard decomposition [1, §5; 2,3]: every nontrivial P4-sparse graph has a disconnected union, disconnected-complement join, or a spider decomposition with smaller recursively P4-sparse head. The decomposition has O(n) nodes and can be represented in linear graph-input time; multifurcating unions and joins may be binary refined at O(n) total node cost. At every node store vertex count, isolate count, and all A_d(H_node) for 1≤d≤q, where H_node is the vertex-induced nonisolated subgraph of that node's graph. Leaves have one isolate and empty nonisolated graph; empty heads are allowed.

At a union, add isolate counts and add the nonisolated A profiles coordinatewise (additivity over disjoint union). At a join of nonempty operands there are no isolated vertices, so calculate the node's profile using formula (2) from the operand profiles and (1). At a spider there are no isolates: calculate the profile from (3),(4),(6) and its head's stored profile (for t=2 thick use thin). Each child profile is sufficient; no recursive occurrence of a non-decomposition graph is needed, since isolating vertices commutes with disjoint union and the other nodes are connected. At the root recover unrestricted A_q by the identity after (1).

Per demanded d, joins cost O(d²) and spiders O(d³); hence total arithmetic/word complexity O(n∑_{d=1}^q d³)=O(nq⁴), using O(nq) space for profiles and minimizing choices. Values can cap infeasible at infinity sentinel n+1; all counts bounded by n and q. If q>n, a nonempty instance is trivially infeasible. In particular the entire arbitrary-k optimization is polynomial from decomposition, and linear for each fixed k, with explicit parameter dependence and without invoking generic logic algorithms. For cographs the standard cotree [5] has no spider nodes, giving O(nq³) time and O(nq) space. Input recognition/decomposition time O(n+m) may be added.

To output an actual optimum, store minimizing choices and recurse through the decomposition, using monotonicity to pad smaller hitting sets. More explicitly, pass a request to a node for the nonisolated profile demand and a target nonisolated chosen count no smaller than that profile minimum, along with a target isolate count. At a union distribute minimum child demands and any extra counts greedily across child capacities (isolate counts separately). At a connected join, its minimizing pair assigns child restricted demands, which via (1) separate into a nonisolated minimum count and an isolate minimum; distribute any extra to the four available groups without exceeding capacities. Enlarging cannot spoil any original demands or the join conditions. At a spider, its recorded c,s,i,x give body counts and the head H demand; choose arbitrary body vertices at these counts, recurse into the head with x and i, and distribute any padding first across available body/head groups. At a leaf the isolate is either selected or not. These requests can be handled in a single top-down traversal without repeated full-subgraph scans. For demand zero a minimum empty selection suffices; extra requested counts simply select arbitrary vertices via capacities. Thus the same asymptotic time and space suffice for witnesses.

## 5. Exact finite cross-check

Direct finite enumeration of all nonempty fort subsets and all chosen sets, with exact bit masks and no numerical approximation, is supplied in the companion JavaScript checker `check.js` (run `node check.js`). It constructs every labeled head of sizes 0 through 4, all thin/thick spider cases with t=2..4 and n≤10, and all q=1...n+1, comparing the exact direct fort-neighborhood optimum to formulas (3),(4),(6) with the compressed count ranges. It also constructs all pairs of nonempty labeled graphs of orders up to 4 with total order ≤7, compares formula (2) with direct fort enumeration, and includes q beyond feasibility. Output: {"tests":3046,"jt":11511,"graphs":76}. All comparisons pass. This is supplementary finite falsification, not a substitute for the proofs or independent audit.

## Conclusion and scope

The composition formulas apply to arbitrary nonempty join operands, but require their nonisolated-subgraph power domination profiles as inputs. They do not imply polynomial solvability on unrestricted graphs. The P₄-sparse method is an explicit polynomial-time algorithm for the full input-budget problem on that class; the cograph specialization uses only union and join nodes. It covers feasibility and optimization, including optimal witnesses.

The primary source was checked in its first version dated 23 December 2026. A preliminary literature search by title, exact source ID, fault-tolerant power domination, graph joins and cographs on 26 December 2026 found no matching all-budget explicit recurrence. This is not a comprehensive priority determination. The manuscript has undergone independent internal mathematical checks and the accompanying finite exact tests; no external peer review or formal proof-assistant certification is claimed.

## References

1. J. Digrazia, M. Lucci, P. Tolomei, *Structural characterizations and algorithmic results for the fault-tolerant power dominating set problem*, arXiv:2612.39908v1 (2026), https://arxiv.org/abs/2612.39908v1.
2. B. Jamison, S. Olariu, *Recognizing P₄-sparse graphs in linear time*, SIAM Journal on Computing 21(2), 381–406 (1992), https://doi.org/10.1137/0221027.
3. B. Jamison, S. Olariu, *A tree representation for P₄-sparse graphs*, Discrete Applied Mathematics 35(2), 115–129 (1992), https://doi.org/10.1016/0166-218X(92)90036-A.
4. B. Courcelle, J.A. Makowsky, U. Rotics, *Linear time solvable optimization problems on graphs of bounded clique-width*, Theory of Computing Systems 33(2), 125–150 (2000), https://doi.org/10.1007/s002249910009.
5. D.G. Corneil, Y. Perl, L.K. Stewart, *A linear recognition algorithm for cographs*, SIAM Journal on Computing 14(4), 926–934 (1985), https://doi.org/10.1137/0214065.

