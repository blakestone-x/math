# Exact weighted bipartite independent sets and the algebraic-point dichotomy of the bivariate domination polynomial

Blake Stone — January 1, 2027

## Abstract

We give elementary exact evaluation dichotomies for two related weighted graph polynomials. First, counting independent sets of a simple bipartite graph with separate arbitrary fixed nonzero algebraic activities on its two sides is #P-hard; the only tractable activity pairs are those with at least one activity zero. The proof uses two finite-orbit sets of rooted activity ratios, forced by invertible projective transformations. If neither side supplies a non-root-of-unity ratio, both original activities must be \(-1\), which is itself hard by a weighted vertex-cover reduction. Second, for the bivariate domination polynomial \(J(G;x,y)=\sum_{S}x^{|S|}y^{|N[S]|-|S|}\) of Preen and Murray, the only tractable algebraic loci are \(x=0\) or \(y\in\{0,1\}\). The known two-colour transformation gives a vacant/red/blue model with forbidden red-blue edges. A constant-size pinning argument realizes weighted bipartite independent sets at every nondegenerate point, including negative and complex algebraic weights and equal colour activities. The two-colour transformation and ordinary domination results are explicitly credited. No approximation classification is claimed.

## 1. Exact weighted bipartite independent sets

Let \(G=(L\dot\cup R,E)\) be a simple bipartite graph with its bipartition supplied. Fix algebraic numbers \(a,b\) and define
\[
 Z_{a,b}(G)=
 \sum_{I\subseteq L\dot\cup R:\ I\text{ independent}}
                 a^{|I\cap L|} b^{|I\cap R|}. \tag{1}
\]
The input is the graph, with the *fixed once-per-vertex* activity \(a\) on the left and \(b\) on the right. No external arbitrary unary weights or insertion of multiple unary factors is allowed. All hardness statements are polynomial-time Turing hardness in the binary Turing model with exact output in a fixed algebraic number field.

**Theorem 1.** If \(ab=0\), (1) is polynomial-time computable. Otherwise (1) is #P-hard, for every fixed algebraic \(a,b\).

If \(a=0\), only subsets of \(R\) survive, so the value is \((1+b)^{|R|}\); the case \(b=0\) is symmetric. These easy statements include zero and negative values with the convention \(0^0=1\). We shall prove the hard assertion by reducing from ordinary weighted independent-set evaluation on arbitrary simple graphs. The latter is #P-hard at any fixed nonzero algebraic \(w\): replacing each vertex by a \(k\)-clique of twins with complete edges between adjacent blocks shifts the activity to \(kw\), and gives ordinary independent-set counts by polynomial interpolation at \(n+1\) distinct activities. This is a standard proof, using the #P-hardness of unweighted independent-set counting.

Unweighted exact #BIS is classically #P-complete; approximation questions for positive activities are quite different and are not affected by Theorem 1. Broader complex weighted partition function and #CSP dichotomies exist (see sources in §5); we give a direct elementary proof specifically for simple graphs with fixed opposite-side activities, and do not claim a first general weighted-CSP theorem.

### 1.1. Hardness if one side has weight minus one

Suppose the left weight is \(-1\) and the right weight is a fixed \(b\ne0\). Given an arbitrary simple graph \(H\), put its old vertices on the right, and replace every edge by a new private vertex on the left adjacent to its two endpoints. Every right-side subset \(S\subseteq V(H)\) is independent in the new graph. Conditional on \(S\), each new left vertex is forced unselected if either old endpoint belongs to \(S\); otherwise it is optional, contributing \(1+(-1)=0\). Therefore only the vertex covers \(S\) of \(H\) survive, with respective weights \(b^{|S|}\). The complement of a vertex cover is an independent set, so
\[
 Z_{-1,b}(G)=\sum_{S\ {\rm vertex\ cover}}b^{|S|}
            =b^{|V(H)|} I(H;1/b), \tag{2}
\]
where \(I(H;w)=\sum_{I\text{ independent}}w^{|I|}\). Since \(b\ne0\), this is #P-hard by the ordinary weighted independent-set interpolation just recalled. The constructed graph is simple and bipartite. The case where the right weight is \(-1\) follows by reversing the sides. This proof already handles \((a,b)=(-1,-1)\).

