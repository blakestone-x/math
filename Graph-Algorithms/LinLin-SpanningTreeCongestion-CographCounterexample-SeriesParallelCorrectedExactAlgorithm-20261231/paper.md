# Two counterexamples and a corrected exact algorithm for spanning-tree congestion on series-parallel graphs

## Abstract

A recent paper by Lan Lin and Yixun Lin claims (i) that every connected cograph admits an optimal spanning tree which is a star with some edges subdivided once (a quasi-star), and (ii) that the spanning-tree congestion of a two-terminal parallel composition equals the sum of the congestions of its children. Both assertions fail, even on simple unweighted graphs with six vertices. We give the two explicit counterexamples. For two-terminal series-parallel graphs, we replace the incorrect scalar recurrence with an exact two-state recurrence. It solves the decision problem in linear time on a decomposition tree, computes and constructs an optimum in O(m log(m+1)) operations in the unweighted case, and applies also to arbitrary nonnegative edge demands. For rational-weighted graphs the resulting optimization is strongly polynomial, with an elementary O(m²)-operation parametric algorithm independent of the magnitudes of the weights. Taking the maximum over blocks extends the exact algorithm to every graph of treewidth at most two. We do not resolve the remaining complexity question on arbitrary cographs.

## 1. Source and model

The primary source is Lan Lin and Yixun Lin, *Spanning tree congestion of cographs and series-parallel graphs*, Discussiones Mathematicae Graph Theory, online text indexed in late 2026, DOI 10.7151/dmgt.2649, https://www.dmgt.uz.zgora.pl/publish/pdf.php?doi=2649 (19 printed pages). We directly inspected its full text:

- Equations (1) and (2) on printed p.2 define congestion of a tree edge by the size of its fundamental cut in the original graph and minimize the maximum such size.
- Theorem 5 on printed p.7 asserts the existence of an optimal quasi-star for the cograph case. Definition immediately preceding specifies a star with some edges subdivided once. Procedures I–II and Algorithm 1, pp.10–13, enumerate these quasi-stars and Theorem 6 claims exact optimality and O(n^{3.5} log n) runtime.
- Section 4 pp.13–14 defines two-terminal graphs with series and parallel composition starting from individual edges. Figure 4 explicitly permits parallel edges (our counterexamples are simple). Lemma 7 on p.14 gives the correct max recurrence for series composition. Lemma 8 on p.15 gives Eq. (13), the sum recurrence for parallel composition. Algorithm 2 and Theorem 9 on p.16 implement these two recurrences and claim exact optimization in O(m) time.
- The cograph question was previously explicitly listed in the survey by Yota Otachi, *A Survey on Spanning Tree Congestion*, in *Treewidth, Kernels, and Algorithms*, LNCS (2020), and is still noted as the missing modular-width ≤2 case in *Parameterized Spanning Tree Congestion*, MFCS 2025, DOI 10.4230/LIPIcs.MFCS.2025.65, §3.2 (arXiv:2410.08314). Their hardness at modular-width 4 and treewidth-parameter hardness are not challenged here.

For a connected finite undirected graph H (parallel edges allowed, loops omitted), assign nonnegative rational demand w_e to every edge (the unweighted case uses w_e=1). Define

$$
c_H(S)=\sum_{e\in E(H): |e\cap S|=1}w_e,
\qquad
\operatorname{stc}(H,T)=\max_{e\in T}c_H(S_e),
$$

where S_e is either of the vertex sets of the two components of T−e. The notation |e∩S| here counts the endpoints of an individual edge, so every parallel edge contributes separately. Define stc(H) by minimizing over spanning trees T. For a single-vertex graph we set stc(H)=0. The weight represents the original edge's routed demand, not a cost or capacity of selecting that edge for the tree; weight-zero edges may be selected. This directly extends the source's objective.

## 2. A six-vertex cograph with no optimal quasi-star

Let G have vertices 0,1,2,3,4,5. Take two disjoint edges 01 and 23, and join their four vertices to the independent pair {4,5}. In symbols,

