# Unbounded good edge-label cost even on bipartite graphs of pathwidth at most four

2 January 2027. Complete proof with independent cold audits.

## 1. Statement

This note gives a bipartite companion to the negative answer to Question 1 of de Andrade–Araújo–Morelle–Sau–Silva, JCSS 157 (2026), Article 103752, DOI 10.1016/j.jcss.2025.103752. Their actual Further Research, Question 1, asks whether the number of distinct labels needed by a graph admitting a good edge-labeling is bounded by a function of its treewidth. The parent paper [P] answers no using planar graphs of treewidth and pathwidth exactly three. Those graphs are not bipartite, so here we give a distinct restriction: simple connected bipartite graphs of pathwidth at most four, again with exact unbounded label cost. We do not assert simultaneous planarity and bipartiteness, or a counterexample to the maximum-degree Question 2.

A good labeling assigns real labels to edges so that for each ordered pair of distinct vertices there is at most one simple path with nondecreasing labels, permitting ties. Write \(g(G)\) for its smallest number of distinct labels when a good labeling exists.

**Theorem.** For every integer \(k\ge2\) there exists a simple connected bipartite graph \(L_k\) on \(2k+8\) vertices and \(4k+11\) edges, with
\[
       3\le \operatorname{tw}(L_k)\le \operatorname{pw}(L_k)\le4,
                    \qquad g(L_k)=k+1 .
\tag{1}
\]
Its maximum degree is \(k+3\), and every other vertex has degree at most three. Thus no function of treewidth, or of pathwidth, bounds the number of required distinct labels even under bipartiteness. The exact value three or four for these widths is not needed and is not claimed.

## 2. Construction and core facts

Let \(C_k\) be the unaugmented open-strip core from [P, §2]:
\[
 V(C_k)=\{u,v,a_1,\ldots,a_k,b_1,\ldots,b_k\},
\]
\[
 E(C_k)=\{ua_i,vb_i,a_i b_i:1\le i\le k\}
        \cup\{b_i a_{i+1}:1\le i<k\}.
\tag{2}
\]
The cyclic strip is originally the graph \(H_k\) of Araújo–Cohen–Giroire–Havet [ACGH], §3 Proposition 3; the wraparound edge was deleted in [P]. It is bipartite with classes \(\{u,b_1,\ldots,b_k\}\) and \(\{v,a_1,\ldots,a_k\}\). Take an independent ordinary three-dimensional cube graph \(Q_3\) with binary-string vertices \(\{0,1\}^3\), adjacent if they differ in exactly one bit. Identify its antipodal vertices \(000,111\) with the core poles \(u,v\), respectively, and make no other identifications. Denote the union by \(L_k\). In the cube, 000 and 111 are in opposite bipartition classes by parity of the bit sum, exactly as the core poles are. Therefore the two consistent bipartitions give a bipartition of \(L_k\). The graph is simple and connected, since the components share just the two poles, which are not adjacent in either. The cube contributes six new vertices and its twelve edges, to the core counts \(2k+2\) and \(4k-1\), giving the stated counts. Each pole gains three incident edges; all six other cube vertices have degree three. The remaining degrees are those of the core.

We recall two precisely stated facts proved in [P]; both may also be read directly from the following four-cycle inequalities.

First, in any good labeling of \(C_k\), if neither directed pole-to-pole monotone path exists, then the core uses at least \(k+1\) distinct labels. For convenience this is the argument. Put \(A_i,B_i,P_i,Q_i\) for the labels of \(ua_i,vb_i,a_ib_i,b_i a_{i+1}\), respectively. Every four-cycle of a good labeling has strictly alternating high and low labels, even if other labels tie, since its two complementary length-two paths between each opposite pair must be strictly monotone in opposite directions. Reverse all inequalities by negating all labels if necessary to assume \(A_1<P_1\). If \(A_i<P_i\), the four-cycle with labels \(A_i,P_i,Q_i,A_{i+1}\) gives \(A_i<A_{i+1}\) and \(Q_i<A_{i+1}\). The forbidden path \(v,b_i,a_{i+1},u\) forces \(B_i>Q_i\); the four-cycle with labels \(B_i,Q_i,P_{i+1},B_{i+1}\) then gives \(P_{i+1}>B_{i+1}\). The forbidden path \(v,b_{i+1},a_{i+1},u\) forces \(A_{i+1}<P_{i+1}\). Induction yields \(A_1<\cdots<A_k<P_k\). This is the same lower-bound mechanism as [P, §3], and only the absence of monotone pole paths is needed.

