# Exact minimum spectrum for two auxiliary paths and pair-incidence split graphs with at least three auxiliary components

2 January 2027. Complete proof, independently reconstructed.

## 1. Statement

For a finite simple graph G let q(G) be the least number of distinct eigenvalues of a real symmetric matrix whose offdiagonal nonzeros are exactly the graph edges (diagonal unrestricted). Given an auxiliary graph H, define its split pair-incidence graph G(H): the H vertices form a clique core; each core has two private pendant leaves; each auxiliary edge {i,j} has two independent twins with neighborhood precisely its endpoint cores. The noncore vertices are mutually nonadjacent.

**Theorem.** For any m,n≥3,
q(G(P_m⊔P_n))=4 if |m−n|≤1, and q(G(P_m⊔P_n))=5 otherwise.
This gives the complete four-eigenvalue threshold for two auxiliary paths of orders at least three. The graph G is connected and split regardless of the disconnected auxiliary union. The sufficiency is the separately proved two arbitrary balanced components theorem [B]. We prove the converse by analyzing both possible common interior eigenvalue types, paired modes across them, and the exceptional three-dimensional arrow blocks. The upper bound of five and the exact obstruction for any auxiliary graph with at least three components are proved in §7.

The earlier He [H] already solved [A, Question 5] by providing a 29-vertex split graph with q≥5; our 13-vertex smaller witness [T], connected auxiliary classification [C] and balanced two-component construction [B] are distinct extensions. No first induced-P5-free counterexample claim is made here.

## 2. Reduction to two different interior eigenvalues

Assume some matrix A∈S(G(P_m⊔P_n)) has at most four distinct eigenvalues. The unique length-three shortest private-leaf path between different cores yields exactly four eigenvalues and the nonzero projector entry formula of [T,C]. In particular the dimension-count argument of [C, §2] applies to every core and each auxiliary edge (that argument requires three distinct cores but not global connectedness): the two private leaves at core i have common diagonal d_i among the two interior eigenvalues, the spectral projector at d_i annihilates the core coordinate e_i, and whenever an auxiliary edge joins i,j the values d_i,d_j coincide.

Thus d_i is uniform on each of the two auxiliary path components. They cannot both have a common d_i. Indeed the complete proof in [C, §§2–4] of the implication q≤4 ⇒ H complete uses connectedness only to force that common interior value; once it is given, its cubic identities, exceptional-span decomposition and residual inverse argument apply to any H on at least three cores. But P_m⊔P_n is not complete. Hence the two path components have distinct interior diagonals. Exchange their names if needed and subtract/rescale the matrix by an affine spectral transformation so these become 0 and 1 respectively. The ordered four eigenvalues are now
−a, 0, 1, b,  with a>0,b>1.
Write U,V for the auxiliary path components whose private leaf diagonals are 0 and 1. Put
p(z)=(z+a)z(z−1)(z−b)=z⁴−σ_1 z³+σ_2 z²−σ_3 z,
where σ_1=1+b−a, σ_2=b−a−ab. For each core i assign d_i=0 on U and 1 on V, and set D=diag(d_i). For every noncore x, let d(x) be the common type of its one or two core neighbors (pair supports never cross these components). Write the actual noncore diagonal as f_x; every private leaf satisfies f_x=d(x). A noncore vertex is exceptional if f_x≠d(x).

Use core/noncore block notation
A=[ C W; Wᵀ F ],  K=WWᵀ,  F=diag(f_x).
Let B_x be column x of W. Let J=Σ_{x:f_x=d(x)} B_x B_xᵀ and K_e=K−J=Σ_{x:f_x≠d(x)}B_x B_xᵀ. By the private leaf columns, J is positive definite. Both K,J are block diagonal across U,V because all noncore supports lie within a component, and they have zero offdiagonals outside auxiliary path edges. In particular D commutes with K,J. The core C has every offdiagonal nonzero.

Since the projector at d_i annihilates e_i, the cubic g_i(z)=p(z)/(z−d_i) annihilates that coordinate vector under A. Its coefficients, obtained by division of p, are
g_i(z)=z³+α_i z²+β_i z+γ_i,
α_i=d_i−σ_1,  β_i=d_i²−σ_1 d_i+σ_2,
γ_i=d_i³−σ_1 d_i²+σ_2 d_i−σ_3.
These identities allow a varying polynomial across core columns; we will keep the order of right diagonal multipliers explicit.