$$G=(K_2\sqcup K_2)\vee(K_1\sqcup K_1).$$

This is a cograph by its defining disjoint-union/join recursion. Degrees of the first four vertices are 3, and vertices 4,5 have degree 4. There is no dominating vertex.

The tree T with edges 01,04,05,23,24 is connected and acyclic, and the following table lists a component of each fundamental cut and its size.

| Tree edge | Component | Cut size |
|---|---|---:|
|01|{1}|3|
|04|{2,3,4}|4|
|05|{5}|4|
|23|{3}|3|
|24|{2,3}|4|

Indeed the cut of {2,3,4} has the two edges from 4 to {0,1} and the two edges from {2,3} to 5. The cut of {2,3} has one edge from each of these vertices to each hub. Thus stc(G)≤4. There are four pairwise edge-disjoint paths 4–i–5, i=0,1,2,3. In every spanning tree, an edge on the unique 4–5 path separates these two vertices; its fundamental cut must intersect all four original paths. Hence stc(G)≥4. Consequently stc(G)=4.

In contrast, every quasi-star spanning tree has congestion at least 5. To see this, choose its center u. Every vertex not adjacent to u in G must be the last vertex x of a two-edge branch u–y–x; the other vertex y must be adjacent to both u and x in G. The component of the tree minus uy away from u is exactly {x,y}. This fact uses the source's literal quasi-star definition, not just radius two.

* If u∈{4,5}, the other hub x is a nonneighbor, and y is one of the four matching endpoints. The cut has size d(x)+d(y)−2=4+3−2=5.
* If u is a matching endpoint, either endpoint x of the other matching edge is a nonneighbor. Its only common neighbors with u are the two hubs, so y is a hub and again the cut has size 3+4−2=5.

Conversely, the tree with center 4, star edges 4i (0≤i≤3) and edge 05 is a quasi-star with congestion exactly 5: its only nonsingleton branch is {0,5}, whose cut has size 5. Thus the optimum over quasi-stars is exactly 5.

This contradicts Theorem 5 and the optimality conclusion of Algorithm 1/Theorem 6. It does not disprove polynomial-time solvability on cographs; that complexity question is not answered by this correction. It also does not identify the complexity of computing a best quasi-star, which remains a legitimate restricted optimization.

## 3. A six-vertex simple two-terminal series-parallel counterexample

Let H=K_{2,3} have hubs b,t and intermediates a,x,y. Thus E(H)={at,ab,bx,xt,by,yt}. Choose terminals a,t. It is a two-terminal series-parallel graph: take the edge at in parallel with the series composition of ab and the parallel composition of the b–x–t and b–y–t paths.

Let G1 be the series composition of edge sa and H, with terminals s,t, and let G2 consist of one edge st. Form G=G1∥G2. All three graphs are simple unweighted TTSP graphs in exactly the primary source's definition.

The tree T={ta,tx,ty,xb,as} is a spanning tree in both G1 and G. The following table gives its cuts.

| Tree edge | Component | Cut in G1 | Cut in G |
|---|---|---:|---:|
|ta|{a,s}|2|3|
|tx|{x,b}|3|3|
|ty|{y}|2|2|
|xb|{b}|3|3|
|as|{s}|1|2|

These entries follow immediately by counting edges of H, sa, and (only in G) st. Both G1 and G have the three edge-disjoint b–t paths through a,x,y. The same fundamental-cut lower bound as in §2 shows that each has congestion at least 3. Thus

$$\operatorname{stc}(G_1)=3,\qquad \operatorname{stc}(G_2)=1,\qquad \operatorname{stc}(G)=3.$$

In particular Eq. (13) in Lemma 8 asserts 3=4 on this example. Algorithm 2 computes 4: on b–x–t and b–y–t it computes 1 each, then 2 for their parallel composition; series with ab gives 2, parallel with at gives 3; series with sa gives 3, and parallel with st gives 4. Theorem 9's specific algorithm is therefore not correct.

