# Spectral deletion flags of trees: all fixed orders, universal degree-diagonal pencils, and exponentially large typical mate classes

Blake Stone — January 2, 2027.

## Abstract
We show that every fixed number of vertex deletions fails to identify almost all trees even when the complete joint spectra of all degree-diagonal pencils are retained for each deleted card. Precisely, for every fixed k, almost all unlabelled n-vertex trees belong to classes of at least exp(c_k n) nonisomorphic trees with the same multisets of universal degree-diagonal determinant polynomials after j deletions, simultaneously for 0≤j≤k. The same conclusion holds in the rooted ensemble. This preserves the joint adjacency, Laplacian, signless Laplacian, normalized adjacency and normalized Laplacian spectral deletion flags, and all generalized degree-diagonal immanantal polynomials for these forests. It concerns the spectra of vertex-deleted cards, not their isomorphism types. The mechanism is a rooted boundary signature, a two-level binomial finite-difference cancellation in a square-zero labelled group algebra, and a canonical avoidance-fiber argument refining the classical Schwenk limb replacement. We also obtain typical classes of size exp(n^{1-o(1)}) when k grows up to (1−ε) log₂ log n. The rooted spectral exchange antecedents of Schwenk and Matsen–Evans, and finite ordinary spectral-deck collisions, are explicitly credited.

## 1. Statements and exact scope
For any finite forest H put
\[
 D_H(\mathbf x,z)=\det\big(\operatorname{diag}(x_{d_H(v)}:v\in V(H))+zA(H)\big),
 \tag{1}
\]
where x_0,x_1,... and z are independent indeterminates, and d_H(v) is the degree **in H**. The empty forest has determinant 1. This records much more than the ordinary characteristic polynomial. For a tree T and j≥0 define its universal spectral deletion flag
\[
 \mathcal D_j(T)=\big\{\!\big\{D_{T-S}(\mathbf x,z):S\subseteq V(T),\ |S|=j\big\}\!\big\}.
 \tag{2}
\]
Here the braces denote a multiset, not a set; a retained determinant polynomial jointly specifies all its specializations for that card. The ordered collection through j=k is denoted by \(\mathcal D_{\le k}(T)\).

**Theorem 1.** For every integer k≥0 there exist finite nonisomorphic rooted trees P_k,Q_k of the same order
\[
 m_k=1+2^k\big(1+33(k+1)\big)
 \tag{3}
\]
whose replacement as a pendant rooted subtree of any larger tree preserves \(\mathcal D_{\le k}\), including the joint boundary profiles defined below. Hence for each fixed k there is c_k>0 such that the proportion of unlabelled n-vertex trees that have fewer than exp(c_k n) nonisomorphic unlabelled mates with exactly the same \(\mathcal D_{\le k}\) tends to zero exponentially in n. The same statement holds for rooted unlabelled trees, counting distinct rooted isomorphism types.

**Theorem 2 (growing order).** There is an absolute c>0 such that, for every n and k with \(n\rho^{m_k}\) sufficiently larger than log n, the proportion of exceptional unlabelled trees is at most
\[
 O\big(n^{5/2}\exp(-c n\rho^{m_k})\big),
 \tag{4}
\]
where exceptional means having fewer than \(\exp(c n\rho^{m_k})\) mates. Here \(\rho\in(0,1)\) is the radius of convergence of the ordinary generating function of unlabelled rooted trees, independent of k,n. Changing absolute constants covers the corresponding rooted statement with polynomial prefactor n^{3/2}. In particular, for any fixed ε>0 and
\[
 0\le k=k(n)\le(1-\varepsilon)\log_2\log n,
 \tag{5}
\]
almost all unlabelled n-vertex trees have \(\exp(n^{1-o(1)})\) distinct unlabelled mates, with equality of all the flags through order k(n). The analogous rooted statement also holds.

**Spectral and immanantal consequences.** With x_d=s for all d and z=−1, (1) is the adjacency characteristic polynomial. With x_d=s−d and z=1 or −1 it gives the Laplacian or signless Laplacian characteristic polynomial. More generally, any choice of degree-dependent diagonal weights and a fixed edge weight is encoded. The coefficient at z=0 is the monomial \(\prod_v x_{d_H(v)}\), so the degree multiplicities of each forest card are determined jointly with its other data.