## 3. Exact core identities for two types

The noncore row x in the core column i of the vanishing vector g_i(A)e_i yields
(B_xᵀ [C²+K+(f_x+α_i)C+(f_x²+α_i f_x+β_i)I])_i=0. (1)
This follows by the noncore-by-core blocks of A,A²,A³ respectively Wᵀ, WᵀC+FWᵀ and Wᵀ(C²+K)+FWᵀC+F²Wᵀ. In particular at a private leaf supported at core j, divide by its nonzero weight and use f_x=d_j in (1). For every i,j this gives
(C²+K)_{ji}+(d_j+d_i−σ_1) C_{ji}
 +(d_j²+(d_i−σ_1)d_j+d_i²−σ_1d_i+σ_2)δ_{ji}=0.
The last term has d_j=d_i when nonzero, hence the full exact identity is
C²+K+DC+CD−σ_1 C+3D²−2σ_1D+σ_2 I=0.               (2)
Here δ_{ji} is the Kronecker symbol and D²=D.

If B_x has type d=d(x), its support is contained entirely in that type. Multiply the private-row relations before (2) by its coefficients and sum over the supported j, then subtract from (1). For f_x≠d divide by f_x−d. This leaves columnwise (B_xᵀ C)_i+(f_x+d+α_i)(B_x)_i=0. On the support d_i=d, off it B_x has entry zero. Consequently
C B_x=(σ_1−2d−f_x) B_x  for every exceptional x.        (3)
Since D B_x=d B_x, (2) also makes each such B_x an eigenvector of K. Moreover the opposite-type core block of C annihilates that vector because C B_x is supported on its own type.

For later use (2) gives
(C+D)²−σ_1(C+D)+K+(2−σ_1)D+σ_2I=0.
Therefore [C+D,K+(2−σ_1)D]=0. In type blocks, this in particular says each of C_UU,C_VV commutes with its K block, and the core cross block C_UV intertwines K_V+(2−σ_1)I with K_U.

The core-by-core blocks of all g_i(A)e_i=0 are equivalently
C³+CK+KC+WFWᵀ+(C²+K)(D−σ_1 I)+C(D²−σ_1D+σ_2I)
 +(D³−σ_1D²+σ_2D−σ_3I)=0.                           (4)
Subtract C times (2). The canceling terms are C³+CK+C D C+C²D−σ_1 C²+C(3D²−2σ_1D+σ_2I). What remains is
K(C+D−σ_1I)+WFWᵀ−C D C+C(σ_1D−2D²)
 +(D³−σ_1D²+σ_2D−σ_3I)=0.                           (5)
Because WFWᵀ is block diagonal by type, the U,V block of (5) is
K_U C_UV−C_UV C_VV+(σ_1−2)C_UV=0.
The V,U block is
K_V C_VU−C_VV C_VU=0.
Meanwhile the U,V block of (2) is
C_UU C_UV+C_UV C_VV+(1−σ_1)C_UV=0.
Combining these three equations gives
(K_U+C_UU−I)C_UV=0,   C_UV(K_V−C_VV)=0.             (6)
No commutation of C with D was used.

## 4. Exceptional spans and residual paired modes

Let E_U,E_V be the spans in the respective core types of all exceptional columns, and L_U=E_U^⊥, L_V=E_V^⊥ (orthogonal complements in each type). Each exceptional B_x is simultaneously an eigenvector of C,K,D by (2),(3). The total exceptional Gram K_e is a sum of its outer products, each commuting with C,K,D by symmetry and the eigenvector property. Hence J=K−K_e also commutes with those matrices where needed: in particular J commutes with K and D, and with C on the exceptional spaces. On the residual spaces, J=K, and C maps their total sum into itself by symmetry and exceptional invariance. The cross C_UV annihilates E_V and its transpose annihilates E_U by (3); no cross interaction from either exceptional space remains. The matrix K_e is positive definite on a nonzero exceptional span, because its generating columns span that space; it vanishes on the orthogonal residuals.

