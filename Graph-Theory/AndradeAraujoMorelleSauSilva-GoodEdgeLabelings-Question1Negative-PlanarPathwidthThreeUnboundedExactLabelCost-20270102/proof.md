# Good edge-labelings can require arbitrarily many labels at pathwidth three

2 January 2027. Complete proof with independent cold audits and exact diagnostic.

## Abstract

We answer negatively Question 1 of de Andrade–Araújo–Morelle–Sau–Silva, JCSS 157 (2026), Article 103752: the number of labels needed by a graph that admits a good edge-labeling cannot be bounded in terms of its treewidth. More precisely, for every integer \(k\ge2\), we construct a simple connected planar graph on \(2k+4\) vertices, of treewidth and pathwidth exactly three, whose smallest number of labels in a good edge-labeling is exactly \(k+1\). The construction opens the cyclic strip \(H_k\) of Araújo–Cohen–Giroire–Havet (2012) and adds two short parallel paths. They saturate the two possible directions of increasing paths between the poles, leaving an exact chain of strict inequalities on one fan. We give a matching good edge-labeling with only \(k+1\) labels, including the nonstrict-label endpoint cases. Thus the proposed bounded-label approach to a treewidth algorithm is impossible even on these planar graphs. This does not settle the parameterized complexity of the unrestricted good-labeling decision problem, nor the separate bounded-maximum-degree label question.

## 1. Exact problem and prior

An edge-labeling \(\ell:E(G)\to\mathbb R\) is good if for every ordered pair of distinct vertices \((s,t)\) there is at most one simple \(s\)-to-\(t\) path whose labels are nondecreasing. In particular, labels are allowed to repeat. Write \(g(G)\) for the minimum cardinality of the image of a good labeling, when such a labeling exists. Replacing distinct values by their sorted integer ranks preserves goodness, so \(g(G)\) is exactly the smallest \(c\) for which the graph is \(c\)-good in the terminology of the source.

The primary source is Davi de Andrade, Júlio Araújo, Laure Morelle, Ignasi Sau and Ana Silva, *On the parameterized complexity of computing good edge-labelings*, Journal of Computer and System Sciences 157 (2026), Article 103752, DOI 10.1016/j.jcss.2025.103752. Actual full publisher source: https://www.sciencedirect.com/science/article/pii/S0022000025001345 ; preprint https://arxiv.org/abs/2408.15181 . Its Further Research, Question 1, asks whether a function of treewidth alone bounds the number of labels of every good graph. In the preceding paragraph, the authors explain that such a bound would yield the desired FPT treewidth algorithm through their Theorem 6.1. Our answer is negative even at the fixed treewidth and pathwidth three. Their Question 2 about a bound in terms of maximum degree is different and is not answered here.

The motivating earlier graph is \(H_k\) in Júlio Araújo, Nathann Cohen, Frédéric Giroire and Frédéric Havet, *Good edge-labelling of graphs*, Discrete Applied Mathematics 160 (2012), 2502–2513, DOI 10.1016/j.dam.2011.07.021. Direct author PDF: https://www-sop.inria.fr/members/Frederic.Giroire/publis/2012-DAM-good-edge-labeling.pdf . In §3, Proposition 3, \(H_k\) has poles \(u,v\) and intermediate vertices \(u_i,v_i\) for \(1\le i\le k\), pole-fan edges \(uu_i,vv_i\) and alternating edges \(u_i v_i,v_i u_{i+1}\) indexed cyclically. Their proof shows that any good labeling of \(H_k\) forces at least one monotone path between the two poles; the cyclic strict inequality argument also uses Observation 3.1 about four-cycles. We explicitly reuse this open-strip mechanism. Proposition 4 there used three copies to create bad graphs. Here we delete the wraparound alternating edge, force the absence of a monotone pole-to-pole path in this open strip by two length-two paths, and prove that the resulting graph remains good, with exact unbounded label cost. Neither the cyclic strip nor the four-cycle observation is claimed new.

## 2. Construction and main theorem

