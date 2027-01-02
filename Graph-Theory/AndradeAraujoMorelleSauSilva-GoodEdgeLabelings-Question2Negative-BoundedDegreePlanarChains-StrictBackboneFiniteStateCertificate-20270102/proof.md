# Good edge-labelings can require arbitrarily many labels at maximum degree seven: a planar chain with a finite-state certificate

2 January 2027. Complete proof with independent cold mathematical and exact computational reviews.

## Abstract

We answer negatively Question 2 of de Andrade–Araújo–Morelle–Sau–Silva (JCSS 157, 2026, Article 103752): there is no function of maximum degree that bounds the number of distinct labels needed by every graph admitting a good edge-labeling. In fact for every positive integer \(M\) we construct a simple connected planar graph \(F_M\) with \(5M+3\) vertices, maximum degree at most seven and pathwidth at most seven, such that it is good but every good labeling uses at least \(M+2\) distinct values. The mechanism is a chain of eight-vertex local restrictions from the planar Question 1 counterexample: each forces three successive backbone labels to be strictly monotone, and overlapping consecutive pairs of backbone edges force a single monotonicity direction globally. We exhibit a periodic integer edge labeling that is good for every chain length. Goodness of this labeling has an exact finite-state induction with 30 live vertex slots and 19 occupied token patterns at its fixed point; the only computations needed are seven small chains, one eight-gadget chain including its initial and final seams, and equality of two explicitly specified finite states. A portable integral checker implements these steps. Thus the statement concerns an unbounded family, not a finite search. The maximum-degree question fails even together with constant pathwidth and planarity, independent of the still-open unrestricted decision-complexity question.

## 1. Exact source, claim and antecedents

A good edge-labeling of a simple graph is a function \(\ell:E(G)\to\mathbb R\) such that between every ordered pair of distinct vertices there is at most one simple path whose edge labels are nondecreasing. In particular equal labels are allowed. For a good graph denote by \(g(G)\) the minimum possible number of distinct labels. A finite real labeling can be relabeled with increasing integer ranks without changing any path condition.

Davi de Andrade, Júlio Araújo, Laure Morelle, Ignasi Sau and Ana Silva, *On the parameterized complexity of computing good edge-labelings*, Journal of Computer and System Sciences 157 (2026), Article 103752, DOI 10.1016/j.jcss.2025.103752, actual publisher text https://www.sciencedirect.com/science/article/pii/S0022000025001345 ; preprint https://arxiv.org/abs/2408.15181 . In Further Research, Question 1 asks whether a function of treewidth alone bounds the labels needed by every good graph. Their Question 2 asks the same existence question with maximum degree in place of treewidth, and they suggest the identity function may suffice. This theorem answers **the existence question itself negatively**, not merely their suggested identity bound. Their separate question about the computational complexity of deciding goodness with bounded treewidth or feedback vertex number is not answered here.

The planar parent [P] already answers their Question 1 negatively with planar graphs of treewidth/pathwidth three but maximum degree tending to infinity. Its core lower-bound gadget uses an open strip from Araújo–Cohen–Giroire–Havet (ACGH), *Good edge-labelling of graphs*, Discrete Applied Mathematics 160 (2012), 2502–2513, DOI 10.1016/j.dam.2011.07.021, actual author PDF https://www-sop.inria.fr/members/Frederic.Giroire/publis/2012-DAM-good-edge-labeling.pdf , §3 Observation 3.1 and Proposition 3. We reuse exactly the smallest planar gadget \(J_2\) of [P]. Its three-edge monotonicity restriction replaces the need for a high-degree fan. The new ingredients are its overlapping-port chain construction and a finite exact proof that every chain length admits a good labeling. The token-set characterization used for the proof is elementary and matches the reachability algorithm in [ACGH, Theorem 5]; we explicitly credit that algorithm as prior. Our contribution is the finite occupancy-state compression and exact fixed-point certificate for this new family, not the general labeling verification rule.

**Theorem.** For every integer \(M\ge1\) there is a simple connected planar graph \(F_M\), with
\[
 |V(F_M)|=5M+3,\quad |E(F_M)|=9M+2,\qquad
                 \Delta(F_M)\le7,\quad \operatorname{pw}(F_M)\le7,
\tag{1}
\]
which admits a good labeling, but
\[
                             g(F_M)\ge M+2 .
\tag{2}
\]
The maximum degree equals seven for \(M\ge4\). Therefore no function of maximum degree alone, nor even of the pair (maximum degree, pathwidth), bounds the label cost of good graphs. The lower bound grows linearly with vertex count. We do not assert the exact minimal label count of \(F_M\) or an optimal constant for its maximum degree.

