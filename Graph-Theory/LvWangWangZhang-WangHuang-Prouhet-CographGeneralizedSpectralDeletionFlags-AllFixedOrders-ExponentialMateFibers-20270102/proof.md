# Arbitrarily high spectral-deletion indistinguishability and exponentially many cograph mates

Blake Stone — January 2, 2027.

## Abstract

We prove that no fixed-depth generalized spectral vertex-deletion test can distinguish typical cographs. For every integer \(k\ge1\), there are explicit nonisomorphic connected regular cographs on \(12(k+1)2^k\) vertices with the same joint multiset of generalized adjacency spectra after deleting every subset of each ordered marked k-tuple. Thus they agree not only in every marginal spectral deletion deck through order k, but in the complete correlations among the nested spectral cards of k marks. By common clique padding, such pairs exist at every sufficiently large order n with \(k\ge\log_2 n-\log_2\log_2 n-O(1)\). For each fixed k, all but an exponentially small proportion of unlabelled cographs have exponentially many pairwise nonisomorphic cograph mates indistinguishable by this full joint spectral flag. The conclusion also holds separately in the connected and disconnected subclasses. The proof uses regular twin-block joins, Prouhet's elementary finite-difference moment identity in a square-zero marking algebra, exact coronal Schur complements under module substitution, and the Wang–Huang hierarchy avoidance theorem. This is a strengthening of ordinary generalized cospectrality and the classical spectral reconstruction problem, not a counterexample to reconstruction from the actual vertex-deleted graphs.

## 1. Exact statements and scope

For a finite graph G, put
\[
 \chi_G(z)=\det(zI-A_G),\qquad
 c_G(z)=\mathbf 1^T(zI-A_G)^{-1}\mathbf 1 .
\]
The second rational function is the coronal. For the empty graph use \(\chi=1,c=0\). Call \(\mathcal S(G)=(\chi_G,c_G)\) the generalized spectral record. It is exactly equivalent to the usual pair of adjacency characteristic polynomials of G and its complement. Indeed the rank-one determinant lemma gives
\[
 \chi_{\bar G}(z)=(-1)^{|V(G)|}\chi_G(-z-1)
                                           (1+c_G(-z-1)).          \tag{1}
\]
The polynomial \(\chi_G\) is nonzero, so the converse recovery of c is exact in the field of rational functions. The corresponding complement coronal is
\[
                 c_{\bar G}(z)=
                      \frac{-c_G(-z-1)}{1+c_G(-z-1)}.               \tag{2}
\]
These are identities of rational functions, so no division at a particular eigenvalue is needed. At infinity every finite graph coronal tends to zero, ensuring in particular that the denominators in (1)–(2) are not identically zero. For completeness, \(zI-A_{\bar G}=-( (-z-1)I-A_G)-J\); (1) follows from the determinant lemma and (2) from the rank-one inverse formula. These familiar identities are also part of the generalized spectral framework in [WH].

For an ordered injective mark tuple \(v=(v_1,\ldots,v_j)\) in G, record the function indexed by all subsets \(E\subseteq[j]\):
\[
 \mathcal F(G,v)=
   \left(\mathcal S(G-\{v_i:i\in E\})\right)_{E\subseteq[j]}.        \tag{3}
\]
The indices are retained, so this is one joint flag, not a list of independent marginal samples. Take the multiset of these functions over all ordered injective j-tuples. Two graphs of the same order are called k-flag equivalent if these multisets agree for every \(0\le j\le k\) (at \(j=0\) the record is just \(\mathcal S(G)\)). In particular their marginal multisets of spectra for every deletion size through k agree, with multiplicities. For \(k=1\) this strictly includes the requirement called hyper-cospectrality in Lv–Wang–Wang–Zhang [LWWZ]: equality of the original adjacency spectra and the multiset of vertex-deleted adjacency spectra. Here both adjacency and complement records of each card are matched, not only their individual marginal distributions. For larger k the flag also matches correlations across all sub-subsets of the same marks. This is a spectral deletion deck, not the deck of isomorphism types of the remaining graphs. There is no assertion of a single global vertex bijection matching all subsets simultaneously.

