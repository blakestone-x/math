# Complete algebraic complexity spectrum of the injective coloring polynomial on planar bipartite subcubic graphs

Blake Stone — January 1, 2027

## 1. Statement and source

An injective coloring of a finite simple undirected graph \(G\) is a vertex coloring in which any two distinct vertices sharing a common neighbor receive different colors. The colors of adjacent vertices need not differ unless they also have a common neighbor. Denote by \(\chi_{\rm inj}(G;x)\) the polynomial counting these colorings with \(k\) labeled colors at \(x=k\in\mathbb Z_{\ge0}\). It is the ordinary chromatic polynomial of the graph on \(V(G)\) with adjacency when two distinct vertices share a common neighbor. Goodall, Hermann, Kotek, Makowsky and Noble [1, §6.1(v), Problems 6.1 and 7.1(iv)] explicitly asked for its full complexity spectrum and recorded only the underlying NP-hard decision problem with variable number of colors.

**Theorem.** At each fixed algebraic number \(x\) (real or complex), exact evaluation of \(\chi_{\rm inj}(G;x)\) in the fixed number field \(\mathbb Q(x)\) is polynomial-time computable at \(x=0,1,2\), and \(\#\mathsf P\)-hard at all other such numbers, under deterministic polynomial-time Turing reductions. In every hard case the oracle graphs can be restricted to planar bipartite simple graphs of maximum degree at most three. By contrast maximum degree at most two admits polynomial-time evaluation for every fixed algebraic \(x\). At positive integer hard points these are \(\#\mathsf P\)-complete counting problems under the stated reductions.

The proof is an exact product-extraction reduction from the edge-chromatic polynomial on planar simple subcubic graphs. We use the companion [2] for the hardness of that problem at nonnatural algebraic points, and credit the earlier Cai–Guo–Williams / Cai–Govorov [3,4] discrete edge-coloring hardness. The novelty here is the extraction of the edge factor from an injective-coloring count even though the original vertex-coloring factor is unknown, including both root-of-unity resonances, rather than a new decision or approximation claim. A direct simpler reduction for the nonnatural points without planarity is given separately in §2.1, independently of the companion. All arithmetic uses exact fixed-degree number-field representations.

## 2. The product identity for incidence subdivisions

We allow loopless multigraphs \(W\) as intermediate objects only. Distinct parallel edges are distinguishable. The incidence subdivision \(S(W)\) replaces each edge by a length-two path through a fresh vertex dedicated to that particular edge. It is always a simple bipartite graph, with old vertex side \(V(W)\) and edge vertex side \(E(W)\). Its two parts have no common-neighbor adjacencies between parts: a neighbor of an old vertex lies in the edge side and a neighbor of an edge vertex lies in the old side, so their neighbor sets are disjoint.

Within the old part of the common-neighbor graph, distinct vertices share a neighbor exactly when they are endpoints of an edge of \(W\). Thus the adjacency there is that of \(W\) with parallel edges collapsed. Within the edge part, two distinct edge vertices share a neighbor exactly when their old edges have a common endpoint, i.e. the line graph adjacency of \(W\) (parallel edges here are distinct vertices and are adjacent). Hence
\[
 \chi_{\rm inj}(S(W);x)=\chi(W;x)\,\chi_{\rm edge}(W;x),
\tag{1}
\]
where \(\chi(W;x)\) is the usual proper vertex-coloring polynomial with parallel edges irrelevant, and \(\chi_{\rm edge}(W;x)\) counts edge colors on all distinguishable edges with proper all-different constraints at each vertex. Equality holds at all integers \(k\ge0\) by the two independent old/edge color assignments and therefore holds polynomially everywhere. There are no loops, so there are no repeated edge-vertex adjacencies in \(S(W)\), even when \(W\) has parallel edges.

If \(W\) is a planar multigraph with all degrees at most three (counting multiplicity), \(S(W)\) is planar, bipartite, simple and subcubic. Its old vertices have the same degree and its edge vertices have degree two. Thus intermediate multiple edges do not weaken the final promised simple-graph class.

### 2.1. Direct nonnatural reduction without degree or planarity restriction

For comparison a simple modification gives an immediate independent hardness proof at all \(x\notin\mathbb Z_{\ge0}\) on unrestricted simple bipartite graphs. Given a simple graph \(H\) with \(m\) edges and no isolated vertices, add to \(S(H)\) a single extra vertex in the old side, adjacent to every edge vertex. Then the common-neighbor graph on the edge side is the complete graph \(K_m\), whereas on the old side it is \(H\) joined with the new universal vertex. Therefore the new injective-coloring polynomial at \(x\) equals
\[
 (x)_m\,x\,\chi(H;x-1).
\tag{2}
\]
All factors before the ordinary chromatic polynomial are nonzero for a nonnatural \(x\). The evaluation \(x-1\) is also nonnatural, so its ordinary chromatic evaluation is hard. Isolated old vertices can be removed with a known power factor in the ordinary chromatic input. This establishes unrestricted nonnatural hardness directly, but the hub and its common clique can have large degree, so (2) does not prove our stronger planar subcubic theorem. The remaining sections prove the latter at *all* hard algebraic points.

## 3. Two simultaneous transfer parameters

Let \(H\) be a loopless simple planar subcubic graph on \(n\) old vertices, with \(m\) edges. We seek to compute \(\chi_{\rm edge}(H;x)\). Color dimension \(x\) is fixed and lies outside \(\{0,1,2\}\). In particular \(x\ne0\). We use matrix notation \(I(a,b)=1_{\{a=b\}}, J(a,b)=1, M=J-I\). All of these color-sum formulas first hold for integer dimension \(k\); for other \(x\) they are interpreted by the equality-partition expansion: a partition of label variables into \(r\) distinct classes contributes \((x)_r\), and in an open gadget conditioned on \(r_0\) fixed distinct external classes, the new classes contribute \((x-r_0)_r\). This is precisely the formal calculus of [2, §2]. Consequently the local tensor identities and factorizations below are polynomial identities in formal dimension and coefficient parameters, specialized only when explicit denominators are nonzero. This avoids treating a negative or complex parameter as a literal number of colors.

For a transfer ratio \(w\), define the normalized interaction
\[
 T(w)=I+\frac{w-1}{x}J .
\tag{3}
\]
Its formal two eigenvalues on the identity-minus-average and average subspaces are \(1,w\); equivalently \(T(u)T(v)=T(uv)\) by \(J^2=xJ\). Put \(r=1-x\). The path transfer satisfies
\[
 M^h=(-1)^h T(r^h)
\tag{4}
\]
for nonnegative integers h. For a path of \(h+1\) actual edges, the effective \(\chi(H;x)\) vertex-spin transfer between its old endpoints is \(M^{h+1}\), while its effective edge-coloring transfer between its two old incident halfedge labels is \(M^h\), because each internal degree-two vertex is all-different. The ordinary vertex and edge models in (1) are independent and each admits the corresponding transfer substitution.

Define a two-variable polynomial \(F(u,v)=V(u)E(v)\) over \(\mathbb Q(x)\), with both component polynomials of degree at most \(m\). Here \(V(u)\) is the ordinary vertex-color spin partition function on \(H\), but each edge has transfer \(T(u)\) rather than \(M\); every old vertex has one spin variable. Here \(E(v)\) is the all-different halfedge network for \(H\), but each edge has transfer \(T(v)\) instead of \(I\): at every vertex its incident halfedge labels must be pairwise distinct. For both quantities one can sum over equality partitions as described at the beginning of this section. The bound \(m\) on the degree follows because each edge transfer is affine-linear in the corresponding parameter. In particular
\[
 E(1)=\chi_{\rm edge}(H;x),\quad
 V(1)=x^{k(H)},\quad
 [u^m]V(u)=x^{n-m}.
\tag{5}
\]
The middle identity holds because \(T(1)=I\) forces a constant vertex color on each connected component, including isolated vertices. For the last identity, the leading coefficient \(J/x\) must be used on every one of the \(m\) edges, so the contribution is \(x^{-m}\) times the unconstrained vertex spin count \(x^n\), valid formally and nonzero for \(x\ne0\). Thus if we recover \(F(u,v)\), or just its coefficient \([u^m]F\), we recover the unknown edge factor without ever computing \(V(u)\):
\[
 \chi_{\rm edge}(H;x)=x^{m-n}[u^m]F(u,1).
\tag{6}
\]
Alternatively if we can sample \(F(1,v)\) at enough distinct \(v\)'s, (5) directly recovers \(E(v)\). Both mechanisms will be used.

## 4. Two exact planar two-port gadgets

We construct loopless multigraph gadgets to realize useful pairs of vertex/edge transfer ratios in (3), preserving subcubic degrees. Each gadget has two fresh vertices of degree three, with one external connecting edge at each. No parallel edge survives in the final injective input \(S(W)\).

### 4.1. Double-edge gadget

Join the two fresh degree-three vertices by two parallel edges. On the ordinary vertex-color side the parallel edges are equivalent to a single inequality constraint: the whole two-port graph between its two external terminal vertices has the vertex transfer of a length-three path, \(M^3\). The two external edges incident to the new vertices are included in this path interpretation.

On the edge-color side let \(\alpha,\beta\) be the boundary edge colors, one incident to each of the new degree-three vertices. The two inner parallel edges must have different colors, and avoid the external color(s) at both ends. Thus the two-port transfer between \(\alpha,\beta\) has diagonal \(d=(x-1)(x-2)\) and off-diagonal \(o=(x-2)(x-3)\). Its matrix is
\[
 B=a I+o J = a T(b),\quad
 a=d-o=2(x-2)\ne0,\qquad
 b=\frac{a+xo}{a}=\frac{(x-1)(x-2)}2 .
\tag{7}
\]
The positivity or negativity of these formal entries is irrelevant at nonnatural dimensions. The scalar and ratio are nonzero for the allowed \(x\). This calculation is the same double-edge transfer used in [2], but we do not need to simulate its parallel edges by identity paths here: the final incidence subdivision makes the graph simple. It is planar, with both external ports on the same outer face.

When connecting multiple copies of this gadget in series, their external connecting edges are their shared boundary edges. The vertex-spin transfer from one original endpoint to the other, for \(j\) copies and \(\ell\) extra degree-two path vertices, is \(M^{\ell+2j+1}\): the effective length-three path of each single gadget contributes its two new old-vertex steps in addition to the single connecting chain. On the edge-spin side, the transfers multiply as \(M^\ell B^j\), since every shared connecting edge carries one common color to be summed. This distinction of one vertex-side additional path edge is essential.

### 4.2. Triangle gadget (for the second resonance)

Instead of the two inner parallel edges, join the two degree-three vertices by a direct edge and a length-two path through one fresh degree-two vertex. The whole graph inside those two vertices is a triangle. On the vertex-color side those two endpoints must differ and their third vertex can use any of \(x-2\) colors formally. Thus the two-port vertex transfer is \((x-2)M^3\).

On the edge-color side the direct inner edge has color \(c\). The two internal path edges have respective colors \(p,q\), and their meeting degree-two vertex forces \(p\ne q\). At the left degree-three vertex \(p\) and \(c\) must avoid the left boundary \(\alpha\) and each other, and analogously at the right. If \(\alpha=\beta\), the direct-edge color \(c\) has \(x-1\) choices, then \(p,q\) belong to the same \(x-2\) possible colors and must differ, giving
\(d'=(x-1)(x-2)(x-3)\).
If \(\alpha\ne\beta\), the color \(c\) has \(x-2\) choices. The two allowed sets for \(p,q\) each have size \(x-2\), and intersection size \(x-3\); thus their unequal pair count is \((x-2)^2-(x-3)=x^2-5x+7\), giving off-diagonal \(o'=(x-2)(x^2-5x+7)\). The transfer is
\[
 B'=a'I+o'J=a'T(b'),\quad
 a'=(x-2)(x-4),\qquad
 b'=\frac{(x-1)(x-2)^2}{x-4}
\tag{8}
\]
when \(x\ne4\), by subtracting the entries and computing the eigenvalue ratio. The formula of the entries itself holds also at \(4\), but we will use this gadget only at parameters with \(a',b'\ne0\). It is planar, simple with internal degrees at most three and both ports on an outer face. For \(j\) copies in series and \(\ell\) additional degree-two nodes, the vertex transfer is \((x-2)^j M^{\ell+2j+1}\), and the edge transfer is \(M^\ell (B')^j\), by the same path and shared-edge bookkeeping. The extra degree-two vertex in each triangle has already been summed into the transfer; it creates no separate free scalar.

## 5. Nonroot-of-unity phase: two-dimensional exact extraction

Suppose \(r=1-x\) is not a root of unity. It is nonzero since \(x\ne1\). Write
\[
 Q=r^2=(x-1)^2\ne0 .
\]
Then \(Q\) is not a root of unity. First assume \(Q/b\) is also not a root of unity with \(b\) as in (7). For integers \(i,j\ge0\) replace every edge of \(H\) with the chain of §4.1 using \(\ell=2i\) degree-two path vertices and \(j\) double-edge gadgets. At \(i=j=0\) this is simply the original edge, with no new vertices. Call the resulting intermediate multigraph \(W_{ij}\). It is planar, loopless and subcubic whenever \(H\) is, with all introduced vertices fresh for every edge; its incidence subdivision is an eligible simple input. By (4),(7) the normalized effective vertex and edge transfers of the chain are respectively
\[
 \begin{split}
 M^{2i+2j+1}&=-T(r Q^{i+j}),\\
 M^{2i} B^j&=a^jT(Q^i b^j).
 \end{split}
\tag{9}
\]
Consequently the single oracle query \(\chi_{\rm inj}(S(W_{ij});x)\), divided by the known nonzero scalar \((-a^j)^m\), is exactly
\[
 F(rQ^{i+j}, Q^i b^j).
\tag{10}
\]
The same formula is valid with the triangle gadget, with \(b,a\) replaced by \(b',a'\), and the dividing scalar replaced by \((-(x-2)^j(a')^j)^m\). This follows from (1),(8),(9) separately in the vertex and edge models. Each old vertex uses one vertex spin for the vertex network, and its distinct halfedge constraints for the edge network, with all other labels summed within the edge gadgets.

Expand \(F(u,v)=\sum_{a_0,b_0=0}^m f_{a_0 b_0} u^{a_0}v^{b_0}\), with indices \(a_0,b_0\) distinct from the scalar/ratio names of (7). Then (10) is
\[
 \sum_{h=0}^{2m}(Q^h)^i
     \sum_{\substack{a_0+b_0=h\\0\le a_0,b_0\le m}}
        f_{a_0 b_0}r^{a_0}(Q^{a_0} b^{b_0})^j .
\tag{11}
\]
For each \(j=0,\ldots,m\), interpolate the expression in \(i=0,\ldots,2m\) as a linear combination of the distinct nonzero exponential bases \(Q^h\) to recover each inner sum at that \(j\). They are distinct because \(Q\) is not a root of unity. Then, for each fixed \(h\), the inner sum is a combination of at most \(m+1\) exponential bases \(Q^{a_0}b^{h-a_0}\), which are distinct: equality of two would make a nonzero power of \(Q/b\) equal one. Interpolation in these \(j\)'s recovers every \(f_{a_0 b_0}r^{a_0}\). Divide by the nonzero powers \(r^{a_0}\), obtaining the full coefficients of \(F\). Formula (6) then gives the source exact edge-chromatic value. We use only \(O((m+1)^2)\) queries, each graph of size \(O((n+m+1)^2)\), with exact Vandermonde inversions. No algebraic independence of the two spectral ratios is required: the first interpolation isolates total degree and only the *relative* ratio is needed inside each total-degree class.

### 5.1. The residual ratio resonance is resolved by the triangle

It remains in this phase to consider \(Q/b\) a root of unity, say \(\zeta\). By (7),
\[
 \zeta=Q/b=\frac{2(x-1)}{x-2},
 \qquad
 x=\frac{2(1-\zeta)}{2-\zeta}.
\tag{12}
\]
Because \(x\ne0\), \(\zeta\ne1\). The denominator in (12) is nonzero since \(|\zeta|=1\). Also \(x\ne4\): at \(x=4\) the ratio on the left would equal 3, not a root of unity. Thus the triangle transfer (8) has nonzero scalar and ratio, and
\[
 \frac{Q}{b'}=\frac{(x-1)(x-4)}{(x-2)^2}
              =\frac{\zeta(3-\zeta)}2 .
\tag{13}
\]
The identity follows by substituting (12). Since \(|\zeta|=1\) and \(\zeta\ne1\), one has \(|3-\zeta|>2\), by the strictly larger squared distance \(10-6\operatorname{Re}\zeta>4\). Hence (13) has modulus greater than one and cannot be a root of unity. Replace every double-edge gadget by the triangle and use the same interpolation (11) with \(b'\) instead of \(b\), dividing by the correct vertex scalar \((x-2)^j\) per gadget as well as the edge scalar. All other arguments are identical. This exactly handles every residual ratio resonance when \(r\) is not a root of unity. For example at positive integers \(x\ge3\), already \(Q>1\) and \(Q/b=2(x-1)/(x-2)>1\), so the double-edge gadget alone suffices, including \(x=3\) where \(b=1\). There is no exceptional integer color size.

## 6. Shifted-root-of-unity phase: freeze the vertex factor

Suppose instead that \(r=1-x\) is a root of unity of order \(h\). Since \(x\ne0,1,2\), it is neither \(1\) nor \(-1\) and is nonzero. Here we do not try to interpolate with powers of \(Q\), which would repeat. The double-edge ratio \(b\) from (7) satisfies
\[
 |b|=\frac{|1+r|}{2}\in(0,1).
\tag{14}
\]
Indeed \(x-1=-r,x-2=-1-r\), so the numerator of \(b\) is \(r(1+r)\); (14) follows because \(r\) is on the unit circle and neither \(1\) nor \(-1\). In particular \(b/r^2\) is nonzero of modulus strictly less than one.

For each \(j=0,\ldots,m\) choose the unique integer \(\ell_j\in\{0,\ldots,h-1\}\) with
\[
 \ell_j+2j+1\equiv0\pmod h .
\tag{15}
\]
Replace every edge of \(H\) by the chain of \(j\) double-edge gadgets and \(\ell_j\) extra degree-two path vertices. This still creates a planar subcubic loopless multigraph \(W_j\) of polynomial size. On the vertex side its transfer is exactly the nonzero scalar \((-1)^{\ell_j+2j+1}\) times \(T(1)=I\) by (4),(15). On the edge side its transfer is the nonzero scalar \((-1)^{\ell_j} a^j\) times
\[
 T(v_j),\qquad v_j=r^{\ell_j} b^j=r^{-1}(b/r^2)^j.
\tag{16}
\]
The \(v_j\)'s are pairwise distinct by (14). By (1), after division by the known product scalar \((-a^j)^m\), the oracle answer on \(S(W_j)\) is
\[
 F(1,v_j)=x^{k(H)}E(v_j).
\]
Since \(x\ne0\), divide by \(x^{k(H)}\). The resulting \(m+1\) distinct exact samples recover the degree-at-most-\(m\) polynomial \(E(v)\) and hence \(E(1)=\chi_{\rm edge}(H;x)\). This handles every shifted-root resonance, including the primitive cubic roots, without trying to produce a nonroot vertex transfer. The entire vertex model has deliberately been frozen to the same known constraint across every original edge. The order h is fixed for the algebraic evaluation point and does not contribute any input-size growth.

Both case splits are effective in the fixed-field model: testing whether a fixed algebraic number is a root of unity is decidable by checking its minimal polynomial against the finitely many cyclotomic polynomials of degree at most the field degree, and its order can then be built into the reduction. For all interpolation phases the lengths and counts of gadgets are \(O_x(m+1)\). All scalars, eigenratio powers and Vandermonde entries are exact elements of \(\mathbb Q(x)\) of polynomial bit length. This follows either by direct repeated multiplication in the fixed rational basis, whose table is constant, or by the usual determinant norm bounds for inverses. The values of all queried injective-coloring polynomials themselves have polynomial bit length: by their ordinary common-neighbor chromatic interpretation, there are at most \(N^N\) partitions for an \(N\)-vertex query graph, and the falling-factorial evaluation uses only polynomially many arithmetic operations on factors of size \(O_x(\log(N+2))\). Exact interpolation with matrices of polynomial dimension and polynomial-sized entries over a fixed extension of \(\mathbb Q\) has polynomial bit complexity (clear denominators and use Hadamard's determinant bound, or the Lagrange formula). Thus the proof is an actual binary polynomial-time Turing reduction, not an interpolation requiring unbounded-precision approximate real arithmetic.

## 7. Consequences and all easy cases

Sections 4–6 compute \(\chi_{\rm edge}(H;x)\) for any planar simple subcubic input graph \(H\), at every fixed algebraic \(x\notin\{0,1,2\}\), through injective-coloring oracle calls on planar bipartite simple subcubic graphs only. Indeed all intermediate graphs \(W\) are loopless planar subcubic multigraphs, and (1) uses their simple incidence subdivisions. The degree of an old original vertex of H is unchanged by the disjoint replacements of its incident edges; the only new vertices have degree two or three. Planarity is preserved by drawing each planar chain in the neighborhood of the corresponding old edge; the incidence subdivision preserves it too. Each subdivided parallel edge uses a fresh degree-two vertex, so the final graph is simple. No high-degree hub such as the easier unrestricted construction of §2.1 is used in this promised reduction.

By the full edge-chromatic companion [2, Theorem 1], the source problem is \(\#\mathsf P\)-hard on such graphs at every claimed value, proving the hard part of the theorem. In the positive integer range this source hardness already follows from Cai–Guo–Williams [3] and Cai–Govorov [4] (the latter gives planar simple cubic input); our own companion is needed only to transfer the stronger planar subcubic assertion for nonnatural algebraic values. The unrestricted nonnatural assertion also follows directly from §2.1, independently of that dependence. Thus the novelty claim is not that the old edge-coloring hardness inputs are new in the discrete range.

For arbitrary simple G, construct its common-neighbor graph \(G^\#\) by adding an edge between distinct vertices when they share a neighbor. This is polynomial time by enumerating all pairs of neighbors. Then
\[
 \chi_{\rm inj}(G;x)=\chi(G^\#;x)
\]
as already observed, by the equality at every nonnegative integer. At zero there is a coloring only if \(G\) has no vertices, at one the common-neighbor graph must be edgeless (equivalently \(G\) has maximum degree at most one), at two one tests the common-neighbor graph for bipartiteness and if so counts \(2^{k(G^\#)}\). All are polynomial time. If \(G\) has maximum degree at most two, each of its vertices has at most two neighbors, each of which contributes at most one further distinct vertex as a possible common-neighbor adjacency. Hence \(G^\#\) has degree at most two. It consists of paths, cycles and isolates, whose ordinary chromatic formulas give exact evaluation at every fixed algebraic \(x\) in polynomial time. This proves the sharp maximum-degree threshold two versus three. Membership in \(\#\mathsf P\) at fixed nonnegative integer parameters follows by guessing vertex colors and checking that each open neighborhood is injectively colored.

The proof concerns exact color-count polynomials, not deciding the existence of an injective coloring (whose complexity can differ) or approximation. The formal algebraic spectrum is at computably represented fixed algebraic points, not arbitrary noncomputable complex parameters.

## References and scope

[1] A. Goodall, M. Hermann, T. Kotek, J. A. Makowsky and S. D. Noble, *On the complexity of generalized chromatic polynomials*, Advances in Applied Mathematics 94 (2018), 71–102, DOI 10.1016/j.aam.2017.04.005, actual preprint https://arxiv.org/pdf/1701.06639. Printed preprint pp.25–28 Problem 6.1, definition §6.1(v), Theorem 6.2(i) (decision antecedent), and Problem 7.1(iv) ask the full generalized chromatic evaluation spectrum explicitly.

[2] Blake Stone, *The edge-chromatic polynomial: complete algebraic evaluation dichotomy on planar bipartite subcubic graphs*, January 1, 2027, companion theorem; immutable companion manuscript https://github.com/blakestone-x/math/blob/02dac994fabd092d14e15b6a0922fa83af3e0e8a/Graph-Theory/GoodallHermannKotekMakowskyNoble-EdgeChromaticPolynomial-CompleteAlgebraicDichotomy-PlanarBipartiteSubcubic-20270101/paper.md. Its Theorem 1 supplies the exact hard source graph class on all nonnatural algebraic points. Its §2 gives the formal color-partition algebra used here. The present proof independently reduces that source to the injective polynomial; it neither assumes the target complexity nor reconstructs a different proof of the source theorem.

[3] J.-Y. Cai, H. Guo and T. Williams, *The complexity of counting edge colorings and a dichotomy for some higher domain Holant problems*, Research in the Mathematical Sciences 3 (2016), 18, https://arxiv.org/abs/1404.4020. Prior fixed-positive-integer planar regular multigraph edge-color hardness.

[4] J.-Y. Cai and A. Govorov, *The complexity of counting edge colorings for simple graphs*, Theoretical Computer Science 889 (2021), 14–24, https://arxiv.org/abs/2010.04910. Prior fixed-positive-integer planar simple regular graph edge-color hardness (in particular degree-three input).

The ordinary squared/common-neighbor graph description of injective colorings is elementary and standard, and already appears in the source definition. Current searches under the exact injective coloring polynomial, fixed counting complexity, planar/bipartite and source terms located [1] and the substantial separate decision and list-coloring literature (including *Acyclic, star and injective colouring: A complexity picture for H-free graphs*), not the present algebraic all-point counting theorem or the two-transfer product-extraction argument. Broad own repository queries returned unrelated ordinary chromatic, injective-fall and row-injective results. The raw WRS (14,045 records) and AIRR (5,195 records) searches returned no exact match, and the independent internal mathematical reconstruction and scoped source review are complete.


## Exact finite diagnostic

The standalone checker `InjectiveChromaticProductExtractionDiagnostic.py` verifies 142 exact paired path and triangle series identities, four actual simple incidence-subdivision evaluations, the recovery of 25 arbitrary coefficients by nested Vandermonde interpolation, the second-resonance symbolic identity, and twelve cyclotomic freeze checks. These finite/symbolic checks are diagnostics; the proof above establishes the general theorem.

