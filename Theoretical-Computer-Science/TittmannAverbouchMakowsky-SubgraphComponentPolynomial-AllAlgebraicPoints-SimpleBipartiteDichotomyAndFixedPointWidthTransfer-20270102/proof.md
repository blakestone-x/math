# The subgraph component polynomial on simple bipartite graphs: all algebraic points and exact fixed-point width transfer

Blake Stone — January 2, 2027

## Abstract

For the subgraph component polynomial \(Q_G(x,y)=\sum_{S\subseteq V(G)}x^{|S|}y^{c(G[S])}\), our January 1 manuscript already established the complete fixed-algebraic-point evaluation dichotomy on unrestricted graphs and, more strongly, on line graphs of connected simple graphs. We prove the different restriction to simple bipartite graphs: every fixed algebraic complex pair with \(xy\ne0,y\ne1\) gives a #P-hard evaluation even in that class, and the remaining lines are polynomial-time computable. The new tool is a rooted bipartite-attachment ratio semigroup. If all its defined ratios have finite multiplicative order or are zero, a pendant-edge Möbius map must permute a finite subgroup of the unit circle together with a possible zero. Circle preservation reduces this to at most three roots of unity, and an explicit four-cycle defeats every residual case. Hence exact coefficient interpolation or zero-factor cancellation always forces a designated vertex set. Incidence subdivision then transfers the ordinary algebraic Tutte classification, preserving bipartiteness. The same reduction gives an unconditional exact #3-SAT speed transfer for every nontrivial algebraic point whose component weight is not a positive integer, with supplied linear clique-width or pathwidth \(k=O(N/\log N)\). At positive integer component weights a \(2^{O(k)}\operatorname{poly}(|I|)\) evaluation algorithm was already known and is recalled. We do not re-claim the previous complete line-graph theorem or the full-polynomial active-label width algorithm, and we assert no unconditional algorithmic lower bound.

## 1. Statements, model and exact prior scope

For a finite simple graph \(G\), define
\[
                       Q_G(x,y)=\sum_{S\subseteq V(G)}
                                         x^{|S|}y^{c(G[S])},
\]
with \(c(\varnothing)=0\) and \(0^0=1\). Throughout \(x,y\) are fixed algebraic complex numbers. The exact output represents an element of the fixed number field \(K=\mathbb Q(x,y)\), with a fixed embedding in \(\mathbb C\), by rational coordinates in a fixed basis. All constants depending on the evaluation point or one fixed gadget are permitted in polynomial-time reduction complexity, and field arithmetic is exact. We are not considering approximate oracles for an arbitrary unknown real number.

**Theorem 1.** If \(xy=0\) or \(y=1\), evaluation is polynomial-time computable, by \(Q_G(0,y)=Q_G(x,0)=1\) and \(Q_G(x,1)=(1+x)^{|V(G)|}\). At every other fixed algebraic point, exact evaluation of \(Q_G(x,y)\) is #P-hard under deterministic polynomial-time Turing reductions, even on simple bipartite graphs.

**Theorem 2 (fixed-point width speed transfer).** At each nontrivial fixed algebraic point with \(y\notin\mathbb Z_{>0}\), suppose evaluation on simple bipartite graphs given a linear \(k\)-clique-width expression admits deterministic bit time \(f(k)\operatorname{poly}(|I|)\). Then the number of satisfying assignments of a 3-CNF on \(N\) variables can be computed in \(f(O(N/\log N))\operatorname{poly}(|I|)\) bit time, with the nondecreasing envelope of \(f\) if needed. The identical statement holds for supplied path or tree decompositions. For example a strict single-exponential evaluator would give exact \(2^{O(N/\log N)}\operatorname{poly}(|I|)\) counting SAT.

At each fixed positive integer \(y\), as already shown in our previous full-polynomial width manuscript [Q2], exact \(Q_G(x,y)\) evaluation takes \(2^{O(k)}\operatorname{poly}(|I|)\) bit time. The full coefficient table and hence each fixed algebraic evaluation have an unconditional \(2^{O(k\log(k+2))}\operatorname{poly}(|I|)\) upper by [Q2]. Theorem 2 is an unconditional reduction of the fixed-point problem (a single numerical algebraic value, not the full table). A traditional ETH premise would imply the corresponding \(2^{o(k\log k)}\) exclusion outside the positive-integer region, but the reported October 2026 refutations of ETH are not adjudicated in this paper. The substantive new lower-direction result is therefore the precise deterministic speed transfer.