The same example gives an infinite family by replacing H with K_{2,q} for q≥3, keeping a as one intermediate and using q−1 internally disjoint b–t paths other than the one through a. Choose x≠a for the edge xb in the tree and join every intermediate to t. Both G1 and G have congestion q. Their parallel sum formula would give q+1.

The conceptual issue is that exterior paths add traffic only to edges of the selected s–t path, not to the possibly much larger congestions on branches off that path. Moreover the disconnected child in a parallel composition contributes its actual terminal split cut, not necessarily its standalone maximum congestion. Both terminal-sensitive quantities must be stored.

## 4. Two exact threshold states

A two-terminal series-parallel expression is a binary tree whose leaves are single weighted edges and whose internal nodes indicate series or parallel composition; children have disjoint edge sets and disjoint vertex sets except for the terminal identifications specified by the operation. All terminals of a constituent graph are distinct. Let H=(V,E;s,t) be any constituent graph, and fix a real threshold K≥0.

For a spanning tree T of H, distinguish edges on its unique s–t path from other tree edges. With external load x≥0, call T feasible if

$$
c_H(S_e)\le K\quad(e\notin P_T(s,t)),
\qquad
c_H(S_e)+x\le K\quad(e\in P_T(s,t)).
$$

Let C_H(K) be the greatest feasible x over all spanning trees, or −∞ if no tree is feasible even at x=0. It is either −∞ or a finite nonnegative real number attained by a tree. Finiteness follows because the terminal path is nonempty; all sets of trees are finite and weights are nonnegative. In particular feasibility for a given x≥0 is equivalent to C_H(K)≥x.

Next consider a spanning forest U of H with exactly two components, one containing s and the other t. For a forest edge e, remove it from its component and take the resulting side D_e disjoint from that component's terminal. Thus D_e contains neither s nor t. The forest is admissible if c_H(D_e)≤K for every forest edge. Let F_H(K) be the minimum of c_H(V_s(U)) over all admissible such forests, or +∞ if none exists. This includes the empty forest of a leaf graph, with one vertex per component. A finite minimum is attained.

The forest state's cut value F_H is not an upper bound on its internal edge cuts; those are independently enforced by admissibility. In particular F_H may exceed K. This separation is essential. The decision answer for H by itself is exactly C_H(K)≥0.

We use the conventions min(empty)=+∞, max(empty)=−∞; a candidate involving an infinite F in a sum or subtraction used for selection of a finite value is discarded. The sentinel −∞ is always below every nonnegative finite number.

## 5. Corrected recurrences

For a single edge of weight w,

$$C_H(K)=\begin{cases}K-w,&K\ge w,\\-\infty,&K<w,\end{cases}
\qquad F_H(K)=w.$$

For series H=A(s,u)*B(u,t),

$$
\boxed{C_H=\min(C_A,C_B),}
$$

$$
\boxed{F_H=\min\bigl(
 \{F_B: F_B<+\infty,~ C_A\ge F_B\}
 \cup
 \{F_A: F_A<+\infty,~ C_B\ge F_A\}
\bigr).}
$$

For parallel H=A(s,t)∥B(s,t),

$$
\boxed{C_H=\max\bigl(
 \{C_A-F_B:F_B<+\infty,~C_A\ge F_B\}
 \cup
 \{C_B-F_A:F_A<+\infty,~C_B\ge F_A\}
\bigr),}
$$

$$
\boxed{F_H=F_A+F_B,}
$$

where +∞ plus any nonnegative value or +∞ is +∞.

All right sides are evaluated at the same K. These are constant-size recurrences, not tables indexed over all possible cut values.

### 5.1. Why the restrictions have exactly these forms

In a spanning tree or an admissible two-component spanning forest on H, restriction to each child is an acyclic spanning subgraph of that child. Every connected component of that restriction must meet at least one of its terminals, since a component meeting no child terminal could never connect in the parent to either parent terminal. Thus the restriction to a child is either a spanning tree (child terminals connected) or a spanning two-component forest separating the child terminals.