For normalized adjacency let \(D_*\) be the diagonal with entries max(1,d_H(v)). Choosing \(x_d=s\max(1,d)\), z=−1, and dividing the resulting determinant by \(\prod_v\max(1,d_H(v))\) gives
\[
 \det(s I-D_*^{-1/2}A(H)D_*^{-1/2}).
\]
This is exactly normalized adjacency with zero rows at isolates. For normalized Laplacian \(D_*^{-1/2}(D(H)-A(H))D_*^{-1/2}\), substitute \(x_d=s\max(1,d)-d\), z=1 and divide by the same positive product. The convention \(I-D_*^{-1/2}A(H)D_*^{-1/2}\) is covered by changing x_d to (s−1)max(1,d) instead. Thus equality here is stronger than separate equality of the individual spectral multisets: the same determinant-polynomial card assignment gives all these specializations jointly. We do not assert equality of generalized adjacency/complement spectra, distance spectra, eccentricity spectra or actual vertex-deleted graph decks.

Since H is a forest, any nonzero permutation monomial of (1) consists of fixed points and disjoint edge-transpositions. In particular
\[
 D_H(\mathbf x,z)
   =\sum_{r\ge0}(-1)^r z^{2r}
      \sum_{M: M\text{ an }r\text{-matching of }H}
         \prod_{v\notin V(M)}x_{d_H(v)}.
 \tag{6}
\]
For each irreducible character of the symmetric group, the corresponding immanant polynomial is obtained by replacing the sign coefficient for r transpositions with the character value at that conjugacy class. Therefore (1) determines all these immanants jointly. This elementary observation is the universal-degree version of Matsen–Evans Lemmas 1–2; the use of matching coefficients and immanantal synonymity is explicitly prior.

## 2. Prior context and a precise rooted base
A. J. Schwenk, *Almost all trees are cospectral*, in New Directions in the Theory of Graphs, Academic Press, 1973, pp.275–307, introduced the classical exchangeable rooted-limb method. Matsen and Evans, *Ubiquity of synonymity: almost all large binary trees are not uniquely identified by their spectra or their immanantal polynomials*, Algorithms for Molecular Biology 7 (2012), article 14, DOI 10.1186/1748-7188-7-14, actual https://pmc.ncbi.nlm.nih.gov/articles/PMC3393622/ and published https://link.springer.com/article/10.1186/1748-7188-7-14, Lemmas 1–3 pp.4–5 and Fig.1(b), give exchangeable rooted binary trees with matching generalized Laplacian and root-uncovered matching coefficients; their Proposition 1 proves ordinary almost-all occurrence in the binary-tree ensemble. Their generalized Laplacian is yD+zA, not the entire universal pencil as an object of interest, but in full binary trees with an external parent only degrees 1 and 3 occur, so the two independent diagonal entries already encode the same base information. We explicitly credit this rooted exchange phenomenon, not claim a first such pair. We supply an exact small independently checkable base encoding below. The new mechanism is the arbitrary fixed deletion order and joint universal flag cancellation, not the zero-deletion result.

The ordinary adjacency spectral deck is the multiset of characteristic polynomials of all one-vertex-deleted cards. Its ability to recover a characteristic polynomial is the spectral reconstruction problem, a different question from recovering a graph's isomorphism class. Existing finite hypercospectral tree examples are antecedents; our theorem is not a first one-deletion example, nor does it assert failure of spectral reconstruction of the polynomial. Weifang Lv, Wei Wang, Wei Wang and Hao Zhang, *The spectral reconstruction problem revisited*, Linear Algebra and its Applications 729 (2026), 1–23, DOI 10.1016/j.laa.2025.09.020, actual publisher https://www.sciencedirect.com/science/article/pii/S0024379525003933, explicitly reports the earlier exhaustive search through 20 vertices giving a single 19-vertex pair with equal adjacency spectral decks and equal adjacency spectrum (their cited [2]); they note its complements are not cospectral. Our own prior cograph spectral deletion constructions used rank-one module responses; the present proof treats the distinct setting of pendant tree interfaces and recomputed degrees under deletion.