### 1.2. Rooted bipartite gadgets

Suppose \(a b\ne0\). For a finite simple bipartite gadget with a distinguished root, let \(A\) be its independent-set partition function conditional on the root being unselected, and \(B\) the partition function conditional on the root being selected, in both cases omitting the root's own vertex weight. Every other vertex uses precisely its permitted weight \(a\) or \(b\). The pair \((A,B)\) is in the fixed number field \(K=\mathbb Q(a,b)\). Ignore a gadget for which \(A=B=0\). Otherwise define its projective ratio \(r=B/A\in\mathbb P^1(K)\), permitting \(0,\infty\). Write \(S_L\) and \(S_R\) for the sets of ratios of all such simple rooted bipartite gadgets whose root belongs to the left and right part, respectively.

The root by itself realizes ratio 1 on both sides. Joining two gadgets whose roots have the same side (with all other vertices private) multiplies their two conditional weights separately. In particular the realized nonzero finite ratios on each side form a multiplicatively closed set containing 1. We do not assert a product rule for the indeterminate combination \(0\) times \(\infty\): it can give the excluded zero pair, and is never needed.

Attach a new left root to the old right root by a single edge and regard the old root as private. The weight pairs transform exactly as
\[
 (A',B')=(A+bB,A).
 \tag{3}
\]
Indeed when the new root is unselected the old root is either unselected with contribution \(A\) or selected with contribution \(bB\); when the new root is selected, the old root must be unselected. Thus
\[
 f_b(r)=\frac{1}{1+br}
 \quad\text{maps } S_R\text{ into }S_L. \tag{4}
\]
It is an invertible projective transformation since \(b\ne0\); the linear map (3) has determinant \(-b\), so cannot turn a nonzero pair into the ignored zero pair. Exchanging the roles of the sides similarly gives \(f_a:S_L\to S_R\). The operation always yields a simple bipartite graph, even at a pole in the ratio; hence the projective images \(0\) and \(\infty\) are valid exactly when their nonzero homogeneous pairs exist.

### 1.3. The finite-orbit alternative

**Lemma.** If neither \(S_L\) nor \(S_R\) contains a finite nonzero ratio that is not a root of unity, then \(a=b=-1\).

Under the hypothesis, both sets of ratios are finite: the fixed number field has only finitely many roots of unity, since the degree of a primitive \(m\)-th root is \(\phi(m)\), which tends to infinity with \(m\). Each set is contained in that finite group with the possible additions 0 and infinity. Since \(f_a,f_b\) are invertible and map the two finite sets into each other, the sets have equal cardinalities and both maps are bijections between the indicated sets.

The unique projective preimage of 1 under either map is 0. Because 1 belongs to both sets, bijectivity forces 0 into each set. The unique projective preimage of 0 is infinity, so both sets also contain infinity. Their remaining finite nonzero ratios are multiplicatively closed nonempty finite subsets of the roots-of-unity group, and therefore each is a multiplicative subgroup: positive powers of any element include its inverse. Each finite subgroup of the complex numbers of modulus one is the full group \(H_h=\{\zeta:\zeta^h=1\}\) for some order \(h\). Equal cardinalities yield the same \(h\) in both sets. Consequently
\[
 S_L=S_R=\{0,\infty\}\cup H_h.
 \tag{5}
\]

The preimage of infinity under \(f_b\) is exactly \(-1/b\), which must belong to \(H_h\). For every \(\zeta\in H_h\), the point \(r=-\zeta/b\) therefore belongs to \(H_h\). For \(\zeta\ne1\), its image under \(f_b\) is the finite nonzero ratio \(1/(1-\zeta)\), so it must have modulus 1. Thus every nonidentity \(\zeta\in H_h\) must satisfy \(|1-\zeta|=1\). This is impossible for \(h\ge2\): in any such full cyclic group there is a power with real part at most \(-1/2\) (for even order use \(-1\); for odd order \(h\ge3\) use the power nearest angle \(\pi\)), hence \(|1-\zeta|\ge\sqrt3\). It follows that \(h=1\), where \(-1/b\in H_1=\{1\}\) implies \(b=-1\) and the analogous preimage under \(f_a\) implies \(a=-1\). \(\square\)