**Theorem A (explicit high-order indistinguishable pairs).** For each integer \(k\ge1\), there are explicit nonisomorphic connected regular cographs \(P_k,R_k\) of order
\[
                        n_k=12(k+1)2^k                              \tag{4}
\]
that are k-flag equivalent. Their undeleted adjacency, Laplacian, signless Laplacian, Seidel, distance, distance Laplacian, distance signless Laplacian, and both standard eccentricity spectra all agree. The assertion about deleted cards is the generalized adjacency flag, not an all-matrix deletion-deck claim. For every sufficiently large N, there are nonisomorphic connected cographs of exactly N vertices that are k-flag equivalent for some
\[
                      k\ge\log_2 N-\log_2\log_2 N-O(1).             \tag{5}
\]
The padded pairs proving (5) need not remain regular.

**Theorem B (module replacement).** Suppose H and H' have equal order and are k-flag equivalent. If H occurs as a module in any finite graph G (every outside vertex adjacent to all or none of H), replacing that module by H' with the same outside adjacencies preserves k-flag equivalence of the whole graph.

**Theorem C (typical exponential mate fibers).** For every fixed integer \(k\ge1\), there exist positive constants \(c_k,\delta_k\) such that all but a fraction \(O_k(e^{-\delta_k n})\) of uniformly sampled unlabelled n-vertex cographs have at least \(e^{c_k n}\) pairwise nonisomorphic cograph mates k-flag equivalent to the sampled graph. This holds separately under uniform connected and uniform disconnected unlabelled cographs of order n, with mates in the same corresponding subclass. The result is not a claim about the labelled uniform model or a bound uniform in growing k.

The classical spectral reconstruction problem is discussed explicitly by [LWWZ, LAA 729 (2026), pp.1–23], including known hyper-cospectral pairs and reconstructible special classes. Wang–Huang [WH] prove that almost all cographs have a generalized adjacency-cospectral mate and, separately, a generalized signless-cospectral mate. Our earlier connected regular 48-vertex pair and simultaneous eight-matrix typical mate result [P] also establish ordinary, undeleted spectral equivalence. They are explicitly credited. That pair is precisely the \(k=1\) instance of the block construction below; the new feature is the deletion-flag identity and its extension through every fixed number of marks, together with the resulting explicit size bound and typical mate fibers for those stronger records. The argument does not solve or contradict Ulam–Kelly reconstruction from the actual graph cards, nor does it claim that spectra or spectral flags reconstruct a general graph when sufficiently many marks are supplied.

## 2. Equal-size regular blocks and the exact join response

Use the two nonisomorphic regular cographs
\[
                       A=4K_3,\qquad B=3C_4 .
\]
Both have order \(b=12\) and degree \(d=2\); a cycle of length four is the complete bipartite graph \(K_{2,2}\) and is a cograph. Their adjacency spectra are
\[
 \operatorname{Spec}(A)=\{2^{[4]},(-1)^{[8]}\},\qquad
 \operatorname{Spec}(B)=\{2^{[3]},0^{[6]},(-2)^{[3]}\}.               \tag{6}
\]
These blocks and the elementary four-block regrouping were used in [P]. We need only their equal order and degree and distinct invisible spectra, not any cospectrality assumption on A and B.

