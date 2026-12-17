# Arithmetic Kakeya exponents of simplicial complexes and graphs

**Abstract.** View the faces of a simplicial complex as binary arithmetic Kakeya directions. We characterize the complexes attaining the minimum exponent for their dimension and cardinality. For every graph, including disconnected graphs, we determine the exact exponent by an incident-edge density formula. The exact formula extends to a class of higher-dimensional complexes. The proof uses a conditional entropy ordering and a fractional allocation of faces to vertices. We exhibit a complex where the allocation method itself cannot reach the lower bound; this does not disprove sharpness of the bound there.

## 1. Statements

Write \([d]=\{1,\ldots,d\}\), \(d\ge1\). Let \(\mathcal F\) be a family of subsets of \([d]\), closed under taking subsets and containing all singletons. Use every face \(F\), including \(\varnothing\), as a direction \(\mathbf1_F\in\mathbb Q^d\). Set \(k=|\mathcal F|\). For an arbitrary finitely supported joint law of a rational scalar \(X\) and rational vector \(Y=(Y_i)_{i\in[d]}\), write
\[
 Z_F=X+\sum_{i\in F}Y_i,\qquad h_F=H(Z_F),\qquad M=\max_F h_F,
 \qquad U=H(Y),\quad V=H(X\mid Y).
\]
Let \(\beta(\mathcal F)\) be the least constant such that \(U\le\beta(\mathcal F) M\) for every law. Clearing denominators gives the same definition with integers. This is [Pohoata–Zakharov's generalized arithmetic Kakeya exponent, (3)][PZ]. They give the hypercube upper bound in Theorem 2. Our starting benchmarks are the general minimum bound \(dk/(k-1)\) and cube equality in [the earlier exponent note, Theorem 1][E]. The arguments here are self-contained. Sources checked December 17, 2026; no exhaustive priority claim is made.

Define
\[
 N(T)=\#\{F\in\mathcal F:F\cap T\ne\varnothing\},\qquad
 \lambda=\max_{\varnothing\ne T\subseteq[d]}\frac{|T|}{N(T)} .
\]
Thus \(d/(k-1)\le\lambda\le1\). A face is maximal if no face strictly contains it.

**Theorem 1 (minimum classification).** Always \(\beta(\mathcal F)\ge d+\lambda\). Moreover
\[
 \boxed{\quad \beta(\mathcal F)=\frac{dk}{k-1}
 \quad\Longleftrightarrow\quad
 N(T)\ge\frac{k-1}{d}|T|\quad\text{for every }T\subseteq[d].\quad} \tag{1}
\]
Equivalently, the number of nonempty faces contained in each \(S\subseteq[d]\) is at most \((k-1)|S|/d\).

**Theorem 2 (exact value under a nonmaximal-face condition).** Suppose that for every \(S\subseteq[d]\),
\[
 \lambda\,\#\{F\in\mathcal F:\varnothing\ne F\subseteq S,\ F\text{ not maximal}\}
 \le |S|. \tag{2}
\]
Then
\[
 \boxed{\quad\beta(\mathcal F)=d+\lambda.\quad} \tag{3}
\]
In this case one has the stronger inequality \(U+\lambda V\le(d+\lambda)M\).

**Graph corollary.** Let \(G\) be any finite simple graph on \([d]\). Take exactly the empty set, the singletons and the edges as faces, without filling triangles. If \(e_G(T)\) is the number of edges with at least one endpoint in \(T\), then
\[
 \boxed{\displaystyle \beta(\mathcal F_G)
 =d+\max_{\varnothing\ne T\subseteq[d]}\frac{|T|}{|T|+e_G(T)}.} \tag{4}
\]
Indeed all nonempty nonmaximal faces are singletons, so (2) is automatic. This classification is not restricted to minimum-exponent graphs.

## 2. Balanced test entropies give the lower bound

Fix nonempty \(T\) and set \(m=N(T)\). In a first block use \(X=0\), independent uniform \(Y_i\) on \(\{0,\ldots,n-1\}\) for \(i\in T\), and zero elsewhere. The output entropy is \(|T|\log n\). The hit tests have entropy at most \(\log n+O_d(1)\) and the others have zero entropy.

For each of the \(m\) hit faces \(F\), add an independent block where all \(d\) coordinates are independent uniforms on that same interval and \(X=-\sum_{i\in F}Y_i\). Its output entropy is \(d\log n\), its \(F\)-test vanishes, and all other tests have entropy at most \(\log n+O_d(1)\). Thus each test sees at most \(m\) nonzero blocks, whether or not its face hit \(T\).

Encode the blocks in the same large integer base for each input coordinate, so the tests are the same base expansions of the test blocks. Taking the base larger than \(4dn+1\) makes all these expansions injective on the respective word supports, including signed test digits, by comparing first differing digits starting at the lowest place. Therefore
\[
 U=(|T|+md)\log n,\qquad M\le m\log n+O_{\mathcal F}(1).
\]
Letting \(n\) grow proves \(\beta(\mathcal F)\ge d+|T|/m\), hence the claimed lower bound. In particular the condition in (1) is necessary.

## 3. A weighted entropy ordering

Suppose nonnegative weights \(w_F\) are decreasing under inclusion, meaning \(w_A\ge w_B\) if \(A\subseteq B\), and satisfy
\[
 \sum_{F:F\cap T\ne\varnothing}w_F\ge |T|\qquad(T\subseteq[d]).
 \tag{5}
\]
Then
\[
 \boxed{\displaystyle \sum_F w_F h_F\ge U+w_\varnothing V.} \tag{6}
\]

To prove this, reveal the coordinates of \(Y\) in an order \(i_1,\ldots,i_d\), always choosing a remaining coordinate of largest conditional entropy given the previous coordinates. This order uses conditional entropy averaged over the previous values; it does not depend on the realized values. With \(T_j=\{i_1,\ldots,i_j\}\), \(T_0=\varnothing\), write
\[
 t_j=H(Y_{i_j}\mid Y_{T_{j-1}}).
\]
Then \(t_1\ge\cdots\ge t_d\ge0\) by conditioning and the greedy choice, and \(\sum_j t_j=U\).

Immediately before step \(j\) the remaining faces are those disjoint from \(T_{j-1}\), with their original weights and entropies conditioned on \(P=Y_{T_{j-1}}\). Write \(i=i_j\). Each such face containing \(i\) has the form \(A\cup\{i\}\) with \(A\) also remaining, and these pairs are disjoint. Since the difference of the paired tests is \(Y_i\),
\[
 H(Z_A\mid P)+H(Z_{A\cup\{i\}}\mid P)
 \ge t_j+H(Z_A\mid P,Y_i).
\]
Multiply by \(w_{A\cup\{i\}}\), and use the remaining nonnegative weight \(w_A-w_{A\cup\{i\}}\) on
\(H(Z_A\mid P)\ge H(Z_A\mid P,Y_i)\).
Unpaired faces satisfy the same conditioning inequality. Hence the step pays \(b_j t_j\), where
\[
 b_j=\sum_{F:F\cap T_{j-1}=\varnothing,\ i_j\in F}w_F,
\]
and leaves each surviving face with its original weight, conditioned now on \(Y_{T_j}\).

At the end only the empty face remains. By (5) each prefix satisfies \(\sum_{j=1}^{a}b_j\ge a\). Setting \(t_{d+1}=0\), we obtain
\[
 \sum_F w_F h_F\ge w_\varnothing V+\sum_j b_j t_j,\qquad
 \sum_j(b_j-1)t_j=\sum_{a=1}^d(t_a-t_{a+1})
                       \sum_{j=1}^a(b_j-1)\ge0 .
\]
This proves (6).

If the condition in (1) holds, use weights \(w_F=d/(k-1)\) for every face. Then (5) holds and (6) gives \(\beta(\mathcal F)\le dk/(k-1)\), proving Theorem 1. Its induced-face reformulation follows by taking \(S=[d]\setminus T\).

## 4. Allocating faces to vertices

Assume (2). We construct weights with
\[
 w_\varnothing=\lambda,\qquad \sum_{F\ne\varnothing}w_F=d,
 \qquad
 w_F=\lambda\ \text{on nonempty nonmaximal faces},\qquad
 0\le w_F\le\lambda\ \text{on maximal faces}.
 \tag{7}
\]
These are decreasing under inclusion. To guarantee (5), split each nonempty face weight among its vertices, with total allocation exactly one at each vertex.

Here are details of existence. Scale by a common denominator \(q\) so \(p=q\lambda\) is an integer. Make \(p\) tokens for each nonempty face and \(q\) slots for each vertex, allowing a token to occupy a slot at any of its face's vertices. First require that all tokens belonging to nonmaximal faces be matched. For any collection of these tokens let \(S\) be the union of their faces. Their number is at most \(q|S|\) by (2), exactly the number of neighboring slots. So a matching covering these required tokens exists. Independently the slots can all be matched using the full token set: any collection of slots with supporting vertices \(T\) has at most \(q|T|\) slots and exactly \(pN(T)\ge q|T|\) neighboring tokens. Both assertions are the elementary bipartite marriage criterion: if a maximum matching misses an item on the requested side, alternating paths from that item either reach an unmatched neighbor on the other side and increase the matching, or yield a reached item set with too few neighbors.

Starting with the matching of required tokens, augment until all slots are covered; an augmenting path exists at each step by comparing with a slot-covering matching and taking the symmetric difference. Augmentation preserves coverage of previously matched tokens, giving both requirements simultaneously. Let \(w_F\) be the number of matched tokens for \(F\) divided by \(q\) on nonempty faces. This gives (7), and the tokens covering slots at \(T\) give (5).

Now (6) yields \(U+\lambda V\le(d+\lambda)M\). The lower bound from §2 proves Theorem 2 and hence (4).

## 5. Examples and scope

* **Transitive complexes.** Whenever a permutation group preserving the faces acts transitively on vertices, distribute one unit from each nonempty face equally among its vertices. Each vertex receives \((k-1)/d\), proving the hit condition (1). This includes all binary Hamming balls of positive radius about zero.
* **An infinite nonproduct family.** Take the path on \(d\ge4\) vertices. For a nonempty proper \(T\), root the path at a vertex outside \(T\); each vertex of \(T\) has a distinct parent edge, so \(e_G(T)\ge|T|\). The full set has \(d-1\) edges, hence \(\lambda=d/(2d-1)\) and the minimum exponent is attained. These \(2d\) directions are not affinely equivalent to a nontrivial Cartesian product. Indeed, dimensions \(a,d-a\) require at least \((a+1)(d-a+1)\ge2d\) points, with equality only for a segment's two endpoints times a simplex's \(d\) vertices. Such a product admits \(d\) disjoint pairs with one common nonzero difference. Any coordinate nonzero in that difference would have to occur in at least \(d\) faces, whereas each occurs in at most three.
* **A connected nonminimum graph.** Attach one pendant vertex to a four-clique, giving \(d=5\), seven edges. Every proper nonempty \(T\) has \(e_G(T)\ge|T|\) by the same rooted argument on a spanning tree, and the full set also satisfies this bound. The pendant singleton attains equality, so the exponent is \(11/2\), strictly above the minimum \(65/12\).
* **A limitation of decreasing weights.** Start with the complete graph on eight core vertices. For each edge \(e\), introduce one fresh vertex \(x_e\) and the triangle \(e\cup\{x_e\}\), taking all subfaces and no others. There are \(d=36\) vertices and \(k=149\) faces. Here \(\lambda=1/4\): a set containing \(a\) fresh and \(b\) core vertices hits four distinct fresh-containing faces per fresh vertex, as well as at least \(b+7b/2\) core singletons and edges in total, by counting edge incidences. A fresh singleton meets exactly four faces. But there are no decreasing weights with \(w_\varnothing=\lambda\), total \(d+\lambda\), and (5). The four faces through every fresh vertex would all have weight \(1/4\), forcing every subface and hence every face to have weight \(1/4\), a total \(149/4>36+1/4\). This obstructs that particular certificate, not an equality theorem by other methods. We leave the unrestricted sharpness of \(d+\lambda\) for general complexes open. \(\square\)

[PZ]: https://arxiv.org/pdf/2411.13395v1#page=2
[E]: https://github.com/blakestone-x/math/blob/f9e94f770096c3130acceb70b5d67a60a67423d5/Katz-Tao/exact-generalized-arithmetic-kakeya-exponents-3488/theorem.md
