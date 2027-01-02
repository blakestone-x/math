# One loop suffices for interlace rank-sign hardness: a sparse bipartite restriction and exact symbolic extension

Blake Stone — January 2, 2027.

## Abstract

Our January 1 paper already resolved the entire fixed-algebraic-point complexity dichotomy for the two-variable interlace polynomial, including the necessary isolated easy points and the Bläser–Hoffmann four-cycle correction. Its hard negative-rank-sign line for looped graphs uses a three-state rank-proxy gadget with many loops and a reduction from network reliability. We give a new, considerably smaller construction proving that a **single loop suffices**, even on graphs whose loop-deleted underlying graph is connected, bipartite, 2-degenerate and has diameter at most eight. At the especially difficult original point \(q(G;2,0)\), diameter four suffices and there is a single-query value identity with the chromatic polynomial at \(-1/2\). Varying private leaves instead of cloning vertices preserves the sparse restriction while transferring all other hard anti-diagonal parameters. We additionally record the exact extension of the earlier algebraic-point classification to arbitrary fixed complex points in the already established exact symbolic field model. This is not a new claim to the algebraic-point classification.

## 1. Statements and precise prior distinction

Let \(A_G\) be the binary symmetric adjacency matrix of a graph with single self loops allowed and no parallel edges. With \(r(S)=\operatorname{rank}_{\mathbb F_2}A_G[S,S]\), use the standard polynomial pair
\[
 q_G(a,b)=\sum_{S\subseteq V(G)}(a-1)^{r(S)}(b-1)^{|S|-r(S)},\qquad
 P_G(\mu,x)=\sum_S \mu^{r(S)}x^{|S|}.
\]
For \(b\ne1\), \(q_G(a,b)=P_G((a-1)/(b-1),b-1)\).

Our immutable January 1 antecedent [A], *Complete algebraic-point complexity of the interlace polynomial: graphic-matroid incidence and a three-state rank-parity gadget*, directly inspected at
https://github.com/blakestone-x/math/blob/5c418ebfa4cd7f738248da2dc47498c14687d719/Theoretical-Computer-Science/BlaserHoffmann-InterlacePolynomial-CompleteAlgebraicPointDichotomy-LoopedRankParityProxyGadgets-20270101/paper.md
(blob SHA f5c8b215d110dcf38bb94ce7365ec55c23e7a672), Theorem 1, already proves the full fixed algebraic dichotomy. Its loop-allowed easy set is the diagonal \(a=b\) and the isolated points \((0,-1),(2,-1)\); for loopless graphs the additional anti-diagonal \(a+b=2\) is easy. All remaining fixed algebraic points are #P-hard under deterministic polynomial-time Turing reductions. [A, §6] gives both exact isolated affine-system evaluations and corrects the erroneous four-cycle shift in the expanded Bläser–Hoffmann source. [A, §5] gives the classical fundamental-graph basis transfer on \(b=1\), crediting Knapp–Noble's published binary basis hardness and Whistler's stronger circle-graph result. We do not repeat or claim novelty for any of these.

Our distinct strengthening concerns exactly the hard points that become easy when loops are prohibited. The previous [A, §4] uses a private three-vertex module with a loop in each copy, expands each old vertex to many copies, and interpolates three-state weights to encode a two-terminal network reliability count. Its query graphs generally have many loops, and the cross-complete blowups do not preserve the class proved hard here.

**Theorem 1.** Fix any nontrivial algebraic complex activity \(x\ne0\). Evaluation of \(P_G(-1,x)\) is #P-hard under deterministic polynomial-time Turing reductions even for graphs with exactly one loop whose loop-deleted underlying graph is simple, connected, bipartite, has degeneracy at most two and diameter at most eight. At \(x=-1\), the diameter bound improves to four. Equivalently, every point on the anti-diagonal \(a+b=2\) other than \((1,1)\) has this one-loop hardness, even though every input with no loops is tractable on that line. The same statements hold at arbitrary fixed complex activities in the exact symbolic field model of §4.