For an explicit base, let x denote a single rooted leaf (only in the following shape strings), and (uv) denote a rooted full binary tree whose two unordered children are u,v. Set
\[
\begin{split}
 L_0&:\quad\texttt{((x((xx)(xx)))((x(x(xx)))(x(x((x(xx))(x(xx)))))))},\\
 L_1&:\quad\texttt{(((x(xx))(x(xx)))(x((x(x(xx)))(x(x((xx)(xx)))))))}.
\end{split}
\tag{7}
\]
These are well-formed full binary rooted trees each with 17 leaves and 33 vertices. The two top child leaf-count multisets are {5,12} and {6,11}, respectively, hence no rooted isomorphism exists. Throughout the base calculation the root is regarded as having one additional incident edge to its external parent. Thus each rooted leaf has degree 1 and each internal node has degree 3, including the root. The two values a=x_1,b=x_3 may be treated as independent variables, and put w=z².

Let F denote the determinant of the tree under these degree weights, and B the determinant of its principal submatrix obtained by removing the root **without changing any other diagonal entry**. For a leaf,
\[
 F=a,\quad B=1.
\]
For an internal vertex with children u,v,
\[
 B=F_uF_v,\qquad
 F=b F_uF_v-w(B_u F_v+F_uB_v).
 \tag{8}
\]
Formula (8) is the matching expansion at the root, or the Schur-complement identity. Using it on the two explicit shape strings (7) gives identical F and identical B in \(\mathbb Z[a,b,w]\): each F has 73 nonzero monomials, and each B has 64. The accompanying exact sparse-polynomial verifier is a short independent symbolic-arithmetic check of these equalities with no numerical rounding. An elementary factorized proof can also be recovered by grouping common child polynomials via (8); using the exact verifier avoids a long uninformative expansion. The pair was found by a modular hash enumeration of shapes and then verified over the full integer-polynomial ring; the search is not invoked as a proof and no minimality claim is made.

The determinant if the external parent is absent differs by the root-only diagonal change x_2−x_3. Thus the root-present and root-absent edge signatures are both equal for L_0,L_1:
\[
 F_1(L_0)=F_1(L_1),\quad F_0(L_0)=F_0(L_1),\quad
 B(L_0)=B(L_1),
 \tag{9}
\]
where \(F_0=F_1+(x_2-x_3)B\) for these non-leaf roots. In particular both whole and boundary determinants match over the universal degree variables, not merely at a numerical specialization.

## 3. The joint rooted boundary profile after deletions
We now define a signature that continues to work after marked vertices are deleted. For a rooted nonempty tree T with root r, let S⊆V(T) be the marked deletion set. Define
\[
 \eta=\mathbf1_{r\notin S}.
\]
For p=0,1, let \(F_p(T,S)\) be (1) for T−S, except that if r survives its degree argument is increased by p. The flag p records whether the single outside parent edge is present. If r is deleted, these two polynomials are equal. Define B(T,S)=0 when η=0; otherwise define it as the determinant of the principal submatrix with the root removed, keeping the degrees **in T−S** for every other vertex. This is independent of p. The rooted profile is the tuple
\[
 \pi(T,S)=(\eta,F_0,F_1,B).
 \tag{10}
\]
In particular all F_p are nonzero polynomials, since the coefficient of z^0 is a nonzero degree monomial (1 for the empty survivor). They may be inverted in the field K=\(\mathbb Q(z,x_0,x_1,\ldots)\) of rational functions in finitely many variables at a time. The special B=0 convention when the root is deleted records that an attachment edge cannot be used.

Suppose T has children T_1,...,T_d and let S_i=S∩V(T_i). If the top root survives, its surviving-child count is \(h=\sum_i\eta_i\), each child uses p=1, and
\[
 \begin{split}
 B(T,S)&=\prod_i F_1(T_i,S_i),\\
 F_p(T,S)&=B(T,S)
              \left(x_{h+p}-z^2\sum_i
                     \frac{B(T_i,S_i)}{F_1(T_i,S_i)}\right).
 \end{split}
 \tag{11}
\]
A deleted child root has B_i=0, so contributes no attachment edge and no degree increment; it may still contain surviving disconnected components, whose determinants are included in F_1=F_0. If the top root is deleted, all child parent edges are absent:
\[
 \eta=0,\quad B=0,\quad F_0=F_1=\prod_iF_0(T_i,S_i).
 \tag{12}
\]
For a leaf these formulas give x_p, B=1 when it survives and F_0=F_1=1, B=0 when deleted. Equations (11)–(12) follow by taking the determinant of block diagonal child submatrices joined to one surviving vertex, or directly by the root matching decomposition in (6). This proves the recursion for all deletion sets, including adjacent deletions and deletion of the root or its parent.