In a series composition, a spanning tree requires both children to be trees, and a parent forest requires exactly one tree and one separating forest. If both are forests there are three components; if both are trees there is one. In a parallel composition, a spanning tree requires exactly one child tree and one separating forest, and a separating forest requires both child forests. Two child trees create a cycle (their internally vertex-disjoint terminal paths); two separating forests have two components. Conversely each indicated pair of child structures glues to the indicated parent tree or forest: connectivity follows from the terminal identifications and there is no cycle, either by inspection or by the resulting vertex/edge count.

This reasoning applies without any degree restriction and to parallel edges treated as separate edges.

### 5.2. Series composition: tree

Both child trees meet only at the common vertex u. For any tree edge of A, deleting it produces a component in A not containing u; the corresponding component in H is unchanged and its cut in H equals the cut in A. The same holds in B. Moreover the terminal path in H is the concatenation of the terminal paths in A and B. Thus exterior load x in the parent acts as exterior load x in each child, and feasibility is exactly x≤C_A and x≤C_B. Taking the greatest x proves the series-tree formula.

### 5.3. Series composition: forest

Suppose the A restriction is a tree and B is a separating forest. Let U be the B component containing u and V the B component containing t, and let b=c_B(U). The parent forest's s component is all of A together with U, and its t component is V. Thus its split cut equals b. An edge of the B forest has its terminal-free side entirely inside B and away from u,t, so its parent cut equals its B cut.

Consider an edge e of the A tree. If it is off the A terminal path s–u, its terminal-free side in A contains neither s nor u and is unchanged, so the cut equals the A cut. If it is on the s–u path, the side away from s contains u, hence in the parent forest the terminal-free side consists of that A-side together with U. The parent cut is precisely the A cut plus b: the disjoint A and B edge sets contribute separately, and the B contribution is exactly the split between U and V. Therefore parent admissibility is equivalent to admissibility of B and feasibility of the A tree with exterior load b.

If any B forest permits such a parent, then b≥F_B and C_A≥b, so C_A≥F_B. Conversely if F_B is finite and C_A≥F_B, take a B forest attaining F_B and an A tree feasible at exterior load F_B; their combination is admissible and has the smallest possible split cut among choices of this orientation. Exchanging A and B (and reversing the terminal orientation where needed) proves the other candidate. Minimizing gives the stated formula.

### 5.4. Parallel composition: tree

Suppose A is a tree and B a separating forest, with B split cut b. A B forest edge has the same terminal-free side in H and in B, hence its cut is unchanged. An A tree edge off its s–t path has a side containing neither terminal and has the same cut in H as in A. Deleting an edge on the A terminal path separates s,t; each B forest component joins the side with its own terminal. Thus the fundamental cut in H equals the A cut plus b. If the parent tree is to tolerate exterior load x, these path edges incur A cut plus b+x. Hence feasibility is exactly child B admissibility and child A feasibility with exterior load b+x.

The smallest admissible b is F_B, which is always preferable for nonnegative x. For this orientation the available exterior loads are precisely the interval [0,C_A−F_B], provided F_B is finite and C_A≥F_B, and otherwise none. The other orientation gives the symmetric interval. Taking the larger endpoint proves the parallel-tree formula.

### 5.5. Parallel composition: forest

Both children must be separating forests. Each terminal-free side after deleting a forest edge lies within that child away from the identified terminals; its cut is unchanged in H. So admissibility is independent in the two children. The parent s component consists of the union of both s components, and parent split cut is the sum of the child split cuts, since their edge sets are disjoint. The child minima may be simultaneously attained, proving the last formula.

These arguments prove both the necessity and sufficiency of every recurrence, including feasibility and sentinel conditions. Induction on the expression yields the exact decision theorem.

## 6. Algorithmic consequences

### 6.1. Linear-time threshold decision and recovery