This alternative uses both directions of the bipartition. In particular it does not assume that equal activity variants of the usual univariate hard-core polynomial suffice to change a single side.

### 1.4. Interpolation and completion of Theorem 1

If the lemma's hypothesis holds, (2) already gives hardness. Otherwise take a fixed simple rooted gadget on one side, say the left, with both weights \(A,B\ne0\) and \(r=B/A\) not a root of unity. Attach \(k\) private copies at every left vertex of any bipartite input graph \(G\), sharing only that vertex as the root. Then dividing the oracle output by the nonzero factor \(A^{k|L|}\) gives exactly \(Z_{a r^k,b}(G)\), since an unselected left vertex acquires \(A^k\), a selected one acquires \(B^k\), and all old constraints remain unchanged. The activities \(a r^k\), \(k=1,\ldots,|L|+1\), are distinct since \(a\ne0\). Hence interpolate the polynomial in the left activity and evaluate it at \(-1\), reducing \(Z_{-1,b}\) to the oracle for \(Z_{a,b}\). The former is hard by (2). If a suitable ratio is instead on the right, reverse the sides. This completes the proof.

The choice of the finite gadget depends only on the fixed point \((a,b)\), not on the input graph. One can find it effectively, if desired, by enumerating all finite simple rooted bipartite graphs and testing the exact nonzero ratio for the finitely many possible root-of-unity orders in \(K\), with the case \(a=b=-1\) handled directly. The proof guarantees eventual success on every other nonzero point. The interpolation requires at most a polynomial number of copies and queries, always preserving bipartiteness and simplicity.

## 2. The unequal two-colour no-cross-edge model

For a simple graph \(G=(V,E)\), define
\[
 F_{a,b}(G)=
 \sum_{\substack{S,T\subseteq V\\S\cap T=\varnothing\\E(S,T)=\varnothing}}
                      a^{|S|}b^{|T|}.
 \tag{6}
\]
Equivalently each vertex is vacant (weight 1), red (weight \(a\)) or blue (weight \(b\)); edges forbid adjacent red and blue endpoints in either order, and allow all other assignments. This is the two-colour Widom–Rowlinson form. If \(a=0\) or \(b=0\), the other color can be selected freely, so evaluation is trivial.

**Theorem 2.** For all fixed algebraic \(a,b\ne0\), exact evaluation of (6) is #P-hard on simple graphs.

We reduce Theorem 1 by pinning two auxiliary vertices to opposite nonvacant colors. Because there are just two special vertices, constant-size interpolation suffices, even when the two activities coincide or a conditional leaf factor vanishes.

Given an input graph \(H=(L\dot\cup R,E)\) to \(Z_{a,b}\), add new vertices \(p,q\) and edges from \(p\) to every vertex of \(L\) and from \(q\) to every vertex of \(R\). Initially leave \(p,q\) nonadjacent. Denote the new graph \(G\). If \(p\) is pinned red and \(q\) pinned blue, every vertex of \(L\) is restricted to vacant or red (blue forbidden), and every vertex of \(R\) to vacant or blue. Then the old bipartite edges forbid exactly the pairs of adjacent selected vertices. Including the two root weights,
\[
 F_{a,b}(G;\ p=\mathrm{red},q=\mathrm{blue})=ab\,Z_{a,b}(H).
 \tag{7}
\]
The scalar is nonzero.

### 2.1. Pinning unequal activities

Attach \(k\) private leaves at \(p\) and \(\ell\) at \(q\). Given the color of a root (vacant, red, blue), the one-leaf factor is respectively
\[
 T=1+a+b,\qquad U=1+a,\qquad V=1+b .
 \tag{8}
\]
The leaf is independent of all other old vertices once the root state is specified. If \(a\ne b\) and both nonzero, the three factors are pairwise distinct: \(T-U=b\ne0,T-V=a\ne0,U-V=a-b\ne0\). Let \(W_{ij}\) denote the conditional partition value of the original \(G\) when the root states are \(i,j\), including their weights. The oracle on the leaf-augmented graph yields
\[
 \sum_{i,j=0}^2 W_{ij} t_i^k t_j^\ell,\qquad (t_0,t_1,t_2)=(T,U,V).
\]
Query \(k,\ell\in\{0,1,2\}\). The two Vandermonde matrices are invertible by distinctness, including a possible zero among the factors (the \(k=0\) node is correctly \(t_i^0=1\), representing no leaves). Thus recover the red-blue value in (7), proving hardness for \(a\ne b\).

