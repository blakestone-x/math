# Faithful rational unit-distance graph recognition is equivalent to Hilbert's tenth problem over the rationals in every fixed dimension at least five

January 1, 2027.

## 1. Statements and prior boundary

For an integer \(d\ge1\), say a finite simple graph \(G=(V,E)\) has a **faithful rational unit-distance realization in dimension \(d\)** if there is an injective map \(f:V\to\mathbb Q^d\) such that
\[
 uv\in E\quad\Longleftrightarrow\quad \|f(u)-f(v)\|_2^2=1 .
\tag{1}
\]
Both implications are required; this is the strict, or induced, version of unit-distance graph recognition, not just its edge-preserving version, as in [AK]. The coordinates are required to be rational. Write \(\mathrm{UD}_{\mathbb Q}(d)\) for its decision problem.

**Theorem 1.** For every fixed integer \(d\ge5\), \(\mathrm{UD}_{\mathbb Q}(d)\) is polynomial-time many-one equivalent to \(H_{10}(\mathbb Q)\), the problem of deciding whether an integer-coefficient polynomial has a rational zero. This equivalence is unconditional. In the lower reduction the graph is connected; all but a bounded number of its vertices belong to two independent sets.

Consequently, conditional on the reported negative answer to \(H_{10}(\mathbb Q)\) in [O] or [BB], rational faithful unit-distance recognition is undecidable for every fixed \(d\ge5\). Under the Turing degree \(0'\) reported in [O], it has Turing degree \(0'\). No assertion is made about \(d=2,3,4\), the weak recognition problem, or recognition without fixed unit length.

The same lower and upper reductions also hold if the realization is additionally required to lie on the sphere of radius \(1/\sqrt2\) about a rational center: every point of either forward construction already has squared norm \(1/2\) about the origin, and the reverse proof needs no spherical promise. The upper reduction adds the rational center variables and equations \(2\|x_i-c\|^2=1\).

This is an arithmetic-coordinate counterpart to the classical real graph-realizability results of Schaefer [S], which already include both induced and noninduced unit-distance recognition in dimension two. A direct appeal to real hardness is insufficient: for instance, the rational plane unit-distance graph is bipartite [BM]. The input algebraic universality theorem used below is entirely prior, from Grace–Hall–Jensen–Lawrence in Lawrence's 2023 thesis [L]. The contribution here is a new explicit rational unit-edge scaffold and transfer. In particular, the manuscript does not claim the prior minimum-rank equivalence itself, the rational arithmetic result, or the first real recognition hardness.

The lower reduction actually preserves the exact finite rank-three rectangular pattern feasibility over every subfield of the real numbers, by the same proof.

## 2. The prior algebraic input and a generic-coordinate preparation

We use the following consequence of [L, Chapter 4, Theorem 4.3, the infinite-field extension and Theorem 4.6, Sections 4.5 and 4.7]. Given an integer-coefficient polynomial \(F\) in binary encoding, one can construct in polynomial time a rectangular zero/nonzero pattern \(D=(D_{ij})\), with entries marked either required-zero or required-nonzero, such that every row and column has a required-nonzero position and
\[
 F\text{ has a zero in }\mathbb Q
 \quad\Longleftrightarrow\quad
 D\text{ has a rational realization of rank at most three}.
\tag{2}
\]
The underlying graph reduction in this prior uses two cliques and the reduced rectangular cross pattern, and excludes rank below three in its instances. Its arithmetic universality is not reproved here.

If \(D\) has such a realization \(M\), factor \(M=RC\) over \(\mathbb Q\) with inner dimension at most three, padding with zeros to inner dimension exactly three if needed. Write \(p_i\in\mathbb Q^3\) for the transposed row vectors of \(R\), and \(q_j\in\mathbb Q^3\) for the columns of \(C\). Then
\[
 M_{ij}=p_i\cdot q_j.
\tag{3}
\]
As \(D\) is reduced, every \(p_i,q_j\) is nonzero. We can choose the factorization so every coordinate of every \(p_i,q_j\) is nonzero, by replacing \(p_i\mapsto Sp_i\), \(q_j\mapsto S^{-T}q_j\) for a generic \(S\in GL_3(\mathbb Q)\). Each prohibited individual zero for the direct transform is a nontrivial linear polynomial in \(S\), and each for the inverse-transpose transform is a nontrivial polynomial after multiplying by \(\det S\), since \(S\mapsto S^{-T}\) is a bijection on \(GL_3(\mathbb Q)\). Their finite product with the determinant is not the zero polynomial and has a rational nonvanishing specialization. Cross dot products are unchanged. This is an existence argument only; the graph reduction never needs to find the rational solution or its factors.

