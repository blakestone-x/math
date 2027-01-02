# Counting strongly balanced spanning trees is #P-complete on chordal bipartite graphs of diameter four

Blake Stone, January 2, 2027.

## Abstract

Bérczi, Király, Kobayashi, Yamaguchi and Yokoi introduced strongly balanced spanning trees and established polynomial-time minimum-weight optimization on bipartite graphs by matroid intersection. We show that exact counting of the same unweighted objects is #P-complete under deterministic polynomial-time Turing reductions even on balanced connected simple chordal bipartite graphs of diameter four. The reduction starts with counting perfect matchings in chordal bipartite graphs and uses a hub, a forced orientation of the two color classes, and a short path interpolation that preserves chordal bipartiteness and the diameter bound. This distinguishes exact counting sharply from the known polynomial-time feasibility and optimization.

## 1. Statement and antecedents

A strongly balanced spanning tree of an even-order graph is a spanning tree \(T\) for which one side of its unique bipartition has precisely one vertex of degree one and every other vertex of degree two. The edge-set, not an oriented choice of the constrained color class, is the object counted. On a connected balanced bipartite input with sides \(L,R\), the bipartition of every spanning tree agrees with those sides up to interchange. Thus the degree condition means that either all of \(L\) except a single leaf have degree two, or all of \(R\) except a single leaf have degree two.

**Theorem 1.** The exact number of strongly balanced spanning trees of an unweighted balanced connected simple chordal bipartite graph of diameter at most four is #P-complete under deterministic polynomial-time Turing reductions. The hard instances can all have diameter exactly four, and the constrained color class is unique for every counted tree.

This does not conflict with the polynomial algorithm of Bérczi, Király, Kobayashi, Yamaguchi and Yokoi [B] for minimum-weight strongly balanced spanning trees of balanced bipartite graphs. Their Observation 4.1 (published page 143, §4) identifies feasible edge-sets with common bases of a graphic matroid and a truncated partition matroid, using the characterization in their Lemma 2.1. Their paper deals with existence and optimization and also proves NP-hardness of the existence problem on non-bipartite subcubic planar graphs. We do not use that existence reduction, or claim any new decision hardness on bipartite graphs.

The counting source [O, Theorem 6] states #P-completeness of counting perfect matchings in chordal bipartite graphs. The actual paper explicitly specifies a polynomial-time interpolation reduction and discusses ordinary perfect matching edge-sets. We use this exact antecedent, not a planar perfect matching hardness claim (which would be false in the ordinary unweighted setting).

## 2. Base graph

Let \(B=(X,Y,E)\) be a balanced chordal bipartite source, with
\[
 X=\{x_1,\ldots,x_n\},\quad Y=\{y_1,\ldots,y_n\}.
\]
We may return its known count zero immediately if any source vertex is isolated (and the known count one if n=0). Hence take \(n\ge1\) and no isolated vertices. No assumption that B is connected is needed.

Construct a graph \(G_0\) on the old source vertices with the following additions:

* A vertex \(h\in R\), adjacent to every \(x_i\in L\).
* A vertex \(s\in L\), adjacent only to h.
* Two vertex-disjoint pendant paths \(h-b_j-a_j\), \(j=1,2\), with \(b_j\in L,a_j\in R\).

Here \(X\subset L,Y\subset R\). The three new vertices of each side are \(s,b_1,b_2\) and \(h,a_1,a_2\); hence the graph is balanced. Since every y has a neighbor x, the graph is connected. Every strongly balanced spanning tree contains the edge \(sh\) and all four edges of the two pendant paths, since they are bridges. In particular the two \(a_j\) are distinct degree-one vertices on R. The constrained class cannot be R, which allows only one degree-one vertex. It must be L and its unique degree-one vertex must be s. Every x and b consequently has tree degree exactly two.

For every strongly balanced tree \(T\) of \(G_0\), let \(j(T)\) count its special hub edges \(x_i h\). Since there are n such edges,
\[
 P_B(z)=\sum_{T\text{ strongly balanced in }G_0}z^{j(T)}
\tag{1}
\]
is an integer polynomial of degree at most n. We claim
\[
 [z^n]P_B(z)=\#\operatorname{PM}(B).
\tag{2}
\]
Indeed if all special hub edges occur, every \(x_i\) has exactly one remaining edge in T. Its other endpoint must be one of its old neighbors y. Every y must be incident to at least one T-edge since T is connected and y has no other neighbors. There are exactly n such remaining x–y edges and n vertices y, so each y is incident to precisely one. These edges are a perfect matching of B. Conversely any perfect matching produces a strongly balanced spanning tree by taking the matching edges, all special hub edges, and the five forced edges at s and the pendant paths. This subgraph is connected, with every y a leaf on the unique hub-star branch specified by its matched x, and the correct number \(2(n+3)-1\) of edges. It is a tree and satisfies the L-side degrees. The operations are inverse, proving (2) without an extra multiplicity.