## 2. The local gadget forces a monotone three-edge port

For completeness define the eight-vertex graph \(J_2\) on
\[
                 u,v,x,y,a_1,b_1,a_2,b_2
\]
with core edges
\[
        ua_1,\ ua_2,\ a_1b_1,\ b_1a_2,\ a_2b_2,\ vb_1,\ vb_2
\tag{3}
\]
and four extra return edges \(ux,xv,vy,yu\). In any good labeling the labels on the oriented port path
\[
                            a_1,\ u,\ a_2,\ b_2
\tag{4}
\]
are either strictly increasing or strictly decreasing. This is exactly the lower-bound conclusion of [P, §3] for \(k=2\), and we recall the short proof to make this manuscript's lower bound self-contained.

The two return paths of length two \(u,x,v\) and \(u,y,v\) must be strictly monotone in opposite directions: each two-edge path is nondecreasing in at least one direction; an equality of its labels would occupy both directions and conflict with the other path. Hence every core path between \(u,v\) is forbidden to be nondecreasing in either direction. Each four-cycle has strictly alternating high and low values, since its complementary two-edge paths between either opposite pair must be monotone in opposite directions. More explicitly, if four cyclic values satisfy \(e_1<e_2\), the complementary path gives \(e_3<e_4\); assuming \(e_2<e_3\) forces \(e_4<e_1\), impossible, so \(e_2>e_3\) and \(e_1<e_4\). The other initial sign reverses all these inequalities. Adjacent ties were excluded by the two-edge-path argument.

Write \(A_i=\ell(ua_i)\), \(B_i=\ell(vb_i)\), \(P_i=\ell(a_ib_i)\), \(Q=\ell(b_1a_2)\). Negating all labels preserves goodness, so assume \(A_1<P_1\) by the first four-cycle \(u,a_1,b_1,a_2,u\). This cycle gives \(A_1<A_2\) and \(Q<A_2\). The forbidden path \(v,b_1,a_2,u\) gives \(B_1>Q\); the other four-cycle \(v,b_1,a_2,b_2,v\) then gives \(P_2>B_2\). The forbidden path \(v,b_2,a_2,u\) forces \(A_2<P_2\). Thus \(A_1<A_2<P_2\); before the possible negation the three values have one of the two strict monotonicity directions. This proves (4) in full, including arbitrary repeated labels elsewhere.

## 3. The bounded-degree chain

Let the backbone of \(F_M\) be the path with vertices
\[
                              c_0,c_1,\ldots,c_{M+2}.
\]
For each \(i=0,\ldots,M-1\) introduce four private vertices \(b_i,v_i,x_i,y_i\) (all distinct, and distinct from the backbone). Make the graph on these four vertices and \(c_i,c_{i+1},c_{i+2},c_{i+3}\) a copy of \(J_2\) using
\[
 (a_1,u,a_2,b_2,b_1,v,x,y)=
 (c_i,c_{i+1},c_{i+2},c_{i+3},b_i,v_i,x_i,y_i).
\tag{5}
\]
The three backbone edges are shared with other copies where their indices overlap; all other edges are private to their gadget. Equivalently the full edge set is the backbone \(c_jc_{j+1}\), \(0\le j\le M+1\), together with the following eight edges per index \(i\):
\[
 \begin{array}{llll}
 c_i b_i,&v_i b_i,&v_i c_{i+3},&b_i c_{i+2},\\
 c_{i+1}x_i,&x_i v_i,&v_i y_i,&y_i c_{i+1}.
 \end{array}
\tag{6}
\]
This is a simple connected graph: the only edges with two backbone endpoints are the distinct consecutive backbone edges, and the other endpoint of any other edge is private to one gadget. The counts in (1) follow from \(M+3\) backbone vertices and \(4M\) private vertices, and \(M+2\) backbone edges and \(8M\) private edges. Each private \(b_i\) has degree three, \(v_i\) degree four, and \(x_i,y_i\) degree two. A backbone vertex \(c_j\) has at most two backbone neighbors and, by (6), one private incidence each from \(i=j,j-2,j-3\) and two incidences from \(i=j-1\), omitting invalid indices. Thus its degree is at most \(2+1+1+1+2=7\). When \(M\ge4\), take \(j=3\), for which all listed gadget indices are valid and both backbone neighbors present. This establishes the exact maximum seven in that range.