Choose an integer \(r\ge2\). For each integer \(0\le t\le r\), let \(C_t\) be the complete join of r blocks, t of type A and r−t of type B. All have order rb, degree \(d+b(r-1)\), and are connected cographs. Write \(f_A^\perp=\chi_A/(z-d)\), \(f_B^\perp=\chi_B/(z-d)\); these are the characteristic polynomials on the respective sum-zero subspaces. On the r block-constant coordinates the quotient of the join has diagonal d and off-diagonal b, so
\[
 \begin{split}
 \chi_{C_t}(z)&=(f_A^\perp)^t(f_B^\perp)^{r-t}
                       (z-d-b(r-1))(z-d+b)^{r-1},\\
 c_{C_t}(z)&=\frac{rb}{z-d-b(r-1)}=:c_0(z).
 \end{split}                                                       \tag{7}
\]
In particular its coronal is independent of t. Also its multiplicity of eigenvalue \(-1\) is exactly \(8t\) by (6),(7), since the block-constant eigenvalues are \(d-b=-10\) and \(d+b(r-1)>0\). Hence different values of t give nonisomorphic connected components.

We need a stronger fact about deleting vertices from some of the blocks. For any graph H, introduce
\[
 \widetilde f_H(z)=\det(zI-A_H+J_H),\qquad
 \widetilde c_H(z)=\mathbf1^T(zI-A_H+J_H)^{-1}\mathbf1 .
\]
Again use \(\widetilde f=1,\widetilde c=0\) for an empty block after deletion. The join \(H_1\vee\cdots\vee H_r\) has adjacency matrix
\(\operatorname{diag}(A_{H_i}-J_{H_i})+J\).
By the determinant lemma and rank-one inverse formula,
\[
 \begin{split}
   \chi_{H_1\vee\cdots\vee H_r}
       &= \left(\prod_i\widetilde f_{H_i}\right)(1-\Sigma),\\
   c_{H_1\vee\cdots\vee H_r}&=\frac{\Sigma}{1-\Sigma},
      \qquad \Sigma=\sum_i\widetilde c_{H_i}.                         \tag{8}
 \end{split}
\]
The identities hold also if some or all blocks are empty, in the rational function field; \(1-\Sigma\) tends to one at infinity.

Every untouched block of either type has exactly the same shifted coronal
\[
                  \widetilde c_A=\widetilde c_B
                      =\frac b{z-d+b}=:w_0.
\]
For a deletion pattern D in \(C_t\), suppose some blocks \(i\) of type \(H_i\in\{A,B\}\) lose a nonempty subset \(D_i\) and all other blocks are untouched. Put
\(\Delta_i=\widetilde c_{H_i-D_i}-w_0\).
From (8) we obtain
\[
 \begin{split}
 \frac{\chi_{C_t-D}}{\chi_{C_t}}
   &=\left(\prod_{i:\,D_i\ne\varnothing}
                       \frac{\widetilde f_{H_i-D_i}}{\widetilde f_{H_i}}\right)
             \frac{1-rw_0-\sum_i\Delta_i}{1-rw_0},\\
 c_{C_t-D}-c_0
   &=\frac{rw_0+\sum_i\Delta_i}{1-rw_0-\sum_i\Delta_i}
                          -\frac{rw_0}{1-rw_0}.                     \tag{9}
 \end{split}
\]
Here the sums may range just over affected blocks; all quantities are rational functions with nonzero required denominators. Thus the normalized characteristic ratio and the additive change in coronal depend only on r and the list of types and precise vertex deletion subsets in the **affected** blocks, not on t or on the types of the other blocks. This holds jointly for any family of different deletion subsets drawn from the same marked vertices. It is the crucial reason to choose blocks of equal size and regular degree rather than merely arbitrary cospectral modules.

## 3. The finite-difference flag identity

Fix k and set \(r=k+1\). Let \(\mathbb K=\mathbb Q(z)\) and let \(\mathcal G\) be the abelian group
\[
        \mathcal G=(\mathbb K^\times\times\mathbb K)^{2^{[k]}}.
\]
A group element is a function of subsets \(E\subseteq[k]\), with pointwise multiplication in the first coordinate and pointwise addition in the second coordinate. The first coordinate represents a nonzero normalized characteristic ratio, the second an additive coronal change. Write \([g]\) for the group-algebra basis element of \(g\) in the commutative rational algebra \(\mathbb Q[\mathcal G]\); distinct group elements are distinct basis elements by definition, so equality of two nonnegative integer combinations there means exact equality of their multisets. We do not require this algebra to be an integral domain.