### 2.2. Pinning equal activities

If \(a=b=c\ne0\), the vacant factor \(1+2c\) and the common nonvacant factor \(1+c\) are distinct. Query \(k,\ell\in\{0,1\}\) and invert the two binary Vandermonde systems to recover the sum over assignments in which both root vertices are occupied, without distinguishing their colors. Do this both on the initial graph \(G\) with no \(pq\) edge and on \(G+pq\) with that single extra edge. The second graph excludes precisely the opposite-color assignments, while the same-color assignments are unchanged, so subtract to isolate
\[
 F_{c,c}(G;p=\mathrm{red},q=\mathrm{blue})
 +F_{c,c}(G;p=\mathrm{blue},q=\mathrm{red}).
\]
The two summands are equal by global color interchange, because the activities coincide. Their sum is \(2c^2 Z_{c,c}(H)\) by (7). Divide by this known nonzero scalar. Here too possible zero factors in the leaf interpolation cause no problem. All graphs are simple since the two pin vertices are new, their leaves private, and the test edge \(pq\) initially absent. This completes Theorem 2.

This theorem does not follow merely by interpreting (6) as a bipartition function and assuming one can pin arbitrarily many vertices with a constant-size gadget. We pin exactly two old auxiliary vertices, use only their recovered conditional sums, and implement all the original vertex restrictions through their ordinary incident edges.

## 3. The bivariate domination polynomial

Preen and Murray define the bivariate domination polynomial of a simple graph as
\[
 J(G;x,y)=\sum_{S\subseteq V}x^{|S|}y^{|N[S]|-|S|}. \tag{9}
\]
We use standard notation \(N[S]\) for the closed neighborhood, so that \(|N[S]|-|S|\) is the size of its external boundary. The literal source [PM] concerns representations, recurrences and questions about distinguishing power and interpretation; we do not claim it posed a named point-complexity conjecture. The exact algebraic complexity classification below is a related structural theorem.

**Theorem 3.** Exact evaluation of (9) for a fixed algebraic pair \((x,y)\) on finite simple graphs is tractable precisely on the union \(x=0\), \(y=0\), or \(y=1\), and is #P-hard elsewhere.

The easy evaluations are explicit. When \(x=0\), only the empty subset contributes and the value is 1. When \(y=1\), the value is \((1+x)^{|V|}\). When \(y=0\), the only surviving selections are those having empty external boundary, i.e. unions of connected components. Hence
\[
 J(G;x,0)=\prod_{C\in\mathcal C(G)}(1+x^{|C|}). \tag{10}
\]
These formulas include the empty graph and use \(0^0=1\).

For \(y\ne0\), use the earlier exact two-colour transform of (6). For each fixed \(S\), the blue set \(T\) is any subset outside \(N[S]\), so
\[
 F_{a,b}(G)=\sum_{S\subseteq V} a^{|S|}(1+b)^{|V|-|N[S]|}.
\]
Consequently
\[
 J(G;x,y)=y^{|V|}
             F_{x/y,(1-y)/y}(G),\qquad y\ne0.
 \tag{11}
\]
This identity is the reversible two-colour representation given explicitly by Zixuan He, *Two-colour counts and the bivariate domination polynomial*, WRS-P013351-v1, 27 December 2026, §1, with its earlier component-coloring antecedents. It can also be obtained from the bipartition-polynomial relationship in [PM]. We make no first claim about it. Its relevance here is the exact evaluation transfer using Theorem 2.

If \(x\ne0\) and \(y\notin\{0,1\}\), the two fixed activities \(x/y,(1-y)/y\) are both nonzero, and the scalar \(y^{|V|}\) is nonzero. Theorem 2 applies and proves #P-hardness. Conversely all exceptional lines were evaluated above. This completes Theorem 3.

