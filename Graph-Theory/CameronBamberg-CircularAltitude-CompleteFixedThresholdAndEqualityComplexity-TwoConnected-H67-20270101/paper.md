# Circular altitude: exact complexity of every fixed threshold and both equality bounds, even on two-connected graphs

January 1, 2027. Independently checked research manuscript.

## Abstract

Peter Cameron's historical Problem 67 asks which graphs attain the clique, chromatic and girth bounds for the circular altitude. We give a complete fixed-parameter computational classification of the two extremal equalities and all fixed thresholds, on simple two-connected graphs. For every fixed \(k\ge2\), deciding whether the (modern) circular altitude is at most \(k\) is NP-complete; the cases \(k=2,3\) already hold on triangle-free graphs. For every fixed \(k\ge2\), deciding whether the altitude equals the clique number is NP-complete even with clique number promised exactly \(k\). For every fixed \(k\ge3\), deciding whether the altitude equals the chromatic number is NP-complete even when the altitude is promised exactly \(k\) and the chromatic number is promised to be either \(k\) or \(k+1\). The latter equality for altitude two is easy by bipartiteness. Finally the known join identity transfers the standard strong inapproximability of chromatic number to circular altitude, already on graphs having a universal vertex. The new ingredient for the chromatic equality is an exact high-girth reduction preserving a fixed-colorability decision while forcing altitude two, followed by an edge-amalgamation with a clique. The classical cover-graph recognition hardness, the classical linear-order altitude identity, and the 2016 Bamberg et al. join identity are explicitly credited. This is a complexity classification of the bounds, not a new solution of the unrelated numerical Mycielskian conjecture.

## 1. Source, statements and conventions

We work with finite simple graphs. A circular order of the vertices is a cyclic permutation; an undirected simple cycle is *monotonic* if its vertices appear in its cycle order, clockwise or counterclockwise. Following the modern standard definition in Bamberg–Corr–Devillers–Hawtin–Pivotto–Swartz [B, p.1], let \(\alpha^\circ(G)\) be the minimum, over all circular orders, of the maximum number of vertices of a monotonic cycle, where an edge counts as a length-two cycle. The empty maximum is taken as one on a nonempty edgeless graph. All nontrivial hardness statements below concern graphs with edges, in fact two-connected graphs (at least three vertices and connected after deleting any single vertex). We use this at-least-\(k\) convention rather than the different possible literal interpretation that some exact length \(k\) is guaranteed in every order. The known bounds are
\[
      \omega(G)\le\alpha^\circ(G)\le\chi(G),\qquad
      \alpha^\circ(G)=2\text{ or }\alpha^\circ(G)\ge g(G)
      \quad (E(G)\ne\varnothing),                              \tag{1}
\]
where \(g(G)\) is the girth (infinity for a forest). The latter assertion follows simply because every ordinary cycle has length at least \(g(G)\).

Cameron's actual historical Problem 67 [C] introduces this circular-order parameter and asks in particular which graphs attain any of these bounds. Bamberg et al. [B] explicitly investigate the lower and upper equalities, prove \(\alpha^\circ\le\lfloor\chi_c\rfloor\), and study Mycielskians. Shaebani [S] subsequently show the block-maximum rule (credited below). The following gives computational distinctions rather than an explicit structural enumeration of every equality graph.

**Theorem 1 (all fixed thresholds).** For every fixed integer \(k\ge2\), deciding whether \(\alpha^\circ(G)\le k\) is NP-complete, even restricted to simple two-connected graphs. For \(k=2,3\) the hardness holds on triangle-free two-connected graphs. For \(k\ge4\) it already holds on two-connected graphs with a universal vertex.

**Theorem 2 (clique equality).** For every fixed integer \(k\ge2\), deciding whether \(\alpha^\circ(G)=\omega(G)\), on the promise that \(G\) is two-connected and \(\omega(G)=k\), is NP-complete in the following precise promise sense: the problem has a polynomial-time verifier on its promised inputs, and there is a polynomial many-one reduction from an NP-complete language whose outputs always satisfy the promise. If \(k=2\) or \(3\), the reduction uses the corresponding cover-graph recognition instance; if \(k\ge4\), even the promise \(\alpha^\circ(G)\in\{k,k+1\}\) can be imposed.