Here degeneracy at most two means that every nonempty subgraph of the loop-deleted underlying graph contains a vertex of degree at most two. Distances and diameter ignore the self loop. The \((0,-1),(2,-1)\) easy points do not lie on this anti-diagonal, so there are no other exceptions. Our theorem is a strict promise-class result: it is not a hardness claim or a counterexample about general interlace evaluation beyond the already-known algebraic theorem.

## 2. A single-loop rank-sign identity and the chromatic polynomial

For a finite nonempty loopless simple graph \(H=(V,E)\), form its ordinary vertex-edge incidence bipartite graph with partite sets \(V,E\). Add one new vertex \(w\) with one self loop and adjacent to every vertex in V and to none in E. Denote the result by \(L_H\). The underlying simple graph is connected even if H is disconnected: every vertex of V is a neighbor of w, and every edge vertex is adjacent to its two endpoints. Thus every vertex is within distance two of w, giving diameter at most four.

The graph is bipartite after deleting the self loop (w lies on the E side). Delete the edge vertices first, each of degree exactly two at the time of deletion; the induced remainder is a star with center w. Its vertices can be removed at degree at most one, proving degeneracy at most two. There is exactly one loop, at w.

**Lemma 2 (odd-component identity).**
\[
 P_{L_H}(-1,-1)=
     2\sum_{\substack{W\subseteq E:\\
                 \text{every component of }(V,W)\text{ has odd order}}}
             (-1)^{|W|}.
\tag{1}
\]

Proof. Let \(B\) be the binary incidence matrix of H with two ones per edge column. Fix selected sets \(U\subseteq V\) and \(W\subseteq E\); let \(D=B[U,W]\). Without w the induced matrix is the alternating block
\[
 M=\begin{pmatrix}0&D\\D^{\mathsf T}&0\end{pmatrix}.
\]
Its rank is even. Including w gives the symmetric matrix with M as its first block, Border \(b=(\mathbf1_U,0_W)\), and final diagonal 1. Its rank increases by one iff \(b\in\operatorname{im}M\), and by two otherwise. To see the first assertion, choose Mz=b and eliminate the border by congruence; the remaining final diagonal is \(1-z^{\mathsf T}Mz=1\), because M is alternating. For the second assertion, split off a nondegenerate complement of \(\ker M\), eliminate its interaction with the border, and use a vector of \(\ker M\) having nonzero pairing with b (one exists by symmetry and \(b\notin\operatorname{im}M\)). This vector and the border coordinate have an invertible two-by-two matrix, contributing two additional ranks. Other radical vectors can be made orthogonal to this block by taking the kernel of their pairing with b. Finally, \(b\in\operatorname{im}M\) holds exactly when \(\mathbf1_U\in\operatorname{im}D\).

At \(\mu=x=-1\), the subset without w has weight \((-1)^{|U|+|W|}\). Including w multiplies by \(-1\) for its activity, and by \(-1\) or \(+1\) according to the two rank-increment cases. Their sum is therefore twice the first weight when \(\mathbf1_U\in\operatorname{im}D\), and zero otherwise. Reordering the finite sum gives
\[
 P_{L_H}(-1,-1)=2\sum_{W\subseteq E}(-1)^{|W|}
   \sum_{U\subseteq V}(-1)^{|U|}
             \mathbf1_{\{\mathbf1_U\in\operatorname{im}B[U,W]\}}.
\tag{2}
\]
For fixed W, the full binary incidence column span of \((V,W)\) is precisely the vectors whose coordinate sum on each spanning component is even. This follows from a spanning tree in each connected component, whose incidence columns have rank one less than the component order, and the even-sum necessity. Restricting to row subset U, prescribed coordinates extend to that even-sum space in every component not entirely contained in U, by choosing the coordinate of any missing vertex. In a component Q entirely contained in U, the all-ones vector extends if and only if \(|Q|\) is even. Thus the alternating U-sum factors over the components. For an even-order component all selections are allowed, giving \((1-1)^{|Q|}=0\). For odd-order Q the full selection alone is excluded, giving \((1-1)^{|Q|}-(-1)^{|Q|}=1\). The inner sum of (2) is exactly the indicator in (1). \(\square\)

