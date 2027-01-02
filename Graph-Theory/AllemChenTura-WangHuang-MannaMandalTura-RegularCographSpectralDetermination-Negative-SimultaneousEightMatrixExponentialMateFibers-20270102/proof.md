# Regular cographs need not be determined by their spectra, and almost all cographs have exponentially many simultaneous spectral mates

Blake Stone — January 2, 2027.

## Abstract

We give a 48-vertex pair of nonisomorphic connected regular cographs with the same Laplacian and adjacency spectra, disproving Theorem 6 and Corollary 2 of the author-hosted Allem–Chen–Tura manuscript *Regular cograph is determined by its spectrum* (May 2023), a claim repeated in the first version of Wang–Huang's cograph cospectrality article. The pair admits one explicit rational orthogonal similarity preserving the all-ones vector and the diagonal of degrees. This much stronger equivalence survives substitution into any cograph cotree. Combining the fixed witness with Wang–Huang's exact hierarchy-avoidance theorem, we construct a canonical projection from all cotrees onto those avoiding a particular fringe pattern. Every fiber is jointly equivalent by rational orthogonal similarity. Consequently, except for an exponentially small proportion of isomorphism classes, an n-vertex cograph has at least \(e^{cn}\) pairwise nonisomorphic cograph mates sharing the same simultaneous spectral equivalence class, for an absolute c>0. For connected cographs this includes all eight matrices surveyed by Manna–Mandal–Tura, simultaneously, and also every real weighted combination of adjacency, degree and all-ones matrices. The result is stronger than separate almost-sure non-determination for each individual spectrum; those earlier results are explicitly credited.

## 1. Statements and context

A cograph is a finite simple graph formed from single vertices by disjoint union \(\sqcup\) and join \(\vee\). A join adds all edges between the two vertex sets. We write \(A_G\) for adjacency, \(B_G=\operatorname{diag}(d_G)\) for the diagonal degree matrix, \(J=\mathbf1\mathbf1^T\), \(L_G=B_G-A_G\), and \(Q_G=B_G+A_G\). Distinguish \(B_G\) from the distance matrix \(D_G\).

Say graphs \(G,H\) of the same order are **jointly equivalent** if, after labeling their vertices, there exists a real orthogonal matrix \(U\) satisfying
\[
 U\mathbf1=\mathbf1,\qquad U^T A_G U=A_H,\qquad U^T B_G U=B_H.                 \tag{1}
\]
This is the all-ones-preserving orthogonal version of degree similarity as defined by Godsil–Sun [GS]; the three-matrix version is convenient for disconnected gadgets and their complements. The underlying simultaneous degree and adjacency equivalence is not a new definition. This relation is independent of labeling, transitive, and stronger than equality of all spectra of \(x A+y B+z J+tI\). It also preserves the entire simultaneous orthogonal orbit of these matrices, not merely separate eigenvalue multisets. A rational such \(U\) is even stronger. In particular every word or polynomial in \(A,B,J\) is carried by the same \(U\), as is any diagonal matrix obtained by evaluating a fixed function on the degree entries. Complementation preserves (1), since \(A_{\bar G}=J-I-A_G\) and \(B_{\bar G}=(n-1)I-B_G\).

**Theorem 1 (explicit counterexample).** There exist nonisomorphic 48-vertex connected 33-regular cographs \(G_*,H_*\) that are jointly equivalent by an explicitly described rational orthogonal matrix. In particular they have identical ordinary Laplacian and adjacency spectra. Their respective complements are disconnected 14-regular cographs, also jointly equivalent and nonisomorphic.

**Theorem 2 (joint equivalence is a module substitution invariant).** If \(G_0,H_0\) are jointly equivalent and used in place of the same leaf of a cotree context, their substituted graphs are jointly equivalent. If both gadgets are cographs with the same root operation in their canonical cotrees, replacing a complete fringe subtree by the other preserves the canonical cotree structure outside that subtree. In the connected case the same orthogonal matrix simultaneously conjugates all eight matrices
\[
 A,\quad L,\quad Q,\quad D,\quad \mathcal E,\quad S,\quad D^L,\quad D^Q,       \tag{2}
\]
where \(\mathcal E\) is eccentricity, \(S\) is Seidel, and \(D^L,D^Q\) are distance Laplacian and signless distance Laplacian. This holds also if the gadgets are replaced by their complements.