The consecutive gadget bags
\[
                     \{c_i,c_{i+1},c_{i+2},c_{i+3},
                          b_i,v_i,x_i,y_i\},\qquad 0\le i<M
\tag{7}
\]
are a path decomposition of width seven. Every private vertex occurs exactly once, a backbone vertex occurs in the contiguous intersection of four possible bag indices with \(0,\ldots,M-1\), and every edge is in its gadget bag.

Planarity also persists under this chain. Embed \(J_2\) by placing \(a_1,b_1,a_2,b_2\) in order on a straight horizontal line, \(u\) above the line to the left and \(v\) below it to the left, drawing respective fans. Add the two private return paths in the left exterior between \(u,v\), without intersections. The first port segment \(a_1,u,a_2\) is a consecutive boundary arc on the upper-fan quadrilateral face \(u,a_1,b_1,a_2,u\); adjacency of the same arcs is immediate from the two upper fan edges and the internal chain interval between \(a_1,a_2\). The last port segment \(u,a_2,b_2\) is a consecutive boundary arc of a different face on the right (the exterior between the rightmost fan edges). Adding the returns on the left does not affect these arcs. Both faces have simple boundary cycles: one is the indicated quadrilateral, and the other can be taken as the rightmost face with boundary \(u,a_2,b_2,v\) followed by one length-two return from \(v\) to \(u\). Thus a next copy can be glued along the last port segment of the previous one by drawing it inside that face, choosing the first-port quadrilateral as its own outer face. A graph embedded in a closed disk with a specified simple boundary arc can be embedded in the chosen face disk with that arc matched to the designated boundary arc, keeping the remainder strictly inside the face; this follows by a boundary-preserving homeomorphism after shrinking the disk to meet the old boundary only along that arc. In this insertion the two shared edges and their three backbone vertices are exactly the prescribed intersection of the new gadget with the already drawn union; its fourth backbone vertex and all private vertices are new. Its different last-port face remains empty of all old graph edges, so the insertion can be repeated. Starting with the first copy gives a planar embedding for every \(M\).

Now restrict any good labeling of \(F_M\) to each gadget. Every consecutive triple of backbone edge labels must be strictly monotone by (4). Consecutive triples share an ordered pair of edges; the strict comparison of that pair must be the same in both triples. Therefore the whole backbone edge list is either strictly increasing or strictly decreasing, so all its \(M+2\) labels are pairwise distinct. This gives (2). In particular the proof of the lower bound is fully universal, not an optimization check over a finite label alphabet.

## 4. A single periodic injective labeling for every length

The remaining task is to prove that these graphs are good despite the forced long monotone backbone. Label the backbone edges by
\[
                          \ell(c_jc_{j+1})=40j .
\tag{8}
\]
For the eight private edges of gadget \(i\) use their stipulations below:
\[
\begin{array}{c|r}
\text{edge}&\text{label minus }40i\\ \hline
 c_i b_i&101\\
 v_i b_i&72\\
 v_i c_{i+3}&33\\
 b_i c_{i+2}&-16\\
 c_{i+1}x_i&-65\\
 x_i v_i&186\\
 v_i y_i&-63\\
 y_i c_{i+1}&188
\end{array}
\tag{9}
\]
All labels on the complete graph are distinct. Indeed the eight offsets in (9) have different nonzero residues \(1,2,\ldots,8\) modulo 10, while the backbone labels have residue zero. Labels of a fixed type at different indices differ by a nonzero multiple of 40. Shared backbone edges are listed only once. Negative labels are harmless real labels, or the whole list can be shifted or replaced by positive integer ranks.

This explicit labeling is independent of the chain length apart from its truncation. We prove it good by a finite-state induction that checks all lengths, using the next lemma about token sets, followed by the exact finite certificate.

### 4.1 Exact occupancy-state verification lemma