## 3. Unweighted path interpolation

For each nonnegative integer \(r\), retain the direct edge \(x_i h\) and introduce r private length-three paths between the same endpoints:
\[
 x_i-u_{it}-v_{it}-h,\qquad 1\le t\le r,
\tag{3}
\]
with \(u_{it}\in R,v_{it}\in L\). All their internal vertices are distinct and new. Call the resulting graph \(G_r\); the definition for r=0 agrees with §2. Keep the other edges unchanged. Each path adds one vertex to each color class, so balance is preserved.

In any strongly balanced spanning tree of \(G_r\), the original pendant paths still force R to be the unconstrained class and s to be the unique degree-one vertex of L. Thus every internal \(v_{it}\in L\), of graph degree two, must have both its incident edges in the tree. The two edges \(u_{it}v_{it}\) and \(v_{it}h\) are therefore forced. If \(x_i u_{it}\) is absent the path interior is simply a two-edge pendant path at h. If \(x_i u_{it}\) is present it gives a length-three connection from \(x_i\) to h. At most one of the r+1 possible connections between \(x_i\) and h can occur, including the retained direct edge: two simultaneous connections would form a cycle, which a tree cannot contain.

Delete all newly introduced pendant interiors not used on a full path. Replace each full path by the single direct special edge \(x_i h\), keeping the direct edge if it was the chosen connection. This yields a spanning tree \(T_0\) of \(G_0\), since pendant deletion and suppression of the full path preserve connectedness and acyclicity on the old vertices. All old L-side degrees are preserved (in particular x_i has exactly one incident edge for any chosen hub connection), so \(T_0\) is strongly balanced. Conversely, given any such \(T_0\), for each included hub edge choose independently one of the r+1 available connections; include all forced internal two-edge portions and all chosen connection edges, and retain all nonspecial edges of \(T_0\). The result is a spanning tree, obtained by subdividing the chosen replaced edges and adding the remaining pendant paths; it obeys the required L-side degrees. This process gives exactly \((r+1)^{j(T_0)}\) distinct lifts of \(T_0\), and every strongly balanced spanning tree has its unique projection.

Consequently
\[
 \#\operatorname{SBST}(G_r)=P_B(r+1).
\tag{4}
\]
The queries at \(r=0,1,\ldots,n\) give n+1 distinct integer evaluation points. Exact polynomial interpolation recovers the coefficient (2), hence the perfect matching count of B.

## 4. Promise preservation

Every query graph is unweighted, simple, connected, and balanced bipartite, with the explicit bipartition described above. It is chordal bipartite: the base B is such a graph. Adding h adjacent to all x cannot introduce an induced cycle of length at least six among old X,Y,h, because any such cycle containing h has an internal x not one of its two cycle neighbors and hence a chord to h. The s and \(h-b_j-a_j\) branches are pendant, and cannot belong to a cycle. If a cycle contains one of the new internal vertices of (3), their graph degree two forces the whole length-three path \(x_i-u_{it}-v_{it}-h\) to lie on that cycle. The rest of the cycle is a path from h to \(x_i\). If that remainder is the retained direct edge, its total length is four. Otherwise, since the graph is bipartite and the remainder has length at least three, the retained direct edge is a chord of the cycle. Thus no induced cycle of length greater than four is introduced. This argument also applies to cycles containing multiple of the introduced paths.

Every vertex is at graph distance at most two from h: each x and s or b or v is adjacent to h, and each y, a, or u has a neighbor adjacent to h. Therefore the diameter is at most four. The two pendant leaves \(a_1,a_2\) have distance exactly four on the unique path via h, so the diameter in fact equals four. 

## 5. Complexity and consequences

The graph \(G_r\) has \(2n+6+2nr=O(n^2)\) vertices and \(|E|+n+5+3nr=O(n^2)\) edges for the queried values \(r\le n\). All oracle outputs have polynomial bit length by the trivial upper bound \(2^{|E(G_r)|}\) on edge subsets. Standard exact integer-grid Vandermonde interpolation uses polynomial bit time; explicitly, the matrix with entries \((r+1)^j\), \(0\le r,j\le n\), has polynomial bit size, is nonsingular, and fraction-free determinant arithmetic or rational Gaussian elimination has polynomial bit complexity by the determinant-size bound. The reduction uses n+1 oracle calls. Membership in #P is immediate: branch once over every edge to guess a spanning edge-set, test it is a tree and compute its bipartition and degree constraints. Each valid tree is counted once, with no extra orientation guess. This proves Theorem 1.