Here is a useful normalization. For a nonzero rational vector \(p\in\mathbb Q^3\) and a positive rational parameter \(t\), let
\[
 P(p,t)=\frac{2tp}{1+t^2\|p\|^2},\qquad
 U(p,t)=\frac{1-t^2\|p\|^2}{1+t^2\|p\|^2}.
\tag{4}
\]
These rational quantities satisfy
\[
 \|P(p,t)\|^2+U(p,t)^2=1.
\tag{5}
\]
The core vector \(P(p,t)\) is a nonzero scalar multiple of \(p\), and has all coordinates nonzero if \(p\) does. For \(t\downarrow0\), \(P(p,t)\to0\) and \(U(p,t)\to1\). We may thus select all parameters sufficiently small that every same-type vector with its own extra coordinate has positive pairwise dot products. We may also choose all vectors within a given type pairwise distinct: after finitely many earlier choices, the possible values of \(t\) producing an earlier vector form a finite set. Indeed on the positive interval \(t^2\|p\|^2<1\), \(U(p,t)\) is strictly decreasing. Rational choices remain available. The additional coordinate in (4) is exactly why no irrational square root is needed in the norm normalization.

## 3. Unit cross-polytope scaffolds

We first establish the elementary rigidity property used in both parities of the ambient dimension.

**Lemma 2.** Let \(m\) pairs of distinct points \(a_i^+,a_i^-\in\mathbb R^d\) be such that the four cross distances between distinct pairs are all one. Write \(a_i^\pm=c_i\pm v_i\). Then the nonzero vectors \(v_i\) are mutually orthogonal; each \(c_i-c_j\) is orthogonal to every \(v_k\); and
\[
 \|c_i-c_j\|^2+\|v_i\|^2+\|v_j\|^2=1\qquad (i\ne j).
\tag{6}
\]
In particular, if \(m=d\ge3\), the centers coincide and \(\|v_i\|^2=1/2\) for all \(i\).

If \(m=d-1\ge4\), all but at most one of the centers coincide, say at \(c\). At least three pairs have that center; their radii all equal \(1/\sqrt2\). Any exceptional center equals \(c+w\) with \(w\ne0\) orthogonal to every \(v_i\), and its radius satisfies \(\|v_i\|^2+\|w\|^2=1/2\). If all centers coincide then again all squared radii equal \(1/2\).

**Proof.** For distinct \(i,j\), expanding the equalities
\[
 \|(c_i-c_j)+\epsilon v_i-\delta v_j\|^2=1
 \qquad(\epsilon,\delta\in\{1,-1\})
\]
and summing respectively with signs \(\epsilon\delta,\epsilon,\delta\), gives \(v_i\cdot v_j=0\) and \((c_i-c_j)\cdot v_i=(c_i-c_j)\cdot v_j=0\). Their unsigned average gives (6). For \(k\notin\{i,j\}\), subtract \((c_j-c_k)\cdot v_k=0\) from \((c_i-c_k)\cdot v_k=0\). Thus all center differences lie in the orthogonal complement of the span of the \(v_k\).

For \(m=d\), that complement is zero, and three pairwise equations (6) give the squared radii. For \(m=d-1\), write the center heights as \(h_i\) on their common affine line. By subtracting the four equations (6) for the pairs \((i,k),(j,l),(i,l),(j,k)\) with four distinct indices one obtains
\[
 (h_i-h_j)(h_k-h_l)=0 .
\tag{7}
\]
If some \(h_i\ne h_j\), then all remaining heights coincide at \(h\); if both \(h_i,h_j\ne h\), using two distinct remaining indices \(k,l\) in the pairs \((i,k),(j,l)\) contradicts (7). This proves at most one exception. For the main pairs (6) yields squared radius \(1/2\); applying (6) to one main pair and the exceptional pair gives the asserted radius equation. \(\square\)