Use the ring
\[
       \mathcal R=\mathbb Q[\mathcal G][y_1,\ldots,y_k]/
                                               (y_1^2,\ldots,y_k^2).
\]
The ideal \(\mathfrak m=(y_1,\ldots,y_k)\) satisfies \(\mathfrak m^{k+1}=0\). For \(J\subseteq[k]\) write \(y_J=\prod_{i\in J}y_i\); this ring remembers which distinct marks have been placed, not just the count of marks.

For a given component \(C_t\), a partial mark assignment is an injection \(\phi:J\to V(C_t)\) for some subset \(J\subseteq[k]\). Define its normalized joint profile \(g_{t,\phi}\in\mathcal G\) by
\[
   g_{t,\phi}(E)=
        \left(\frac{\chi_{C_t-\phi(E\cap J)}}{\chi_{C_t}},
                 c_{C_t-\phi(E\cap J)}-c_0\right)
                      \quad(E\subseteq[k]).                          \tag{10}
\]
For the empty assignment this is the identity element. Introduce the component profile series
\[
                  F_t= \sum_{J\subseteq[k]}
                     y_J\!\!\sum_{\phi:J\hookrightarrow V(C_t)}
                                          [g_{t,\phi}]\in\mathcal R. \tag{11}
\]
We claim its coefficient of \(y_J\), for every J, can be represented as a polynomial in t of degree at most |J|, with coefficients in \(\mathbb Q[\mathcal G]\), evaluated for integers \(t=0,\ldots,r\).