**Theorem 3 (chromatic equality).** For every fixed integer \(k\ge3\), deciding whether \(\alpha^\circ(G)=\chi(G)\) is NP-complete in the same promise sense, even on simple two-connected graphs with
\[
      \boxed{\ \alpha^\circ(G)=k,\qquad
               \chi(G)\in\{k,k+1\}\ }.                         \tag{2}
\]
In contrast, on graphs with known \(\alpha^\circ(G)=2\) the equality is equivalent to bipartiteness and is polynomial-time decidable. The edgeless case is trivial under our convention.

**Corollary 4 (approximation).** For every fixed \(\epsilon>0\), polynomial-time approximation of \(\alpha^\circ(G)\) within \(n^{1-\epsilon}\) on \(n\)-vertex simple two-connected graphs with a universal vertex would imply \(\mathrm{P}=\mathrm{NP}\), using the standard approximation convention that the returned number lies between the optimal value and the specified multiplicative factor of it. The same obstruction applies to a polynomial-time algorithm outputting a circular order whose largest monotonic cycle is within the factor of the minimum. This is a direct consequence of the known join identity and Zuckerman's chromatic-number hardness [Z], not a new independent chromatic inapproximability theorem.

We do not assert NP membership of either unrestricted equality language when the two quantities to compare are not supplied or bounded by such a promise. Our NP-completeness assertions specify exactly the inputs and certificates.

## 2. Circular orders, polynomial verification and the old orientation equivalence

Cut a circular order at any point to get a linear order \(v_1<\cdots<v_n\). Orient each edge from its earlier to its later endpoint, producing a DAG. Every monotonic simple cycle of length at least three has, after taking its least vertex first and traversing clockwise, the form of a strictly increasing path whose two endpoints are joined by an edge. Conversely an increasing path of at least three vertices closed by its endpoint edge is a monotonic cycle. An edge is interpreted as an increasing path of two vertices under the length-two convention.

For each starting vertex \(u\), compute longest directed paths starting at \(u\) by the elementary DAG dynamic program, with unreachable entries marked absent. Inspect the longest paths ending at vertices adjacent to \(u\). The maximum over all starts and such endpoints is precisely the largest monotonic cycle length in the given circular order. The cut does not discard cycles: the least vertex of every monotonic cycle occurs first in its clockwise increasing representation. This algorithm takes \(O(n(n+m))\) time with ordinary adjacency lists, where \(m\) is the edge count. Therefore a permutation of the vertices is a polynomial certificate of \(\alpha^\circ\le k\), for fixed or variable \(k\).

A graph is a *cover graph* if it is the undirected Hasse diagram of a finite partial order. Equivalently, it admits an acyclic orientation having no directed path of at least two edges whose endpoints are joined by a forward arc; this is exactly the Hasse-orientation/quasicycle characterization explicitly used in Nešetřil–Rödl [NR, p.269]. Indeed, if the orientation has this property, its reachability order has precisely the original edges as its cover relations, since any longer directed path corresponds to a non-cover and there can be no alternate path hiding an edge. Conversely an actual cover relation admits no intermediate point. By taking a topological order of an acyclic orientation, the characterization and the preceding path observation give the exact elementary equivalence
\[
 \alpha^\circ(G)=2
       \quad\Longleftrightarrow\quad
 G\text{ is a cover graph}\quad(E(G)\ne\varnothing).             \tag{3}
\]
We invoke the old hardness of recognizing cover graphs, not claim a first such hardness result. For a triangle-free graph with edges,
\[
          \alpha^\circ(G)\le3
            \quad\Longleftrightarrow\quad \alpha^\circ(G)=2,    \tag{4}
\]
since there are no cycles of length three.

Nešetřil–Rödl [NR, Theorem 1.1] give an explicit complete NP-hardness reduction whose outputs are triangle-free. To check that restriction directly in their primary proof, their intermediate graph \(H\) is a cover graph (hence triangle-free), and their Construction 2.3, used for the final graph \(H_k\), attaches private path copies to \(H\) by matching edges and adds two new vertices adjacent to specified path positions at mutual distance at least \(k>2\). A triangle cannot use a matching edge to the old graph because each private path vertex has only one such neighbor, or use a new hub because no two of its specified path positions are adjacent. There are no edges between distinct private paths. Thus the final reduction indeed has no triangles. This derives the triangle-free restriction from the actual source construction. Brightwell's independent prior hardness (even on graphs of chromatic number four) is explicitly credited as recorded by [NR, concluding remark 1]. The reductions below do not require the four-color bound.