For a graph with an injective labeling, process edges in increasing label order. Initially every vertex \(w\) stores a single token \(w\). On processing edge \(ab\), replace both token sets by their union. Call an event a collision if the two pre-event sets intersect. If there have been no collisions, the token at \(w\) is present precisely at vertices accessible from \(w\) using a strictly increasing simple path whose edges have already been processed, including the empty path to itself. Furthermore all such simple paths between fixed endpoints are unique. This is proved by induction: every newly possible increasing path using the new edge must use it as its last edge, since all earlier labels are smaller. If a token \(w\) is in the set at \(a\) but not \(b\), its unique existing path to \(a\) cannot already visit \(b\), because its prefix to \(b\) would place the token there. So the new path to \(b\) is simple and adds the token by the union operation, and there is no existing competing path to \(b\). Symmetrically for tokens at \(b\). Tokens at neither endpoint cannot gain a path through this edge. Thus if there is no collision anywhere the labeling is good. Conversely at a first collision, existing paths from a shared token to both endpoints exist and are unique; if one contains the other endpoint, its initial segment is exactly the earlier path to that endpoint, and this initial segment avoids the later endpoint. One of the two paths can therefore be extended by the new edge to make a second simple path to the other endpoint. We only require the no-collision implication. Since labels in (8)–(9) are injective, every nondecreasing simple path is strictly increasing, so this verifies exactly the original weak-label convention.

To compress the state, retain only vertices which have already appeared in an edge event and have not been discarded. A vertex may be discarded when it has no remaining incident edge. A vertex not yet introduced has no processed incident edge, so its token set is still its original distinct singleton; it can be introduced at its first edge event. For each token which occurs in any retained vertex set, keep the **set of retained vertices storing that token**, called its occupied pattern. Equal patterns for different tokens may be collapsed to one, since all future collision tests and transformations depend only on whether the pattern is occupied, not how many tokens have it. Empty patterns may be discarded. This is exact, not an approximation: dropping vertices that cannot participate in future events drops only their membership bits, while token identities that still matter have exactly their projected patterns. A token with empty retained pattern can never reappear, since it is stored only at vertices with no future incident edge. An as-yet-unintroduced vertex has a fresh token not shared by any retained vertex.

In this representation, processing an edge \(ab\) consists of three deterministic operations:
1. Introduce either missing endpoint by adding its active slot and a new singleton pattern.
2. Reject if any occupied pattern contains both endpoints.
3. For each pattern containing either endpoint, adjoin both endpoints to it; leave all other patterns unchanged. Collapse duplicate patterns.

A discard projects each pattern onto the remaining active set, discards the empty pattern and collapses duplicates. Thus the set of occupied patterns and the active vertex set form an exact Markov state for detecting future collisions. This elementary compression is valid even if the number of previously introduced vertices and tokens is arbitrarily large.

### 4.2 The periodic event schedule and safe forgetting rule

Divide integer time into buckets indexed by integers \(t\): labels in bucket \(t\) have the form \(40t+\phi\), \(0\le\phi<40\). Use the shorthand \(c,b,v,x,y\) for the five vertex types with their indices. Equations (8)–(9) give precisely the following ordered event schedule within bucket \(t\):
\[
\begin{array}{r|r|c|c}
\text{phase }\phi&\text{index }i&\text{first endpoint}&\text{second endpoint}\\\hline
0&t&c_i&c_{i+1}\\
15&t+2&c_{i+1}&x_i\\
17&t+2&v_i&y_i\\
21&t-2&c_i&b_i\\
24&t+1&b_i&c_{i+2}\\
26&t-4&x_i&v_i\\
28&t-4&y_i&c_{i+1}\\
32&t-1&v_i&b_i\\
33&t&v_i&c_{i+3}
\end{array}
\tag{10}
\]
Skip the first row unless \(0\le i\le M+1\), and skip all other rows unless \(0\le i\le M-1\). The time range is \(t=-2,\ldots,M+3\), from the earliest low return edge to the latest high return edge. Events are all distinct, so their row order and bucket order are the exact increasing label order.

After each bucket \(t\), discard every active vertex whose index is at most \(t-4\). This is safe: for each private vertex of index \(j\) all its events have bucket at most \(j+4\) by (10). For a backbone \(c_j\), the latest possible buckets are \(j,j-1\) from the backbone, \(j+2\) from the \(c_j b_j\) edge, \(j+3\) from the \(y_{j-1}c_j\) edge (the low counterpart is earlier), \(j-3\) from the \(b_{j-2}c_j\) edge and \(j-3\) from the \(v_{j-3}c_j\) edge. Thus its last possible bucket is \(j+3\le j+4\) as well. No discarded vertex can appear at a future event. A conservative rule discards all types at the same cutoff; retaining a vertex for a few unnecessary buckets does not affect correctness.

Normalize the state at the end of bucket \(t\) by subtracting \(t\) from every active vertex index and every pattern index. The bulk event schedule is then translation invariant from bucket to bucket. In particular, when no row is skipped, the transition from the old normalized state to the new normalized state is deterministic and independent of \(t,M\): shift old index slots down one, process the fixed phase list with its listed index shifts relative to the new bucket, then discard slots of relative index at most \(-4\). Thus a normalized state that repeats on two consecutive full buckets is an exact fixed point for any number of further full buckets.