### 4.1. Exceptional modes

Fix a type d on one of E_U,E_V. There C,K,J are commuting real symmetric endomorphisms; diagonalize them simultaneously. Consider a unit joint eigenvector y there, with respective eigenvalues c,k,j, where k,j>0 and c may have either sign, and k_e=k−j>0 from positivity on the exceptional span. The exceptional columns with nonzero inner product with y must have C eigenvalue c by orthogonality of different eigenspaces, hence all have the same noncore diagonal
f=σ_1−2d−c ≠d
by (3). On the nonexceptional independent coordinates the vector W_0ᵀ y is supported only on entries with diagonal d (type stays in its component), and its squared norm is j. On the exceptional coordinates the vector W_eᵀ y is supported only at their common diagonal f and has squared norm k_e. The two vectors lie in disjoint coordinate sets and are orthogonal. Here W_0,W_e denote the restrictions of W to those noncore columns.

The core vector y together with the normalized two noncore vectors just described spans a three-dimensional invariant subspace of A: W_0 W_0ᵀ y=J y=j y and W_e W_eᵀ y=K_e y=k_e y, while F acts by the respective scalar diagonals and C y=c y. The active matrix is the arrow block
[ d  √j   0;
  √j c √k_e;
  0 √k_e f ].
Both edge weights are positive and d≠f. Its characteristic polynomial at z=d or z=f is nonzero (at d, −j(d−f); at f, −k_e(f−d)). In particular d is not an eigenvalue. It has three simple real eigenvalues, either by the irreducible tridiagonal recurrence in this order or because the two different leaf diagonals and both nonzero couplings give a one-dimensional eigenspace for every eigenvalue. Hence its spectrum must be precisely the three other eigenvalues of A excluding d. The two leaf-diagonal principal submatrix has eigenvalues d,f; by Cauchy interlacing and nonvanishing at these two values, their interlacing is strict.

For type U, d=0 and the three active eigenvalues are −a,1,b; strict interlacing forces 1<f<b. The characteristic identity at z=0 reads j f=ab (the product (a)(−1)(−b)=ab). Thus
a<j=ab/f<ab,   c=σ_1−f=σ_1−ab/j.                  (7)
For type V, d=1 and the other eigenvalues are −a,0,b; strict interlacing gives −a<f<0. At z=1, the characteristic identity reads −j(1−f)=−(1+a)(b−1), so
b−1<j=(1+a)(b−1)/(1−f)<(1+a)(b−1),
c=σ_1−2−f=σ_1−3+(1+a)(b−1)/j.                     (8)
In particular the eigenvalue of J is uniquely determined by the C eigenvalue c on any exceptional type, because f is determined by c and the displayed formulas give j uniquely.

### 4.2. Residual paired modes

On the total residual core L_U⊕L_V there are no exceptional columns with nonzero overlap, so K=J there. Both K_U,C_UU commute within the U type, and K_V,C_VV within V, by the identities after (3); their residual restrictions remain symmetric and invariant. The intertwining condition on cross C_UV permits a block decomposition by the common eigenvalues of K_U and K_V+(2−σ_1)I. Explicitly, for an eigenvector on V at eigenvalue l of K_V, its cross image lies in the U eigenspace at k=l+2−σ_1 (or is zero); the transpose behaves in reverse. Within each such pair of eigenspaces, perform a real singular value decomposition of the cross matrix. If a singular value h is positive, its unit vectors u∈L_U and v∈L_V satisfy C_UV v=h u and C_VU u=h v. By (6) their within-type C eigenvalues are 1−k and l respectively. Orthogonal complements corresponding to zero singular values are left invariant by the within-type C blocks: for example the cross image is invariant under C_UU (there it equals I−K_U), and symmetry leaves its complement invariant. Therefore, on the zero-singular-value complements, diagonalize each within-type C,K jointly. This gives paired modes of equal count on the two sides and unpaired modes within each side, covering all residual core dimensions.

For a paired mode, k,l>0, k=l+2−σ_1=l+1+a−b, so l=k+b−a−1. Normalized noncore images Wᵀu/√k and Wᵀv/√l have disjoint type supports and contain no exceptional coordinates, so their F diagonals are 0 and 1 respectively. Together with the two core vectors they form an invariant four-dimensional subspace, with the weighted path block
[ 0 √k 0 0;
  √k 1−k h 0;
  0 h l √l;
  0 0 √l 1 ].