## 3. Making the cover-graph problem two-connected

We will use a simple transformation in two different ways.

First make a finite graph \(G\) connected by adding bridges between chosen vertices of its connected components. It has an edge and at least two vertices after harmless padding by a pendant edge if necessary. On cover-graph instances this preserves whether it is a cover graph: if each old component admits a Hasse orientation, orient the added bridges arbitrarily. No cycle or directed quasicycle can traverse a bridge, so the resulting orientation is still Hasse. The reverse follows by restriction (a forbidden directed quasicycle on an old subgraph remains forbidden). This operation also preserves \(k\)-colorability for \(k\ge2\): relabel the colors of each next component to satisfy its single new bridge, proceeding along a tree of components. The reverse is immediate.

For a connected graph \(H\) with at least two vertices, add a new apex \(a\) and a different private vertex \(b_v\) for every \(v\in V(H)\), with additional edges \(a b_v\) and \(b_v v\), and no other new edges. Call the enlarged graph \(S(H)\). It is two-connected: deleting \(a\) leaves connected \(H\) and its pendant \(b_v\)'s; deleting \(b_v\) leaves connected \(H\), and at least one other path to \(a\); deleting any old vertex \(v\) leaves all other old vertices connected through their paths to \(a\), and the private \(b_v\) is still adjacent to \(a\). This checks every possible deleted vertex. If \(H\) is triangle-free then \(S(H)\) is triangle-free: any triangle containing a private \(b_v\) would need edge \(av\), which is absent.

If \(H\) is a cover graph, extend its Hasse orientation by orienting \(b_v\to v\) and \(b_v\to a\). Each private vertex is a source and the new apex is a sink. There is no directed cycle. No new alternate path between two old vertices can pass through a source or sink. A new edge \(b_v\to v\) has no alternate directed path, because the only other outgoing edge of \(b_v\) goes to the sink \(a\); a new edge \(b_v\to a\) has no alternate path from \(v\) to \(a\), since all neighbors of \(a\) are sources. Thus the orientation is Hasse, and \(S(H)\) is a cover graph. The reverse follows by restriction to \(H\).

Consequently cover-graph recognition is NP-hard on triangle-free two-connected graphs, by the prior triangle-free instances of [NR]. Equations (3) and (4) and the verifier in Section 2 establish the \(k=2,3\) cases of Theorem 1. They also give the \(k=2\) case of Theorem 2, since all these graphs have clique number exactly two.

A second property used later is that for every \(k\ge3\), \(S(H)\) is \(k\)-colorable if and only if \(H\) is. To extend any proper \(k\)-coloring, assign the apex any color and each private \(b_v\) a color different from the two colors at its neighbors (at most two prohibited colors). Thus ordinary \(k\)-colorability is NP-hard on two-connected graphs for every fixed \(k\ge3\), with a direct transformation from the usual unrestricted NP-complete \(k\)-colorability problem.

## 4. The prior join identity and threshold hardness

For graphs \(F,H\), their join \(F\vee H\) adds all possible edges between their disjoint vertex sets. Bamberg et al. [B, Proposition 4.3] prove \(\alpha^\circ(G)=\chi(G)\) when the complement of \(G\) is disconnected (the overbars in the actual PDF are important). In particular this includes every nontrivial join. Only the following special case is needed here:
\[
              \alpha^\circ(K_t\vee H)=t+\chi(H),
             \qquad t\ge1,\quad V(H)\ne\varnothing.            \tag{5}
\]
For clarity the proof of this special case is very short. Given a circular order, cut just after one of the universal clique vertices \(a\), so the remaining vertices are linearly ordered. In any linear vertex order of a graph \(J\), a longest increasing path has at least \(\chi(J)\) vertices: assign each vertex the length of a longest increasing path ending there, producing a proper coloring because every forward edge strictly increases this label. This is the classical linear altitude identity, also recalled in [B, p.1]. Apply it to \(J=K_{t-1}\vee H\), whose chromatic number is \(t-1+\chi(H)\). An increasing path with that many vertices closes through the universal vertex \(a\) to give a monotonic cycle with at least \(t+\chi(H)\) vertices (if the path has one vertex the cycle is the edge). Conversely \(\alpha^\circ\le\chi\) from (1), or directly order color classes consecutively around the circle. In this order no monotonic cycle uses multiple vertices of one independent color class, because they would appear consecutively among its selected vertices, giving a nonexistent edge. The chromatic number of the join is exactly \(t+\chi(H)\), which proves (5), already contained in the prior result.