### 4.3 The exact finite certificate

The following finite state computation suffices for all \(M\). It uses the transitions of §4.1 with the event table (10), starting from the empty active state (every vertex is introduced at its first edge event). We provide both compact intermediate counts and the full normalized fixed-point state, together with a short runnable integer checker [D].

For \(M=8\), the number of active slots and occupied patterns after each bucket is:
\[
\begin{array}{r|rr}
t&|\mathrm{active}|&|\mathrm{patterns}|\\\hline
-2&4&2\\-1&9&5\\0&15&9\\1&20&12\\2&25&15\\
3&30&18\\4&30&19\\5&30&19\\6&27&17\\7&23&15\\
8&18&12\\9&13&9\\10&8&6\\11&3&2
\end{array}
\tag{11}
\]
There are no collisions. Counts alone would not prove fixed-point repetition, so here is the full normalized state after each of buckets 4 and 5. Number the 30 slots by their order in the following list, starting with bit number zero:
\[
\begin{array}{l}
 b_{-1},b_{-2},b_{-3},b_0,b_1,\\
 c_{-1},c_{-2},c_{-3},c_0,c_1,c_2,c_3,\\
 v_{-1},v_{-2},v_{-3},v_0,v_1,v_2,\\
 x_{-1},x_{-2},x_{-3},x_0,x_1,x_2,\\
 y_{-1},y_{-2},y_{-3},y_0,y_1,y_2.
\end{array}
\tag{12}
\]
The full occupied pattern set, as hexadecimal bitmasks in this slot basis, is
\[
\begin{array}{llll}
10010000&1001401&1003e6&1409\\
20020000&2002342&203343&3343\\
3e2&3e6&40043a4&401409\\
43e6&463e6&63e6&8008800\\
808810&843e6&8810&
\end{array}
\tag{13}
\]
where the symbols are hexadecimal integer literals (prefixed by 0x in code if desired). Both the active list and the entire pattern set agree, not merely their sizes. To replicate (11)–(13), the entire algorithm is the following pseudocode, with all operations on finite sets of index-tagged symbols:

    active = empty set; patterns = empty set of sets
    for t = -2 through M+3:
        for row in (10), in phase order:
            i = t + row.index_offset
            skip if i is outside the specified range
            a,b = the two prescribed vertex symbols at index i
            for w in (a,b):
                if w not in active:
                    add w to active; add singleton {w} to patterns
            assert no S in patterns includes both a and b
            patterns = { S union {a,b} if a in S or b in S, else S
                         for S in patterns }
        delete from active all slots of index <= t-4
        patterns = { S intersect active : S in patterns, intersection nonempty }
        record translation of active and patterns by index shift -t

Set construction automatically collapses duplicates. The executable [D] implements the pseudocode directly, checks no collisions for \(M=1,2,\ldots,8\), checks the two consecutive normalized states for exact equality, and checks the 19 mask literals and 30 active-slot symbols at the fixed point. There is no floating-point arithmetic, random selection, unbounded search, or implicit tolerance in this computation. States can equivalently be represented by explicit finite sets of symbols, and only masks below \(2^{30}\) occur in (13); the checker uses string-set transitions for the state, and bit operations only to verify the displayed mask representation.

Here is why this finite check is a proof for every chain length, not merely evidence for the first eight instances. If \(M\ge8\), all events in buckets \(-2,\ldots,4\) are exactly the same as for \(M=8\): the largest possible gadget index therein is \(4+2=6\le7\), and there are no missing backbone edges from the right. Thus after bucket 4 its normalized state is (12)–(13). Every bucket from 5 through \(M-3\) is full, with no row skipped: gadget indices range between \(t-4\ge1\) and \(t+2\le M-1\), and the backbone index \(t\) is valid. The exact check at bucket 5 for \(M=8\) verifies both absence of all collisions in one such transition and that it returns to the identical normalized state. The translation invariance from §4.2 therefore proves absence of collisions throughout every such full bucket, by ordinary induction. At the end of bucket \(M-3\) the normalized state is still exactly (12)–(13).