The graph imposing the hypotheses consists of \(m\) independent pairs with every edge between different pairs. The reverse argument uses only their edges and injectivity, so it applies in particular to faithful realizations. In the explicit constructions below the two points of each pair also have nonunit distance. All points are rational.

## 4. Even dimensions \(d\ge5\)

Let the first five indices of \([d]\) be named \(1,2,3,P,Q\). The core is \(\{1,2,3\}\). The support of type \(P\) is the core union \(\{P\}\); the support of type \(Q\) is the core union \(\{Q\}\). These supports are denoted \(I_P,I_Q\).

Construct a graph \(G_d(D)\) with \(2d\) anchor vertices in \(d\) pairs, forming the complete multipartite graph with parts of size two. Add one type-\(P\) vertex for each row \(i\) of \(D\), and one type-\(Q\) vertex for each column \(j\). Specify every remaining edge as follows.
* A vertex of type \(T\in\{P,Q\}\) is adjacent to **both** vertices in every anchor pair with index outside \(I_T\), and to **neither** vertex of any pair in \(I_T\).
* No edges within either type are present.
* A cross edge from row vertex \(i\) to column vertex \(j\) is present exactly when \(D_{ij}\) requires zero.

This graph is connected since the anchor graph is connected and every new vertex has anchor neighbors. Its description is polynomial size (indeed the number of anchors is constant for fixed \(d\)), and requires only the binary pattern \(D\).

Suppose first that the graph has the faithful rational realization (1). Apply Lemma 2 to its anchors, translating their rational common center to zero and writing them as \(\pm v_k\) with \(v_k\in\mathbb Q^d\) and \(v_k\cdot v_l=\delta_{kl}/2\). Each variable vertex \(x\) has unit distances to both anchors \(\pm v_k\) of at least one pair outside its support. Expanding the distance equations and subtracting gives \(x\cdot v_k=0\) and \(\|x\|^2=1/2\). The same argument applies to all pairs outside its support. Expand \(x=\sum_k z_k v_k\), so the coefficients \(z_k=2x\cdot v_k\in\mathbb Q\), and \(z_k=0\) for \(k\notin I_T\). Since \(x\) has squared norm \(1/2\), its distance to either anchor of any pair is unit if and only if the corresponding coefficient \(z_k\) is zero. Thus faithfulness forces nonzero coefficients for every index in \(I_T\), in particular all core coefficients are nonzero.

For a row vertex \(x_i\) and column vertex \(y_j\), both have squared norm \(1/2\). Their private coordinates are disjoint, and
\[
 \|x_i-y_j\|^2
 =1-2x_i\cdot y_j
 =1-\sum_{k=1}^3 z_{ik}w_{jk}.
\tag{8}
\]
By the prescribed cross edges and faithful nonedges, the matrix with entries \(\sum_{k=1}^3 z_{ik}w_{jk}\) has the exact pattern \(D\). It has rank at most three and rational entries. This proves the reverse implication of (2).