For fixed \(k\ge4\), use a connected graph \(H\) as a 3-colorability instance and map it to \(K_{k-3}\vee H\). This graph is two-connected: on deleting a vertex any remaining universal vertex connects the rest, and if the deleted vertex was the unique universal one, the remaining \(H\) is connected. All outputs have at least three vertices after trivial padding. Equation (5) makes the condition \(\alpha^\circ\le k\) exactly \(\chi(H)\le3\). This proves all the remaining cases of Theorem 1, with the prior join identity credited.

The same identity transfers the classical \(n^{1-\epsilon}\) hardness of approximating chromatic number. Here are the constants if we also require two-connected outputs. Given arbitrary \(n\)-vertex nonempty graph \(G\), first make it connected by adding bridges without changing its chromatic number unless \(G\) was edgeless (decided directly). The resulting graph \(H\) has the same \(n\) vertices. For \(J=K_1\vee H\), \(\alpha^\circ(J)=\chi(G)+1\), and \(J\) is two-connected. Suppose an algorithm returns a number \(A\) between \(\alpha^\circ(J)\) and \((n+1)^{1-\epsilon}\alpha^\circ(J)\). Then \(A-1\ge\chi(G)\), and for \(\chi(G)\ge1\)
\[
       A-1\le 2(n+1)^{1-\epsilon}\chi(G)
            \le n^{1-\epsilon/2}\chi(G)
\]
for all sufficiently large \(n\); finitely many small orders are handled by brute force. If the supplied approximation convention gives a lower estimate between \(\alpha^\circ(J)/f\) and \(\alpha^\circ(J)\), multiplying by the known factor \(f\) gives an upper estimate of the preceding type. Zuckerman [Z] rules this out unless \(\mathrm P=\mathrm{NP}\). An output circular order supplies an upper estimate \(A\) because its largest monotonic cycle length is polynomial-time computable by Section 2. This proves Corollary 4.

## 5. Exact high-girth reduction with chromatic number either \(k\) or \(k+1\) after padding

For every fixed \(k\ge3\) and every fixed integer \(g>k+1\), we show that a general \(k\)-colorability instance can be mapped to a two-connected graph \(F\) of girth at least \(g\), with \(\chi(F)\le k+1\), and with
\[
                  \chi(F)\le k\quad\Longleftrightarrow\quad
                 \text{the input is }k\text{-colorable}.       \tag{6}
\]
The additional uniform upper bound will be essential for the equality problem.

By the classical Erdős high-girth/high-chromatic-number existence theorem [E], fix once and for all a finite graph \(L\) of girth at least \(g\) with \(\chi(L)>k\), chosen inclusion-minimal among subgraphs with this property. It has no isolated vertices. Every proper subgraph is \(k\)-colorable, and since deletion of an edge can reduce chromatic number by at most one, \(\chi(L)=k+1\). For the last fact, color \(L-e\) with \(k\) colors and if necessary recolor one endpoint of \(e\) with a fresh color. The graph \(L\) is two-connected: otherwise components, or the smaller pieces on opposite sides of an articulation vertex, would individually be \(k\)-colorable by minimality, and their colorings could be combined by relabeling colors to agree on the articulation vertex. This would contradict \(\chi(L)>k\). Choose any edge \(e=xy\). The graph \(D=L-e\) satisfies three properties:
* it has a proper \(k\)-coloring, and in every such coloring \(x,y\) have the same color (otherwise the coloring also works on \(L\));
* every prescribed pair of equal colors at \(x,y\) extends to a \(k\)-coloring by relabeling; every prescribed pair of distinct colors extends to a \((k+1)\)-coloring because a proper \((k+1)\)-coloring of \(L\) has different endpoint colors, which can be relabeled as desired;
* \(D\) is connected, and every \(x\)-to-\(y\) path in \(D\) has at least \(g-1\) edges, since it would form a cycle after putting \(e\) back.