The remaining six buckets \(M-2,\ldots,M+3\) have the same normalized schedules and initial state as buckets \(6,\ldots,11\) for \(M=8\). To see this explicitly, all candidate indices \(t+d\) are nonnegative in this seam, since \(t\ge M-2\) and \(d\ge-4\) with \(M\ge8\). The skip conditions thus depend only on \(t-M\) and the row offset \(d\), including the backbone upper bound \(M+1\). The same relative schedule is used in these six buckets for every \(M\ge8\). The fixed starting normalized state and deterministic transitions reproduce the checked final seam, with no collisions. Every labeling event belongs to one of these three portions. For \(1\le M\le7\) the complete individual sweeps were included in the finite certificate. Consequently no collision ever occurs for any \(M\ge1\). The occupancy lemma §4.1 proves that the explicit labeling (8)–(9) is good. This finishes the theorem.

## 5. Scope and verification

The mathematical proof consists of the universal strict-monotonicity restriction, the graph construction and degree/width/planarity facts, the exact collision-state lemma, and the reduction of all chain lengths to a single finite fixed point and seven finite short cases. The finite computation is transparent and small: its nonrepeating certification range is \(M=1,\ldots,8\), the normalized state repeated at two consecutive bulk buckets, and its full state is printed in (12)–(13) for independent reimplementation. [D] additionally runs a separate direct depth-first enumeration of all strictly increasing simple paths for lengths \(M=1,\ldots,100\), using no occupancy compression, as a diagnostic. It observed a total of 2,830,859 path states with no duplicate ordered endpoints. That second finite test is **not** needed for the proof of arbitrary lengths.

This theorem answers the literal existence question of a maximum-degree function in the negative. Since the counterexamples are both planar and of bounded pathwidth, it also strengthens the earlier Question 1 conclusion in a different direction. The graph is not required to be bipartite (the local gadget contains five-cycles). It does not prove NP-hardness or exclude polynomial/FPT decision algorithms on bounded-degree or bounded-treewidth classes. The distinct-label upper construction is deliberately an injective labeling, not a claimed optimal count: the lower bound (2) is against arbitrary real assignments permitting ties, and is already sufficient to rule out every bounded function at degree seven.

## References

[P] B. Stone, *Good edge-labelings can require arbitrarily many labels at pathwidth three*, January 2, 2027. Actual immutable parent: https://github.com/blakestone-x/math/blob/7a4e5c96250bd0ba350cca03d7d662ee190c8802/Graph-Theory/AndradeAraujoMorelleSauSilva-GoodEdgeLabelings-Question1Negative-PlanarPathwidthThreeUnboundedExactLabelCost-20270102/proof.md . Its \(J_2\) gadget and four-cycle monotonicity lower proof are reused, not new in this note.

[AAMSS] D. de Andrade, J. Araújo, L. Morelle, I. Sau and A. Silva, *On the parameterized complexity of computing good edge-labelings*, JCSS 157 (2026), Article 103752, DOI 10.1016/j.jcss.2025.103752. Actual Further Research, Questions 1 and 2. https://www.sciencedirect.com/science/article/pii/S0022000025001345 .

[ACGH] J. Araújo, N. Cohen, F. Giroire and F. Havet, *Good edge-labelling of graphs*, Discrete Applied Mathematics 160 (2012), 2502–2513, DOI 10.1016/j.dam.2011.07.021. Actual Observation 3.1/Proposition 3 and Theorem 5 polynomial reachability verification. https://www-sop.inria.fr/members/Frederic.Giroire/publis/2012-DAM-good-edge-labeling.pdf .

[D] Portable exact JavaScript certificate, GoodEdgeLabelings-BoundedDegreeChain-AllLengthFiniteStateCertificate-20270102.js, 4,161 bytes. The code reproduces the fixed-state checks and separate direct simple-path diagnostic above. All four independent mathematical cold reviews HARD on the 26,640-byte proof (director, discovery, geometry and prior); director, discovery and geometry separately replayed the exact 4,161-byte certificate and direct path diagnostic, and prior independently reimplemented the occupancy recurrence from table (10), reproducing all states, mask literals, and exact fixed-point repeat. Fresh claim-level dual normalized raw catalogue screen at 13:45 UTC (WRS 14,045 titles; AIRR 5,391 titles and abstracts, both statement-only top-ten rankings and current direct author/topic queries) found no exact prior. The near results on degree-monotone vertex paths, UPP orientations and label costs in interchange/exclusion mixing were checked and are distinct. Actual publisher Questions 1 and 2 and ACGH primary were inspected. Own repository full tree gate found no matching Q2 predecessor. This is internal independent verification and scoped current-prior screening, not external peer review.