Conversely, given the rational factors (3) prepared in Section 2, take a rational orthogonal basis \(v_1,\ldots,v_d\) with squared radii \(1/2\), using for each consecutive pair of standard coordinate axes \(e_{2l-1},e_{2l}\) the two vectors
\[
 v_{2l-1}=(e_{2l-1}+e_{2l})/2,\qquad
 v_{2l}=(e_{2l-1}-e_{2l})/2.
\tag{9}
\]
Take \(\pm v_k\) as anchors. Cross distances are exactly one, while the within-pair distance is \(\sqrt2\). For row \(i\), use its three core coefficients \(P(p_i,t_i)\) and private coefficient \(U(p_i,t_i)\) at \(P\), all other coefficients zero; for column \(j\) do the same with \(q_j,s_j\) and private coefficient at \(Q\). Interpret all coefficient vectors in the basis (9), so all geometric coordinates are rational. Equation (5) gives squared norm \(1/2\). For small rational parameters, every allowed-support coefficient is nonzero (including the private coordinate). Hence the distances to anchors are exactly those prescribed. Within the same type, all dot products are positive by the small-parameter choice in Section 2, so no distance is one. Cross pairs satisfy (8) and their core dot products are nonzero scalar multiples of (3), giving exactly the required cross pattern. All vertices are distinct: anchor vectors have singleton support, each variable has four nonzero coordinates, the two types have different private supports, and within either type choose distinct vectors as described after (5). This checks every unordered vertex pair and proves the forward direction.

## 5. Odd dimensions \(d\ge5\): two calibrators and a three-dimensional residual core

In odd ambient dimension a full cross-polytope basis with rational squared radii \(1/2\) cannot be supplied by (9). Rather than assume dimension monotonicity of faithful realizations, we use \(m=d-1\ge4\) anchor pairs with two calibration vertices to force their common center. The residual orthogonal line becomes one of the three core coordinates, so only four ordinary anchor axes are needed.

Use anchor pairs indexed by \([m]\), as in Section 4. Among their indices, name the first two \(1,2\) and the next two \(P,Q\), with no other named coordinates required. Put \(I_P'=\{1,2,P\}\) and \(I_Q'=\{1,2,Q\}\). The graph has the following remaining vertices and edges.
* The two calibration vertices \(z_1,z_2\) are nonadjacent to one another. For \(j=1,2\), \(z_j\) is adjacent to both anchors of every pair except pair \(j\), and to neither anchor of pair \(j\).
* Each variable vertex of type \(T\in\{P,Q\}\) is adjacent to both anchors in every pair outside \(I_T'\), and to neither anchor of any pair in \(I_T'\). Rows are type \(P\) and columns type \(Q\).
* The variable vertices have exactly the same within-type and cross edges as in Section 4: none within a type, and a cross edge exactly for a required zero of \(D\).
* Neither calibration vertex is adjacent to any variable vertex.

These requirements exhaust all unordered vertex pairs. The graph is again connected, and its number of anchors and calibrators depends only on \(d\).

### 5.1 The calibrators force a common center

Suppose the graph has a faithful rational realization. Apply the \(m=d-1\) case of Lemma 2 to the anchors. We show that their at most one exceptional center cannot exist.

If the exceptional pair has index \(o\), choose \(j\in\{1,2\}\) different from \(o\). Write \(c\) for the common center of the other pairs and \(c+w\) for that of the exception, where \(w\ne0\), \(w\perp v_k\) for all \(k\), and \(\|w\|^2+\|v_o\|^2=1/2\). The calibration vertex \(z_j\) has unit distances to both anchors of at least one main pair outside \(\{j,o\}\), since \(m\ge4\). Thus after translation by \(-c\) its squared norm is \(1/2\), and it is orthogonal to all main \(v_k\) with \(k\ne j,o\). It also has unit distances to both exceptional anchors \(w\pm v_o\). Expanding those equations gives
\[
 z_j\cdot v_o=0,\qquad z_j\cdot w=0,
\tag{10}
\]
because the squared norms of \(z_j\) and each exceptional anchor equal \(1/2\). The mutually orthogonal vectors \(v_1,\ldots,v_m,w\) form a basis of the ambient space, so these constraints force \(z_j\in\operatorname{span}(v_j)\). Its fixed squared norm then forces \(z_j=v_j\) or \(-v_j\). Either possibility coincides with an existing anchor of the main pair \(j\), contradicting injectivity. This contradiction proves the claim. In fact this part uses only the stated unit edges and injectivity, not the calibration nonedges.

All centers therefore equal one rational center \(c\), all squared anchor radii equal \(1/2\), and the orthogonal complement of the \(m\) mutually orthogonal rational vectors \(v_k\) is a one-dimensional rational subspace. Let \(e\) be any rational nonzero vector on it, obtained for example by rational elimination. We again translate \(c\) to zero.