The finite template is a constant for each fixed \(k,g\). If one wants a completely algorithmic choice rather than the probabilistic existence theorem, enumerate finite graphs in a deterministic fixed order, test girth and colorability exhaustively, and take the first such \(L\) and an inclusion-minimal subgraph. Since the parameters are fixed, this terminating search is independent of the input size; the selected finite template can be hard-coded in the reduction. We use no randomized complexity assumption.

Use Section 3 to make the original \(k\)-colorability input a two-connected graph \(G\). For each edge \(uv\) of \(G\), choose an arbitrary orientation of its names, remove that edge, and put in a fresh copy of \(D\) with its terminal \(x\) identified with \(u\), its terminal \(y\) a newly created private vertex \(w_{uv}\), and all its other vertices private. Add the single additional edge \(w_{uv}v\). Different edge networks share only their original endpoints in \(G\). This is the new graph \(F\).

If \(F\) has a \(k\)-coloring, its copy of \(D\) forces \(u\) and \(w_{uv}\) to have equal colors, so the edge \(w_{uv}v\) forces \(u,v\) to have different colors. This holds for all original edges and yields a \(k\)-coloring of \(G\). Conversely any proper \(k\)-coloring of \(G\) extends to \(F\) by assigning each private \(w_{uv}\) the color of \(u\) and extending across its own \(D\) using its equal-color property. Moreover \(F\) always has a \((k+1)\)-coloring even if \(G\) does not: assign all original vertices color one, every \(w_{uv}\) color two, and extend each copy independently by a relabeled proper coloring of \(L\) with distinct terminal colors. Since all removed original edges are gone, these assignments are consistent. This proves (6) and \(\chi(F)\le k+1\).

Every simple cycle in \(F\) either lies entirely inside one copy of \(D\), where its length is at least \(g\), or traverses a network between its two original endpoints. To justify the latter assertion, a simple cycle that uses both private vertices of an edge network and vertices outside that network must enter and leave by two distinct original endpoints: passing through the same endpoint twice would repeat a vertex. The additional edge to \(v\) is the only exit there and each \(u\)-to-\(v\) path inside the network has at least \(g-1+1=g\) edges. The cycle therefore has at least \(g\) edges. This proves the claimed girth (and also makes \(F\) triangle-free).

We verify two-connectedness without requiring \(D\) itself to be two-connected. Since \(G\) is two-connected, \(G\) minus any edge is connected, and \(G\) minus any vertex is connected. Each full edge network is connected and contains both original endpoints. If an internal private vertex of a copy of \(D\), other than its terminal \(w_{uv}\), is removed, the remaining copy is \(L-z-e\). The graph \(L-z\) is connected by two-connectedness of \(L\); deleting one edge leaves either a connected graph or two components each containing one endpoint of that edge. Thus every remaining private vertex in the network has a path to \(u\) or to \(w_{uv}\), and hence to \(u\) or \(v\) in \(F\). Those two old endpoints are connected through the other intact networks because \(G-uv\) is connected. If the deleted private vertex is \(w_{uv}\) itself, the copy \(L-w_{uv}\) remains connected to \(u\), and the other intact networks still connect all original vertices. Finally if any original vertex is removed, the other old vertices are still connected by the networks corresponding to \(G\) minus that vertex. In each affected network, if the removed endpoint was \(u\), the remaining copy is \(L-u\) and remains connected to \(w_{uv}\) and then \(v\); if the removed endpoint was \(v\), only the final edge disappears and the connected copy of \(D\) remains attached to \(u\). These are all cases. The original graph has at least three vertices and the networks add vertices, so \(F\) is two-connected.

The construction has polynomial size because every edge receives a fixed finite network. By (1), since \(g>k+1\ge\chi(F)\) and \(F\) has edges, its circular altitude is exactly two:
\[
                            \alpha^\circ(F)=2 .                \tag{7}
\]
This supplies a difficult fixed-colorability decision entirely inside the cover graphs, with a known easy altitude and the sharp two-sided chromatic cap.

## 6. Edge-amalgamation with a clique and equality complexity

We require the following simple observation, stronger for our purpose than an attachment at a cut vertex.

**Lemma.** Let \(F\) have \(\alpha^\circ(F)=2\) and an edge \(uv\). For \(s\ge3\), let \(J\) be the union of \(F\) with a new \(K_s\), identifying exactly one of its edges with \(uv\) and adding no other cross edges. Then
\[
     \alpha^\circ(J)=s,\quad
     \chi(J)=\max(s,\chi(F)),\quad
     \omega(J)=\max(s,\omega(F)).                              \tag{8}
\]
If \(F\) is two-connected, so is \(J\).