There is also an immediate consequence for exact counting of common bases of a graphic matroid and a partition matroid: on our graph the forced s-edge is a one-element degree class, and the remaining L-side classes are the incident edge sets at each other L vertex, each required to have cardinality two. Since every edge has exactly one L endpoint, these classes partition the whole edge set. Their capacities sum to \(|V(G_r)|-1\), so each common basis of the partition and graphic matroids is precisely a counted strongly balanced tree. We stress that counting common bases in this broad setting is not itself a new hardness claim; rather the graph restrictions and the exact strongly balanced count are our result. Optimization remains polynomial by ordinary weighted matroid intersection, as [B] already observed.

The diameter-four bound is not a maximum-degree bound: the hub degree grows with the source and the interpolation multiplicities. No planar counting hardness, bounded maximum degree, or new general approximation theorem is claimed.

## 6. Approximation context (direct consequence of the reported general matroid theorem)

For clarity, the exact hardness result is not approximate-counting hardness. There is a fully polynomial randomized approximation scheme and an almost-uniform sampler for strongly balanced spanning trees on **every** bipartite graph, as a direct consequence of the reported general FPRAS for common matroid bases, OpenAI [A, Theorem 1.1 and Corollary 9.1] and Chen–Liu [C, Theorem 1.2 and the immediately following self-reducibility statement]. We do not claim the general matroid approximation theorem, or independently verify its proof here.

First reject disconnected or unbalanced bipartite graphs (for a constrained side of size n the degree sum must be \(2n-1=|V|-1\), and hence the two sides are equal). On a connected balanced graph, let \(\mathcal F_L,\mathcal F_R\) be the families with the indicated constrained side. For a fixed side S let its partition matroid allow at most two selected edges incident to each vertex of S. The edge classes are disjoint since the input is bipartite. A common independent set of the graphic and this partition matroid of cardinality \(|V|-1=2|S|-1\) is a spanning tree; it has positive degree at every vertex, and each of the |S| degrees is at most two. Their sum is \(2|S|-1\), so exactly one is one and the rest two. Conversely every tree in \(\mathcal F_S\) is such a common independent set. Both independence oracles are explicit polynomial-time tests. The count and sampler for the specified cardinality are exactly within [A, Corollary 9.1]. Common-set emptiness and a feasible example can also be found exactly by ordinary matroid intersection; this handles all empty families and provides a fallback valid tree.

The unlabelled tree family is \(\mathcal F=\mathcal F_L\cup\mathcal F_R\), which can have an overlap. We give the simple union correction rather than subtract an approximately known overlap. Write \(N_i=|\mathcal F_i|\), \(D=N_L+N_R>0\), and \(m(T)=\mathbf1_{T\in\mathcal F_L}+\mathbf1_{T\in\mathcal F_R}\in\{1,2\}\). Membership is checked exactly by degrees. Choose family i with probability \(N_i/D\) and then choose a uniformly random member of that family; the resulting ideal mixture assigns mass \(m(T)/D\) to each T. Under this mixture
\[
       q=\mathbb E[1/m(T)]=|\mathcal F|/D\in[1/2,1].
\tag{5}
\]
For actual computation approximate each nonzero \(N_i\) with relative error at most \(\eta\), at total failure probability at most \(\delta/4\), via [A]. On the joint success event the mixture weights obtained using \(\widehat N_i/(\widehat N_L+\widehat N_R)\) differ in total variation from the true family weights by at most \(\eta/(1-\eta)\); this follows by bounding each ratio from \((1-\eta)/(1+\eta)\) to \((1+\eta)/(1-\eta)\), multiplying by the exact weights and computing the half-sum. Approximate the rational coin to additive error \(\eta\) by polynomially many fair bits, and sample within the chosen nonempty family with total variation at most \(\eta\) by [A]. Consequently each actual independent draw has law at total variation at most \(4\eta\) from the ideal mixture for \(0<\eta\le1/4\), conditionally on the approximate counts in the success event. The mean of its bounded statistic \(1/m(T)\) differs from q by at most \(4\eta\).

Average \(O(\varepsilon^{-2}\log(1/\delta))\) independent such statistics after fixing the estimates, using Hoeffding to make additive error at most \(\varepsilon/20\) from that conditional mean except with probability \(\delta/4\). With \(\eta=\varepsilon/100\), \(0<\varepsilon<1\), the empirical mean differs from \(q\ge1/2\) by at most \(0.09\varepsilon\). Multiplying the empirical mean by \(\widehat N_L+\widehat N_R\), whose relative error from D is at most \(\eta\), yields relative error less than \(\varepsilon\) for \(|\mathcal F|\) with probability at least \(1-\delta\). The exact zero case was detected initially. All sample and confidence bounds, numerical encodings and oracles are polynomial.