Each leaf contributes constant arithmetic work, and every internal node performs a constant number of comparisons and additions/subtractions. Thus a supplied m-leaf expression gives an O(m)-operation, O(m)-space threshold test. For integer or rational weights this is exact arithmetic. For each finite C or F store which case attains the extremum (ties arbitrary). Reconstruct a witness top down, starting with a root tree. A stored tree attaining its maximal C is feasible for every smaller nonnegative exterior load, since the off-path conditions are unchanged and the path constraints are monotone. Each choice in §§5.2–5.5 uses stored child trees and forests in exactly these roles. Therefore one can output edge identifiers of a feasible spanning tree in O(m) additional operations; one can also reconstruct an optimal forest state if requested.

Let W=Σ_e w_e. Every tree has congestion at most W. For integral nonnegative weights the possible optima are integers between zero and W, so binary search followed by reconstruction costs O(m log(W+1)) arithmetic operations (or one decision when W=0). In particular for unweighted graphs W=m, giving O(m log(m+1)) time with standard integer word arithmetic. Rational weights can be scaled by the product of the positive denominators, whose bit length is no more than their total input bit length; the scaled integer bound has polynomial bit size. All intermediate nonnegative loads and cut values have at most the polynomial bit length of this bound. Thus the weighted algorithm is polynomial in input length, not a pseudopolynomial expansion of edge weights.

### 6.2. Strongly polynomial exact optimization by symbolic threshold tests

There is also a direct strongly polynomial algorithm. We describe it to avoid a hidden dependence on the numerical sizes of the demands. Work with the original rational weights and retain symbolic affine functions of K. For any fixed branch trace of the threshold computation, every finite C value is K−a for a rational constant a independent of K, and every finite F value is a rational constant b independent of K. At a leaf this is immediate; series min compares two functions of the first kind, forest choices compare constants or a C against a constant F, parallel subtraction preserves the first kind, and parallel F adds constants. Sentinel cases are handled as in §5. Consequently every decision during symbolic evaluation is either constant or a comparison of K with a single rational constant θ computed by a constant number of arithmetic operations.

Let L=−1 and U=W. We know L is infeasible (all demands nonnegative), and U feasible. We do not run the physical threshold algorithm on a negative number; if a comparison threshold θ<0 is queried its feasibility is simply false. Extend the mathematical decision predicate to K<0 by this convention. For K≥0 the recurrences are exact. Track the open interval (L,U); if it meets negative K, initially determine whether K=0 is feasible by one numeric test and return 0 if yes; otherwise replace L by 0. Thereafter all K in the interval are positive. At a nonconstant symbolic comparison with θ∈(L,U), run the numeric decision algorithm at θ. If feasible, replace U by θ; otherwise replace L by θ. If θ is not strictly inside the interval, its relation to every K in that interval is already known. Continue the symbolic evaluation along the branch true uniformly on the resulting open interval, excluding equality at its endpoints. The invariant is that L is infeasible, U is feasible, and all previous symbolic comparisons are fixed throughout (L,U).

There are O(m) comparisons along any one branch trace. Each costs at most one O(m)-operation numeric decision. The final symbolic answer is constant throughout the remaining open interval. It cannot be true there: the feasible set is closed and monotone, since it is [stc(H),∞) for a finite collection of trees, and feasibility of every K>L would force feasibility at L. Thus the final symbolic answer is false throughout (L,U), and U is exactly the optimum. Rerun numeric decision and recover the stored witness at U.

This is O(m²) arithmetic operations and comparisons, independent of weight magnitudes. To make the bit-size assertion explicit, every constant created symbolically is an integer linear combination of input weights with coefficient bit lengths O(m), because the trace uses O(m) additions or subtractions. With all weights written over the common denominator product their numerator bit lengths remain polynomial. Numeric calls use θ of this form and the same polynomial arithmetic bounds. Thus the optimization is strongly polynomial in the ordinary rational-input sense.

### 6.3. All graphs of treewidth at most two