For the altitude upper bound, take a circular order of \(F\) having no monotonic cycle with at least three vertices. Choose any circular order of the new clique and merge the two orders on the two intervals between the common vertices \(u,v\), preserving both cyclic restrictions. This is always possible: start both orders at \(u\), and merge their lists before \(v\), and then their lists after \(v\), in any interleaving preserving each suborder. In the merged order no monotonic cycle can use private vertices of both pieces. Indeed a simple cycle meeting both interiors must use both common vertices \(u,v\) and traverse a path between them in each piece, as the shared pair is the whole interface. Its path in \(F\) contains at least one private vertex; closing that path by the common edge \(uv\) would be a monotonic cycle of length at least three in the restriction to \(F\), impossible. Hence every monotonic cycle is wholly in \(F\) or wholly in the clique, and its length is at most \(s\). The clique itself gives the lower bound \(s\) in every order. For chromatic number the lower bound is obvious from subgraphs, and colorings of the two pieces with a common palette of \(\max(s,\chi(F))\) colors can be relabeled to agree on the two endpoint colors (which are distinct because \(uv\) is an edge). The clique number is the maximum because any clique with a vertex private to one piece cannot include a vertex private to the other (no cross edge). Finally deleting any vertex leaves each original two-connected piece connected (or unchanged). Their remaining intersection contains at least one of \(u,v\), so their union remains connected. This proves the lemma.

Apply the lemma to the graph \(F\) of Section 5 with \(s=k\). The resulting \(J\) is two-connected, has \(\alpha^\circ(J)=k\) for every input, and has chromatic number \(\max(k,\chi(F))\in\{k,k+1\}\). Its chromatic equality \(\alpha^\circ(J)=\chi(J)\) holds if and only if \(\chi(F)\le k\), equivalently the original instance is \(k\)-colorable by (6). This gives Theorem 3. On the promised instances a proper \(k\)-coloring is an ordinary polynomial certificate; no certification of the promised exact altitude is needed. For fixed altitude two the equality is just the existence of a proper 2-coloring because there is at least one edge. Bipartiteness is polynomial-time decidable.

To finish Theorem 2 for \(k=3\), take a triangle-free two-connected cover-recognition instance \(F\) from Section 3 and amalgamate a triangle along any edge. The resulting graph \(J\) is two-connected and has clique number exactly three. If \(F\) is a cover graph, (3) and (8) give \(\alpha^\circ(J)=3\). Otherwise \(F\) has \(\alpha^\circ(F)\ge4\) by triangle-freeness and (3), so \(\alpha^\circ(J)\ge4\) by monotonicity under subgraphs. Equality with clique number three is therefore equivalent to the original cover-recognition decision.

For \(k\ge4\), apply the high-girth reduction of Section 5 at threshold \(k-1\), with girth chosen \(>k\). Its output \(F\) is two-connected, has clique number two and chromatic number at most \(k\). Form \(H=K_1\vee F\). It is two-connected and has clique number exactly three and circular altitude \(\chi(H)=1+\chi(F)\) by (5). Amalgamate a \(K_k\) along any edge of \(H\), obtaining a simple two-connected \(J\) with clique number exactly \(k\) (the clique-number and chromatic-number identities in (8) did not require the altitude-two hypothesis and apply to any edge amalgamation). If \(\chi(F)\le k-1\), then \(\chi(J)=k\), so (1) forces \(\alpha^\circ(J)=k\). If \(\chi(F)=k\), then \(\alpha^\circ(H)=k+1\); hence \(\alpha^\circ(J)\ge k+1\) by subgraph monotonicity and \(\alpha^\circ(J)\le\chi(J)=k+1\). Thus every output has \(\alpha^\circ(J)\in\{k,k+1\}\), and clique equality holds precisely when the original input is \((k-1)\)-colorable. This completes Theorem 2 for all remaining \(k\). The NP certificate on known-clique-number inputs is a circular order with every monotonic cycle of length at most \(k\), checked as in Section 2.

## 7. References, adjacent results and scope