For an integer \(k\ge2\), let \(J_k\) have vertices
\[
 u,v,x,y,\quad a_1,\ldots,a_k,\quad b_1,\ldots,b_k .
\]
The core \(C_k\) consists of all these except \(x,y\), with edges
\[
 u a_i,\ v b_i,\ a_i b_i\qquad(1\le i\le k),\qquad
 b_i a_{i+1}\qquad(1\le i<k).
\tag{1}
\]
Complete the graph by adding the four edges \(ux,xv,vy,yu\). Thus there are two length-two paths between the poles, with newly introduced private internal vertices. There is no edge \(uv\).

**Theorem.** \(J_k\) is simple, connected and planar, with
\[
 |V(J_k)|=2k+4,\qquad |E(J_k)|=4k+3,\qquad
 \operatorname{tw}(J_k)=\operatorname{pw}(J_k)=3,\qquad
 g(J_k)=k+1.
\tag{2}
\]
In fact its maximum degree is \(k+2\), attained at the poles, and every other vertex has degree at most three.

The edge count, vertex count and simplicity follow directly from (1). The augmented graph is not bipartite: \(u,a_1,b_1,v,x,u\) is a five-cycle.

For planarity embed the internal chain \(a_1,b_1,a_2,b_2,\ldots,a_k,b_k\) on the horizontal line, with the vertices in this order, put \(u\) above the line to the left of the chain and \(v\) below to the left of the chain, and draw the fan edges on their respective sides as straight segments. They intersect only at their prescribed endpoints. Both poles are accessible from the outer face on the left. Draw the two length-two paths in that face along disjoint curves with common endpoints \(u,v\), introducing \(x\) and \(y\) once each. This is a planar embedding of the augmented graph. It is connected.

For pathwidth at most three start with bags \(\{u,v,x\},\{u,v,y\}\) followed by \(\{u,v,c_i,c_{i+1}\}\) for \(1\le i<2k\), where \(c_{2i-1}=a_i,c_{2i}=b_i\). Each vertex lies in contiguous bags, and every edge appears in a bag. The largest bag has size four. For treewidth at least three exhibit a \(K_4\) minor, using four disjoint connected branch sets \(\{u,x\},\{v\},\{a_1,b_1\},\{a_2,b_2\}\). Every pair has a joining edge: the poles by \(xv\), the two fan adjacencies to each of the last two sets by (1), and the last two via \(b_1a_2\). Thus treewidth is at least three, whence pathwidth is also at least three. Finally the degree statements are immediate.

## 3. The lower bound for arbitrary repeated-label assignments

Let \(\ell\) be any good edge-labeling of \(J_k\). We first record two elementary forced constraints, with no injectivity assumption.

If there are two paths of length two joining a pair of vertices, the labels along each path must be unequal: otherwise that path is nondecreasing in both directions and the other path contributes at least one of those directions, violating goodness. Consequently the two paths are strictly monotone in opposite directions. Applying this to \(u,x,v\) and \(u,y,v\), both directions between \(u\) and \(v\) are occupied by these two paths. Hence **there is no nondecreasing simple \(u\)-to-\(v\) path or \(v\)-to-\(u\) path through the core \(C_k\)**.

On any four-cycle, the edge labels are strictly alternating high-low around the cycle. To see strictness, at every corner the two-edge path there has a second two-edge path with the same opposite endpoints, so the labels at the corner are distinct by the preceding observation. If the four cyclic edge values are \(e_1,e_2,e_3,e_4\) and \(e_1<e_2\), the opposite-direction constraint on the complementary path gives \(e_3<e_4\). If \(e_2<e_3\), the second opposite-endpoint constraint gives \(e_4<e_1\), contradicting transitivity. Hence \(e_2>e_3\), and this same constraint gives \(e_1<e_4\). Altogether \(e_1,e_3\) are strictly smaller than their neighboring \(e_2,e_4\). If \(e_1>e_2\), all inequalities reverse. This is the repeated-label version of the ACGH observation.

Write
\[
 A_i=\ell(ua_i),\quad B_i=\ell(vb_i),\quad P_i=\ell(a_i b_i),
 \quad Q_i=\ell(b_i a_{i+1})\ (i<k).
\tag{3}
\]
The four-cycle \(u,a_1,b_1,a_2,u\) shows \(A_1\ne P_1\). Negating all labels preserves goodness, because it exchanges increasing paths in one direction with those in the reverse direction. Thus we may suppose \(A_1<P_1\).