Second, the assignment
\[
 A_i=i,\quad B_i=k+1-i,\quad P_i=k+1\ (1\le i\le k),
                          \qquad Q_i=1\ (1\le i<k)
\tag{3}
\]
is a good labeling of \(C_k\), with neither pole-to-pole monotone direction. Its complete monotone path endpoint classification was proved in [P, §4.1]: a path avoiding the poles follows the alternating chain and has length at most two; a path through \(u\) with endpoints away from the poles starts at \(a_i\) or \(b_{i-1}\) and ends at \(a_j\) or \(b_j\), with \(i<j\); a path through \(v\) starts at \(b_i\) or \(a_{i+1}\) and ends at \(b_j\) or \(a_j\), with \(i>j\). These classes have disjoint ordered endpoint pairs by the index differences. For endpoints at a pole, every internal core vertex is reachable from each pole, while the vertices reaching \(u\) are all \(a_i\) and \(b_1,\ldots,b_{k-1}\); those reaching \(v\) are all \(b_i\) and \(a_2,\ldots,a_k\). Each is unique. In particular
\[
                         a_1\not\to v,\qquad b_k\not\to u
\tag{4}
\]
in nondecreasing core paths. The only nondecreasing core path to \(u\) from a nonpole vertex having last fan label 1 is \(a_1,u\): any preceding chain edge at \(a_1\) is high and would decrease. Likewise the only one to \(v\) with last fan label 1 is \(b_k,v\). Every core edge at either pole is at most \(k\).

## 3. The antipodal cube saturates both directions in every good labeling

We use the following simple structural fact, distinct from the sorted-coordinate explicit labeling. **For every good labeling of the ordinary cube \(Q_3\), every ordered pair of distinct vertices has a nondecreasing path** (in particular both directions between antipodes).

Here is an elementary proof independent of any characterization of extremal good graphs. A good labeling may be perturbed slightly to make all edge labels distinct, preserving goodness, because every nondecreasing path for the refined order was already nondecreasing in the initial weak order. Sort the twelve edges in the perturbed order. For each vertex initially store just its own token. As each edge \(ab\) is processed, replace the token sets at both endpoints by their union. These sets are always disjoint immediately before that edge in a good labeling. To see this, for any token \(s\) its reachability set after processing any prefix consists precisely of vertices reachable by increasing simple paths from \(s\) using the prefix; this holds by induction while no processed edge has both endpoints already reached by the same token. If such an edge \(ab\) exists for the first time, let \(P_a,P_b\) be the existing paths from \(s\) to the endpoints. The new edge would give a second simple increasing path to one endpoint: if \(P_a\) avoids \(b\), extend it to \(b\) via \(ab\); otherwise \(P_a\) includes \(b\) before \(a\), so \(P_b\) cannot include \(a\). Indeed if both included the other's endpoint, the two earlier paths to each endpoint would have different final labels/order and goodness would fail already. More explicitly, goodness of the prefix gives that the initial segment of \(P_a\) to \(b\) is exactly \(P_b\); it avoids \(a\) because \(P_a\) is simple. Then extend \(P_b\) to \(a\). The second path is distinct because it uses the new edge. Thus a good labeling guarantees disjointness at every step, and the token sets indeed equal the stated reachability sets.

For the cube there are eight initial vertices, each of degree three. If \(r(z)\) denotes a token-set cardinality at a vertex \(z\), the sum of logarithms \(\sum_z \log_2 r(z)\) begins at zero. At an edge whose pre-edge disjoint sets have sizes \(a,b\), this sum increases by
\[
            2\log_2(a+b)-\log_2 a-\log_2 b\ \ge 2
\tag{5}
\]
by \((a+b)^2\ge4ab\). The graph has twelve edges, so the final sum is at least 24. But every cardinality is at most eight, hence the final sum is at most \(8\log_2 8=24\). Equality forces all eight final sets to have cardinality eight, not merely the average. This proves full reachability for the perturbed strict labeling; since every such path remains nondecreasing in the original labeling, the assertion follows.

This log-growth argument is the elementary token-set form of the sharp \(\frac12 n\log_2 n\) extremal edge bound for good graphs of Mehrabian–Mitsche–Pralat [MMP]. We do not claim that bound as new; only use its elementary equality case for the cube, with proof included. It applies because the cube achieves \(12=\frac12(8)\log_2(8)\).