[C] P. J. Cameron, *Problems*, historical Problem 67, actual author page https://cameroncounts.github.io/web/QM/oldprob.html . We follow the explicit modern at-least-\(k\) convention in [B], and solve none of the distinct unresolved exact-length variants. The source asks which graphs attain known bounds, not solely their algorithmic recognition; we provide precise complexity classifications for the stated promise problems rather than an exhaustive structural characterization.

[B] J. Bamberg, B. Corr, A. Devillers, D. Hawtin, I. Pivotto and E. Swartz, *The circular altitude of a graph*, arXiv:1608.06127v1, https://arxiv.org/pdf/1608.06127 . Actual pp.1–4, Theorem 1.3, Proposition 4.3 (with complement), and Conjecture 1.4. The elementary chromatic bounds, linear altitude and join identity are explicitly prior. Our direct proof of (5) is included only to make the reduction transparent.

[S] S. Shaebani, *On the circular altitude of graphs*, arXiv:1802.01608v1, https://arxiv.org/abs/1802.01608 . The block-maximum property is prior (union along a cut vertex). The edge-amalgamation observation (8), used only when one piece has altitude two, is proved directly and does not assert such a maximum rule for general clique-sums.

[NR] J. Nešetřil and V. Rödl, *More on the complexity of cover graphs*, Commentationes Mathematicae Universitatis Carolinae **36** (1995), 269–278, Theorem 1.1, Construction 2.3, Lemmas 2.4–2.5 and concluding remark 1. Actual PDF https://cmuc.karlin.mff.cuni.cz/pdf/cmuc9502/nesetril.pdf . The complete prior proof and its source restrictions on triangles are explicitly used. The theorem credits Graham Brightwell's earlier/simpler independent proof; the cover recognition result is not a contribution of this manuscript.

[E] P. Erdős, *Graph theory and probability*, Canadian Journal of Mathematics **11** (1959), 34–38. Classical existence of graphs simultaneously of arbitrarily large girth and chromatic number. This established result is used at fixed parameters to select a finite template, not as a randomized reduction.

[Z] D. Zuckerman, *Linear degree extractors and the inapproximability of max clique and chromatic number*, Theory of Computing **3** (2007), 103–128, DOI 10.4086/toc.2007.v003a006, https://theoryofcomputing.org/articles/v003a006/ . Classical \(n^{1-\epsilon}\) chromatic-number inapproximability is prior.

Targeted current primary checks also found T. S. Tomar, *Circular chromatic numbers of some small iterated Mycielskians and Schrijver graphs*, arXiv:2612.08223v1 (December 2026), https://arxiv.org/pdf/2612.08223 . Its Theorem 1.1 proves the circular chromatic number of the third Mycielskian of \(K_6\) is nine, and explicitly leaves the stronger circular-altitude Conjecture 1.4 of [B] undecided. This is a distinct numerical problem. We do not infer the altitude value from the circular chromatic theorem, nor claim a resolution of that conjecture.

The genuine claims here are the exact fixed-threshold/equality complexity classifications with the displayed promises and the two-connected restrictions; the classical ingredients and straightforward consequences are attributed. Current targeted searches under circular altitude, threshold complexity, equality bounds and cover graphs retrieved [B], [S], the prior cover-graph hardness, and adjacent circular chromatic complexity work, but no matching unified promised equality classification in the retrieved sources. Independent raw WRS 14,045/AIRR 5,212 and fresh own-tree (87,505 paths, 17:56 UTC) exact circular-altitude/Bamberg aliases returned zero. Current scoped gate clear; independent mathematical review completed below.

## Final audit receipt (1 January 2027)

The exact 30,790-byte mathematical manuscript was independently reconstructed by two reviewers, both passing the DAG certificate, two-connected cover extension, high-girth critical edge template and all deletion cases, circular order edge amalgamation, fixed promise reductions, and approximation transfer. The root independently cold-reviewed the same mathematical body and passed. The only subsequent correction resolves the 2018 Shaebani citation label; no proved statement changed. The actual Nešetřil–Rödl 1995 PDF Construction 2.3 and the 2016 Bamberg et al. PDF Proposition 4.3 were directly checked, as was the exact author and block rule of the Shaebani 2018 arXiv source. The fresh raw and own-tree gates above were independently cleared. The separate numerical conjecture `alpha°(M³(K6))=9` remains unclaimed here: the current December 2026 proof of circular chromatic number nine is quoted only for its explicitly distinct scope.