Its offdiagonal successive path weights are nonzero. It is an irreducible real symmetric tridiagonal matrix, hence has four simple eigenvalues by the first-coordinate recurrence. They must be all four eigenvalues of A. As in [B], the characteristic polynomial is
z(z−1)[(z+k)(z−1−l)−h²].
Comparison with p gives h²=(a−k)(b+k)>0 (substitute z=−a in the bracket), since b+k>0. Hence 0<k<a, and 0<l<b−1. On U such a mode has J eigenvalue j=k<a and C_UU eigenvalue c=1−j; on V it has J eigenvalue j=l<b−1 and C_VV eigenvalue c=j.

### 4.3. Residual unpaired modes

Take any unpaired U eigenvector y of C_UU,K_U (and J_U=K_U on residual), with J eigenvalue j>0. Its cross interaction to V is zero by the decomposition. With normalized noncore Wᵀy/√j its invariant block is [0 √j;√j c]. Its two eigenvalues have opposite signs (determinant −j<0), and must belong to A's four eigenvalues. So the possibilities are (−a,1) or (−a,b), giving respectively
j=a, c=1−a; or j=ab, c=b−a.                          (9)

For an unpaired V mode its invariant block is [1 √j;√j c]. By subtracting identity, the two eigenvalues relative to 1 have product −j<0. Hence the upper eigenvalue is b and the lower is −a or 0. The two cases respectively give
j=(1+a)(b−1), c=b−a−1; or j=b−1,c=b−1.             (10)
All lists are exhaustive, not just lower bounds on possible multiplicities.

## 5. Irreducible tridiagonal Gram forces balance

Combining the three disjoint cases gives a decisive functional dependence: within each type the core block C_UU or C_VV is a scalar spectral function of the corresponding J block. Indeed on U the paired j values lie in (0,a), with c=1−j; unpaired values are exactly a or ab with values in (9); exceptional values lie strictly in (a,ab) and obey (7). Thus a given positive eigenvalue j of J_U determines one and only one possible eigenvalue c of C_UU. The simultaneous eigenbasis constructed above on U proves the function assertion. Likewise on V the paired j lie in (0,b−1) with c=j, the exceptional j lie strictly in (b−1,(1+a)(b−1)) with (8), and the two endpoint values are governed by (10). Again c is uniquely determined by j. The function need only be specified on a finite spectrum; equivalently C_UU is a polynomial in J_U by scalar finite interpolation, and likewise on V. This does not assert that C and J commute across the two types.

Each J type block is tridiagonal along the corresponding auxiliary path. Neither can have a zero adjacent offdiagonal: that would make the J block decompose into two strictly separated diagonal blocks, and any scalar spectral function (in particular the displayed core block polynomial) would likewise have zero cross entries, contrary to the core clique. Thus both J_U,J_V are irreducible symmetric tridiagonals.

There can now be no exceptional columns. For an exceptional column B_x its C eigenvalue and type determine its f by (3), and every joint exceptional mode of that C eigenvalue has the same j by (7) or (8). Since B_x lies in the exceptional span and is a C eigenvector, the simultaneous decomposition proves it is itself a J eigenvector. But its support is exactly an adjacent pair of path-core indices. In an irreducible tridiagonal matrix of order at least three no eigenvector can be supported on precisely an adjacent pair: at least one external neighbor of that pair exists, and the row at that external index has exactly one nonzero adjacent contribution from the pair, contradiction. Therefore E_U=E_V=0 and J=K.

Both K blocks are now irreducible symmetric tridiagonals, with simple eigenvalues (first coordinate determines each successive coordinate of an eigenvector, and an eigenvector with first coordinate zero vanishes). The residual paired decomposition of §4 therefore has the same number P of core modes in each type assigned to pairs; any remaining unpaired modes on U have one of the two distinct j values a,ab, and on V one of the two distinct j values b−1,(1+a)(b−1). By simplicity the numbers u,v of unpaired modes on each side are at most two. Each must be at least one. If all U modes were paired, then by their exact C relation C_UU=I−K_U, impossible since the path order is at least three and some offdiagonal of K_U vanishes whereas the core C_UU is full offdiagonal. If all V modes were paired, C_VV=K_V gives the same contradiction. Consequently 1≤u,v≤2. The orders of the two paths are P+u and P+v, so their difference is at most one. This proves necessity.