To verify the claim, take any particular assignment and let a and b' be the numbers of affected A and B blocks (each contains at least one assigned mark). Then \(a+b'\le |J|\). Choose those blocks in \(\binom ta\binom{r-t}{b'}\) ways. Fix arbitrary orders of all A blocks, separately all B blocks, and fixed identifications of their vertex sets with their respective twelve-vertex graph types. Once the selected blocks are chosen, order them by those orders. The remaining possibilities consist of the finitely many injections of J into the selected copies of the two types, with the condition that each selected block is hit. This finite set depends only on \(a,b',J\), not t. For any such injection pattern, (9) shows that its complete normalized joint profile (10) is independent of t: for each E the affected-deletion blocks are among those selected, and their exact local subsets and types determine both coordinates. Therefore the total contribution is \(\binom ta\binom{r-t}{b'}\) times a fixed group-algebra element. Each binomial expression is a polynomial in t of degree at most \(a+b'\) using falling factorials, and for integer \(0\le t\le r\) it vanishes when too few matching-type blocks are available. Summing over a,b' proves the claim without any missing zero-availability cases.

The constant coefficient of \(F_t\) is one. In the commutative \(\mathbb Q\)-algebra \(\mathcal R\), its finite logarithm is
\[
                 \log F_t=\sum_{h=1}^k
                                 (-1)^{h+1}(F_t-1)^h/h.             \tag{12}
\]
The coefficient of \(y_J\) is again a polynomial in t of degree at most |J|: only products of coefficients indexed by disjoint nonempty mark subsets with union J contribute, and their degree bounds add to |J|. The log and exp series are finite because \(\mathfrak m\) is nilpotent. Their usual formal identities hold over any commutative \(\mathbb Q\)-algebra with such a nilpotent ideal, by specializing the formal power series identities; thus \(\exp(\sum \log F)=\prod F\) exactly here.

The elementary Prouhet finite-difference identity is
\[
             \sum_{t=0}^{r}(-1)^t\binom rt P(t)=0
                 \quad\text{for every polynomial of degree }<r.    \tag{13}
\]
It follows by applying the r-th forward difference at 0, since each forward difference reduces the degree by at least one. It holds for coefficients in any rational vector space. Because \(r=k+1\), apply it to every coefficient of (12). We obtain \(\sum_t(-1)^t\binom rt\log F_t=0\) in \(\mathcal R\). Exponentiating gives the exact identity
\[
               \prod_{t\ {\rm even}}F_t^{\binom rt}
                   =\prod_{t\ {\rm odd}}F_t^{\binom rt}.             \tag{14}
\]

Form the two disjoint-union cographs
\[
       X_k=\bigsqcup_{t\ {\rm even}}\binom rt C_t,\qquad
       Y_k=\bigsqcup_{t\ {\rm odd}}\binom rt C_t.                     \tag{15}
\]
Here the multiplicity notation means that many disjoint copies. Their numbers of components are both \(2^{r-1}=2^k\) by (13) at degree zero and the binomial sum. Their total counts of A blocks, \(\sum_t t\binom rt\) over each parity, agree by degree one (since \(k\ge1\)); their total B counts agree as well. Thus (7) and the disjoint-union rules show that their baseline \((\chi,c)\) records are identical.

For any union of components, its normalized profile for a given mark assignment is the product (in \(\mathcal G\)) of the components' normalized profiles: characteristic polynomials multiply and coronals add under disjoint union. Expanding the products of (11) in \(\mathcal R\) automatically discards any case assigning the same mark to two components, because \(y_i^2=0\). Every valid injection of a chosen J into the full union occurs exactly once as the tuple of its restrictions to the actual components; component copies are ordinary distinct vertex sets even if isomorphic. Consequently the coefficient of \(y_J\) in either side of (14) is exactly the multiset (in group-algebra form) of the normalized *whole union* profiles over all injections of J. Identity (14), together with equality of the baseline records, proves equality of the unnormalized spectral flags for every ordered tuple of at most k marks. In particular this is simultaneous over all deletions \(E\subseteq J\) in each one assignment, not merely equality of their separate marginal multiset. Relabel any chosen J by \([|J|]\) to obtain exactly the definition (3). This proves k-flag equivalence of \(X_k,Y_k\).

The two graphs in (15) are not isomorphic: all connected components have the same order rb, and their types \(C_t\) for different t are distinct by (7); the two parity supports are disjoint. Both graphs are regular of the same degree \(d+b(r-1)\). Their common order is \(rb2^{r-1}=12(k+1)2^k\). Taking complements
\[
                         P_k=\bar X_k,\qquad R_k=\bar Y_k
\]
gives nonisomorphic connected regular cographs: each union had at least two nonempty components, so its complement is connected. For any mark assignment and every subset E, complementation commutes with induced vertex deletion, and (1)–(2) convert the entire pair \((\chi,c)\) deterministically to the complementary pair from the same deletion size. Thus k-flag equivalence is preserved by complementation, proving it for \(P_k,R_k\).

Their common degree is strictly less than order minus one, since the component degree in \(X_k,Y_k\) is positive. Hence they are connected noncomplete regular cographs of diameter two, with all vertices of eccentricity two. Their undeleted Laplacian and signless Laplacian are affine functions of A; their Seidel, distance, distance Laplacian and distance signless Laplacian are affine combinations of A,I,J and the scalar degree or transmission. Since A commutes with J and the constant eigenspace contributes the same degree, their adjacency cospectrality and common regular degree give equality of each of these spectra. For either usual eccentricity convention the matrix is \(2(J-I-A)\), as all eccentricities are two. This proves the undeleted simultaneous assertion of Theorem A. The analogous all-eight undeleted inference for the 48-vertex case was already explicit in [P] and is credited; we do not extend it to all deleted cards without further hypotheses.

## 4. Module substitution and common padding

Let G decompose into a module H and outside induced graph R. For any inclusion/exclusion of marked vertices by E, the remaining adjacency matrix has the form
\[
 A_{G-E}=
  \begin{pmatrix}
       A_{H-E_H}&\mathbf1 a^T\\
       a\mathbf1^T&A_{R-E_R}
  \end{pmatrix},
\]
where \(a\) is the zero-one vector indicating which remaining outside vertices were adjacent to the entire module. It depends on the outside deletion only, not the module's internal choice. Set \(B=zI-A_{H-E_H}\) and \(C=zI-A_{R-E_R}\). Put \(c=\mathbf1^TB^{-1}\mathbf1\), \(b=a^TC^{-1}\mathbf1\), \(d=a^TC^{-1}a\), \(c_R=\mathbf1^TC^{-1}\mathbf1\). Empty blocks or empty outside are interpreted by size-zero matrix identities as before. The Schur complement gives
\[
 \begin{split}
     \chi_{G-E}&=\chi_{H-E_H}\det(C-c\,aa^T),\\
     c_{G-E}&=c_R+\frac{c(1+b)^2}{1-cd}.                             \tag{16}
 \end{split}
\]
The second equality follows by solving the two block equations \((zI-A_{G-E})(u,v)^T=(\mathbf1,\mathbf1)^T\): if \(t=\mathbf1^Tu\), then \(v=C^{-1}(\mathbf1+at)\) and \(t=c(1+a^Tv)=c(1+b+dt)\); the total sum is \(c_R+(1+b)t\). This derivation is valid as an identity over \(\mathbb Q(z)\), where \(1-cd\) tends to one at infinity and is not identically zero.

Thus the entire global generalized record after E is determined by the corresponding module record, the outside deletion and its fixed adjacencies. For a fixed ordered outside mark assignment and a fixed subset J of marks assigned inside, the tuple of global records for all E is obtained deterministically by applying (16) pointwise to the inside joint J-flag. If H is replaced by a k-flag equivalent H', its multiset of inside flag functions for those labels J agrees (after the trivial fixed relabelling from \([|J|]\)). Therefore the multiset of global joint flag functions agrees for that outside assignment and J. Sum over every J and every outside assignment. This exhausts the ordered injective assignments into either full graph exactly once, and proves their k-flag equivalence. This proves Theorem B. In particular equality also survives repeated replacements on disjoint modules, or sequential replacements wherever the relevant module condition holds. The proof does not require the ambient graph to be a cograph.

For any integer \(N\ge n_k\), join a common clique of size \(N-n_k\) (or do nothing if this size is zero) to both \(P_k,R_k\). The new graphs are connected cographs and remain k-flag equivalent by Theorem B. They remain nonisomorphic: their complements are respectively \(X_k,Y_k\) with the same number of isolated vertices appended. The connected components of \(X_k,Y_k\) in (15) are all nontrivial and distinguish the differing parity multisets, so the added isolates do not mask the discrepancy. Taking k as large as possible subject to \(12(k+1)2^k\le N\) gives (5). For example for large N, \(k=\lfloor\log_2 N-\log_2\log_2 N\rfloor-5\) is positive and satisfies that bound, since \(k+1\le\log_2 N\) and \(2^k\le N/(32\log_2 N)\). This completes Theorem A at arbitrary large order. No asymptotic assertion that this order-versus-depth construction is optimal is made.

## 5. Typical exponential mate fibers

We transfer the exact flag motifs to the random **unlabelled** cograph model, not a labelled model or a distribution over arbitrary graph strings. The canonical cotree representation counts cographs with n≥2 leaves: choose an unordered nonunary rooted hierarchy with n leaves and one root label (join or union), after which all internal labels alternate. The first choice determines the unlabelled shape, and the two root labels distinguish connected and disconnected cographs. Every full descendant subtree of the cotree is a module by the lowest-common-ancestor adjacency characterization. These are the standard combinatorial facts used by [WH] and [P].

Let A* and B* denote the underlying hierarchy shapes of the two connected motifs \(P_k,R_k\). They are distinct (the two graphs are nonisomorphic and both root labels are join) and have equal fixed leaf count \(n_k\). An occurrence of B* as a complete descendant subtree in any canonical cotree represents either \(R_k\) or its complement, according to the label of its root. Replacing this entire hierarchy by A* with the same root label substitutes \(P_k\) or its complement correspondingly. Both substitutions preserve k-flag equivalence by Theorem B and the complement identity. They produce a canonical cotree with the same size and ambient root label: the replacement root has the same label as before and hence keeps the alternation at the parent, and the substituted tree itself has no unary node. All outside module adjacencies are unchanged.

Perform this replacement at **every** occurrence of B* in a given unlabelled cotree. Such occurrences are disjoint because all have the same leaf count; no proper descendant subtree of one can have that count in a nonunary hierarchy. The operation cannot create a new B* occurrence: inside a replaced A* it does not occur (A* is a different shape with the same leaf count), and any proper ancestor of a replaced subtree has strictly greater leaf count than \(n_k\), unchanged by replacement. Subtrees outside all replacements are unchanged. Thus the resulting hierarchy avoids B*. This is a canonical map on unlabelled isomorphism classes, independent of the order of replacements; the replacement itself is simultaneous and invariant under automorphisms. It preserves the ambient root label, and every graph in its inverse fiber is k-flag equivalent to the image graph, hence to every other graph in that fiber. In particular different elements of an inverse fiber are different unlabelled graph isomorphism classes; no counting of labelings or automorphisms is needed. The same all-occurrence fiber idea for the ordinary undeleted spectra was used in [P]; applying it to the new flag-preserving motifs is the new conclusion here.

Let \(h_n\) be the number of unlabelled hierarchies with n leaves. Wang–Huang [WH, §3, Proposition 7, Theorem 10, Lemmas 11–12] give
\[
              h_n\asymp \rho^{-n} n^{-3/2}\quad (0<\rho<1)
\]
and the strict avoidance theorem for a fixed hierarchy: the ordinary generating function counting hierarchies with no complete descendant copy of that shape has radius strictly greater than \(\rho\). Choose a real \(R>\rho\) smaller than that radius for the forbidden shape B*. By nonnegative coefficients, the number \(a_n\) of B*-avoiders of size n is at most \(C_k R^{-n}\). This is the exact enumerative antecedent, established independently by the cited source for arbitrary fixed hierarchies; we do not claim a new avoidance theorem.

Every image of the canonical map lies in this avoidance class. Among its inverse fibers, the total number of original hierarchies in fibers of size less than \(e^{c n}\) is therefore at most \(e^{c n} a_n\). Divide by \(h_n\):
\[
 \Pr\{\text{canonical fiber has size}<e^{cn}\}
       \le C'_k n^{3/2}\exp\bigl((c-\log(R/\rho))n\bigr).           \tag{17}
\]
Choose \(c=\frac14\log(R/\rho)>0\); for large n the right side is \(O_k(e^{-\delta n})\) for \(\delta=\frac14\log(R/\rho)>0\), absorbing the polynomial factor. For either root label there are \(h_n\) cographs, and the same map and count act within it. Thus the bound applies separately in the uniform connected and uniform disconnected models, and also after their mixture. On a large fiber the sampled graph has that many nonisomorphic k-flag equivalent graphs (including itself, if counted in the fiber). Reducing c by any fixed factor for large n removes the sampled graph if “mate” is required to mean a distinct nonisomorphic graph. This establishes Theorem C.

No uniformity of \(\rho/R\) in k or claim for the uniform labelled cograph law is required. The explicit growing-k pair bound (5) and the fixed-k typical exponential result (17) are separate statements, and the latter is not assumed uniform as the motif grows.

## References and exact prior scope

[LWWZ] Weifang Lv, Wei Wang, Wei Wang and Hao Zhang, *The spectral reconstruction problem revisited*, Linear Algebra and its Applications 729 (2026), 1–23, DOI 10.1016/j.laa.2025.09.020, actual publisher https://www.sciencedirect.com/science/article/pii/S0024379525003933 . Their abstract defines hyper-cospectrality (ordinary spectrum plus vertex-deleted spectra) and the SRC property; known counterexamples and reconstructible families are treated. Our theorem concerns exact higher-order **joint generalized** spectral flags and exponential typical cograph fibers rather than a first hyper-cospectral pair.

[WH] Wei Wang and Ximei Huang, *Almost all cographs have a cospectral mate*, Discrete Mathematics 350 (January 2027), 115347, DOI 10.1016/j.disc.2026.115347, actual publisher https://www.sciencedirect.com/science/article/pii/S0012365X26003717 and full source arXiv:2507.16730v1, https://arxiv.org/html/2507.16730v1 . Section 3, Proposition 7, Theorem 10 and supporting fixed-pattern avoidance lemmas. The hierarchy enumeration, avoidance and ordinary generalized adjacency/signless cospectral conclusions are fully credited. The rank-one complement equivalence used here is classical Johnson–Newman generalized spectral theory.

[P] Blake Stone, *Regular cographs are not determined by their adjacency spectrum, and exponential simultaneous spectral mate fibers*, January 2, 2027, immutable manuscript at https://github.com/blakestone-x/math/blob/127e0efc45e0e7a0c034e787cded5ea4f8631090/Graph-Theory/AllemChenTura-WangHuang-MannaMandalTura-RegularCographSpectralDetermination-Negative-SimultaneousEightMatrixExponentialMateFibers-20270102/proof.md . Its equal-size regular blocks, 48-vertex regrouping, degree-similarity and canonical avoidance-map exponential fiber proof are explicit antecedents. The present paper uses those blocks but adds the Prouhet moment-matching construction and rank-one response identities for arbitrary ordered spectral deletion flags.

S. K. Stanić, *Some Notes on Spectra of Cographs*, Ars Combinatoria 100 (2011), actual source https://poincare.matf.bg.ac.rs/~zstanic/Papers/ac2.pdf . It treats polynomial reconstruction under spectral constraints, a different restricted reconstruction question. The present theorem does not concern reconstruction from the actual induced subgraphs on the remaining vertices.

The finite-difference Prouhet identity, determinant lemma, rank-one inverse identity, and nilpotent commutative marking algebra are elementary antecedents. The scope is the joint spectral-flag construction and preserved module replacement at arbitrary finite mark depth, together with explicit size and typical exponential consequences. No claim of original generalized cospectrality, first graph spectral reconstruction counterexample, or an actual graph-deck counterexample is made.

**Verification receipt, January 2, 2027.** The director and two independent mathematical reviewers cold-reconstructed the complete 29,915-byte proof, including the regular shifted join and normalized response identities, polynomial count of affected blocks, square-zero joint mark assignments, nilpotent logarithms and Prouhet finite differences, component nonisomorphism and complement conversion, arbitrary module Schur response, common padding, and canonical avoidance-fiber bound under the exact cited WH antecedent. All found no mathematical gap. The standalone exact BigInt regression `CographGeneralizedSpectralDeletionFlags-ExactProfileEvaluationCheck-20270102.js` (3,465 bytes) evaluates the normalized joint response profile over the rationals at z=1009 and 1013, and compares exact multiplicities and ordered injection totals at k=1,2,3,4 (motif orders 48,144,384,960). PASS at both values, with respectively 3,18,161,1830 evaluated states across mark subsets. This is an exact finite evaluation check, not a claim that symbolic rational-function identity follows from two evaluations; the algebraic proof establishes that identity. Fresh live WRS 14,045 and AIRR 5,340 complete title/abstract cross-query for cograph spectral deletion, hypercospectral, spectral-deck and vertex-deletion spectral aliases found no matching record. Current direct Lv–Wang–Wang–Zhang single-deletion hypercospectrality, WH generalized ordinary cospectra, and Stanić's restricted reconstruction theorem were checked and credited. Root's own broad canonical spectral deletion/hypercospectral path gate was clear. These checks support the stated narrow scope, not exhaustive priority or external peer review.