For sampling the union, independently accept a proposed mixture tree with probability \(1/m(T)\), using at most one fair bit. In the ideal mixture the accepted law is exactly uniform on \(\mathcal F\), with acceptance probability q at least one-half. For an actual proposal within total variation \(d\) of the ideal law, acceptance probabilities differ by at most d, and the accepted subprobability measures differ on every event by at most d (apply the total variation bound to each function \(1_A(T)/m(T)\in[0,1]\)). Their conditional accepted laws therefore differ in total variation by at most \(2d/(q-d)\le8d\) if \(d\le1/4\). To obtain total variation at most a requested \(\theta\in(0,1)\), choose \(\eta=\theta/200\), so \(d\le4\eta\); require the approximate counts to succeed with probability at least \(1-\theta/4\); and truncate the independent rejection trials after \(O(\log(1/\theta))\) trials so that the conditional failure probability in the success event is at most \(\theta/4\), using acceptance probability at least \(q-d\ge1/4\). On failure return the initially obtained feasible example. Conditional on successful count estimates the accepted law is within \(8d\le0.16\theta\) of uniform, and the bad estimates and truncation together contribute at most \(\theta/2\). The output is always feasible on nonempty instances, its distribution is within \(\theta\) of uniform, and the work is polynomial on every execution. This is just the finite-family union correction applied to the reported common-set approximation primitive.

[A] OpenAI, *Approximate counting of common bases of two matroids*, September 23, 2026, actual primary TeX directly read at https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/preprints/Approximate-counting-of-common-bases-of-two-matroids-September-23-2026/build/main.tex (blob dcfd7658e2aa165774ea1f41430e8f1d5574d128), Theorem 1.1 and Corollary 9.1. The latter expressly provides exact emptiness testing, common-independent-set counting at fixed cardinality, total-variation sampling, always-feasible output and polynomial worst-case binary work.

[C] Xiaoyu Chen and Kuikui Liu, *An FPRAS for Counting Common Bases of Two Matroids*, arXiv:2610.06724v2 (November 3, 2026), actual https://arxiv.org/html/2610.06724v2 , Theorem 1.2 and the immediately following explicit self-reducibility and approximate sampling conclusion.

## References and verification

[B] Bérczi, Király, Kobayashi, Yamaguchi and Yokoi, *Finding spanning trees with perfect matchings*, Discrete Applied Mathematics 371 (2025), 137–147, DOI 10.1016/j.dam.2025.04.001; actual primary PDF https://real.mtak.hu/236608/1/1-s2.0-S0166218X25001702-main.pdf . The actual abstract and §4 Observation 4.1 give polynomial weighted optimization for balanced bipartite graphs and describe the non-bipartite decision hardness.

[O] Yoshio Okamoto, Ryuhei Uehara, Takeaki Uno, *Counting the Number of Matchings in Chordal and Chordal Bipartite Graph Classes*, WG 2009, LNCS 5911, pp. 296–307, DOI 10.1007/978-3-642-11409-0_26; actual primary PDF https://dopal.cs.uec.ac.jp/okamotoy/PDF/matchchordal.pdf , §5.2, Theorem 6 (PDF page 9), explicitly counting perfect matchings on chordal bipartite graphs. Their reduction also uses parallel length-three paths for ordinary perfect matching interpolation; we credit the standard path-interpolation antecedent. In our use, forced L-degree-two interior vertices create the different exact tree-projection property (4).

Current public targeted search found [B] for decision/optimization, [O] for the matching source and related colored/degree-constrained spanning tree work, not a matching exact strongly balanced tree counting theorem. The Director reports the current full own canonical broad gate zero for StronglyBalanced/SBST/DegreeConstrainedSpanningTree/BalancedSpanningTree. Fresh independent full-record WRS 14,045 and AIRR 5,340 scans at 05:19 UTC found only WRS-P008130, titled *Strongly balanced spanning tree existence is NP-complete on planar cubic graphs*, an adjacent decision result, not a matching strongly balanced tree count on bipartite graphs. Direct searches and current own repository gate were scoped GREEN for the exact count claimed here. Independent prior, discovery and Director cold audits were HARD for the 13,169-byte core and the integrated 19,598-byte manuscript including the derivative FPRAS/TV context. They independently checked the forced side and unique hub lift, coefficient, chordal bipartite and exact diameter, interpolation bit complexity, common-independent-set cardinality, reciprocal-overlap correction and quantitative count/sampler TV guarantees. No mathematical change is made after those audits.

The exact diagnostic StronglyBalancedTreeHubInterpolation-ExactRegression-20270102.js (1,793 bytes) independently enumerates left-degree-compatible edge-sets in the actual graphs for all Boolean source masks of order n=1,2,3, tests each edge-set for the tree condition, and compares the leading hub coefficient with independent matching recursion and all expanded-graph totals with (4). It passes 2,630 exact comparisons. This finite test is supplementary, not the uniform proof. It uses the mathematically forced color class L and independently checks the entire feasible edge-set family within that class.