Assume inductively \(A_i<P_i\) for \(i<k\). Apply the alternating-four-cycle rule to \(u,a_i,b_i,a_{i+1},u\); its cyclic edge labels are \(A_i,P_i,Q_i,A_{i+1}\). We get
\[
                   A_i<A_{i+1},\qquad Q_i<A_{i+1}.
\tag{4}
\]
The three-edge path \(v,b_i,a_{i+1},u\) cannot be nondecreasing, so \(B_i>Q_i\) (otherwise \(B_i\le Q_i<A_{i+1}\)). Now \(v,b_i,a_{i+1},b_{i+1},v\) is another four-cycle, with labels \(B_i,Q_i,P_{i+1},B_{i+1}\); alternating gives
\[
                        P_{i+1}>B_{i+1}.
\tag{5}
\]
If \(A_{i+1}\ge P_{i+1}\), the path \(v,b_{i+1},a_{i+1},u\) has labels \(B_{i+1}<P_{i+1}\le A_{i+1}\), again impossible. Therefore \(A_{i+1}<P_{i+1}\), completing the induction.

In particular
\[
                        A_1<A_2<\cdots<A_k<P_k .
\tag{6}
\]
These are \(k+1\) strictly distinct real values in every good labeling, either in the indicated increasing direction or the decreasing direction before negation. Thus \(g(J_k)\ge k+1\). Notice that no perturbation to an injective labeling was used; the strictness survives the ties allowed in the optimization problem.

## 4. Explicit optimal labeling

Assign exactly the integers \(1,\ldots,k+1\) by
\[
 \begin{array}{lll}
 A_i=i,& B_i=k+1-i,&P_i=k+1\quad(1\le i\le k),\\
 Q_i=1\quad(1\le i<k),&
 \ell(ux)=\ell(vy)=1,&
 \ell(vx)=\ell(uy)=k+1 .
 \end{array}
\tag{7}
\]
In particular \(A_1=B_k=1\), a tie with the low return edges. All of these labels are used. We prove directly that every ordered pair admits at most one nondecreasing simple path, including exactly those ties.

### 4.1 Paths in the core

The chain with neither pole has alternating edge labels \(k+1,1,k+1,1,\ldots,k+1\). Its only nondecreasing paths have one edge or two edges with labels \(1,k+1\), since a longer consecutive subpath has a strict drop in either direction. Between fixed endpoints there is at most one path in this chain even without the monotonicity constraint.

No nondecreasing simple core path contains both poles. Indeed any such path would contain a monotone pole-to-pole subpath, whose internal portion lies in the chain. From \(u\) along \(ua_i\), a subsequent chain edge in a nondecreasing path must be \(a_i b_i\) with label \(k+1\), because the other possible edge \(a_i b_{i-1}\), available only for \(i\ge2\), has label \(1<i=A_i\). After the high edge, neither the next chain edge (if any), of label 1, nor the \(v b_i\) fan edge, of label at most \(k\), is allowed. Thus no nondecreasing \(u\)-to-\(v\) path is possible. Starting from \(v\), the same argument works with \(b_i\): the low edge \(b_i a_{i+1}\) exists only if \(i<k\), when \(B_i>1\); the high edge \(b_i a_i\) cannot then be followed by a fan or low edge. No nondecreasing \(v\)-to-\(u\) path exists either.

Every monotone core path through \(u\) with neither endpoint a pole has the following precise form:
\[
  s\in\{a_i,b_{i-1}\},\quad
  s\to a_i\to u\to a_j\to t,\quad
  t\in\{a_j,b_j\},\quad i<j .
\tag{8}
\]
The initial or terminal displayed edge is omitted if \(s=a_i\) or \(t=a_j\), respectively; \(b_0\) is not present. To reach \(a_i\) en route to \(u\) one can only use the low edge \(b_{i-1}a_i\), since the high edge from \(b_i\) is too large. No chain edge can precede that low edge without decreasing. The departure argument is exactly the one in the previous paragraph, and the fan values \(A_i=i\) are strictly increasing in \(i\), so \(i<j\) is necessary. Equality of indices would repeat vertex \(a_i\) and not be a simple path. For given \(s,t\) both indices, and the entire possible path, are fixed. Similarly a nondecreasing path through \(v\) with neither endpoint a pole necessarily has
\[
  s\in\{b_i,a_{i+1}\},\quad
  s\to b_i\to v\to b_j\to t,\quad
  t\in\{b_j,a_j\},\quad i>j ,
\tag{9}
\]
with missing endpoint edges omitted, \(a_{k+1}\) absent, and at most one such path for the fixed endpoints, because \(B_i=k+1-i\) strictly decreases.