The historical source Tittmann–Averbouch–Makowsky [T] gives rational-point hardness except \(xy=0,y=1,x=-1,-2\) in Section 9.1 (published Theorem 30 and immediately following discussion); Section 9.2 asks about dependence on clique-width for the full polynomial. Importantly, our earlier paper [Q1] *already* resolves their entire algebraic-point evaluation dichotomy, including the omitted rational activity lines and the restriction to line graphs of finite connected simple graphs. It explicitly credits the rational \(x=-1\) case as an indirect consequence of Hoffmann's bivariate-chromatic evaluation theorem. Our prior paper [Q2] *already* gives the active-label exact full-table \(2^{O(k\log k)}\) algorithm, an unconditional Bell-rank linear-state obstruction, and a width-preserving full-table SAT speed transfer (even for simple bipartite inputs). The present manuscript does not claim either of those results again. The distinction is that neither previous theorem establishes the complete **fixed-algebraic-point hardness on bipartite graphs** plus the fixed-single-value speed transfer on that graph class. The previously established line-graph restriction is a different restriction (line graphs and bipartite graphs are not contained in one another).

We use the familiar random-cluster polynomial
\[
                  Z_G(q,v)=\sum_{A\subseteq E(G)}
                               q^{c(V(G),A)}v^{|A|}.
\]
For \(qv\ne0\), the standard Tutte identity is
\[
       Z_G(q,v)=q^{c(G)}v^{|V(G)|-c(G)}
                                T_G(1+q/v,1+v).              \tag{3}
\]
As our proof never uses \(q=0\) or \(v=0\), this normalization is always legitimate. We import the ordinary algebraic-point graphic Tutte dichotomy of Jaeger–Vertigan–Welsh [JVW]: evaluation is #P-hard away from \(q=1\) and the finitely many isolated points \((1,1),(-1,-1),(0,-1),(-1,0),(i,-i),(-i,i),(j,j^2),(j^2,j)\), with \(j^3=1,j\ne1\). In particular the isolated points have component parameters only \(0,2,3,4\) (compute \((a-1)(b-1)\) in the displayed list). Thus for \(q\ne0\) not a positive integer, any \(v\ne0\) gives a hard ordinary algebraic Tutte point. For positive integer \(q\ge2\), only finitely many nonzero \(v\) are exceptional. The exact normalization (3) transfers ordinary hardness to \(Z\).

The sole source for Theorem 2 is our earlier algebraic Tutte point extension [R], combined with its rational predecessor [R0]. The actual construction is a deterministic polynomial-time interpolation reduction recovering the number of 3-CNF satisfying assignments from polynomially many exact fixed-point queries on connected simple graphs with supplied vertex covers \(O(N/\log N)\), at every fixed algebraic point with \(v\ne0\), \(q\notin\mathbb Z_{>0}\). Although its original corollary was phrased conditional on ETH, the source's exact-count reduction is unconditional. Our new reduction preserves that supplied width and the fixed-point evaluation. We do not rely on ETH being true.

## 2. Rooted bipartite attachment ratios

A rooted attachment \(D\) is a finite simple connected bipartite graph with a designated root \(o\); the singleton root with no other vertices is permitted. To attach \(D\) at an ambient vertex \(v\), identify \(o=v\) and keep all other vertices private. Its conditional factors are
\[
 A_D=\sum_{U\subseteq V(D)\setminus\{o\}}
           x^{|U|}y^{c(D[U\cup\{o\}])-1},\qquad
 B_D=\sum_{U\subseteq V(D)\setminus\{o\}}
           x^{|U|}y^{c(D[U])}.                                \tag{4}
\]
They lie in \(K\). If the ambient vertex is selected, multiply by \(A_D\); its selected component is already counted in the ambient graph, explaining the exponent subtraction. If omitted, multiply by \(B_D\). Components of selected attachment vertices meeting the root, if selected, remain in that same ambient component; every other attachment component is confined to private vertices. Therefore, when several private copies share a root, their conditional factors multiply *independently* in each of the two root-selection cases. This argument uses the vertex-subset definition of \(Q\), so no edge-subset isolate ambiguity is involved. It also shows that attachments at distinct vertices multiply their separate conditional factors.