Now a good labeling of \(L_k\) restricts to a good labeling of the cube, which occupies both ordered directions between \(u,v\). It also restricts to the core. A monotone core pole-to-pole path would be distinct from the cube path in the same direction (the path edge sets belong to different components), contrary to goodness. Thus neither pole direction occurs within the core. The first fact of §2 gives \(g(L_k)\ge k+1\).

## 4. Optimal simultaneous labeling

Use (3) on the core. In the cube, give all edges which flip the first, second and third coordinates the labels \(1,2,k+1\), respectively. They are distinct since \(k\ge2\) and lie in the same allowed set \(\{1,\ldots,k+1\}\). In this labeling every pair of distinct cube vertices has exactly one nondecreasing simple path: it flips the differing coordinates in strictly increasing label order. Indeed a coordinate cannot be repeated in a nondecreasing simple path, because all steps between two uses of that coordinate would also have its same label, and hence would flip that same coordinate. Consecutive flips of the same bit immediately repeat the prior vertex. Thus every step flips a new coordinate, and the differing-coordinate set is determined by the endpoints, with its unique sorted order. In particular the antipodal path in either direction uses all three labels, beginning at 1 and ending at \(k+1\).

We show the whole labeling of \(L_k\) is good. A simple path passing from one component to the other can change components only at \(u,v\). Because it cannot revisit a pole, each pole can serve as a switching vertex at most once. Even if an endpoint itself is a pole, the subsequent path still cannot revisit that endpoint. The following cases account for all possible crossings.

**Endpoints both in the core, including pole endpoints.** A path entirely in the core is unique if present. A path using cube edges must have a nonempty cube segment with endpoints at distinct poles, since it cannot enter and leave at the same pole without repeating that vertex. This includes a cube segment whose entry or exit is an endpoint. Its labels begin at 1 and end at \(k+1\). After that segment, no core edge can be used because all core edges at the exit pole have labels at most \(k\), smaller than \(k+1\). Thus the exit pole is the terminal endpoint. Before the cube segment, the incoming core part must use a last edge of value at most 1. Consequently by §2 it is either empty, or \(a_1,u\) when the entry pole is \(u\), or \(b_k,v\) when it is \(v\). The only ordered endpoint pairs of these crossing paths are therefore
\[
                           u\to v,\quad v\to u,\quad
                           a_1\to v,\quad b_k\to u .
\tag{6}
\]
They have no nondecreasing core paths, by (4) and the absence of core pole paths. The cube segment and each optional core prefix are unique, so there is exactly one candidate crossing path per pair in (6). There can be no further switching since a further core continuation was just excluded.

**Endpoints both in the cube, including pole endpoints.** Any path using core edges would contain a core segment from one pole to the other, possibly beginning or ending at a pole endpoint. Such a nondecreasing core segment does not exist. A core excursion returning to the same pole repeats that vertex and is not simple. Thus the only possibilities are paths within the cube, each unique.

**Start in the interior of the core, end in the interior of the cube.** Here “interior” means excluding the shared poles. A simple path switches once, via one of the poles, since the two endpoints belong to different components and three switches would repeat one of the two poles. For each fixed switching pole, the two monotone component paths are unique if they exist. If the last edge entering that pole from the core has label greater than 1, its subsequent cube segment cannot flip coordinate 1. Therefore its cube endpoint must have the same first bit as the chosen switching pole. The poles have opposite first bits, so no endpoint can qualify for both switching poles on two paths having last core labels greater than 1. The only exceptional incoming core paths with last label 1 are \(a_1,u\) and \(b_k,v\) by §2. But their starts \(a_1,b_k\) cannot reach the other pole at all by (4), so in either exceptional case no alternative switching pole is possible. Thus every such ordered pair admits at most one nondecreasing path.

**Start in the interior of the cube, end in the interior of the core.** Again exactly one switch is possible. For each switching pole the two component paths are unique. The first core edge after the switch has label at most \(k\), so the preceding cube segment cannot flip coordinate 3 of label \(k+1\). Its starting cube vertex must therefore have the same third bit as the switching pole. The poles have opposite third bits, so at most one switching pole qualifies. This proves uniqueness here too.

The cases cover every ordered pair, because any pole endpoint belongs to both components and its pair is included in one of the first two cases. All possible paths are simple by assumption; in the fixed-switch comparisons we use only necessary conditions, so even a putative concatenation that revisits a vertex cannot create an unaccounted simple path. This proves that the combined labeling is good, with exactly \(k+1\) distinct labels. Together with §3 it establishes the exact label cost.