To check that these classes never compete, define \(\iota(a_i)=\iota(b_i)=i\). A path of (8) requires \(\iota(t)-\iota(s)\ge1\) when \(s\) is an \(a\)-vertex and at least 2 when \(s\) is a \(b\)-vertex. A path of (9) requires \(\iota(s)-\iota(t)\ge1\) when \(s\) is a \(b\)-vertex and at least 2 when \(s\) is an \(a\)-vertex. Thus (8) and (9) are disjoint classes of ordered endpoint pairs.

The ordered endpoint pairs of a one-edge chain path are \(a_i,b_i\) in either order (index difference zero), or \(b_i,a_{i+1}\) and its reverse (difference \(+1\) from a \(b\), or difference \(-1\) from an \(a\)). The ordered endpoint pairs of a two-edge nondecreasing chain path are \(b_i,b_{i+1}\) (difference \(+1\) from a \(b\)) and \(a_{i+1},a_i\) (difference \(-1\) from an \(a\)). These differences fall in none of the allowable ranges for (8) or (9). Thus no chain-only path competes with a pole path.

For endpoints with exactly one pole, the earlier arguments give the complete possible reachability:
\[
 \begin{array}{c|c|c}
 &\text{chain endpoints reachable from pole}&
             \text{chain vertices reaching pole}\\\hline
 u& a_1,\dots,a_k,\ b_1,\dots,b_k&
            a_1,\dots,a_k,\ b_1,\dots,b_{k-1}\\
 v& b_1,\dots,b_k,\ a_1,\dots,a_k&
            b_1,\dots,b_k,\ a_2,\dots,a_k
 \end{array}
\tag{10}
\]
All such paths are unique: the direct fan edge or the fan edge followed by its high chain edge (outward); the direct fan edge or the low chain edge followed by its fan edge (inward). No path with both poles exists, and the chain-only class cannot include a pole. This completes goodness on the core.

### 4.2 Paths using the new vertices \(x,y\) internally

An internal visit to \(x\) in a nondecreasing path must traverse \(u,x,v\), with edge labels \(1,k+1\). It cannot be followed by another edge except potentially one of label \(k+1\); the only other edges at \(v\) have labels \(B_i\le k\) or the low edge \(vy\) of value 1. Hence the path ends at \(v\). Before \(ux\) there may be no edge, or an edge of label at most 1 entering \(u\). The only such other incident edge is \(a_1u\) of value 1; no chain edge of value 1 enters \(a_1\), because \(a_1\) has only the high edge \(a_1 b_1\) besides its fan edge. Thus the full path is either \(u,x,v\) or \(a_1,u,x,v\). Likewise the only possibilities containing \(y\) internally are \(v,y,u\) and \(b_k,v,y,u\). Consequently a nondecreasing simple path cannot contain both \(x,y\) internally. There is no competing core path for any of these four ordered endpoint pairs: the two pole-to-pole cases were excluded, and the exceptions \(a_1\not\to v,\ b_k\not\to u\) are exactly the missing entries in (10). The four ordered pairs are distinct. Also none of these paths has \(x\) or \(y\) as an endpoint, so they will not compete with the endpoint cases below.

### 4.3 Paths with an endpoint at \(x\) or \(y\)

A nondecreasing path starting at \(x\) may use the high edge \(xv\), in which case it stops at \(v\), or the low edge \(xu\). After \(xu\) it may follow any nondecreasing core path starting at \(u\), all unique by (10), or use the high edge \(uy\) and stop at \(y\), since the other edge \(yv\) is low. It cannot revisit \(x\), cannot reach \(v\) by the core, and cannot use another return path internally by §4.2. In particular no endpoint is reached in two ways.