### 5.2 Reverse implication

Each variable vertex \(x\) is adjacent to both anchors of the other type's private pair, which is outside its support \(I_T'\). Hence \(\|x\|^2=1/2\). All its required pairwise anchor adjacencies remove the components along \(v_k\) outside \(I_T'\), leaving precisely the allowed subspace
\[
 \begin{cases}
 \operatorname{span}(v_1,v_2,e,v_P),&T=P,\\
 \operatorname{span}(v_1,v_2,e,v_Q),&T=Q .
 \end{cases}
\tag{11}
\]
The two subspaces share the three-dimensional core \(K=\operatorname{span}(v_1,v_2,e)\); their private directions are orthogonal to each other and to \(K\). The projections onto \(K\) have rational coordinates in the basis \(v_1,v_2,e\), since projection onto each rational orthogonal basis vector uses its nonzero rational squared norm. Call these projected vectors \(p_i',q_j'\) for the rows and columns respectively. Then
\[
 \|x_i-y_j\|^2=1-2p_i'\cdot q_j'.
\tag{12}
\]
The matrix of core dot products is rational of rank at most three, and faithfulness gives its exact prescribed zero/nonzero pattern \(D\). Neither a supplied basis nor any coordinate genericity of the unknown realization is needed. In particular the last ambient coordinate has not become a fourth shared degree of freedom: it is exactly the third core coordinate in (11). The calibration vertices remove the exceptional-height ambiguity before this extraction.

### 5.3 Forward implication, all edges and nonedges

For the explicit realization take the rational orthogonal basis (9) in the first \(m=d-1\) coordinates and let \(e=e_d\) be the remaining ordinary coordinate unit vector. Use \(\pm v_k\) as all anchor pairs, with common center zero. The core-coordinate Gram matrix in the basis \(v_1,v_2,e_d\) is
\[
 H=\operatorname{diag}(1/2,1/2,1).
\]
Choose rational \(0<\lambda<1/4\) and set
\[
 s=\frac{1-2\lambda^2}{1+2\lambda^2},\qquad
 t=\frac{2\lambda}{1+2\lambda^2}.
\tag{13}
\]
Then \(s,t>0\) and \(s^2+2t^2=1\). Take the two calibration points
\[
             z_j=s v_j+t e_d,\qquad j=1,2.
\tag{14}
\]
Their squared norms are \(s^2/2+t^2=1/2\). Their dot products with every anchor basis vector vanish except the \(j\)-th one, and \(z_j\cdot v_j=s/2\ne0\). Thus they have their exact prescribed both/neither anchor adjacencies. Also \(z_1\cdot z_2=t^2>0\), so they are nonadjacent; the nonzero \(v_1\) and \(v_2\) coefficients distinguish them, and the nonzero \(e_d\)-coordinate distinguishes either from every anchor.

Given the rational factors \(p_i,q_j\) of (3), choose a generic rational \(S\in GL_3(\mathbb Q)\) and use the core coefficient vectors
\[
          a_i=Sp_i,\qquad b_j=H^{-1}S^{-T}q_j .
\tag{15}
\]
Their cross dot products in the geometric core metric are \(a_i^THb_j=p_i^Tq_j\). We choose \(S\) so that each of the three coordinates of each \(a_i,b_j\) is nonzero, and so that their corresponding geometric core vectors have nonzero dot product with each of \(z_1,z_2\). To verify the latter genericity, \(z_\ell\) represents a fixed nonzero linear functional on the core, since \(z_\ell\in K\) is a nonzero vector and the metric \(H\) is positive definite. Each such functional applied to \(Sp_i\) is a nonzero polynomial in the entries of \(S\), since a fixed nonzero vector can be moved to any nonzero vector by an invertible rational matrix. Each applied to \(H^{-1}S^{-T}q_j\) is likewise nonzero after clearing the determinant, by the bijective change \(S\mapsto S^{-T}\) and invertibility of \(H\). The same argument covers the coordinate functionals. One rational nonvanishing specialization exists for all finitely many polynomials simultaneously.

For a core coefficient vector \(a=(a_1,a_2,a_3)\), use the positive quadratic form
\[
             B(a)=2a^THa=a_1^2+a_2^2+2a_3^2
\]
and the rational normalization
\[
 A(a,\xi)=\frac{2\xi a}{1+\xi^2B(a)},\qquad
 J(a,\xi)=\frac{1-\xi^2B(a)}{1+\xi^2B(a)}
             \quad(\xi>0\ \text{rational}).
\tag{16}
\]
The identity \(B(A)+J^2=1\) gives squared Euclidean norm \(1/2\) for a geometric vector with core coefficients \(A\) and private coefficient \(J\) on \(v_P\) or \(v_Q\). Apply this separately to each \(a_i,b_j\), choosing all parameters sufficiently small and positive, and using the appropriate type's private axis. Thus all variable points are rational and have squared norm exactly \(1/2\).

Distances to the anchors are precisely as specified: \(v_1,v_2\) and the appropriate private axis have nonzero coefficients; all remaining anchor coefficients vanish. Nonadjacency to each calibrator follows because the core dot product with that \(z_\ell\) is a nonzero scalar multiple of the chosen generic dot product in (15), and the private axes are orthogonal to the calibrators. Same-type vertices have positive dot products for small parameters, since the vectors approach their own private \(v_P\) or \(v_Q\), of squared norm \(1/2\). Hence all those pairs are nonadjacent. Cross distances satisfy (12) and the core products are nonzero multiples of the exact prescribed pattern. This checks every edge and nonedge.

Finally variable vectors have nonzero private coefficients, unlike the calibrators; they have nonzero core coefficients and so cannot be anchors; the two types have different private axes. Within each type the same monotone-\(J\) argument as after (5) permits successive rational choices avoiding the finitely many previous variable vectors. This proves injectivity and completes the forward construction. For \(d=5\) there are exactly four anchor pairs and the argument uses every one of them; no additional spare anchor index is needed. It works unchanged in all larger odd dimensions.

## 6. Computational reverse reduction, consequences and scope

For any finite simple graph \(G\), introduce rational variables \(x_{i,k}\), \(1\le i\le |V|\), \(1\le k\le d\). Impose for each distinct pair \(i,j\) injectivity via an inverse witness \(w_{ij}\sum_k(x_{i,k}-x_{j,k})^2=1\). For every edge impose \(\sum_k(x_{i,k}-x_{j,k})^2=1\). For every nonedge introduce an inverse witness \(b_{ij}(\sum_k(x_{i,k}-x_{j,k})^2-1)=1\). These polynomial equations over \(\mathbb Q\) express exactly (1): the inverse witnesses exist exactly when the specified quantities are not zero. Combine them into one polynomial by summing their squares; over the rationals this vanishes if and only if every equation holds. The resulting polynomial has degree at most six, polynomial encoding length, and integer coefficients; the reduction is polynomial time for fixed \(d\). This proves the upper reduction.

For the lower reduction, use the prior polynomial-time construction (2) and then the explicit graph of Section 4 or Section 5 according to the parity of the specified fixed \(d\). No coordinate calculation is part of the reduction, and all graph edges/nonedges are specified from the binary pattern. This proves Theorem 1.

There is also an exact no-height-bound consequence. Let the height of a rational-coordinate realization be the largest of the absolute numerators and positive denominators of its coordinates in reduced form. Conditional on undecidability of \(H_{10}(\mathbb Q)\), for every total computable \(f:\mathbb N\to\mathbb N\) there are infinitely many orders \(n\) admitting a graph in the subclass above with rational faithful realizations in \(\mathbb Q^d\), but none of height at most \(f(n)\). Otherwise hardcode all answers at the finitely many exceptional orders and decide larger orders by the finite exact enumeration of rational coordinates bounded in numerator and denominator by \(f(n)\), testing (1) and injectivity. This would decide the lower-reduced problem. This statement concerns rational unit-length realizations; arbitrary integer scaling changes the unit length and is not claimed to preserve the problem.

The constructions also show the actual field-sensitive pattern reduction: over any subfield of \(\mathbb R\), the forward core factors are prepared with a nonvanishing specialization because the field contains \(\mathbb Q\); its rational positive small parameters are available, and the anchors are rational. Conversely all extracted coordinates are in that field. The nonzero constraints are essential. We do not claim that graphs having a nonfaithful unit-distance embedding satisfy the same equivalence, or that the threshold dimension five is sharp.

## 7. Primary references and priority scope

[S] Marcus Schaefer, *Realizability of graphs and linkages*, in János Pach (ed.), Thirty Essays on Geometric Graph Theory, Springer 2013, pp. 461–482, DOI https://doi.org/10.1007/978-1-4614-0110-0_24. Actual author manuscript https://ovid.cs.depaul.edu/documents/realizability.pdf, Section 2, Theorem 2.1 and the induced/noninduced Euclidean dimension two consequence. Classical real realization hardness is explicitly credited.

[AK] N. Alon and A. Kupavskii, *Two notions of unit distance graphs*, J. Combin. Theory Ser. A 125 (2014), 1–17, DOI https://doi.org/10.1016/j.jcta.2014.02.006. Standard distinction between faithful and weak unit-distance graphs, directly checked.

[BM] J. A. Bondy and U. S. R. Murty, *Graph Theory*, GTM 244, Springer 2008, Section 1.6, exercise 1.6.2, rational planar unit-distance graph bipartite. https://doi.org/10.1007/978-1-84628-970-5.

[L] R. S. Lawrence, *Simplicial Reaction Networks and Dynamics on Graphs*, University of California, Berkeley Ph.D. thesis, 2023, Chapter 4 based on joint work with K. Grace, H. T. Hall and A. Jensen: *Minimum Rank 3 of Graphs is Complete for the Existential Theory of the Reals*. Actual source https://escholarship.org/content/qt5tb6c0t8/qt5tb6c0t8.pdf?t=s9nygg, printed pp. 69–108; Theorem 4.3 pp. 72–74, Theorem 4.6 and Sections 4.5 and 4.7. Its explicit polynomial-time reduction over infinite fields through a reduced rectangular cross pattern is used here. No first graph-rank universality is asserted.

[O] OpenAI, *Hilbert's tenth problem over the rational numbers*, October 6, 2026, Theorem 1. Immutable primary https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf, introduction https://raw.githubusercontent.com/openai/math/4eaee87548250b2682affda7d05d947c05554bae/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/build/sections/01-introduction.tex. Reports negative answer and Turing degree \(0'\). The arithmetic theorem is not independently verified here.