We use only the classical structural characterization that every biconnected block of a K4-minor-free graph is a two-terminal series-parallel graph (single-edge blocks are included). One explicit primary statement is in E. Cosme Llópez and D. Pous, *K4-free Graphs as a Free Algebra*, MFCS 2017, DOI 10.4230/LIPIcs.MFCS.2017.76, Introduction. Another primary source, *Orthogonal Drawings of Series-Parallel Graphs* (accessible author PDF https://www.ecei.tohoku.ac.jp/alg/nishizeki/sub/j/DVD/PDF_P/P097.pdf), states that every edge uv of a biconnected K4-minor-free graph can be chosen as the terminal pair u,v. Standard recognition/decomposition may be performed by the linear-time series-parallel reduction algorithm of Valdes, Tarjan and Lawler, *The Recognition of Series Parallel Digraphs*, SIAM J. Comput. 11(2), 298–313 (1982), DOI 10.1137/0211023, or by ordinary polynomial-time repeated series/parallel reduction on each biconnected block with adjacent terminals. We need no improved recognition algorithm.

For completeness, independently of that structural theorem, the optimization over blocks composes exactly. Every spanning tree restricts to a spanning tree of each block: any alternative path connecting two vertices of a block through other blocks would contradict the block-cut tree structure. Conversely the union of block spanning trees is connected and acyclic. An original graph edge has both endpoints in one block, and its unique path in the spanning tree lies within that block's tree. Hence no edge demand is routed across tree edges of another block. It follows that the congestion of a union of block trees is the maximum of the block congestions, and so is the optimum. Compute optimal block witnesses separately and take their union.

Since treewidth at most two is equivalent to exclusion of a K4 minor, this gives the promised full-class extension. The construction also allows multiple edges via the two-terminal expression representation. We make no claim about treewidth three or above.

## 7. Finite diagnostic and scope

A standalone diagnostic (companion Python file) generates 400 small random weighted series-parallel expressions, including zero weights and multiple edges. For each integer threshold from zero to total weight it independently enumerates every spanning-tree edge set and every two-component separating-forest edge set, computes each fundamental cut and compares *both* resulting states C and F with the recurrences. The deterministic run passed 4,624 thresholds and 111,971 forest/tree witness checks; the explicit simple series-parallel counterexample returned [3,1,3] for (G1,G2,G). These finite checks support, but do not replace, the proofs.

Current and historical priority screening used the exact DOI, authors and source theorem wording, including searches for series-parallel spanning-tree congestion corrections, terminal-state dynamic programming, and all-treewidth-two weighted complexity, as well as the actual source body above. The raw WRS registry (14,045 entries) and AIRR registry (5,021 entries), searched for the exact DOI, arXiv:2410.08314 and plain spanning-tree-congestion variants, had no matching entries. Exact DOI and title searches in the existing math repository returned no match. Other closely related prior results include the classical optimal congestion of complete bipartite graphs (our lower bounds are proved directly) and earlier linear-time algorithms for outerplanar graphs, and the recent MFCS 2025 general XP/combined-width-and-congestion algorithms. We do not claim a first generic algorithm on bounded treewidth, a first series-parallel decomposition technique, a cograph complexity resolution, or any conclusion about the entire Lin–Lin paper beyond the explicit false claims. The updated full Lampis et al. arXiv:2410.08314, Theorem 9 and introductory footnote, and Yota Otachi, *Spanning tree congestion of proper interval graphs*, arXiv:2602.13756v2, §1.2, already identify a different claimed polynomial-time algorithm of Lin–Lin on interval graphs (Discrete Applied Mathematics 377, 147–153 (2025), DOI 10.1016/j.dam.2025.06.054) as incompatible with their NP-hardness results, and report the authors' acknowledgment of that conflict. We do not claim the first correction of that earlier paper; our counterexamples concern the distinct newer DMGT cograph and two-terminal series-parallel claims. Atalig et al., *Two Complexity Results on Spanning-Tree Congestion Problems*, arXiv:2601.10881v2, establishes hardness on maximum-degree-three graphs and polynomial solvability of K-STC on K-edge-connected graphs; those results concern different cases than the exact two-terminal recurrence here.