**Theorem 3 (typical exponential multiplicity of simultaneous spectral equivalence).** There exist absolute constants \(c,C,\delta>0\) such that, for all sufficiently large n, among uniformly chosen isomorphism classes of n-vertex cographs, and likewise among uniformly chosen connected classes, the proportion whose joint equivalence class contains fewer than \(e^{cn}\) pairwise nonisomorphic cographs is at most \(Ce^{-\delta n}\). The mates can all be chosen within the original connectivity class (connected or disconnected), and with rational matrices in (1). For connected classes the same mates simultaneously share the spectra of all eight matrices (2). In particular the exponential lower bound is on distinct unlabelled graphs, not labeled instances or arbitrary subsets of interchangeable cotree occurrences.

These theorems address and strengthen the direction of Open Problems 14.3 and 14.7 of the recent Manna–Mandal–Tura survey [MMT]. Wang–Huang [WH] already proved that almost all cographs have generalized adjacency-cospectral mates, and separately generalized signless-Laplacian-cospectral mates. The Omega Institute [OT] already proved the affirmative first sentence of OP14.7 about ordinary Laplacian-cospectral mates, with connected distance-Laplacian consequence. We do not claim those individual results as new. The new content is the explicit correction for regular cographs, a common degree-preserving orthogonal equivalence, and exponential typical fibers for that equivalence with exponentially small exceptional proportion.

## 2. The small regular obstruction

Take
\[
 A_0=4K_3,\qquad B_0=3C_4
\]
on 12 vertices each, where a coefficient means disjoint union of that number of copies. Both are 2-regular cographs: \(K_3\) is a join of three vertices and \(C_4=\overline K_2\vee\overline K_2\). They are nonisomorphic, for example by connected component counts. Let
\[
 P=(A_0\vee A_0)\sqcup(B_0\vee B_0),\qquad
 R=(A_0\vee B_0)\sqcup(A_0\vee B_0).                                    \tag{3}
\]
Both have 48 vertices and are 14-regular. Each has exactly two connected components of order 24. The complement of each individual component of P is a disjoint union of two copies of \(\bar A_0\), or two of \(\bar B_0\), respectively. The complement of each component of R is a disjoint union of one copy of each. Here \(\bar A_0,\bar B_0\) are connected, being complete joins of at least two nonempty graphs, and are nonisomorphic. Uniqueness of the decomposition of a graph into connected components shows no component of P is isomorphic to a component of R. Thus P and R are nonisomorphic.