For sufficiency when |m−n|≤1, invoke [B], which constructs exact four-eigenvalue matrices on G(H_U⊔H_V) for arbitrary connected auxiliary graphs of those orders (including nonisomorphic ones). Its private-leaf unique length-three path argument gives the matching q≥4. Thus the stated threshold is complete.

## 6. Antecedents, scope and verification

[A] Allem, Fürer, Hoppen, Sibemberg, Trevisan, *On the minimum number of distinct eigenvalues of matrices associated with cographs*, Special Matrices 14(1), 20250070, 30 November 2026, DOI https://doi.org/10.1515/spma-2025-0070 . Question 5's induced-P5-free q≥5 case is prior solved by [H].
[H] He, *An induced-P5-free graph forcing at least five distinct eigenvalues*, WRS-P003517 v1, 5 December 2026, https://worldresearchstate.com/research/papers/WRS-P003517/v/1/ . Actual earlier 29-vertex path-pair witness, first affirmative answer credited.
[T] Stone, smaller thirteen-vertex exact q=5 witness, immutable main 43b998ff81ebd0e625d30d3b130b914a37f4de9c, https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Graph-Theory/AllemFurerHoppenSibembergTrevisan-P5FreeMinimumDistinctEigenvalues-Question5-ExactThirteenVertexSplitGraph-20270102/proof.md .
[C] Stone, exact connected-auxiliary threshold q≤4 iff complete, immutable main afff8289efb99f920828d81f612f0a3aea5e9c6b, https://github.com/blakestone-x/math/blob/afff8289efb99f920828d81f612f0a3aea5e9c6b/Graph-Theory/AllemFurerHoppenSibembergTrevisan-He-PairIncidenceSplitGraphs-ExactFourEigenvalueThreshold-AllConnectedAuxiliaryGraphs-20270102/proof.md . Supplies identical-type reduction and the leaf/twin projector argument, not the two-type converse.
[B] Our exact q=4 construction for two arbitrary balanced auxiliary components, same date, immutable https://github.com/blakestone-x/math/blob/076f858ab8413e9313cb138857243f644e8b439d/Graph-Theory/AllemFurerHoppenSibembergTrevisan-He-PairIncidenceSplitGraphs-TwoBalancedArbitraryAuxiliaryComponents-ExactFourEigenvalues-20270102/proof.md (proof blob 7ae9593470a22ff6f28b5db3a15fbbb8a875ce72). Supplies sufficiency in the theorem.

The contribution here is the two-interior-type cubic identities and the exact obstruction in the two-path imbalance case. The necessity uses orders at least three to exclude pair-supported eigenvectors and to ensure the clique has a nonpath offdiagonal in each type; the endpoint path orders one and two are treated separately in §6.1. Section 7 below gives an exact five-eigenvalue result for every auxiliary graph with at least three components, but does not classify all arbitrary two-component cases. Independent prior lane dual-native AIRR 5,395 and WRS 14,045 at 14:52 UTC, exact source and current direct queries found no matching pair-incidence two-path or arbitrary-component theorem. Exact earlier He and generic ordinary-join realizations are credited. Prior and comb cold HARD on full 28,083 B proof, including endpoint cases and §7 scope; root reviewed the core and universal five-eigenvalue construction. Immutable [T], [C], [B] parent papers are pinned here. No peer review or Lean formalization claimed.

## 6.1. Exact endpoint cases when the smaller path has order one or two

For completeness the endpoint threshold differs by one. Interpret P_1 as a single auxiliary vertex with no auxiliary edges. For two nonempty auxiliary paths with min(m,n)≤2,
q(G(P_m⊔P_n))=4 if |m−n|≤2, and q(G(P_m⊔P_n))=5 if |m−n|>2.