Consider two transformations on such attachments.

(i) Place two attachments in disjoint private copies at the same root. Their conditional pair is \((A_1A_2,B_1B_2)\).

(ii) Add a new root joined to the old root by a single edge. By conditioning on the old root's selection, its conditional pair is
\[
                          A'=B+xA,\qquad B'=B+xyA.            \tag{5}
\]
Both transformations preserve simplicity, connectivity and bipartiteness (choose the root sides of the bipartitions consistently, and use fresh private vertices).

Discard a pair \((A,B)=(0,0)\) if one happens to arise. It gives no ratio and will never be used. For any other pair define its ratio in the projective line to be \(t=A/B\) if \(B\ne0\) and \(\infty\) if \(B=0\). Formula (5) gives the Möbius transformation
\[
                              f(t)=\frac{1+xt}{1+xyt}.         \tag{6}
\]
Since \(x\ne0\) and \(y\ne1\), this is invertible: its numerator and denominator have no simultaneous root, and its coefficient determinant \(x(1-y)\) is nonzero. Thus a nonzero homogeneous pair stays nonzero under (5), including the cases \(t=0,\infty\). The singleton attachment gives \(t=1\). Root-sharing multiplies two finite nonzero attainable ratios, since then both numerators and denominators are nonzero.

**Lemma 1 (algebraic projection attachment).** For every fixed algebraic \(x,y\) with \(xy\ne0,y\ne1\), an attachment as above has either \(A\ne0,B=0\), or \(A,B\ne0\) and \(A/B\) of infinite multiplicative order. Moreover if \(y\) is a positive integer at least two, an attachment with the second alternative always exists.

Proof. Suppose first that neither alternative occurs. Then \(\infty\) is not attainable, and every attained nonzero ratio is a root of unity in the fixed number field \(K\). A number field has finitely many roots of unity (a primitive root of order \(m\) has degree \(\varphi(m)\), which tends to infinity with \(m\)). Hence the attainable nonzero ratios form a finite multiplicatively closed set containing 1. Every finite-order element has its inverse among its nonnegative powers, so the set is a finite subgroup of \(\mathbb C^\times\). It is the full group \(\mu_d\) of \(d\)-th roots of unity for some \(d\ge1\) (a finite subgroup of the circle is cyclic). The remaining possibility is the attainable ratio 0. Thus the whole attainable finite-ratio set is either \(\mu_d\) or \(\mu_d\cup\{0\}\).

By (5)–(6), \(f\) maps this set into itself: there is no simultaneously zero pair, and an infinite image would contradict the assumption. Since the map is injective, it permutes the finite set. Also \(f(0)=1\).

If the set is \(\mu_d\) and \(d\ge3\), the Möbius map takes three distinct points of the unit circle to three distinct points of the unit circle. A Möbius transformation sends a circle to a generalized circle (a circle or line); three distinct points on the unit circle are not collinear and determine that circle. Consequently the whole unit circle is carried to itself. In particular it contains no pole of \(f\) and
\[
                         |1+xz|=|1+xyz|\qquad(|z|=1).
\]
Squaring and comparing the first Fourier coefficients as functions of the unit-circle point \(z\) gives \(x=xy\), contradicting \(x\ne0,y\ne1\). Therefore \(d\le2\). If \(d=1\), the permutation requires \(f(1)=1\), which again implies \(x=xy\). If \(d=2\), \(f(1)\ne1\) implies \(f(1)=-1\) and then \(f(-1)=1\), whose cross multiplication also gives \(x=xy\). Thus the zero-free finite set is impossible.

Suppose now the set is \(\mu_d\cup\{0\}\). The unique preimage of 0 in this set is one member \(u\in\mu_d\); in particular \(x=-1/u\). Since 0 maps to 1, exactly \(d-1\) members of \(\mu_d\) map to distinct unit-circle points. If \(d\ge4\), at least three such points again force circle preservation, the same contradiction as above. Thus \(d\le3\). We analyze the complete remaining cases using one explicit four-cycle.