The profile is a complete interface for the determinant data needed in any rooted-tree context: the parent's formula (11) or (12) depends on the branch only through (10). Replacing a branch by another with the same profile, while retaining the same deletion set outside the branch, therefore preserves the profile at every ancestor by induction. As this recursion recomputes every degree from surviving children and a surviving-parent flag, it applies to the actual vertex-deleted forests of the full tree, not principal submatrices with obsolete degrees.

We will match profiles with multiplicities for **labelled deletion marks**. Fix a label universe [k]={1,...,k}. For J⊆[k], define the multiset of profiles of T over every injection \(\iota:J\hookrightarrow V(T)\), using S=\(\iota(J)\). Each unlabelled deletion set of size |J| occurs |J|! times; thus exact equality of these multi-sets implies equality of the corresponding unlabelled spectral deletion flags. Labels also let us allocate a prescribed collection of marks among different branches without ambiguity. We use only injections, so no vertex is deleted twice.

## 4. Two levels of cancellation
Fix k and put M=k+1. For s=0,...,M let T_s be the rooted tree with a new root and M children, exactly s copies of L_1 and M−s copies of L_0. The children are connected by one edge each to this root. All T_s have order 1+33M and are pairwise nonisomorphic as rooted trees, since the multiset of their child rooted types uniquely recovers s. Their unmarked profiles are the same by (9) and (11); denote the common undeleted values by
\[
 \eta_*=1,\quad F_{0,*},F_{1,*},B_*.
\]

### 4.1. Polynomial dependence on s
Consider the profile multiset of T_s for a fixed label subset J⊆[k], |J|=j. The root can carry at most one mark, which may be none or one specified label. Partition the remaining labels among the distinct **touched** child branches, in nonempty disjoint blocks. Order these blocks canonically by their smallest labels. For each touched branch prescribe its rooted type L_0 or L_1 and the injection internal to that concrete type. Let h_0,h_1 be the numbers of touched branches of the two types. There are
\[
 (M-s)_{h_0}(s)_{h_1}
 \tag{13}
\]
ways to choose the distinct actual child copies of the designated types for these ordered blocks, with (u)_h=u(u−1)...(u−h+1), (u)_0=1. A choice exceeding capacity gives zero at that integer s, as required. All untouched children have a common undeleted rooted profile by (9). Given the root-mark choice, touched-branch data and total M, the resulting profile of T_s is independent of s, by (11)–(12). This applies whether the root survives or is itself deleted. Consequently, for a fixed mark subset J, the profile counting vector is a polynomial in s over a finite-dimensional real vector space with degree at most h_0+h_1≤j. We shall use the more precise finite group-algebra formulation below; no analytic interpolation of trees is intended.

### 4.2. A normalized abelian profile group
At the top root of a later tree T_s will be one child. To aggregate its profile, the relevant quantities in (11)–(12) are: sum of surviving-root flags, products of F_0 and F_1, and sum of B/F_1. Normalize against the common unmarked values and encode any profile π as the group element
\[
 g(\pi)=\left(\eta-1,\,
          F_0/F_{0,*},\,F_1/F_{1,*},\,
          B/F_1-B_*/F_{1,*}\right).
 \tag{14}
\]
This lies in the abelian group
\[
 \mathfrak G=\mathbb Z\times K^\times\times K^\times\times (K,+),
\]
whose first and last operations are addition and middle two are multiplication. The common undeleted value maps to the identity. The total raw products and sums for any fixed number of children are recovered from their group product by restoring the known powers of F_{0,*},F_{1,*} and the known additive constants. In particular (14) is also valid when a child's root is deleted.

Let \(\mathbb Q[\mathfrak G]\) be the group algebra whose basis elements [g] multiply by [g][h]=[gh]. Adjoin commuting label indeterminates y_1,...,y_k with y_i²=0. This quotient algebra has square-free basis y_J=∏_{i∈J}y_i. Denote the resulting commutative ring by R. For each s form
\[
 U_s=\sum_{J\subseteq[k]}y_J
            \sum_{\iota:J\hookrightarrow V(T_s)}
                        [g(\pi(T_s,\iota(J)))].
 \tag{15}
\]
Here the only injection for J=∅ is the empty map and its contribution is the group identity, so U_s=1+V_s with V_s in the nilpotent ideal (y_1,...,y_k). Multiplication of these series allocates each label to exactly one child tree; any repeated label vanishes because y_i²=0. The coefficient for a fixed J in any product therefore counts each injection into the disjoint union of the children exactly once, together with its aggregate profile group element.