## 5. Width bound

A path decomposition of the core of width three has bags \(\{u,v,c_i,c_{i+1}\}\) for \(1\le i<2k\), where \(c_{2i-1}=a_i,c_{2i}=b_i\). The cube with its antipodal poles removed is a cycle of length six; this follows directly from the binary cube, since the three one-bit vertices and three two-bit vertices connect alternately by two internal edges at each vertex, forming a connected six-cycle. Name them \(z_1,\ldots,z_6\) in cyclic order. Append to the core decomposition the four bags
\[
                     \{u,v,z_1,z_i,z_{i+1}\},
                          \qquad i=2,3,4,5 .
\tag{7}
\]
They contain every cycle edge, including \(z_1z_2,z_6z_1\), and every edge from a pole to one of these vertices. Each vertex appears in contiguous bags; the poles are present throughout. This is a path decomposition with largest bag size five, giving \(\operatorname{pw}(L_k)\le4\). The cube has a \(K_4\) minor, for example branch sets \(\{000\},\{001,011\},\{010,110\},\{100,101,111\}\): each is connected, and the six pairwise adjacencies follow from bit flips \(000\!-\!001,\ 000\!-\!010,\ 000\!-\!100,\ 011\!-\!010,\ 001\!-\!101,\ 110\!-\!111\). Thus treewidth is at least three. This finishes (1).

## 6. Scope and references

This is the exact bipartite version of the unbounded-label phenomenon, with widths confined to three or four. It is a separate stronger restriction from the planar parent; we make no claim that the present construction is planar. Its degree grows with \(k\), so the source Question 2 remains unaddressed. The decision problem itself at bounded treewidth remains open; the theorem only rules out the bounded-distinct-label route even for bipartite instances.

[P] B. Stone, *Good edge-labelings can require arbitrarily many labels at pathwidth three*, January 2, 2027, companion planar proof §§2–4. Actual immutable repository proof: https://github.com/blakestone-x/math/blob/7a4e5c96250bd0ba350cca03d7d662ee190c8802/Graph-Theory/AndradeAraujoMorelleSauSilva-GoodEdgeLabelings-Question1Negative-PlanarPathwidthThreeUnboundedExactLabelCost-20270102/proof.md .

[AAMSS] D. de Andrade, J. Araújo, L. Morelle, I. Sau and A. Silva, *On the parameterized complexity of computing good edge-labelings*, JCSS 157 (2026), Article 103752, DOI 10.1016/j.jcss.2025.103752. Exact Further Research Question 1 and Question 2. https://www.sciencedirect.com/science/article/pii/S0022000025001345 .

[ACGH] J. Araújo, N. Cohen, F. Giroire and F. Havet, *Good edge-labelling of graphs*, Discrete Applied Mathematics 160 (2012), 2502–2513, DOI 10.1016/j.dam.2011.07.021, §3 Proposition 3. The cyclic strip and its forced alternating-label argument are prior. https://www-sop.inria.fr/members/Frederic.Giroire/publis/2012-DAM-good-edge-labeling.pdf .

[MMP] A. Mehrabian, D. Mitsche and P. Pralat, *On the Maximum Density of Graphs with Unique-Path Labelings*, SIAM Journal on Discrete Mathematics 27 (2013), DOI 10.1137/120898528, actual publisher https://epubs.siam.org/doi/10.1137/120898528 . The preprint title is *On the Maximum Density of Graphs with Good Edge-Labellings*, arXiv1211.2641. Their sharp bound \(\frac12 n\log_2 n\) is an antecedent of §3, not claimed new.

Exact direct finite diagnostic GoodEdgeLabelings-AntipodalCubeExactWeakMonotoneDiagnostic-20270102.js tested all ordered monotone simple paths for k=2 through 100, 1,470,810 path states, PASS. The finite checks are diagnostics only. Independent cold checks by root, prior, discovery and geometry all HARD on 17,075-byte proof and 17,678-byte pinned editorial revision. Fresh dual statement-only plus normalized unordered catalogue prior gate as of 13:43 UTC WRS 14,045 titles, AIRR 5,391 titles and abstracts, both top-ten exact source screens, no matching result; nearest AIRR quantum synchronous score and WRS degree-monotone vertex paths are mathematically distinct. Current original Q1 confirmed; MMP source credited for extremal density. Scoped GREEN. No external peer-review claim.