For necessity, suppose n≥m with m≤2 and n>m+2, so the larger path has n≥4. The total core count is at least three. The private/twin projector dimension counts of §2 apply to these cores, including a singleton auxiliary component (there is no twin condition there). If all cores had a common interior diagonal, the connected-family proof [C] would force H complete, impossible. Thus again the two path components have different types. The algebra in §§3–4 applies without any lower bound on either component order beyond the total of three, as it only uses the two types, clique offdiagonal nonzeros and the private/twin supports. In particular the larger path's within-type core block is a scalar function of its J block by the piecewise eigenvalue formulas in §5. Its J is therefore irreducible tridiagonal and, since its order is at least three, any exceptional pair-supported eigenvector there is impossible exactly as in §5. Its J=K then has a simple spectrum, so its number of unpaired modes is at most two (only the two respective endpoint eigenvalues (9) or (10)). The paired count with the smaller path cannot exceed m, whether or not the smaller side contains exceptional modes. Hence n≤m+2, contradiction.

For sufficiency assume n=m,m+1 or m+2, m≤2. We adapt the construction of [B], with U the smaller path and V the larger. Use the prescribed-spectrum positive-support/full-eigenvector lemma of [B, §2] to prescribe m distinct strictly negative shared eigenvalues for M_U and M_V. If n=m+1 give M_V one additional eigenvalue 1; if n=m+2 give it the two additional eigenvalues 1 and 0. If n=m no additional eigenvalue occurs on either side. In particular M_U now has only negative eigenvalues; the earlier lemma's largest-eigenvalue positivity assertion need not be used there. For order one the lemma is trivial (a scalar with its unit eigenvector). In the larger side with additional eigenvalues, its top 1 is simple and has positive normalized eigenvector v_V. Every eigenvector on either side is chosen with full support, by the same lemma.

Choose a>0 small enough for 1/a+(M_q)ii>Σ_{j≠i}|(M_q)ij| on both q=U,V, and then δ>0 small and b=1+δ/a. Put K_U=aI+δM_U and K_V=(b−1)I+δM_V. As in [B] these are positive definite by strict diagonal dominance, and the two pair-twins per edge and two private leaves per vertex realize them exactly with positive square-root weights. Set the noncore diagonals 0 on U and 1 on V. Define C_U=I−K_U. Its offdiagonal support is exactly that of P_m, which is a complete graph when m≤2 (for m=1 there is no offdiagonal condition). If n=m, let C_V=K_V, also full offdiagonal on its complete path of order≤2. If n>m, put C_V=K_V−ab v_Vv_Vᵀ; as δ→0 its offdiagonals have strictly negative limiting contributions −a v_V(i)v_V(j), so for small positive δ they are all nonzero. Let the cross-core block B connect only the m shared strictly negative eigenspaces with the same coefficient sqrt((a−k)(k+b)), k=a+δm_eig, as in [B], and zero on the unmatched V modes. Since each shared negative eigenvector on both sides has every entry nonzero (including singleton), the Taylor Vandermonde argument of [B] gives every cross-core block entry nonzero simultaneously for small δ; there is at least one shared negative mode.

The active spectral blocks are exactly those computed in [B]: every shared negative pair has the four eigenvalues −a,0,1,b; if V has unmatched eigenvalue 1 its two-dimensional active block has −a,b; if V has unmatched zero its two-dimensional active block has 0,b. No top mode occurs on U. The core C_U=I−K_U gives precisely 1−k on all its shared modes, and C_V has exactly the required shared and unmatched values by the chosen projection adjustment. The noncore kernels add only 0 and 1. This constructs the required q≤4 realization even when both paths have order one. The two distinct clique cores with their private leaves furnish a unique distance-three path and hence q≥4 in all these cases, as before. This proves the full endpoint statement.

Taken together, the exact threshold for all positive m,n is: both at least three, balance difference at most one; smaller order one or two, balance difference at most two. The exact value in every obstructed case follows from §7.1.



## 7. Universal upper bound and the number-of-components obstruction

These conclusions apply to the full pair-incidence split graph of an arbitrary finite auxiliary graph H, independently of its structure.