**Corollary 3.** Let \(F\) be a nonempty simple graph on n vertices and construct H by adjoining one private pendant leaf to each vertex of F. Then
\[
                         P_{L_H}(-1,-1)
                      =2^{n+1}(-1)^n\chi_F(-1/2),
\tag{3}
\]
where \(\chi_F\) is the standard chromatic polynomial.

Proof. Fix the selected base-edge subset \(W_0\subseteq E(F)\), with c spanning components of sizes \(s_1,\ldots,s_c\). Each base component Q of size s has exactly s pendant edges available, and its new order is s plus the number of selected such edges. Leaves whose own edges are not selected are singleton components of odd order. Requiring the component containing Q to have odd order is therefore exactly requiring the number j of its selected pendant edges to satisfy \(j\equiv1-s\pmod2\). For s≥1, the signed sum of their choices is
\[
             \sum_{j\equiv1-s\ (2)}\binom{s}{j}(-1)^j
                      =(-1)^{1-s}2^{s-1},
\]
by the even/odd binomial sums. Multiply this identity over the base components and apply (1). Their product is \((-1)^{c-n}2^{n-c}\), so
\[
 P_{L_H}(-1,-1)
 =2^{n+1}(-1)^n\sum_{W_0\subseteq E(F)}(-1)^{|W_0|}(-1/2)^{c(V(F),W_0)} .
\]
The last sum equals the ordinary inclusion-exclusion expression for \(\chi_F(-1/2)\). This proves (3). \(\square\)

For completeness \(\chi_F(-1/2)\) is #P-hard without any recently announced result. For \(j=0,\ldots,n\), let \(F_j=F\vee K_j\) be the join with a fresh j-clique. The exact identity
\(\chi_{F_j}(y)=(y)_j\chi_F(y-j)\)
follows by assigning the j distinct colors to that clique first, then extending polynomially from integer y. None of these factors vanish at \(y=-1/2\). One query for each \(F_j\), using the construction of (3), supplies the values \(\chi_F(-1/2-j)\) at n+1 distinct points after division by the known nonzero factors. Interpolation gives \(\chi_F(3)\), the classical #P-complete count of proper three-colorings. This is a deterministic polynomial-time Turing reduction, with simple source graphs and polynomial query sizes; one can restrict to n≥1 without changing the #P-hard source. Every constructed underlying graph is connected bipartite of degeneracy at most two and diameter at most four, and contains exactly one loop before deletion. This proves Theorem 1 at \(x=-1\).

This is a different hardness mechanism from [A, §4]'s many-loop proxy and network-reliability construction. The identity (3) uses no multi-state proxy, auxiliary interpolation of loop statuses, or complementing the input graph. It is important that the apex adjoins only the original-point side, not all vertices of the incidence graph, and that one private pendant leaf is first attached to every base vertex.

## 3. Transfer to all other nonzero activities while retaining sparse graphs

We use one established identity of Bläser–Hoffmann [BH, Theorem 3.5 and Proposition 3.6], with its elementary rank argument restated to verify the looped apex case. Fix \(\mu=-1\), so \(\mu^2=1\). Given any graph G allowing loops, attach \(k\ge1\) fresh private **unlooped** pendant leaves to every original vertex; keep all old loops. Write \(G^{[k]}\) for the result and n for the number of original vertices.

For a fixed original root, when the root is unselected, its private leaves contribute the factor \((1+x)^k\), since they are isolated in the selected subgraph. When the root is selected and at least one private leaf is selected, the root and this leaf have a nonsingular rank-two adjacency block whether the root has a loop or not. Eliminating that block removes all other edges of the root and does not change the rest of the adjacency matrix: in the order root,leaf this block is \(\begin{pmatrix}\ell&1\\1&0\end{pmatrix}\), with inverse \(\begin{pmatrix}0&1\\1&\ell\end{pmatrix}\), and all coupling to outside vertices is through its root coordinate, whose inverse diagonal is zero. Remaining chosen leaves are also uncoupled after the elimination. Since the rank increment is two, its factor at \(\mu=-1\) is \(+1\). Such subsets contribute weight \(x((1+x)^k-1)\) to the omitted-root alternative. If only the root is selected, with no private leaves, the original rank contribution is retained with activity x. The local calculation may be performed successively at each root, because each attached leaf has its unique root and the rank elimination does not alter the outside adjacency. Thus whenever the scalar is nonzero,
\[
 \begin{split}
 p_k&=(1+x)^k+x((1+x)^k-1)=(1+x)^{k+1}-x,\\
 P_{G^{[k]}}(-1,x)&=p_k^n P_G(-1,x/p_k).
 \end{split}
\tag{4}
\]
This is exactly the established comb interpretation specialized to negative unit rank parameter; no new claim for (4) itself is made.