For completeness, all three hard classifications remain valid on connected input graphs under the stated Turing reductions: each partition function is multiplicative on disjoint graph components, so a connected-input oracle can directly evaluate the general graph by a separate query to each component. For (1) each component retains its supplied side labels. We do not assert any approximation hardness or claim a bounded-degree or planar version.

## 4. Complexity and reproduction

At fixed algebraic parameters all partition values lie in a fixed number field and have polynomial binary length: their defining sums have exponentially many terms of polynomially bounded degree in the fixed parameters. All interpolations in §1 have polynomially many distinct nodes of polynomial binary length; those for the pins in §2 use only a constant-size linear system. Graph sizes are polynomial, and the finite rooted gadget choice is independent of input size. Thus all reductions are exact polynomial-time Turing reductions. The functions are computable in \(\mathrm{FP}^{\#P}\) by counting choices by sizes or boundary sizes.

The supplementary exact Node script `WeightedBISBivariateDominationDiagnostic.js` uses integer activities and directly checks 304 vertex-cover subdivision identities, 130 opposite-colour pinning/difference identities, 55 leaf conditional relations, 684 bivariate domination transforms (with denominators cleared), and 368 rooted bipartite projective update identities across small simple graphs. The exact command returned PASS. These finite checks are supplemental to the complete algebraic argument.

## 5. Sources and novelty scope

[PM] James Preen and Alexander Murray, *Bivariate Domination Polynomial*, arXiv:1708.03890 (2017), J. Combin. Math. Combin. Comput. 111 (2019), 39–52, https://arxiv.org/abs/1708.03890 . The polynomial definition, relations with ordinary domination, and bipartition formulation are prior.

[H] Zixuan He, *Two-colour counts and the bivariate domination polynomial*, WRS-P013351-v1 (27 December 2026), https://worldresearchstate.com/research/papers/WRS-P013351/v/1/paper.pdf, §1. Its exact reversible two-colour transformation is the explicit antecedent of (11). That paper establishes distinguishing-power and combinatorial consequences, not an exact polynomial-time/#P-hard point classification.

[TAM] Peter Tittmann, Ilia Averbouch and Johann A. Makowsky, *The Enumeration of Vertex Induced Subgraphs with respect to the Number of Components*, European J. Combin. 32 (2011), 954–974, https://arxiv.org/abs/0812.4147 . The related component polynomial and its classical two-colour interpretation are prior.

[HARDCORE] The usual exact #P-hardness of unweighted independent sets and bipartite independent sets is prior; see, for example, Q. Ge and D. Štefankovič, *A Graph Polynomial for Independent Sets of Bipartite Graphs*, Combinatorics, Probability and Computing 21 (2012), 695–714, https://doi.org/10.1017/S0963548312000296, and C. Brand, H. Dell, M. Roth, *Fine-Grained Dichotomies for the Tutte Plane and Boolean #CSP*, IPEC 2016, article 9. We distinguish the exact complexity from approximate #BIS and complex fugacity approximation literature (e.g. S. Cannon and W. Perkins, *Counting independent sets in unbalanced bipartite graphs*, SODA 2020).

The general theory of weighted graph partition functions and complex-weight #CSP contains extensive dichotomy results, including the work of Cai, Chen and Lu. No first general spin-system or #CSP classification is claimed here; instead §§1–2 give elementary direct proofs for the specific bipartition activity restriction and its three-state color model without freely insertable unary factors. The exact bivariate domination consequence then follows using the already-known transform.

Broad own-repository and raw WRS (14,045 records)/AIRR (5,189 records) queries for the bivariate source, weighted bipartite independent sets, and the Widom–Rowlinson model located the explicit He antecedent above and unrelated mixing/phase-coexistence studies. Current primary-source searches located unweighted exact #BIS, complex-fugacity approximation studies and general weighted partition-function theory, rather than an exact matching bivariate domination point dichotomy. This is a scoped priority check, not a claim of exhaustive absence. Independent internal mathematical reviews by the coordinator and a second research agent agreed on the proof.