Let \(C\) be a four-cycle rooted at one vertex. Directly from (4), its values are
\[
             A_C=(1+x)^3+x(y-1),\qquad
             B_C=(1+xy)^2+xy(1+x)^2.                         \tag{7}
\]
Indeed condition on whether the opposite vertex is selected. With the root selected and the opposite vertex omitted, the two neighbors can be chosen arbitrarily, giving \((1+x)^2\). With the opposite vertex selected and both neighbors omitted the contribution is \(xy\), since it is a separate component; with at least one neighbor selected the contribution is \(x((1+x)^2-1)\). This gives \(A_C\). With root omitted the private graph is a path; if its middle vertex is omitted, its two neighbors are independent isolated choices, giving \((1+xy)^2\); if selected, it joins any selected neighbors and contributes \(xy(1+x)^2\). This gives \(B_C\).

If \(d=1\), the set is \(\{0,1\}\), so \(f(1)=0\) and \(x=-1\). At \(x=-1\), (7) gives \(A_C=1-y\), \(B_C=(1-y)^2\). Both are nonzero and their ratio \(1/(1-y)\) cannot equal 1 because \(y\ne0\). It cannot equal zero either. Thus it is not in the presumed attainable set, contradiction.

If \(d=2\), the set is \(\{0,1,-1\}\), and \(f(0)=1\). The permutation has either \(f(1)=0,f(-1)=-1\), or \(f(1)=-1,f(-1)=0\). In the first case \(x=-1\) and \(2/(1+y)=-1\) gives \(y=-3\). At that pair the four-cycle has ratio \(1/4\). In the second case \(x=1\), \(2/(1+y)=-1\) again gives \(y=-3\). Formula (7) gives \(A_C=4,B_C=-8\), ratio \(-1/2\). Both escape the presumed finite set.

If \(d=3\), write \(\omega\) for a primitive cube root, so \(\mu_3=\{1,\omega,\omega^2\}\). The preimage \(u\in\mu_3\) of zero gives \(x=-1/u\). Write \(z=ut\) for \(z\in\mu_3\); formula (6) becomes \((1-t)/(1-yt)\). As inputs \(t=\omega,\omega^2\) must map to \(\omega,\omega^2\) in some order, there are two cases. If the images occur in that same order, the two equations give \(y=2\omega^2-\omega\) and \(y=2\omega-\omega^2\), contradiction. If they occur in the opposite order, both give \(y=-2\): for example \((1-\omega)/(1-y\omega)=\omega^2\) implies \(y\omega=1-\omega+\omega^2=-2\omega\). Consequently \(x\in\{-1,-\omega,-\omega^2\}\) and \(y=-2\). At \(x=-1\), (7) gives ratio \(1/3\). At \(x=-\omega\), we have \((1-\omega)^2=-3\omega\), \(xy=2\omega\), and (7) gives
\[
                      A_C=3\omega^2,\qquad
                      B_C=3(1+2\omega).
\]
The ratio has absolute value \(1/\sqrt3\) because \(|1+2\omega|=\sqrt3\). At \(x=-\omega^2\) use complex conjugation of these explicit formulas. These ratios are nonzero and all lie off the unit circle. Once again the presumed finite set is contradicted.

This exhausts the finite-set possibilities and proves the first assertion. For the second assertion, suppose \(y\ge2\) is an integer and the first alternative occurs at \(\infty\). Attach a new root by the single edge in (5); since \(B=0,A\ne0\), its ratio is \((xA)/(xyA)=1/y\), with both numerator and denominator nonzero. This ratio is not a root of unity because its modulus is less than one. Thus the second alternative is always available for positive integer \(y\ge2\). \(\square\)

The proof shows existence of a **fixed finite** attachment formed from a singleton, rooted four-cycles, root-sharing and pendant extensions, and never leaves the simple bipartite class. No uniform size bound in the algebraic degree or height of the evaluation point is claimed. Since the point is fixed, existence of a finite gadget suffices for the complexity result. If desired it can be found by enumerating those attachments, computing their two exact factors and testing roots of unity in the fixed number field (whose finite root-of-unity set is effectively computable). We do not require such a uniform search bound.