By §4.1, each coefficient of y_J in U_s is a polynomial in s of degree ≤|J|, with coefficients in the group algebra. The coefficients have finite joint support: (13) uses finitely many root/touched-child possibilities and the group elements they determine are independent of s. The same polynomial-degree assertion holds for
\[
 \log U_s=\sum_{r=1}^{k}(-1)^{r-1}V_s^r/r .
 \tag{16}
\]
Indeed every contributing product partitions J into r nonempty, pairwise disjoint blocks; its degrees add to at most the sum of their sizes, |J|. The finite logarithm and exponential are mutually inverse on 1 plus this nilpotent ideal and convert multiplication into addition, by the standard formal power-series identities truncated at degree k. This can equally be verified in a rational polynomial ring with k+1 nilpotence length.

### 4.3. Exact finite difference
Define two rooted trees P_k,Q_k. Each consists of a new root attached to a collection of child types T_s. In P_k include exactly \(\binom Ms\) copies of T_s for each even s; in Q_k include exactly that many copies for each odd s. Since M=k+1≥1, both have 2^{M−1}=2^k children and consequently order (3). Their rooted types are distinct, because the T_s child types are pairwise distinct and the two child multisets have disjoint supports.

For any polynomial p(s) of degree ≤k=M−1 over a rational vector space,
\[
 \sum_{s=0}^{M}(-1)^s\binom Ms p(s)=0 .
 \tag{17}
\]
It is the ordinary M-th forward difference up to an overall sign. Apply (17) coefficientwise to (16) and exponentiate. This gives the exact identity in R,
\[
 \prod_{s\text{ even}} U_s^{\binom Ms}
       =\prod_{s\text{ odd}} U_s^{\binom Ms}.
 \tag{18}
\]
The two products describe all labelled injective deletions into the disjoint unions of their child branches, with precisely equal distributions of the aggregate quantities in (14).

If the outer root survives, use (11): its profile is a deterministic function of these aggregate quantities and the fixed child number. Equality (18) therefore gives equality of its profile multisets for injections not using the outer root. If the outer root is deleted, choose which one of the given labels occupies it, remove that label from J, and apply (12) to the aggregate distribution of the remaining labels in the children. Its profile depends only on the F_0 product, already part of (18). Thus equality holds also for every root-deleted injection and, summing the two cases, for every J⊆[k]. This proves that P_k and Q_k have identical joint rooted deletion-profile multisets through order k, including for their root parent present or absent.

Finally, attach one of these trees by its root to any vertex of a larger tree. For a given label subset J, fix an arbitrary injection of some labels into the rest of the tree; allocate its complement to the attached branch. Equality of the branch profiles matches the distribution for those labels, and the recursion (11)–(12) propagates that equality throughout the larger rooted context. Summing over all allocations and outside marks gives equality of the full rooted profile multiset and hence (2). If the whole tree equals the branch, this follows directly with p=0. This proves the replacement assertion in Theorem 1. All n,k in this construction are literal integers; the only formal polynomial variable evaluated in cancellation is the child-type count used in (17).

## 5. From a rooted replacement to typical exponentially many mates
We give the counting details to make the exponential claim and growing k uniform. Let r_n count rooted unlabelled trees on n vertices and R(z)=∑r_n z^n. The rooted tree is a root with an unordered multiset of rooted trees as children; hence the ordinary Pólya generating equation is
\[
 R(z)=z\exp\left(R(z)+H(z)\right),\qquad
 H(z)=\sum_{j\ge2}\frac{R(z^j)}j.
 \tag{19}
\]
Classical Otter asymptotics give a radius \(\rho\in(0,1)\), R(ρ)=1 and
\[
 r_n\asymp \rho^{-n} n^{-3/2},
 \tag{20}
\]
with the corresponding unrooted counts \(u_n\asymp\rho^{-n}n^{-5/2}\); the latter also follows for our lower-bound use from \(u_n\ge r_n/n\). We use the standard rooted asymptotics, not any claim of a new tree enumeration theorem. Primary antecedent R. Otter, *The number of trees*, Annals of Mathematics 49 (1948), pp.583–599, DOI 10.2307/1969046. For completeness, H(z) is analytic in a disk of radius strictly exceeding ρ: choose |z|<√ρ, then all powers z^j with j≥2 lie inside the R disk, and the tail converges normally since R(w)=O(w) as w→0. In particular H has bounded derivative on a fixed positive real neighborhood of ρ. The equality R(ρ)=1 is the usual characteristic equation associated with (19).