The linear algebra is especially simple if both vertex sets are ordered into four labeled 12-blocks with internal graphs \(A_0,A_0,B_0,B_0\), respectively. In P the only cross-block edges form the complete bipartite links between blocks \((1,2)\) and \((3,4)\). In R they are \((1,3)\) and \((2,4)\). On the within-block sum-zero subspaces these two adjacency matrices act identically, because every off-diagonal block is either zero or the all-ones matrix. Each diagonal block preserves its own sum-zero subspace by regularity. On the four-dimensional block-constant space with the orthonormal basis \(e_i=\mathbf1_{V_i}/\sqrt{12}\), the quotient matrix for P is \(2I_4+12 M\), where M is the adjacency matrix of disjoint edges 12 and 34. The quotient for R is \(2I_4+12 M'\), the edges 13 and 24.

Let U act as the identity on all within-block sum-zero spaces, and swap \(e_2,e_3\) in the block-constant space, fixing \(e_1,e_4\). Equivalently, with the unnormalized vector \(v=\mathbf1_{V_2}-\mathbf1_{V_3}\), define the rational Householder matrix
\[
                        U=I-\frac{2vv^T}{v^Tv}=I-\frac{vv^T}{12}.       \tag{4}
\]
Then \(v^Tv=24\), \(v^T\mathbf1=0\), \(U^TU=I\), and \(U\mathbf1=\mathbf1\). Directly on the two invariant orthogonal summands,
\[
 U^T A_P U=A_R,\qquad U^T(14I)U=14I.
\]
Thus (1) holds with a single rational orthogonal matrix.

For independent exact verification the spectra can be written down. On \(\mathbf1^\perp\) in a block \(A_0\) the eigenvalues are \(2^{(3)},-1^{(8)}\); in a block \(B_0\) they are \(2^{(2)},0^{(6)},-2^{(3)}\). Indeed the triangle's eigenvalues are 2,-1,-1 and the square's are 2,0,0,-2; exactly one eigenvalue 2 is removed from each block for its constant direction. The block quotient contributes \(14^{(2)},-10^{(2)}\). Hence
\[
 \operatorname{Spec}(A_P)=\operatorname{Spec}(A_R)
 =\{14^{(2)},-10^{(2)},2^{(10)},-1^{(16)},0^{(12)},-2^{(6)}\}.             \tag{5}
\]
The multiplicities add to 48. Subtracting these eigenvalues from 14 gives the common Laplacian spectrum
\[
                 \{0^{(2)},12^{(10)},14^{(12)},15^{(16)},16^{(6)},24^{(2)}\}.
\]
Set \(G_*=\bar P,H_*=\bar R\). A complement of a disconnected graph with at least two components is connected, and these complements remain cographs. They are nonisomorphic because isomorphism commutes with complementation. Both have degree \(48-1-14=33\). Their common adjacency spectrum consists of \(33\) on constants and \(-1-\lambda\) on the 47-dimensional orthogonal complement, deleting one copy of 14 in (5). Explicitly this gives
\[
 \{33^{(1)},-15^{(1)},9^{(2)},-3^{(10)},0^{(16)},-1^{(12)},1^{(6)}\},
\]
and the common Laplacian spectrum is
\[
                 \{0^{(1)},48^{(1)},24^{(2)},36^{(10)},33^{(16)},34^{(12)},32^{(6)}\}.
\]
Equation (4) conjugates the complements as well. This proves Theorem 1. It is an exactly verified example, not a claim that 48 is the least possible order.

The same construction works for any two nonisomorphic regular cographs having the same order and degree, replacing \(A_0,B_0\) throughout (3). Thus the mechanism is structural, rather than an isolated numerical coincidence.

### Correction to the author-hosted regular determination manuscript

The actual manuscript [ACT], dated May 2023 and available from Guantao Chen's author page, is explicitly about all regular cographs, not merely balanced cotrees. Its printed p.10 Theorem 6 asserts the impossibility of distinct Laplacian-cospectral regular cographs, and printed p.12 Corollary 2 concludes spectral determination of every regular cograph. The connected pair above contradicts both statements. Wang–Huang's July 2025 preprint [WH], Remark 2, repeats the reported regular determination theorem. Their main spectral-mate theorems, however, do not rely on that assertion, and we do not challenge those main results. The current 2027 publisher abstract does not repeat the regular determination claim. We cite the exact author-hosted manuscript and versioned preprint, not claim that a later refereed proof of regular determination exists.

The proof of [ACT, Thm 6, printed p.11] tries to reduce both nonbalanced connected cotrees to a specially shaped root decomposition, then to use Lemma 8, whose hypotheses include a prescribed unequal-size partition. Neither regularity nor equal spectra forces such a decomposition for general regular cotrees. In (3) the connected complements have root join of two equal-sized nontrivial disconnected graphs; their subtrees exhibit distinct ways of assigning the same two internal 12-vertex shape types to the two 24-vertex blocks. The root quotient and all internal zero-sum spectra lose that assignment information. Regardless of the precise point of failure in the attempted classification, the explicit pair and computations above refute the stated general result. No assertion is made here that the balanced-cotree theorem of [ACT] fails or that its separate Theorem 7 about noncograph mates fails.

## 3. Simultaneous orbit preservation under substitution

For any two graphs satisfying (1), take an arbitrary external graph X and make each external vertex either adjacent to all gadget vertices or to none. This includes every cotree context, since for every leaf outside a fringe subtree its least common ancestor with any leaf of that subtree is independent of the latter leaf. In the order gadget then outside,
\[
 A=\begin{pmatrix}A_{G_0}&\mathbf1 a^T\\a\mathbf1^T&A_X\end{pmatrix},\qquad
 B=\begin{pmatrix}B_{G_0}+sI&0\\0&B_X+m\operatorname{diag}(a)\end{pmatrix},       \tag{6}
\]
where \(a\) is the zero-one column recording complete adjacency to the gadget, \(s=\mathbf1^Ta\), and \(m=|V(G_0)|\). The same expression holds with \(H_0\). Let \(\widetilde U=U\oplus I_X\). From \(U^T\mathbf1=\mathbf1\) and (1) one gets both simultaneous conjugations of (6) and \(\widetilde U\mathbf1=\mathbf1\). Replacing several disjoint gadgets gives the product of these orthogonal maps, or simply their direct sum with the outside identity. In particular rationality is preserved.

A canonical cotree has no unary nodes and its internal labels alternate between union and join along edges. If the two gadget root labels agree, replacing the descendant subtree at a vertex by another canonical cotree of the same leaf count changes neither the root label nor the alternation or degree conditions outside. There is no contraction or flattening of neighboring nodes. The new tree is itself canonical. This condition holds for P and R (both root union), and for \(\bar P,\bar R\) (both root join). Any fringe occurrence of the unordered unlabelled hierarchy underlying P can thus be replaced by the hierarchy of R with the root label chosen to agree with the occurrence, i.e. P by R or their complements as appropriate.

We spell out the simultaneous eight-matrix claim. For every connected cograph with at least two vertices, \(D=2(J-I)-A\) because the diameter is at most two. Define \(T=\operatorname{diag}(D\mathbf1)=2(n-1)I-B\). Then \(D^L=T-D,\ D^Q=T+D,\ S=J-I-2A\). Thus all of A,L,Q,D,S,\(D^L,D^Q\) are linear combinations of the matrices jointly conjugated by (1). For the eccentricity matrix we use its usual convention
\[
 \mathcal E_{ij}=D_{ij}\,{\bf1}_{\{D_{ij}=\min(e_i,e_j)\}},\qquad
 e_i=\max_j D_{ij}.
\]
Let \(P_1\) be the diagonal projection onto vertices of degree \(n-1\), and \(P_2=I-P_1\). These are the universal and nonuniversal vertices; their eccentricities are respectively one and two. Therefore
\[
 \mathcal E=P_1(J-I)P_1+P_1JP_2+P_2JP_1+2P_2(J-I-A)P_2.                    \tag{7}
\]
The formula includes complete graphs with \(P_2=0\). Since \(P_1\) is the spectral projector of B at \(n-1\), (1) carries \(P_1\) to the corresponding projector of the other graph. Consequently (7) is conjugated by the exact same U, as claimed. More generally this applies to any finite matrix expression built from \(A,B,J\) and spectral functions of B, and to their normalized Laplacians with the usual convention at zero degrees. The eccentricity, distance, and their Laplacians are stated only for connected graphs. All assertions concern single matrices of order n, no enlargement of the conjugated objects. This proves Theorem 2. The block argument is in the spirit of the degree-similar join and local-switching constructions of [GS, §6]; the claim here is not the first such preservation under graph operations, but its rational use with the explicit regular counterexample and all-eight spectral data.

## 4. Canonical avoidance and exponentially large fibers

We use the precise model of unordered rooted trees with n leaves and no vertices of outdegree one, called hierarchies. Let \(h_n\) count their isomorphism classes and \(H(x)=\sum_{n\ge1}h_n x^n\). For n>1 each such tree is the underlying hierarchy of exactly two canonical cograph cotrees, corresponding to the two choices of root label and thus to a connected cograph and its disconnected complement. There are exactly \(h_n\) connected classes and \(2h_n\) total classes. The uniform hierarchy model is exactly the unlabeled model used in Theorem 3, not the vertex-labeled random graph model.

The canonical cotrees of P and R in (3), with root union, have underlying hierarchies F and F', respectively. Both have exactly 48 leaves, and F and F' are nonisomorphic: their root operation is the same, and the hierarchy plus root operation determines the alternating internal labels and hence the graph isomorphism class. This is where the explicit regular witness enters the enumeration argument.

A fringe occurrence of F' in a hierarchy T is a vertex whose full descendant subtree is isomorphic to F'. Distinct occurrences are disjoint: if one root strictly precedes another along an ancestor path then its number of descendant leaves is strictly greater, because there are no unary internal nodes. Define the canonical map \(\mathcal C(T)\) by simultaneously replacing **every** fringe occurrence of F' by F. This is well-defined on unlabelled rooted-tree isomorphism classes. Indeed any tree isomorphism permutes the set of occurrences, the replacements are disjoint, and identical choices of replacement shape produce isomorphic output regardless of their ordering. No new F' occurrence is created. Strict descendants of a replaced root have fewer than 48 leaves, strict ancestors have more than 48 leaves, and all other subtrees are unchanged. At the replaced root itself the new shape is F, not F'. Thus \(\mathcal C(T)\) avoids F'. If T already avoids F' then \(\mathcal C(T)=T\), so \(\mathcal C\) maps onto the avoidance class and is idempotent.

If n>48, the original full root is not replaced. Fix its root label (union or join). Restore alternating labels before and after the replacement. Each occurrence is either the R gadget or its complement, according to the root label of that subtree, and the replacement is respectively P or its complement. By Theorem 2 this operation jointly preserves \(A,B,J\) via a rational orthogonal matrix. As the root label is unchanged, connectivity class is unchanged. Hence every preimage in a single fiber \(\mathcal C^{-1}(T_0)\) yields a graph jointly equivalent to the graph prescribed by \(T_0\) and the same root label. Any two such preimages are related by the product of one of these rational orthogonal similarities with the inverse of the other. Distinct preimages as unlabelled hierarchies correspond to pairwise nonisomorphic cographs. This proves that the size of a canonical-map fiber is a lower bound for the number of distinct graphs in the joint equivalence class. It avoids the potential automorphism overcount from choosing arbitrary subsets of occurrences.

For precision the enumeration input is the following exact result of Wang–Huang [WH, §3, Prop 7 and Theorem 10]. For the above hierarchies,
\[
 h_n\sim C_0 \rho^{-n}n^{-3/2},\qquad C_0>0,\quad 0<\rho<1.
\]
For a fixed hierarchy of m≥2 leaves, its avoidance generating function has radius of convergence strictly larger than \(\rho\). This applies to the particular F'. Let \(a_n\) be the number of hierarchies of n leaves avoiding F' and \(A(x)=\sum_{n\ge1}a_n x^n\). If R is any real number strictly between \(\rho\) and the radius of A, positivity of coefficients gives the exact bound \(a_n\le A(R)R^{-n}\). In particular for all sufficiently large n,
\[
 \frac{|\operatorname{Im}\mathcal C|}{h_n}
 =\frac{a_n}{h_n}
 \le \frac{2A(R)}{C_0}n^{3/2}(\rho/R)^n .                                \tag{8}
\]
We credit the hierarchy radius theorem entirely to [WH]; no marked pattern estimates are necessary for the exponential fiber conclusion.

Set \(\eta=\log(R/\rho)>0\), and \(c=\eta/3\). Partition the n-leaf hierarchies into the fibers of \(\mathcal C\). The number of hierarchies belonging to fibers of size less than \(e^{cn}\) is at most \(e^{cn}\) times the number of fibers, which is the number \(a_n\) of images. Consequently, dividing by \(h_n\) and using (8),
\[
 \begin{split}
 \mathbb P\{|\mathcal C^{-1}(\mathcal C(T_n))|<e^{cn}\}
 &\le e^{cn}\frac{a_n}{h_n}\\
 &\le \frac{2A(R)}{C_0}n^{3/2} e^{-(\eta-c)n}\\
 &\le C e^{-\delta n}                                                       \tag{9}
 \end{split}
\]
for all sufficiently large n, where for example \(\delta=\eta/3\) and C is a finite absolute constant. The same argument holds for either fixed choice of root label, because those choices do not change the hierarchy model or canonical-map fibers; hence it holds for connected classes, disconnected classes and all classes. For each remaining hierarchy the entire fiber supplies at least \(e^{cn}\) distinct jointly equivalent cographs within that connectivity class, and connected ones have all the spectra (2) equal by Theorem 2. This proves Theorem 3.

The use of a canonical avoidance projection is important: even when the original graph has many disjoint occurrences of a replaceable shape, counting all subsets of them as distinct mates is not justified in an unlabelled graph model. Instead (9) uses a global compression of the class and counts the full preimage of each canonical representative. It thereby gives the exponential bound without any assumption on automorphism groups or fringe-position distinguishability.

In fact a slight strengthening of (9) also follows: for any fixed \(c\) with \(0<c<\eta\), the failure proportion is at most \(C_\delta e^{-\delta n}\) for every \(\delta<\eta-c\), by absorbing the polynomial factor into the exponential. No claim of the best exponent is made.

## 5. References, exact prior distinctions and verification

[ACT] Luiz Emilio Allem, Guantao Chen and Fernando C. Tura, *Regular cograph is determined by its spectrum*, author-hosted May 2023 manuscript, actual full text https://math.gsu.edu/gchen/files/2023/Tura23May.pdf , linked from https://math.gsu.edu/gchen/research.html . In particular Thm 6 printed p.10 and proof p.11, Cor 2 printed p.12, and Thm 2 printed p.7. Our explicit counterexample refutes the all-regular determination assertion of that exact manuscript. No claim about a different unpublished or corrected version is required.

[WH] Wei Wang and Ximei Huang, *Almost all cographs have a cospectral mate*, arXiv:2507.16730v1 actual full version https://arxiv.org/html/2507.16730v1 , Remark 2, §2 and §3, Prop 7, Thm 10, eqs. (12),(13), Thms 14 and 17; published in Discrete Mathematics 350 (January 2027), 115347, DOI 10.1016/j.disc.2026.115347, actual publisher page https://www.sciencedirect.com/science/article/abs/pii/S0012365X26003717 . The classical hierarchy asymptotic and strict avoidance-radius theorem, and the cotree fringe replacement strategy for generalized adjacency and separately generalized Q cospectrality, are credited. The canonical avoidance-fiber argument and common orbit gadget are the new steps here. In particular the author-hosted ACT assertion being repeated in WH v1 is not an objection to WH's proven asymptotic results.

[MMT] Pallabi Manna, Santanu Mandal and Fernando C. Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, arXiv:2611.06981v1 (Nov 4, 2026), actual https://arxiv.org/html/2611.06981v1 , §14 OP14.3/14.7 and §7 eccentricity convention.

[OT] Omega Institute, *Laplacian-cospectral mates of unlabeled cographs*, https://www.trureturing.org/research/manna-mandal-tura-2026-cograph-laplacian-cospectrality/ and https://the-omega-institute.github.io/trureturing-mdbook/Problems/manna-mandal-tura-2026-cograph-laplacian-cospectrality.html . This already answers the ordinary-Laplacian first sentence of OP14.7 affirmatively and gives connected distance-Laplacian consequence via a seven-vertex gadget. Its primary stated scope is one spectrum (and the equivalent distance Laplacian), not common degree-preserving simultaneous orthogonal equivalence. We do not count its theorem twice.

[JN] C. R. Johnson and M. Newman, *A note on cospectral graphs*, J. Combin. Theory B 28 (1980), 96–103. Regular orthogonal equivalence is classical for generalized adjacency spectra. Our explicit U also preserves the degree diagonal and all further data described above, and its formula is proved directly without invoking [JN].

[GS] Chris Godsil and Wanting Sun, *Degree-Similar Graphs*, arXiv:2407.11328v1, actual full text https://arxiv.org/html/2407.11328v1 , published Electron. J. Combin. 32(4) (2025), P4.12, https://www.combinatorics.org/ojs/index.php/eljc/article/view/v32i4p12 . Their definition (1), Introduction, complement Lemma 4.4, and join/local-switching constructions in §6 are antecedents. Our joint equivalence adds preservation of constants explicitly and uses exact rational conjugacies in a specific cograph family; no claim of first general degree-similarity notion or first join-preservation lemma is made.

For the asymptotic analysis the underlying standard enumeration and radius facts are imported from [WH], which in turn credits Moon and analytic-combinatorial hierarchy enumeration. The new claim does not assert first use of the classical enumeration or of fringe substitution. The exponential lower bound follows from counting full fibers of the canonical all-occurrence replacement map.

Exact diagnostic supplied separately: rational matrix U and its action on adjacency for the two graphs and both complements verified entirely by integer arithmetic, including exact degree checks and the first 48 power sums of each adjacency spectrum (96 total). Earlier fixed-pattern mathematical core independently cold-audited by two workers; the strengthened canonical projection argument was suggested during the independent combinatorial audit. The final canonical proof was independently reconstructed by prior_0740 (24,376-byte pre-Godsil–Sun attribution version) and the Director (25,535-byte attribution-complete version); the earlier 25,642-byte mathematical core and supplemental uniform marker argument passed comb_0740, who supplied the stronger full-fiber counting step. All audits reported no mathematical gap. Fresh 03:20 UTC WRS 14,045 / AIRR 5,327 title/abstract records yielded no regular-cograph correction or simultaneous cograph mate result. Targeted exact current searches likewise found the named [ACT], [WH], [OT], and general degree-similarity antecedents but no exact exponential simultaneous result or regular counterexample. The Director's own complete canonical tree f62110bcabf13902b87582197a7f874c38663efc had zero Allem–Chen–Tura, Wang–Huang, regular-/cospectral-cograph matching paths. These are scoped searches and not a universal priority guarantee.