For comparison, the rational special case admits a shorter direct case analysis: the leaf gives \((A,B)=(1+x,1+xy)\); if these are nonzero its ratio needs only avoid \(1,-1\). At the remaining cases two-edge paths, four-cycles, and a pendant edge preceding a four-cycle suffice. This observation is subsumed by Lemma 1 and is not needed for the general algebraic result.

## 3. Exact projection of a marked vertex set

Fix a finite simple bipartite graph \(H\) and a designated set \(W\subseteq V(H)\), \(|W|=n\). Define
\[
       P(t)=\sum_{S\subseteq V(H)}
                       x^{|S|}y^{c(H[S])}t^{|S\cap W|}.
\]
Its leading coefficient \([t^n]P(t)\) is the weighted sum over all subsets containing every member of \(W\). Choose the attachment from Lemma 1.

If \(A\ne0\) and \(B=0\), attach one private copy to every member of \(W\). Every ambient selection omitting at least one of them has total summed factor zero. The resulting evaluation is exactly \(A^n[t^n]P(t)\), which recovers the coefficient by division.

If \(A,B\ne0\) and \(\theta=A/B\) has infinite multiplicative order, attach \(j\) copies to every \(W\)-vertex, for \(j=0,1,\ldots,n\). Formula (4) gives the exact evaluations
\[
                         Q_{H_j}(x,y)=B^{jn}P(\theta^j).     \tag{8}
\]
The \(n+1\) evaluation arguments are distinct elements of \(K\). Exact interpolation over \(K\) recovers the leading coefficient in polynomial bit time. Every query graph is still simple and bipartite: the bipartition of each attached graph can be flipped to align its root with the ambient vertex's side, and all other vertices are private.

Here and below exact arithmetic in a fixed-degree field has polynomial bit complexity. In (8) the field elements \(\theta^j\) have rational-coordinate bit lengths \(O(j)\) for a fixed \(\theta\) (powers can have denominator a fixed integer power, and the fixed structure constants of the number-field multiplication bound coordinate magnitudes exponentially). Oracle outputs on graphs of size \(M\) likewise have polynomial bit length, by the finite sum of \(2^M\) terms \(\,x^{|S|}y^{c(H[S])}\), each with a common denominator of bit length \(O(M)\) and rational-coordinate numerators of bit length \(O(M)\). The Vandermonde system is invertible over \(K\). Replacing each field element by its fixed-dimensional rational multiplication matrix converts its solution to an ordinary rational linear system of dimension \(O_K(n)\) and polynomial coefficient bit length; exact fraction-free elimination or Cramer's determinant bounds give polynomial bit complexity. These elementary bounds also apply when the fixed point is not real. The number of graphs queried and each query size are polynomial, because the fixed attachment has constant size and \(j\le n\).

We may first attach different fixed gadgets at some ambient vertices not in \(W\). Summing them simply modifies the corresponding selected/omitted local weights; the projection at \(W\) multiplies its own independent factors. Equivalently apply (8) to the larger ambient graph while keeping the same marked vertex set \(W\).

## 4. Ordinary Tutte transfer and bipartite hardness

Let \(G\) be any finite graph with original vertex set \(W\). Its incidence subdivision \(J(G)\) replaces every ordinary edge \(uv\) by a fresh private midpoint \(e\) joined to \(u\) and \(v\). If the source has parallel edges, use distinct midpoints, and if it has a loop use a new leaf joined to its one endpoint. The resulting graph is finite simple bipartite: one side is \(W\), the other side all new midpoints. These constructions also permit a simple connected source, with no loop handling needed.

By Section 3 we can force every original vertex selected. Once these vertices are selected, the midpoint choices correspond exactly to arbitrary edge subsets \(A\subseteq E(G)\). Every ordinary selected midpoint connects its original endpoints, and every selected loop leaf leaves the number of components unchanged, so the chosen induced component count is \(c(V(G),A)\). Hence the projected weighted sum equals
\[
                                x^{|W|}Z_G(y,x),             \tag{9}
\]
allowing exact recovery of \(Z_G(y,x)\) by the nonzero factor \(x^{|W|}\). As noted above, every graph queried in (9) is simple bipartite. This is a deterministic polynomial-time Turing reduction from the ordinary fixed-point random-cluster evaluation at \((q,v)=(y,x)\).

