# Independent check of the Wiener reduction

For a tree with \(t\ge2\) triangle ends, compress the triangles to leaves of weight seven. Give each other vertex weight equal to its degree. These weights sum to \(N\). A bridge separating weight \(a\) contributes \(a(N-a)\) to the sum of weighted distances over unordered vertex pairs. Thus the bridge sum in the exact deficit is \(2\operatorname{VWWI}/N^2\). I independently obtain the remaining terms
\[
 2t/3+1/3+(6t-1)/N-13t/N^2+\sum_{\rm internal}A(d).
\]
In particular, a nonattachment triangle target contributes \(1/(2N^2)\) to the gap after reoptimization.

For fixed tree degree multiset every other term is fixed, and the vertex weights are determined by degrees. Goubko, arXiv:1502.01216v2, Definition 4 compares weights only among internal vertices and requires positive leaf weights. Both conditions hold. By Theorem 1 a generalized Huffman tree minimizes the deficit within this class. When \(t\ge3\) a branch remains to the final step. Every degree-two center is processed first and adds two to a lightest current leaf weight \(7+2j\). Consequently the degree-two vertices form pendant extensions whose lengths differ by at most one. Ties need not give a unique labelled tree. The bare two-vertex case lies outside the theorem's setup and is immediate.

For a prefix with \(K\) leaves, let \(TW\) sum distances over unordered leaf pairs. Provided the \(K\) pendant edges are distinct, removing their contribution gives
\[
 B=2TW/K^2-2(1-1/K)+\sum A(d).
\]
The single edge joining two leaves is excluded by the prefix rules. For the asymptotic bound take \(K\ge3\), suppress degree-two vertices and root at a centroid for uniform leaf mass. Suppression decreases \(TW\) and preserves both the degree cost and \(r=\sum(d-3)_+\). Give each leaf a label at its parent. With the manuscript's branch distances \(t_j\), the reduced tree satisfies
\[
 2TW/K^2=2(1-1/K)+(2/K)\sum_j t_j.
\]
The label count bound gives \(\Pr(t_j\le\log_2(K/(1+r))-x)\le C2^{-x}\) for a uniform label. Integrating and using \(\sum A(d)\ge r/12\) gives
\[
 2TW/K^2+\sum A(d)\ge 2\log_2 K+r/24-O(1).
\]
Balanced binary trees give the matching upper estimate by their diameter. Thus bounded additive loss forces bounded excess degree. Degree-two counts need no such bound in the unrestricted tree class.

The companion check `referee-huffman.py` matched the Huffman minimum for all 372 degree sequences among 13,186 unlabelled trees of orders 3 through 15, for internal weights equal to degree and also for zero internal weights. This is a small-order diagnostic. The general fixed-degree result relies on Goubko's theorem, whose proof I did not independently verify. The uniform-leaf argument above uses the label bound directly.