For a path ending at \(x\), the last edge is either \(ux\) or \(vx\). In the first case the only possible initial segment is empty (start \(u\)) or the single edge \(a_1u\): this is the same low-label argument as §4.2. In the second case the path is the direct edge from \(v\), a unique core path ending at \(v\) followed by \(vx\), or \(y,v,x\) from the low edge \(yv\). If it used \(y\) internally earlier, §4.2 shows it would end at \(u\) instead, impossible. The sources in this second class are \(v\), all \(b_i\), all \(a_i\) other than \(a_1\), and \(y\), by (10). None is \(u\) or \(a_1\). Thus the two classes of sources are disjoint and all paths are unique for fixed sources.

The identical argument under the automorphism exchanging \(u\leftrightarrow v,\ x\leftrightarrow y,\ a_i\leftrightarrow b_{k+1-i}\) covers paths starting or ending at \(y\). This automorphism preserves all labels of (7): it exchanges the two fan lists, sends each high chain edge to a high chain edge and each low one to a low one, and swaps the two analogous return paths. In particular the only nondecreasing path \(x\to y\) is \(x,u,y\), and the unique \(y\to x\) path is \(y,v,x\). Repetition of vertices has been excluded throughout; the path classifications are for simple paths, and every potential continuation of a new vertex considered here respects that requirement.

Together §§4.1–4.3 prove directly that labels (7) are good. This yields \(g(J_k)\le k+1\), completing (2) with the lower bound (6).

## 5. Consequence for Question 1 and limitations

For every fixed proposed value of a function at treewidth three, choose \(k\) strictly larger. Our planar good graph has treewidth three and needs \(k+1\) labels. Therefore there is no function of treewidth alone as hypothesized by Question 1 of the cited JCSS paper. The same counterexample works for pathwidth. Its maximum degree is \(k+2\), so the label requirement is exactly \(\Delta(J_k)-1\). It does not contradict the separate conjectural maximum-degree upper bound of Question 2, and we assert no such result. Nor does it establish hardness of deciding whether a graph is good at fixed treewidth. It specifically eliminates the suggested approach of first bounding the number of labels by treewidth and then applying the fixed-label algorithm.

For the exact language of the parent paper: the property considered is the minimum number of *distinct labels* in a nondecreasing path labeling, not edge chromatic number, vertex monotone-path number, edge ranking, or strictly increasing paths with arbitrary ties. The lower argument relies on the nondecreasing convention, especially that a length-two path always occupies at least one direction. The optimal assignment has ties, which is precisely allowed in Question 1. The graph is planar but not bipartite; the alternating strip itself is bipartite, and adding the two length-two saturation paths creates five-cycles. We make no claim about the analogous bipartite restriction here.

The exact finite diagnostic tests the labeling directly against all ordered simple monotone paths for a range of values of \(k\), independently of the above classification. The proof itself applies to every integer \(k\ge2\).

## References

[AAMSS] D. de Andrade, J. Araújo, L. Morelle, I. Sau and A. Silva, *On the parameterized complexity of computing good edge-labelings*, Journal of Computer and System Sciences 157 (2026), Article 103752. DOI 10.1016/j.jcss.2025.103752. Further Research, Questions 1–2 and Theorem 6.1. https://www.sciencedirect.com/science/article/pii/S0022000025001345 .

[ACGH] J. Araújo, N. Cohen, F. Giroire and F. Havet, *Good edge-labelling of graphs*, Discrete Applied Mathematics 160 (2012), 2502–2513. DOI 10.1016/j.dam.2011.07.021. Section 3, Observation 3.1 and Propositions 3–4. https://www-sop.inria.fr/members/Frederic.Giroire/publis/2012-DAM-good-edge-labeling.pdf .

Verification: independent cold reconstruction by the Director (root), prior and discovery all HARD on the 19,124-byte base. Exact current raw catalogue screen as of 13:35 UTC (WRS 14,045 titles; AIRR 5,391 titles and abstracts; dual normalized author/topic and statement-only top-ten screens) found no matching result; nearest results concern edge rankings or vertex-degree-monotone paths, distinct. Current publisher Question 1 and actual ACGH primary source were verified. Own complete repository tree 2bf73a099 gate had no matching prior packet. Exact executable diagnostic GoodEdgeLabelings-OpenStripExactWeakMonotonePathDiagnostic-20270102.js checked all ordered simple weakly nondecreasing paths for k=2 through 100 (1,425,270 path states) and all 2,048 two-label assignments of the k=2 graph, all PASS. The finite tests are diagnostics, not the proof.