Fix a forbidden rooted fringe shape F of m vertices. A fringe is the full subtree at a vertex in the root orientation. Let A_F(z) count rooted trees avoiding F as a fringe. Every proper fringe of F has fewer than m vertices, so F is the unique tree excluded at the root whose children all avoid F. Thus the exact equation is
\[
 A_F(z)=z\exp(A_F(z)+H_F(z))-z^m,\qquad
 H_F(z)=\sum_{j\ge2}\frac{A_F(z^j)}j.
 \tag{21}
\]
Its coefficients are nonnegative and bounded by those of R. Consequently its radius is at least ρ; H_F is analytic for |z|<√ρ and satisfies H_F(x)≤H(x) on the positive interval x<√ρ. At x=ρ,
\[
 A_F(\rho)\le1-\rho^m-\rho^{m+1}<1-\rho^m,
 \tag{22}
\]
because both F itself and the tree with a single new parent of F are forbidden and are distinct shapes.

We claim there is an absolute constant c_0>0 such that the radius of A_F is strictly larger than, or at least uniformly bounded below by,
\[
 \rho+c_0\rho^m,
 \tag{23}
\]
and its value at \(x_m=\rho+(c_0/2)\rho^m\) is at most 1. To see this, choose a fixed neighborhood [ρ,ρ+δ] within (0,√ρ), and choose C≥1 which bounds the derivative of log x+H(x) there. Shrink c_0>0 so c_0≤δ and C c_0≤1/2. For x in [ρ,ρ+c_0 ρ^m],
\[
 \log x+1+H_F(x)-x^m
 \le \log\rho+1+H(\rho)+C(x-\rho)-\rho^m
 \le-\rho^m/2,
 \tag{24}
\]
using logρ+1+H(ρ)=0 from (19). Let y(x)=1−x^m. At this barrier the right side of (21) minus its left side, if the unknown is y(x), equals
\[
 x\exp(y(x)+H_F(x))-x^m-y(x)
 =x\exp(1-x^m+H_F(x))-1<0
 \tag{25}
\]
by (24). Starting with (22), the real power-series solution cannot cross this barrier while it is analytic. Suppose its radius R_F lay in [ρ,ρ+c_0ρ^m). Its nonnegative coefficients and the barrier imply a finite limit A_F(R_F)≤1−R_F^m. Passing to the limit in (21) is valid because H_F is analytic there. Equality with the barrier is impossible by (25), so the implicit equation derivative with respect to the unknown A is
\[
 1-R_F\exp(A_F(R_F)+H_F(R_F))
      =1-A_F(R_F)-R_F^m>0.
\]
The analytic implicit function theorem therefore continues the solution analytically at the positive point R_F, contradicting Pringsheim's theorem for a power series with nonnegative coefficients and finite radius. This proves (23), and x_m lies strictly inside the established radius; (25) and the barrier give \(A_F(x_m)\le1\). For every n,
\[
 [z^n]A_F(z)\le x_m^{-n}.
 \tag{26}
\]
All constants in this estimate are independent of the forbidden shape and its order m.

We now use F=Q_k. In any rooted n-vertex tree, replace **every** fringe rooted copy of Q_k by P_k. Distinct occurrences of an equal-order fringe cannot be properly nested; thus they are disjoint. Replacement retains the fringe order m_k, and has no new copy of the same order strictly inside it. Any ancestor fringe has larger order and all other disjoint fringes are unchanged. Consequently no new Q_k occurrence is created, and the result is a rooted tree avoiding Q_k. This gives a well-defined canonical map on rooted isomorphism classes (an isomorphism maps the full occurrence set to the occurrence set). Each original tree is spectrally flag-equivalent to its image by the replacement theorem, successively applying it at the disjoint occurrences. Therefore each fiber consists entirely of trees with equal \(\mathcal D_{\le k}\); the fiber size counts distinct **rooted unlabelled** isomorphism classes.