If \(z=1+x\ne0\) is not a root of unity, the \(p_k=z^{k+1}-x\) are pairwise distinct, and at most one is zero. Since \(x\ne0\), their nonzero effective activities \(x/p_k\) are pairwise distinct. Query (4) at \(k=1,\ldots,n+2\), omitting a zero denominator if necessary, and after exact scalar division interpolate the polynomial \(P_G(-1,\cdot)\) of degree at most n. In particular evaluate it at activity \(-1\). Thus a generic-activity oracle solves the sparse one-loop base instances of §2. Each query adds only a family of pendant leaves: the number of vertices and edges grows polynomially; exactly one loop remains; the underlying graph stays connected bipartite; deleting the added leaves before the old 2-degenerate deletion order shows that degeneracy at most two is preserved. Any two new vertices are at most two extra steps apart compared with the distance between their old roots, so diameter increases by at most two, to six. This use of comb interpolation, rather than false-twin activity interpolation, is crucial to retaining the degeneracy bound.

If \(z=0\), then \(x=-1\) was the base case. If z is a nonidentity root of unity of order \(d\ge2\), set \(k=d-1\), a positive constant for the fixed point. The comb scalar is \(p_k=1-x=2-z\ne0\), and the effective activity \(x'=x/(2-z)\) satisfies
\[
                    1+x'=\frac{1}{2-z}.
\tag{5}
\]
As \(|z|=1\) and \(z\ne1\), \(|2-z|>1\); the new number in (5) is nonzero and of modulus strictly less than one. It is thus generic, and \(x'\ne0\) because \(x\ne0\). One fixed-size application of (4) reduces the generic-activity problem at \(x'\) to queries at the original x. **The order of composition is important:** to recover the seed at \(-1\), first construct the interpolating comb graphs with activity \(x'\); for each such graph attach the fixed \(d-1\) leaves to *every vertex of that graph*, including its previous leaves and its looped apex, and query the original x. Formula (4) applies to the whole graph at that stage, whose old vertex count is explicitly known. All scalars are nonzero and exactly removed. This is two rounds of pendant attachments, preserving the sparse restrictions and increasing diameter by at most four, hence at most eight. The root loop status stays unchanged and all newly attached vertices are unlooped. This covers every nonzero activity including real and complex roots of unity.

All reductions in §§2–3 use graph operations and interpolation of polynomial degree, exact counts and divisions, and constant-size or input-polynomial-size pendant attachments. They are therefore deterministic polynomial-time Turing reductions in the fixed algebraic field model, proving Theorem 1 there.

## 4. All fixed complex points in the exact symbolic field model

We distinguish the new promise-class theorem from the earlier full algebraic classification. Theorem 1 also holds for every fixed complex activity x in the exact symbolic field model below. Moreover, in this precise model the same full point classification already established algebraically in [A, Theorem 1] extends to arbitrary fixed complex points. We credit all of its algebraic branches and import their explicit field identities, with no new general algebraic classification claim.

Let \(K=\mathbb Q(a,b)\subseteq\mathbb C\) be represented by a fixed transcendence basis \(\vec t\), \(0\le|\vec t|\le2\), and a fixed primitive generator of the finite extension over \(\mathbb Q(\vec t)\) with exact defining polynomial and basis. (For Theorem 1 take the subfield generated by x, or the ambient K.) Field element outputs are lists of rational-function coordinates, each a quotient of dense polynomials in the fixed number of variables with binary coefficients and nonzero denominator. This is precisely the already published model [X]. No recovery of a presentation from approximate or numerical input is asserted.

The exact rank and subset identities above use only integer coefficients and fixed-field powers. The transformations (4)–(5) apply to any complex constant x with the stated conditions, whether or not algebraic. The case distinction and root order are constants of the fixed evaluation point, not new numerical inputs. The distinct interpolation values are exact field elements, and each graph produced has polynomial size in the source input. Every oracle output has a polynomial-size dense symbolic representation in principle: the polynomial defining it has degree at most the number of vertices in the fixed parameters, integer coefficients of polynomial bit height (bounded by \(2^N\)), and evaluating it in the fixed field uses powers of fixed coordinate denominators and structure constants with polynomial exponents. Standard dense polynomial multiplication in a fixed number of variables gives polynomial degree and height bounds. Interpolation systems have polynomial dimension and entries of polynomial symbolic length. The exact fixed-field elimination proof of [X, §5] applies: expand in the fixed basis, clear denominators, compute determinants/Cramer numerators by integer-grid evaluation and polynomial interpolation with the explicit polynomial degree and height bounds. There are only a fixed number of nested interpolation layers, so the bit complexity remains polynomial. The final counting result is an exact rational integer in this representation. No approximation or real-computation-oracle model is being used. This proves the arbitrary-fixed-complex form of Theorem 1 independently of the earlier algebraic proof.

The extension of the **unrestricted point classification** in [A] now follows with precise attribution:
* The easy identities in [A, §§1,6] are algebraic identities or finite binary linear systems (the diagonal, the loopless anti-diagonal, and \((0,-1),(2,-1)\)). They hold unchanged.
* For \(b=1,a\ne1\), [A, §5] and [BH] use clone interpolation \(q_{G^{[j]}}(a,1)=q_G(1+j(a-1),1)\), whose points remain distinct for every complex \(a\ne1\). Their imported hard binary-basis source [KN, Appendix A] is unchanged. The same true-clique interpolation in [A, §3] covers \(\mu=0,x\ne0\) via the hard independent-set count.
* For \(\mu^2\ne0,1\) and \(x\ne0\) outside \((\mu^2,x)=(1/4,-2)\), [A, Lemma 2] gives the activity shift to a suitable generic point. Inspecting its proof, all its case distinctions use only algebraic identities and the complex unit circle, not number-field finiteness or algebraicity: it is valid for arbitrary fixed complex parameters. When \(1+x\) is not zero or a root of unity, the activity is already suitable; otherwise the root order is a fixed finite constant. Once generic, its two-class false-twin interpolation works over the exact symbolic field. In [A, §3, equation (3.1)] the classical fundamental graph of a graphic matroid realizes \(T_H(1+s,1+t')\) by two activities with \(s t'\mu^2=1\). Choose \(s=1/\mu^2,t'=1\), yielding the hard Tutte target \(T_H(1+1/\mu^2,2)\). Its Potts parameter is nonzero and not one. For nonpositive/noninteger or nonalgebraic such parameters, [X, §4] gives the exact symbolic #SAT transfer under the present field model; the ETH assumption there is used only for its fine-grained lower bound, not for the reduction. For positive integers other than one use the ordinary rational [JVW] hardness. As explained in [S, §8], the [X] target transfer works in the same fixed ambient presentation, even if the field generated by the residual Potts parameter is a proper subfield. No unsupported complex arithmetic oracle is imported.
* For \(\mu=-1\) on looped graphs and \(x\ne0\) invoke Theorem 1, proven above for every fixed complex parameter. The loopless \(\mu=-1\) and arbitrary \(\mu=1\) are easy cases of [A].

Thus with the earlier algebraic theorem and standard antecedents credited in full, the complete exact **symbolic-field** model has the same easy set as [A]: on loop-allowed graphs the diagonal plus \((0,-1),(2,-1)\); on loopless graphs add the anti-diagonal. At every remaining fixed complex point it is #P-hard under deterministic polynomial-time Turing reductions. The narrower new result is the one-loop, bounded degeneracy and diameter hardness on the anti-diagonal. The broader extension concerns the specified exact symbolic model only; there is no numerical or approximation claim. The algebraic classification in [A] is not reasserted as new.

## 5. References, diagnostics, and exact scope

[BH] M. Bläser and C. Hoffmann, *On the Complexity of the Interlace Polynomial*, STACS 2008, DOI 10.4230/LIPIcs.STACS.2008.1337, expanded arXiv:0707.4565v3 https://arxiv.org/pdf/0707.4565v3, actual Theorem 3.5 and Prop.3.6 pp.8–9 for the comb shift. Their original model is a finite-dimensional real algebraic extension of \(\mathbb Q\). The full prior algebraic answer in [A] already discusses the source's four-cycle omission; it is not claimed here.

[KN] C. Knapp and S. Noble, *The Complexity of the Greedoid Tutte Polynomial*, EJC 32(3) (2025), P3.3, Appendix A, Theorem 52 and characteristic-two proof Theorem 55, actual https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i3p3/pdf/ . Their binary represented basis hardness and W. Whistler's arXiv:2607.19713v2 circle-graph result on the \(b=1\) line are explicitly credited in [A, §5]. No first claim to that line.

[JVW] F. Jaeger, D. Vertigan, D. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Phil. Soc. 108 (1990), 35–53, DOI 10.1017/S0305004100068936, actual https://gwern.net/doc/math/1990-jaeger.pdf . Classical Tutte hardness.

[X] Blake Stone, *All fixed complex Tutte evaluation points in the exact symbolic field model*, immutable proof https://github.com/blakestone-x/math/blob/8d18d019088c03b0a38d379640e8642ca10423d7/Graph-Theory/MannensNederlof-TuttePolynomial-AllFixedComplexPoints-ExactSymbolicFieldVertexTwinCoverPhase-20270102/proof.md , §§4–5 exact hard target and field binary arithmetic. [S] Blake Stone, *Exact Tutte evaluation on split graphs at every fixed complex point in the symbolic field model*, immutable proof https://github.com/blakestone-x/math/blob/dc2fc5d7b5866b135df76c3fc2cfa8c38181499a/Graph-Theory/MannensNederlofJaegerVertiganWelsh-SplitGraphTuttePolynomial-AllFixedAlgebraicComplexPoints-AnchorProjectionTwoSpinTransfer-20270102/proof.md , §8 ambient extension and unconditional symbolic target-hardness detail.

The separate deterministic exact integer/rational script InterlaceDichotomy-ExactEasyGadgetAndApexRegression-20270102.js checks 1,099 easy-value matrix evaluations, 1,120 rooted-gadget identities including looped root status and 12 exhaustive tiny-source apex/chromatic identities. All PASS. The easy-value and other gadget checks were performed in the larger duplicate-proof investigation and are not priority claims. The independent diagnostic for (3) is specifically the 12 apex cases; the proof is uniform in all graphs and not inferred from those cases.

Current scoped prior: WRS 14,045 and AIRR 5,340 full-record caches at 04:49/04:47 UTC, one-loop/anti-diagonal/interlace/bipartite/degeneracy aliases zero relevant. Direct targeted current searches found [BH] and Hoffmann thesis, not the one-loop sparse statement. Exact [A] file at pin and [X],[S] actual symbolic arithmetic/ambient transfer sections fetched and checked. Prior and director independently cold HARD the entire 24,102-byte draft, including the new comb composition and exact one-loop sparse bounds, all symbolic dependencies credited. Discovery independently cold HARD the final 24,606-byte draft, including the incremental two-round comb and symbolic-field arguments. Director's fresh broad canonical-tree gate for the one-loop/odd-component chromatic/symbolic sparse interlace aliases returned zero exact. Final distinct proof frozen; prior full algebraic theorem explicitly credited and earlier duplicate draft stopped. Prior algebraic result [A] was an exact duplicate STOP for the original full-classification draft; only the distinct sparse promise hardness and precise new symbolic-field scope survive.