[BB] M. Bhargava and A. Burungale, arXiv:2611.16130v2, November 19, 2026, Theorem A, p. 2, https://arxiv.org/pdf/2611.16130v2. Reports an existential Diophantine definition of the integers in the rationals, hence a negative solution to \(H_{10}(\mathbb Q)\), and discusses [O]. The unconditional graph reduction applies regardless of which proof of the arithmetic result is accepted.

The new claim is the exact polynomial-time transfer to *faithful rational unit-distance graph recognition in each fixed dimension \(d\ge5\)*, via the elementary even and odd scaffolds and rational stereographic factor normalization. No priority claim for already known real linkage or real unit-distance hardness is made. Conditional consequences are clearly separated from the unconditional reductions.

Independent verification and scoped prior-art receipt (January 1, 2027): three separate cold mathematical audits reconstructed the final 26,760-byte theorem proof, including the new dimension-five odd scaffold, every forward distance relation and injectivity condition, both reductions, and the sphere version, without finding a gap. A focused current primary-source search and the complete WRS catalogue (14,045 records) and live AIRR catalogue (5,287 records) found no matching rational faithful unit-distance theorem; the broad normalized recursive repository-path searches at snapshots a7083973 and aab96ed1 likewise found no matching result. This is a scoped prior check, not a claim of exhaustive worldwide priority. Lawrence's earlier graph-rank construction and the classical real graph-realizability results are fully credited. The reported arithmetic negative answer is an external dependency only for the undecidability and no-height-bound consequences.