More generally choose a second fixed-root attachment with both \(A',B'\ne0\), and attach \(s\) private copies at every midpoint, for a *fixed* nonnegative integer \(s\). Then force all original vertices selected as before. Each selected midpoint contributes \(x(A')^s\), each omitted midpoint \((B')^s\); other components added by its attachments were summed exactly in these factors. The resulting projected sum is
\[
                x^{|W|}(B')^{s|E(G)|}
                            Z_G\left(y,x(A'/B')^s\right).     \tag{10}
\]
This remains an exact identity for any algebraic signs or phases. Notice that a root selected in (10) joins its attachment component to the already counted selected midpoint component, precisely as in (4); there is no separate component multiplication. Bipartiteness is preserved throughout.

If \(y\notin\mathbb Z_{>0}\), use (9). Since \(y\ne0,1\) and \(x\ne0\), the corresponding algebraic Tutte point is nonexceptional by [JVW] and (3), giving #P-hardness. If \(y\) is a positive integer, then \(y\ge2\) in the nontrivial case. By the last part of Lemma 1 choose \(A',B'\ne0\) with ratio of infinite order. The infinitely many distinct nonzero algebraic weights \(v_s=x(A'/B')^s\) vary along the fixed hyperbola \(q=y\ne1\). Only finitely many can correspond to any isolated tractable Tutte points. Choose one fixed \(s\) avoiding them. Formula (10) then reduces that hard evaluation to the desired fixed \(Q\) point. The number \(s\) is a constant for the fixed evaluation point, so this remains polynomial-size graph construction. This proves Theorem 1.

The identical mathematical proof extends the earlier rational bipartite-special-case calculation directly to all algebraic points; the new finite ratio argument, not a claim about the already solved line-graph restriction, is the key. In particular the input graphs in our reduction need not be line graphs. The previous line-graph dichotomy [Q1] remains fully credited. On the overlap of unrestricted graph hardness and the known omitted rational activity lines no first proof is claimed.

## 5. Fixed-point width preservation and the unconditional speed transfer

Suppose the connected simple source graph \(G\) comes with a vertex cover \(X\) of size \(r\). In the reduction (9) all required bipartite query graphs admit explicit linear \((r+O_{x,y}(1))\)-expressions, independently of the \(0\le j\le |W|\) attachment repetition parameter of (8).

Create the \(r\) original vertices in \(X\) in distinct persistent singleton labels and reserve a dead label, which will never participate in another join. For an edge within \(X\), create its midpoint in a new temporary singleton label, join it to its two persistent endpoint labels, append any required private midpoint gadgets, then send its label dead. For each original vertex \(u\notin X\) in turn, create it with a temporary root label; all its neighbors in \(G\) lie in \(X\). Process every incident midpoint, joining it to the two intended singleton labels, appending its midpoint gadgets if requested, and sending the midpoint dead. Before forgetting \(u\), append all of its projection gadget copies. The copies at \(X\)-vertices can be appended while their persistent singleton labels remain available. To append an individual fixed private attachment, create its finitely many private vertices with distinct temporary singleton labels, insert precisely its edges by joins on their singleton labels and the root label, then send all the private labels dead. Repetitions reuse the temporary labels after their previous private vertices have been forgotten. At no time is a join made with the dead label. All joins are exactly the intended edges; there is no implicit identification of distinct vertices or creation of unintended adjacencies. This gives a linear expression using \(r\) persistent labels and constantly many temporary labels, and of length polynomial in graph size. The bound is valid even for a large but fixed gadget from Lemma 1.

The same serialization gives a path decomposition with bags retaining \(X\), a current outside original vertex if any, its current midpoint if any, and the private vertices of a currently processed attachment. Once all its incident edges have been covered, an auxiliary vertex can be forgotten permanently. Every edge is covered, every vertex's occurrence is contiguous, and bag sizes are \(r+O_{x,y}(1)\). Thus the projection preserves supplied pathwidth and therefore treewidth as well.

At \(y\notin\mathbb Z_{>0}\) in the nontrivial case we use only (9), not midpoint tuning. Its ordinary Tutte parameters have \(q=y\notin\mathbb Z_{>0}\) and \(v=x\ne0\). The exact earlier reduction [R,R0] recovers the number of satisfying assignments of any 3-CNF on \(N\) variables by polynomially many exact evaluations at precisely this fixed algebraic Tutte point with a supplied vertex cover of size \(O(N/\log N)\) and graph size polynomial in formula size. Compose that reduction with (3),(8),(9) and the just-proved width construction. Exact algebraic arithmetic adds polynomial bit overhead only. Therefore any \(f(k)\operatorname{poly}(|I|)\) evaluation time on simple bipartite inputs with supplied linear clique-width \(k\) gives the asserted \(f(O(N/\log N))\operatorname{poly}(|I|)\) exact #3-SAT algorithm, and likewise for supplied pathwidth and treewidth. The additive constant in width absorbs into \(O(N/\log N)\) because the point is fixed. This is the unconditional statement in Theorem 2, not an assertion of a currently established hardness hypothesis.

For completeness recall the previous single-exponential algorithm when \(y=q\) is a fixed positive integer. Give every vertex either the state 0 (omitted) or one of \(q\) selected colors and require that every edge joining two nonzero states join equal colors. Each selected induced subset then has exactly \(q^{c(G[S])}\) assignments, weighted by \(x^{|S|}\). On a clique expression record for each label the subset of nonzero selected colors present. Union and relabel take mask unions; a complete join between two labels with both masks nonempty is permitted exactly when both masks are the same singleton. A join with either mask empty imposes no condition. At a singleton creation use weight one for state 0 and weight \(x\) for each selected color. This exact weighted DP has at most \(2^{qk}\) mask tuples, so its naive state-pair combinations already give \(2^{O_q(k)}\operatorname{poly}(|I|)\) time. Coefficient bit bounds follow as in Section 3. This is the elementary earlier positive-integer algorithm of [Q2], recalled to specify the complementary regime, not claimed anew. The full coefficient-table algorithm of [Q2] supplies the unconditional \(2^{O(k\log(k+2))}\) upper for arbitrary algebraic points.

We do not claim a fixed base optimality result in the positive-integer region or that classical ETH has been proven. Both the algebraic bipartite #P-hardness and the explicit width-preserving reduction toward a fixed-point evaluation are unconditional mathematical statements. In particular the global #P-hardness of Theorem 1 does not require ETH.

## 6. References and novelty scope

[T] P. Tittmann, I. Averbouch and J. A. Makowsky, *The enumeration of vertex induced subgraphs with respect to the number of components*, European Journal of Combinatorics 32 (2011), 954–974, DOI 10.1016/j.ejc.2011.03.017; actual primary https://arxiv.org/pdf/0812.4147 and published text https://www.sciencedirect.com/science/article/pii/S0195669811000680 . Sections 9.1–9.2 explicitly give the historical rational and full-polynomial clique-width questions, which are recalled only for context.

[Q1] Blake Stone, *The complete algebraic-point complexity dichotomy for the subgraph component polynomial, even on line graphs of simple graphs*, January 1, 2027, actual immutable source https://github.com/blakestone-x/math/blob/77b28d4aaee37adc79f6a52bfef42e1105919141/Theoretical-Computer-Science/TittmannAverbouchMakowsky-SubgraphComponentPolynomial-CompleteAlgebraicPointDichotomy-EvenSimpleLineGraphs-20270101/paper.md . Theorem 1 gives complete algebraic evaluation classification even on line graphs of connected simple graphs. It expressly credits Hoffmann's earlier rational \(x=-1\) implication via the bivariate-chromatic polynomial. This exact own prior was found during a late canonical screening; we discarded our independent overlapping rational line-graph arguments, rather than reasserting those results. The present new bipartite restriction uses a different rooted-ratio mechanism and the incidence projection.

[Q2] Blake Stone, *Mildly superexponential clique-width algorithm and Bell-rank barrier for the subgraph component polynomial*, January 1, 2027, actual immutable source https://github.com/blakestone-x/math/blob/77b28d4aaee37adc79f6a52bfef42e1105919141/Theoretical-Computer-Science/TittmannAverbouchMakowsky-SubgraphComponentPolynomial-SharpCliqueWidthComplexity-ActiveLabelGluing-20270101/paper.md . Its full-table active-label algorithm, unconditional Bell-rank lower bound in a linear-state model, and full-table SAT speed transfer even for bipartite graphs are explicitly prior, as is the positive-integer component-weight evaluation algorithm. The fixed-point width transfer in Theorem 2 asks for only one algebraic evaluation value, not the whole table, and is supplied by the present pointwise reduction.

[JVW] F. Jaeger, D. L. Vertigan and D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Mathematical Proceedings of the Cambridge Philosophical Society 108 (1990), 35–53, actual primary https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/on-the-computational-complexity-of-the-jones-and-tutte-polynomials/0EA052341269A2816C36B15380B8AA02 and full-paper mirror https://gwern.net/doc/math/1990-jaeger.pdf . Its exact fixed-algebraic graphic Tutte classification is imported. The incidence-subdivision reduction accommodates even arbitrary multigraph input by distinct midpoint vertices, so no stronger uncredited simple-graph restriction of JVW is required.

[R0] Blake Stone, *The Tutte polynomial on the rational plane parameterized by twin-cover and vertex cover*, January 2, 2027, immutable source https://github.com/blakestone-x/math/blob/9e683caa0990b4835fac37897dd9ada8702df226/Graph-Theory/MannensNederlofJaffkeJansen-TuttePolynomial-TwinCoverFullFPT-RationalPlaneSingleSuperexponentialPhase-20270102/proof.md . Its actual deterministic Sections 5.2–5.4 reduce exact #3-SAT to polynomially many Tutte fixed-point queries of vertex cover \(O(N/\log N)\).

[R] Blake Stone, *Exact Tutte evaluation on the algebraic complex plane: vertex-cover and twin-cover phase*, January 2, 2027, immutable source https://github.com/blakestone-x/math/blob/434035abaabe2cc76296c68d09f09d356f347363/Graph-Theory/MannensNederlof-TuttePolynomial-AlgebraicComplexPlane-FullVertexTwinCoverExponentialPhase-20270102/proof.md . This extends [R0]'s deterministic exact interpolation to every fixed algebraic point outside \(v=0\) and positive-integer \(q\), and is the input to our unconditional speed transfer. We do not claim its algebraic separation or interpolation ingredients as new here.

The reported ETH challenge is noted only to delimit logical scope: OpenAI, *The Exponential Time Hypothesis is False*, October 25, 2026, https://github.com/openai/math/tree/main/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026 . We neither endorse nor dispute that proof here; the exact deterministic reduction remains valid regardless of ETH.

No hard/easy classification at nonalgebraic parameters under an approximate representation is claimed. No planar, regular, bounded-degree, or simultaneous bipartite-and-line-graph restriction is claimed. The novel result relative to our exact own prior is the separate algebraic bipartite input-class hardness and the single-fixed-evaluation supplied-width speed transfer via the explicit Möbius gadget argument.

Current scoped prior screening: January 2, 2027, independently checked live WRS 14,045 and AIRR 5,312 full records, with no matching algebraic simple-bipartite fixed-point classification; current targeted queries returned the credited earlier Tittmann–Averbouch–Makowsky results. The late own exact full algebraic ordinary/line-graph and full-table clique-width papers at immutable pin 77b28d4a were read and are fully credited above, with both their scopes explicitly excluded from the present novelty claim. Two independent reviewers returned HARD on the frozen 32,791-byte manuscript, reconstructing the finite-ratio-group Möbius argument, all exceptional residual cases and the exact C4 factors, width-preserving incidence subdivisions, fixed-field interpolation and the fixed-point SAT speed transfer. The standalone exact Eisenstein-integer diagnostic `SubgraphComponentAlgebraicBipartite-MobiusResidualDiagnostic-20270102.js` (2,080 bytes) returned PASS on eight C4/residual permutation checks. The Director's independent cold audit also returned HARD on the exact 32,791-byte mathematical manuscript, including the complete finite subgroup and Möbius argument, all residual factors, incidence loops, exceptional-point tuning, field interpolation and the supplied-width single-point transfer. All changes after the mathematical audits were these provenance and diagnostic receipts.
