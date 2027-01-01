# The computational complexity of the connected-partition polynomial: a complete algebraic-point dichotomy, even on planar bipartite graphs

Blake Stone — 1 January 2027

## Abstract

Simon, Tittmann and Trinks introduced the univariate partition polynomial \(Q(G,x)=\sum_\pi x^{|\pi|}\), summing over the connected set partitions of a graph, and left its computation as an open complexity question in their 2010–2011 study. We establish a complete fixed-algebraic-point dichotomy: evaluation is trivial at \(x=0\), and is \(\#\mathrm P\)-hard at every other fixed algebraic complex \(x\), even on connected simple planar bipartite graphs. In particular counting all connected set partitions, equivalently counting the flats of a graphic matroid, is \(\#\mathrm P\)-complete on that restricted graph class. The principal reduction is an exact two-variable subdivision identity. The missing edges of a subdivided original edge contribute different local factors according to whether its original endpoints are already connected. Exponential-polynomial interpolation recovers the connected spanning-subgraph count when \(1+x\) is not zero or a root of unity. If \(1+x\) is a nontrivial root of unity, subdivisions of suitable lengths cancel all disconnected spanning states, giving an ordinary polynomial interpolation. The remaining point \(x=-1\) is handled by replacing each edge with two disjoint two-edge paths; the resulting signed flat count is exactly a known hard Tutte evaluation up to an explicit sign. These proofs neither presume an arbitrary-value Tutte reduction for the partition polynomial nor assert approximate counting or sampling hardness.

## 1. Source, definitions, and theorem

For a simple undirected graph \(G=(V,E)\), a connected set partition is a set partition \(\pi\) of V such that every nonempty block induces a connected subgraph of G. Singletons are connected. Let \(\Pi_c(G)\) be the set of these partitions, and write
\[
                  Q(G,x)=\sum_{\pi\in\Pi_c(G)}x^{|\pi|}.        \tag{1}
\]
The empty graph has the empty partition and \(Q(\varnothing,x)=1\).

This is the polynomial of Frank Simon, Peter Tittmann and Martin Trinks [STT10], *Counting Connected Set Partitions of Graphs*, Electronic Journal of Combinatorics 18(1), article P14 (volume dated 2011, publisher metadata date 2010), DOI 10.37236/501, arXiv:1005.1726v2. The actual arXiv full text, introduction printed p.3, explicitly says that complexity results for the simple (univariate) partition polynomial remained unknown; the paper proves hardness of its bivariate refinement in Theorem 21. The definition in (1), not the differently named connected-set polynomial counting individual connected vertex subsets, is the subject here. The paper's earlier interpretation through spanning-subgraph components and the bond lattice is credited.

The same exact question appears in Elle Najt's 2020 public problem [N20] of counting or uniformly sampling connected partitions with arbitrary numbers of blocks, explicitly equivalent to counting flats of a graphic matroid. The answer posted there is about the broader class of bicircular matroids using looped graphs and counts of forests; it does not establish exact hardness for graphic matroids. The approximate counting and sampling problems are distinct from our exact theorem and are not addressed here.

Fix an algebraic complex number \(\xi\). The exact evaluation problem asks for \(Q(G,\xi)\) in a fixed exact number-field representation of \(\mathbb Q(\xi)\), for example its coordinates in the rational power basis defined by the minimal polynomial of \(\xi\). The point \(\xi\) is fixed, not part of the input. We use polynomial-time Turing reductions, with binary integer/rational arithmetic on that fixed field.

**Theorem 1.** The exact evaluation of \(Q(G,\xi)\) is polynomial-time computable if \(\xi=0\). For every fixed algebraic complex \(\xi\ne0\), it is \(\#\mathrm P\)-hard under polynomial-time Turing reductions, even when the input graph is connected, simple, planar and bipartite. It is in \(\mathrm{FP}^{\#\mathrm P}\) at every fixed algebraic point.

In particular:

1. Counting connected set partitions, or equivalently graphic matroid flats, is \(\#\mathrm P\)-complete on connected simple planar bipartite graphs.
2. Computing the full coefficient list of the univariate partition polynomial is \(\#\mathrm P\)-hard on that class, and is in \(\mathrm{FP}^{\#\mathrm P}\).
3. For positive rational \(\xi=a/b\) in reduced form with \(a,b>0\), the normalized integer \(b^{|V|}Q(G,a/b)\) is \(\#\mathrm P\)-complete. For negative rational \(\xi=a/b\) with \(a<0,b>0\), the same normalized signed integer is \(\mathrm{GapP}\)-complete under polynomial-time Turing reductions.

As classical black boxes we use only two hard Tutte points: computing connected spanning-subgraph counts on planar graphs, and computing the number of acyclic orientations on planar graphs. Both follow from the planar Tutte classification of Vertigan [V05] at (1,2) and (2,0), respectively, and neither point is an exceptional easy point of that classification. Provan–Ball [PB83] is a direct classical antecedent of the former reliability-count problem. We do not claim new hardness for either Tutte point. All transformations to the present polynomial are given below.

## 2. Flats and two exact local subdivision factors

We use the elementary flat interpretation of (1). For an edge subset \(F\subseteq E(H)\) of any undirected simple graph H, call F **closed** if every edge in \(E(H)\setminus F\) has its endpoints in distinct connected components of the spanning subgraph \((V(H),F)\). This is exactly a flat of the graphic matroid: the rank of an edge subset is \(|V(H)|-c(F)\), where \(c(F)\) is its number of spanning components, and adding an edge increases the rank precisely when it joins distinct components. Thus the condition is that every omitted edge increases rank.

There is a bijection from \(\Pi_c(H)\) to these flats. Given a connected partition, select every edge whose endpoints lie in the same block. Its components are exactly the blocks, and it is closed. Conversely each closed F determines its components, all connected, and F consists of exactly their internal edges: no omitted edge can have endpoints in one component, and selected edges never join different components. Hence
\[
                    Q(H,x)=\sum_{F\text{ closed}}x^{c(F)}.     \tag{2}
\]
This is the usual graphic bond-lattice correspondence [STT10, §3], [N20].

For a base loopless multigraph G, let \(G^{[l]}\) be the graph formed by replacing each edge by a path of length \(l\geq2\); all new internal vertices are private to that edge's path. Distinct parallel base edges are allowed and become distinct internally disjoint paths, so \(G^{[l]}\) is simple. If G is planar, all paths can be drawn in thin neighborhoods of the base edges, preserving planarity. If l is even, putting every original vertex in the same bipartition class and alternating new vertices on each path gives a bipartite graph. Connectivity of G is preserved. We use loopless base graphs, but the output contains no parallel edges regardless of whether G originally did.

For \(A\subseteq E(G)\), let \(c(A)\) be its spanning component count, and partition the omitted original edges into two classes:
\[
\begin{split}
 i(A)&=\big|\{uv\in E(G)\setminus A:u,v
                      \text{ in the same component of }(V,A)\}\big|,\\
 j(A)&=\big|\{uv\in E(G)\setminus A:u,v
                      \text{ in distinct components of }(V,A)\}\big|.
\end{split}                                                    \tag{3}
\]
In particular \(|A|+i(A)+j(A)=m:=|E(G)|\). All parallel edges are treated as distinct members of the edge set.

For \(x\ne0\), put
\[
                  X_l(x)=\frac{(1+x)^l-1}{x}
                          =\sum_{h=1}^{l}\binom lh x^{h-1}.   \tag{4}
\]
The polynomial expression on the right also defines \(X_l\) at zero.

**Lemma 2 (subdivision identity).** For every integer \(l\geq2\) and all complex x, with (4) interpreted polynomially,
\[
           Q(G^{[l]},x)
              =\sum_{A\subseteq E(G)}
                 x^{c(A)} X_l(x)^{j(A)}
                      \big(X_l(x)-l\big)^{i(A)}.              \tag{5}
\]

**Proof.** In a closed edge subset F of \(G^{[l]}\), collect the base edges whose paths are fully selected into A. A path between two original vertices can leave a replacement path only at its original endpoints; every internal vertex has degree two with both neighbors on that path. Thus two original vertices belong to the same F-component precisely when they belong to the same component of \((V(G),A)\). Partial paths cannot join distinct original vertices. This holds also when G has parallel edges.

Consider a base edge not in A. Its replacement path has \(h\geq1\) missing edges. There are \(\binom lh\) choices of missing positions. The selected path pieces consist of two endpoint pieces (possibly singletons) and \(h-1\) internal pieces detached from every original vertex. Thus they add exactly \(h-1\) components to the spanning component count, on top of the components already represented by original vertices. Each internal piece is a different F-component, and none of them can connect externally because the replacement path's internal vertices are private.

If \(h=1\), the unique missing edge joins the two endpoint pieces. Its endpoints are connected in F exactly when the original endpoints are in the same component of \((V,A)\). It is therefore allowed precisely for an omitted cross edge, counted by \(j(A)\), and forbidden for an omitted within-component edge, counted by \(i(A)\).

If \(h\geq2\), each missing path edge has at least one incident detached piece; adjoining pieces are distinct F-components. Hence every such missing edge meets the flat condition, irrespective of whether the two original endpoints are connected externally. This includes \(h=2\), when the two endpoint pieces may be in the same outside component but the unique intervening detached piece is different. All selected edges are automatically consistent with their components.

Consequently, after fixing A, every omitted cross edge independently contributes the weight \(\sum_{h=1}^l\binom lh x^{h-1}=X_l(x)\); every omitted internal edge contributes the same sum but without \(h=1\), namely \(X_l(x)-l\). Fully selected paths add no separate components. Multiplication by \(x^{c(A)}\) accounts for the components containing original vertices. The flat condition has been checked for every omitted edge of the lifted graph, and A is uniquely recovered from F. Thus all flats are counted once and exactly once in (5), proving the identity for all complex x by polynomial equality. \(\square\)

This is not the ordinary subdivision identity for the Tutte polynomial. Its crucial feature is the subtraction of the linear term l in the internal-omission factor, distinguishing missing edges that are in the closure of the chosen original edges from those crossing two different original components.

## 3. Generic algebraic points: a finite exponential-polynomial interpolation

Fix now \(\xi\ne0,-1\), and suppose \(u=1+\xi\) is not a root of unity. It is nonzero. We will recover the number \(C(G)\) of connected spanning subgraphs of a connected base graph G by evaluations of \(Q(\cdot,\xi)\) on a polynomial number of simple planar bipartite graphs.

Define the auxiliary polynomial over \(K=\mathbb Q(\xi)\)
\[
 B_G(X,Y)=\sum_{A\subseteq E(G)}
                    \xi^{c(A)} X^{j(A)}Y^{i(A)},\qquad
                       \deg B_G\leq m.                       \tag{6}
\]
The target is available from it because, for a connected G, if \(j(A)=0\) then \((V,A)\) is connected. Indeed if \((V,A)\) had at least two components, connectivity of G would supply an original edge crossing them, necessarily omitted and counted in \(j(A)\). The converse is immediate. Thus
\[
                    B_G(0,1)=\xi C(G),\qquad
                    C(G)=B_G(0,1)/\xi .                      \tag{7}
\]
Here and in all evaluations of polynomials, a variable raised to the zero power means 1 even when the variable is zero.

To recover (6), use even path lengths \(l=2t\), \(t\geq1\), and put \(z=u^2\). The numbers \(1,z,z^2,\ldots,z^m\) are all distinct and nonzero: otherwise a nonzero integral power of \(u\) would equal one. In formal variables \(Z,T\) define
\[
         H_G(Z,T)=B_G\left(\frac{Z-1}{\xi},
                           \frac{Z-1}{\xi}-2T\right).         \tag{8}
\]
This is a polynomial of total degree at most m, and the affine substitution is invertible because \(\xi\ne0\). By (5),
\[
          Q(G^{[2t]},\xi)=H_G(z^t,t)
                     =\sum_{a=0}^{m}
                        \sum_{b=0}^{m-a} h_{a,b} z^{at} t^b. \tag{9}
\]
There are exactly \(D=(m+1)(m+2)/2\) unknown coefficients \(h_{a,b}\). We query (9) for \(t=1,2,\ldots,D\).

We prove directly the needed nonsingularity for this interpolation; the base \(z\) may be complex and no ordering or magnitude property is assumed.

**Lemma 3 (exponential-polynomial interpolation).** If \(\lambda_0,\ldots,\lambda_m\) are distinct nonzero elements of a characteristic-zero field, the functions \(t\mapsto\lambda_a^t t^b\), \(0\leq a\leq m,\ 0\leq b\leq m-a\), have a nonsingular evaluation matrix on any D consecutive integer values of t.

**Proof.** Let \(E\) be the shift operator \((Ef)(t)=f(t+1)\). On \(\lambda^t p(t)\) the operator \(E-\lambda\) acts as \(\lambda^{t+1}(p(t+1)-p(t))\), lowering its polynomial degree by one (or annihilating a constant). Every linear combination of the specified functions therefore satisfies the order-D linear recurrence associated with
\[
                     \prod_{a=0}^{m}(E-\lambda_a)^{m-a+1}.
\]
Its leading coefficient is one, and its constant coefficient is nonzero since the \(\lambda_a\)'s are nonzero. Vanishing on D consecutive indices implies vanishing at all integer indices by forward and backward recurrence.

Suppose a combination \(\sum_a\lambda_a^t p_a(t)\) vanishes identically, and pick an index \(a\) for which \(p_a\ne0\), if any. Apply \(\prod_{c\ne a}(E-\lambda_c)^{m-c+1}\). This annihilates every other term. On the \(a\)-term, each factor \(E-\lambda_c\) acts as
\[
         \lambda_a^t\big(\lambda_a p_a(t+1)-\lambda_c p_a(t)\big),
\]
whose polynomial retains its degree with leading coefficient multiplied by \(\lambda_a-\lambda_c\ne0\). Its final surviving polynomial is therefore nonzero, so cannot vanish at every integer t. This contradiction proves independence and hence nonsingularity. \(\square\)

Applying Lemma 3 to \(\lambda_a=z^a\) proves that the D oracle values determine the coefficients in (9), computably by exact linear algebra over K. Invert (8), or directly evaluate \(H_G(1,-1/2)=B_G(0,1)\) (since the first coordinate becomes 0, and the second becomes 1). Then (7) gives the integer \(C(G)\) exactly.

All complexity bounds are polynomial in the explicit base-graph input size. Each query has \(n+(2t-1)m\) vertices and \(2tm\) edges, with \(t\leq O(m^2)\), so each graph description has polynomial length. The number-field degree and the multiplication table in the power basis are fixed constants depending on \(\xi\). Powers \(z^{at}\) have rational coordinates with bit lengths \(O_\xi(at)\), and \(t^b\) has \(O(m\log(m+2))\) bits. To justify the bit bound on the output evaluations, an N-vertex graph has at most \(N^N\) set partitions for \(N\geq1\); its coefficients in (1) are nonnegative integers no larger than this. Computing powers of the fixed algebraic number \(\xi\) through degree N uses rational coordinates of polynomial bit length, so the sum representing \(Q(H,\xi)\) has polynomial bit length, including for nonreal algebraic \(\xi\). Linear systems with D rows over this fixed field can be solved in polynomial bit time by expanding each field coordinate in the rational basis and using ordinary exact rational linear algebra; the invertible K-linear map becomes an invertible rational-linear map of dimension \(D[K:\mathbb Q]\). Standard determinant bit bounds or fraction-free elimination then give polynomial intermediate sizes. Finally evaluating (8) at rational/field constants has the same polynomial complexity.

Thus every fixed \(\xi\ne0,-1\) whose \(1+\xi\) has infinite multiplicative order gives the stated reduction from connected spanning-subgraph counting.

A further exact consequence in this regime is that the same oracle evaluations actually recover the entire polynomial \(B_G(X,Y)\). For example, by setting \(X=Y\), they recover the weighted connected-component subgraph generating function \(\sum_A \xi^{c(A)}v^{|A|}\): multiply \(B_G(1/v,1/v)\) by \(v^m\) as a formal polynomial. The main hardness proof needs only (7).

## 4. Root-of-unity points: exact cancellation of disconnected states

Let \(\xi\ne0\), and suppose \(u=1+\xi\) is a root of unity of finite order \(q\). Since \(\xi\ne0\), \(u\ne1\), so \(q\geq2\). Choose path lengths \(l=2qt\) for \(t=1,2,\ldots,m+1\), which are even and satisfy \(u^l=1\). Now (4) gives \(X_l(\xi)=0\).

For connected G, every term with \(j(A)>0\) in (5) vanishes. Equations (3) and (7) show that every surviving A is connected, has \(c(A)=1\), and \(i(A)=m-|A|\). Consequently
\[
            Q(G^{[l]},\xi)
                  =\xi \sum_{A:(V,A)\text{ connected}}
                                  (-l)^{m-|A|}.              \tag{10}
\]
Let \(C_G(T)=\sum_{A\text{ connected}}T^{m-|A|}\), an integer polynomial of degree at most m. The \(m+1\) oracle values in (10), divided by \(\xi\), give its values at the distinct negative integers \(-2qt\). Ordinary polynomial interpolation yields \(C_G(1)=C(G)\). The period q is a fixed finite constant determined by \(\xi\); hence the queries and the interpolation remain polynomial-size. This also covers the negative rational exceptional point \(\xi=-2\), for which \(u=-1\).

This case is an exact cancellation argument, not an interpolation on repeated geometric bases. It is necessary because the generic interpolation matrix would otherwise have repeated bases.

## 5. The remaining point \(\xi=-1\)

For completeness we derive another exact flat identity, this time for parallel two-edge paths. For each base edge \(uv\) of a loopless multigraph G, put t new private vertices \(w_1,\ldots,w_t\) each giving the path \(u-w_l-v\). Denote the resulting graph by \(G^{\langle t\rangle}\). It is simple and bipartite; if G is planar it is planar by placing the paths inside a narrow strip around the corresponding base edge. It is connected if G is.

**Lemma 4 (parallel two-path identity).** For all integers \(t\geq1\) and complex x,
\[
 \begin{split}
 Q(G^{\langle t\rangle},x)
  =\sum_{A\subseteq E(G)}
   x^{c(A)}
     \big((1+x)^t-x^t\big)^{|A|}
     x^{t i(A)}(x+2)^{t j(A)}.                     \tag{11}
 \end{split}
\]

**Proof.** An original edge belongs to A if at least one of its t paths is fully selected. As before, the connectivity among original vertices is exactly that of \((V,A)\). If a bundle is active (its edge belongs to A) its endpoints are connected, so no path with exactly one selected edge is allowed in a flat: the omitted edge has both endpoints connected by the selected edge and the outside endpoint connection. Each path must instead be either fully selected (weight one) or wholly unselected (its internal vertex isolated, weight x); at least one must be full. The combined weight is \((1+x)^t-x^t\). If an inactive bundle has internally connected endpoints, the same prohibition applies but every path must be wholly unselected, contributing \(x^t\). If an inactive bundle has distinct endpoint components, any path is allowed to have exactly one selected edge in either of two orientations (weight one each), or neither edge selected (weight x); a full path is excluded by inactivity. Thus the weight is \((x+2)^t\). The extra isolated vertices are private, the other path pieces are attached to an original component, and the flat condition has been checked for each possibility. Distinct bundles and their internal paths have independent choices once A is fixed. As in Lemma 2, multiply by \(x^{c(A)}\) for the original-vertex components and sum over A. This gives (11). \(\square\)

At \(x=-1,t=2\), the active bundle factor is
\[
        (1-1)^2-(-1)^2=-1,
\]
while the two inactive factors are \((-1)^2=1\) and \((-1+2)^2=1\). Thus (11) becomes
\[
          Q(G^{\langle2\rangle},-1)
             =\sum_{A\subseteq E(G)}(-1)^{c(A)+|A|}.          \tag{12}
\]
If \(n=|V(G)|\), the rank of A in the graphic matroid is \(r(A)=n-c(A)\). The standard rank expansion of the Tutte polynomial is
\[
 T_G(x,y)=\sum_{A\subseteq E(G)}
       (x-1)^{r(E(G))-r(A)}(y-1)^{|A|-r(A)}.
\]
At (2,0) its first factor is 1, so
\[
                 Q(G^{\langle2\rangle},-1)
                         =(-1)^n T_G(2,0).                  \tag{13}
\]
The latter Tutte value counts acyclic orientations of G and is \(\#\mathrm P\)-hard for planar graphs by [V05]. The four-edge replacement per original edge is explicit, so (13) is a one-query signed metric reduction for this point. No root-of-unity convention for the zero value \(1+\xi=0\) is needed.

## 6. Completing the complexity classification and graph restrictions

The planar Tutte hardness theorem [V05, original publisher theorem characterization] determines the complexity at all fixed algebraic points of the Tutte plane. Its polynomial-time exceptions are the two hyperbolas \((x-1)(y-1)=1,2\) and the isolated points listed in that theorem. Neither (1,2) nor (2,0) is in those sets. Thus each point is \(\#\mathrm P\)-hard on planar graphs. More specifically:
- For a connected base graph G, \(T_G(1,2)=C(G)\). In the rank expansion the only surviving A have \(r(A)=r(E(G))=n-1\), so these are exactly connected spanning subgraphs, each contributing one. This verifies precisely the source quantity used in §§3–4.
- Equation (13) uses the exact \(T_G(2,0)\) evaluation as its source, multiplied by a computable sign. We do not need to infer its hardness from any approximation result.

The source may be taken to consist of connected loopless planar graphs, allowing parallel edges without affecting the reductions. To see that these conventions impose no problem, a planar graph with several components can be connected by bridges routed in the exterior between component embeddings. Each new bridge multiplies its Tutte polynomial by x. At (1,2) this factor is one, and at (2,0) it is two, removable from the oracle answer. Equivalently the Tutte value is the product of the component values. Loops multiply the Tutte polynomial by y; at (1,2) remove them and multiply the final count by the known power of two, and at (2,0) the presence of a loop means the value is immediately zero. These elementary rank-expansion facts handle the disconnected/looped conventions even if the chosen hardness source permits them. A single-vertex or empty input is trivial and may be dealt with directly.

Our target graph itself is always connected, loopless and simple. For (9) and (10) all edge paths have even lengths at least two; their new internal vertices are distinct and private. For (13) each edge becomes two two-edge paths with distinct private middle vertices. Thus every target satisfies both simplicity and bipartiteness without a promise about the bipartiteness or simplicity of the base. All constructions preserve planarity as described above. This establishes the hardness claims in Theorem 1 with the promised restrictions.

At \(\xi=0\), (1) is zero on every nonempty graph and one on the empty graph. It is therefore computable immediately, and this is the only easy fixed algebraic point in the stated exact dichotomy unless \(\mathrm{FP}=\#\mathrm P\).

For membership in \(\mathrm{FP}^{\#\mathrm P}\), the coefficient \(q_k(G)\) of \(x^k\) in (1) is a \(\#\mathrm P\) function. Guess a canonical partition encoding (for example, a restricted growth string of length \(|V|\), numbered by first occurrence), check each block's induced connectivity and count its blocks. There is one accepting encoding per qualifying partition, not one per permutation of block names. The checks are polynomial-time, and each integer coefficient has polynomial bit length. Evaluate their finite sum at \(\xi\) by exact arithmetic over the fixed number field. This proves the membership and also that computing the coefficient list is equivalent to polynomially many \(\#\mathrm P\) computations, while evaluation at \(\xi=1\) establishes its hardness.

For the normalized rational point \(a/b\) with \(b>0\), let \(N=|V|\). Then
\[
               b^N Q(G,a/b)=
                \sum_{\pi\in\Pi_c(G)}
                       a^{|\pi|} b^{N-|\pi|}.                \tag{14}
\]
If \(a>0\), guess a canonical connected partition and then one of \(a^{|\pi|}b^{N-|\pi|}\) labels. These labels can be implemented by independent choices among fixed a or b possibilities, with reject-on-invalid binary encodings for a non-power-of-two branching factor. This establishes \(\#\mathrm P\) membership. Since normalizing or undoing the known factor \(b^N\) is polynomial bit arithmetic, the hardness of the unnormalized evaluation implies \(\#\mathrm P\)-completeness under the Turing reduction convention. For \(a<0\), write (14) as the difference of the same positive counts for even and odd block numbers, giving \(\mathrm{GapP}\) membership. The existing \(\#\mathrm P\)-hardness also makes it \(\mathrm{GapP}\)-hard under polynomial-time Turing reductions: any GapP function is a difference of two \(\#\mathrm P\) functions and each is accessible by the established oracle reduction. This proves the stated rational refinements.

In particular \(Q(G,1)\) counts every graphic matroid flat, and this equality together with the positive-integer membership establishes the exact \(\#\mathrm P\)-complete counting result on the difficult subclass of graphic matroids represented by connected simple planar bipartite graphs. It also gives exact hardness for the rank-generating polynomial of these flats, equivalently their Whitney numbers of the second kind as a coefficient vector. No statement about fixed matroid rank, succinctly specified matroids, the approximate evaluation landscape or generation in random polynomial time follows automatically from this proof.

## 7. Exact finite computational checks

The accompanying standalone JavaScript diagnostic enumerates every simple base graph on at most four vertices and at most four edges, together with two explicit loopless multigraphs with parallel edges. It computes the full connected-partition coefficient list of each lifted graph by direct enumeration of closed edge subsets using (2), and independently computes the full polynomial using the right sides of (5) and (11). All polynomial coefficients and evaluations are exact BigInt integers. Tested subdivision lengths are 2 and 3, and parallel bundle sizes are 1 and 2. At the exceptional points \(-2\) (for connected bases) and \(-1\), it also directly verifies the cancellation formula (10) and the signed identity (12). The observed result is

    PASS subdivision polynomial 142 parallel path polynomial 142 negative special identities 110

This finite diagnostic checks local formulas coefficientwise, not just at sampled numerical x. The general proofs, including the interpolation and polynomial bit complexity, are independent of the computation.

## 8. Prior scope and references

The direct primary source [STT10] proves a bivariate refinement hardness statement and explicitly leaves univariate complexity open in its introduction. The later public question [N20] distinguishes exact graphic-flat counting from approximate counting and sampling, and its answer obtains exact hardness only for the more general bicircular-flats class. We credit the earlier graphic matroid/connected partition correspondence, the Tutte rank expansion, and the relevant exact planar Tutte evaluation classifications. Our reduction works for the univariate graph polynomial even at a single fixed nonzero algebraic complex value, and uses only simple connected planar bipartite query graphs.

Broad own-repository searches on connected set partitions, bond lattice counting, the partition polynomial and the actual authors Simon, Tittmann and Trinks found no exact result. Current primary searches using these terms, the exact source identifier and graphic-matroid flat counting found the original source and later adjacent question, not the fixed-point dichotomy. Fresh raw WRS (14,045 records) and AIRR (5,183 records) searches for connected partitions, bond lattices, partition polynomials, graphic matroid flats, authors and primary source identifiers yielded no matching theorem. The nearest apparent WRS title was He WRS-P013449-v1, *Local triangle counts lost by the bipartition polynomial* (27 December 2026), whose linked source is Markus Dod's thesis p.128 and whose polynomial concerns bipartitions rather than the connected set-partition rank-generating function. The other raw polynomial hits were unrelated. This is a scoped prior-art check, not a claim of exhaustive priority.

[STT10] Frank Simon, Peter Tittmann and Martin Trinks, *Counting Connected Set Partitions of Graphs*, Electronic Journal of Combinatorics 18(1), P14 (2011 issue; publisher metadata date 2010), DOI 10.37236/501, actual full text https://arxiv.org/pdf/1005.1726 and publisher metadata https://www.combinatorics.org/ojs/index.php/eljc/article/view/v18i1p14 . Introduction printed p.3 explicitly states the univariate complexity is unknown; §3 gives the bond-lattice/component correspondence, §4 defines (1), and Theorem 21 concerns the bivariate refinement.

[N20] Elle Najt, *Uniformly sampling or counting connected graph partitions with any number of blocks*, Theoretical Computer Science Stack Exchange, question April 8, 2020, answer December 12, 2020, https://cstheory.stackexchange.com/questions/46590/uniformly-sampling-or-counting-connected-graph-partitions-with-any-number-of-blo/48011 . The exact graphic-flat count question is distinct from the bicircular-flat counting reduction given in the answer, and the approximate counting/sampling questions remain outside our scope.

[V05] Dirk Vertigan, *The Computational Complexity of Tutte Invariants for Planar Graphs*, SIAM Journal on Computing 35(3), 690–712 (2005), DOI 10.1137/S0097539704446797, actual publisher statement https://epubs.siam.org/doi/10.1137/S0097539704446797 . Its algebraic-point classification gives hardness at (1,2) and (2,0). The original Jaeger–Vertigan–Welsh and Vertigan–Welsh Tutte complexity lines are credited; the latter *The Computational Complexity of the Tutte Plane: the Bipartite Case*, Combinatorics, Probability and Computing 1 (1992), 181–187, DOI 10.1017/S0963548300000195, concerns the earlier restricted-class classification.

[PB83] J. Scott Provan and Michael O. Ball, *The Complexity of Counting Cuts and of Computing the Probability that a Graph is Connected*, SIAM Journal on Computing 12(4), 777–788 (1983), DOI 10.1137/0212053, https://epubs.siam.org/doi/10.1137/0212053 . Classical network reliability hardness; our proof of the source's exact planar scope uses Vertigan's later classification directly.

[JVW90] François Jaeger, Dirk L. Vertigan and Dominic J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Mathematical Proceedings of the Cambridge Philosophical Society 108 (1990), 35–53. Classical Tutte evaluation complexity.