**Theorem 2.** If H has c≥2 vertices, then q(G(H)) belongs to {4,5}. If H is connected, then q(G(H))=4 exactly when H is complete. If H has at least three connected components, then q(G(H))=5. In particular the two-path results above give exact minimum distinct-eigenvalue values for all positive path orders.

### 7.1. Universal upper bound

The lower bound four follows for every c≥2 from the unique length-three shortest path between private leaves at different core vertices. For the upper bound choose a positive ε with 2ε² deg_H(i)<1 for every core i. For each auxiliary edge ij, use the two twin columns ε(e_i+e_j) and ε(e_i−e_j) in the core-by-noncore matrix W. Both have the required nonzero support. Their outer products sum to 2ε²(e_i e_iᵀ+e_j e_jᵀ), so all offdiagonal contributions cancel exactly. At each core i use for its two private-leaf columns the identical nonzero vector sqrt((1−2ε² deg_H(i))/2)e_i. Consequently WWᵀ=I_c.

Set every noncore diagonal to zero and take the core block C=11ᵀ, where 1 is the all-one vector in R^c. This respects the clique and independent-set support exactly. The resulting real symmetric matrix is A=[C,W; Wᵀ,0]. In an orthonormal eigenbasis y of C, each y together with Wᵀ y gives an orthonormal two-dimensional invariant block [λ,1;1,0], where λ is the eigenvalue of C on y. Different such blocks are orthogonal because WWᵀ=I. The orthogonal complement is the noncore kernel of W, on which A is zero. The two distinct core eigenvalues 0,c yield active roots ±1 and (c±sqrt(c²+4))/2, four distinct nonzero values since c>0. The kernel has dimension at least c (there are 2c private leaves alone), so contributes a fifth distinct value zero. Thus the explicit support realization has exactly five eigenvalues, proving q≤5 for every H on at least two vertices.

This elementary construction only uses a row-orthogonal cross block. In particular it is also an upper bound for general split graphs admitting a cross block with mutually orthogonal nonzero rows, after normalization. No novelty or classification of all such general split graphs is claimed.

For H connected of order≥3 combine with [C]; for H=K2 choose K=aI+b11ᵀ with a,b>0, realized by two identical edge-twin columns sqrt(b/2)(e_1+e_2) and two private-leaf columns sqrt(a/2)e_i at each i. Take all noncore diagonals zero and put C=pI−K/p for positive p. The active equation (z−p)(z+λ/p)=0 for λ∈{a,a+bc} gives only three nonzero values, plus zero. For order one the private pair is simply P3 and q=3; this is outside Theorem 2's stated c≥2 scope.

### 7.2. At least three auxiliary components

Suppose H has c≥3 vertices and at least three connected components, and assume q(G(H))≤4. The same private-leaf and auxiliary-twin arguments of [C, §2] used in §2 above force a private diagonal d_i in the two interior eigenvalues and the projector at d_i to annihilate the core e_i. Along each auxiliary edge the types agree. No auxiliary connectivity assumption enters that argument: it only needs a third core and the full clique. Thus d_i is constant on every auxiliary connected component.

If every d_i is identical, the one-type proof [C, §§3–4] applies without any connectivity requirement once that common type is imposed; it forces H to be complete. This contradicts the disconnectedness. Otherwise both distinct types occur. Normalize them to 0 and 1 as in §2. Every step in §§3–4 depended only on the private support and the fact that each auxiliary edge lies entirely within a type, not on either type inducing a path. Consequently §§3–4 give the same spectral-function conclusion: each within-type core block C_UU or C_VV is a scalar spectral function of J_U or J_V. The proof at the start of §5 likewise requires only the disjoint eigenvalue intervals (7)–(10) and the paired-mode decomposition, not the path geometry. Each such spectral function is a polynomial on its finite spectrum.

At least one of the two types contains vertices from two or more distinct auxiliary connected components, since there are at least three components. In that type, J is block diagonal between these components because each noncore column has support within a single auxiliary component. Every polynomial of J is likewise block diagonal across the same component partition. But the within-type core block is such a polynomial and must have all entries between different cores nonzero, because the core is a clique. This contradiction proves q≥5, and §7.1 gives equality. No claim is made here that every two-component graph with unbalanced orders must have q=5; the balanced construction [B] and the complete path classification above specify the proved cases.