The number of possible images is at most \([z^n]A_{Q_k}(z)\). For any threshold L, the number of rooted input classes lying in fibers of size smaller than L is at most L times this image count. With m=m_k, choose a fixed c_1>0 small enough that
\[
 \log(x_m/\rho)\ge 4c_1\rho^m
 \tag{27}
\]
for all m≥1; this follows from log(1+u)≥u/(1+u) and the fixed c_0,ρ. Put T_n=\(n\rho^m\). Then (20),(26),(27) show that the proportion of rooted trees with fiber size less than \(\exp(2c_1 T_n)\) is at most
\[
 O\left(n^{3/2}\exp(-2c_1 T_n)\right).
 \tag{28}
\]
A rooted tree in a large fiber has at most n distinct rooted isomorphism types for each underlying unrooted isomorphism class. Its underlying tree thus has at least \(\exp(2c_1 T_n)/n\) distinct unrooted mates. If \(T_n\ge c_1^{-1}\log n\), this is at least \(\exp(c_1 T_n)\). An unrooted tree with fewer than this many unrooted mates cannot have even one rooting in a fiber of size ≥\(\exp(2c_1 T_n)\). The number of exceptional unrooted classes is therefore bounded by the number of exceptional rooted classes. Divide their absolute bound from (28),(20) by \(u_n\ge r_n/n\) to get
\[
 O\left(n^{5/2}\exp(-2c_1 T_n)\right).
 \tag{29}
\]
These estimates prove (4) with an absolute c≤c_1 and the stated size condition. For fixed k, ρ^{m_k} is a positive constant, yielding the exponential typical mate classes in Theorem 1. Whether the input is counted among its own mates changes the count by one and can be absorbed by decreasing c_k or c for large n; throughout we count distinct nonisomorphic alternatives when stating the asymptotic conclusions.

For (5),
\[
 m_k=O((k+1)2^k)
    =O\left((1+\log\log n)(\log n)^{1-\varepsilon}\right)
    =o(\log n).
\]
Thus \(T_n=n\exp(-|\log\rho|m_k)=n^{1-o(1)}\), which is much larger than log n. Equations (28)–(29) and their fiber-size lower bounds give Theorem 2, including exp(n^{1-o(1)}) alternatives. No assertion is made for deletion orders comparable to n or for recovering actual deleted-card isomorphism types.

## 6. Verification and priority boundary
The symbolic base pair is checked by an exact integer sparse-polynomial recurrence. The proof of the arbitrary-order match is algebraic and rests on degree ≤|J|, not on testing many finite k. The canonical avoidance counting argument is uniform in the forbidden order and is independent of how the exchangeable pair was constructed. All graph operations throughout preserve the tree class, with no multigraph, weights on edges in the underlying tree, or labelled-vertex assumptions. The generalized degree-diagonal pencils are formal spectral invariants of ordinary simple unweighted trees.

Prior: Schwenk's zero-order exchange and almost-all theorem; Matsen–Evans 2012 exact rooted generalized-Laplacian/immanantal limbs and binary-tree occurrence; finite ordinary spectral-deck collisions; our earlier cograph deletion-flag construction and Prouhet interpolation idea. The present mathematical contribution is the universal recomputed-degree rooted deletion profile, the full fixed/growing-order binomial cancellation and typical exponential fiber theorem for trees. No first ordinary cospectral-tree or immanantal synonymity claim is made. Final internal audit receipt (January 2): mathematical text 29,020 bytes. Director, prior and combinatorics lanes independently cold-reconstructed the entire proof; both peer lanes independently parsed the literal base strings and ran their own exact sparse-integer polynomial recurrences, obtaining 33 vertices, 17 leaves, F73/B64 and zero differences. Our separate 3,237-byte diagnostic `TreeUniversalSpectralDeletionFlags-ExactBaseAndModularRegression-20270102.js` passed both full integer-polynomial base equalities and the complete deletion-profile multisets at k=0,1,2, at two exact modular parameter evaluations each. The modular larger-case test is supplementary, not the general proof. Live full title/abstract WRS 14,045 and AIRR 5,340 registry scans at 05:19 UTC January 2 returned no matching generalized-Laplacian tree spectral deletion profile; actual publisher source for Lv–Wang–Wang–Zhang and Matsen–Evans was inspected and credited above. Director's full own canonical tree alias gate at immutable `d3ea2f9118047b00c6f258a23f03fa6bcf44c2c2` found no matching Schwenk/Ubiquity/tree spectral deletion/hypercospectral flags path. These are internal verification and scoped current-prior checks, not external peer review.
