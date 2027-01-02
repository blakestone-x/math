# Tree spectral deletion flags for every degree-dependent matrix, including complements and connected-card distances

Blake Stone — January 2, 2027.

## Abstract
We strengthen the companion tree spectral-flag theorem from a universal degree-diagonal pencil to the entire family of matrices whose entries are arbitrary functions of the two vertex degrees and of whether those vertices are adjacent. For every fixed number k of deletions, almost all unlabelled trees admit exponentially many mutually nonisomorphic mates with identical joint universal matrix spectral flags through order k, and for k≤(1−ε)log₂log n the classes have size exp(n^{1−o(1)}). This includes all generalized adjacency and degree-matrix spectra of both the deleted forest and its complement, all symmetric degree-weighted versions, and ordinary distance, degree-distance and q-distance spectra of connected tree cards, also after arbitrary degree-class shifts. Connected complement cards also have their distance and eccentricity spectra, and their distance Laplacians, jointly determined by the same flags. Our additional mechanism is a full degree-class boundary resolvent: a preliminary third-order Prouhet cancellation equalizes root-to-class resolvents and all degree-class coronals, after which the arbitrary-order deletion cancellation survives general degree-pair edge weights. Classical tree exchange, ordinary generalized cospectrality, Graham–Lovász distance inversion and the companion finite-difference and avoidance arguments remain credited.

## 1. Universal matrix flag and precise theorem
Let H be a finite forest and let d_v be the degree of v in H. Use independent commuting indeterminates x_d for d≥0, and symmetric variables w_{de}=w_{ed}, h_{de}=h_{ed} for unordered pairs of nonnegative integer degrees. Define a symmetric matrix
\[
 M_H(\mathbf x,\mathbf w)_{uv}=
 \begin{cases}
 x_{d_u}&u=v,\\
 w_{d_ud_v}&uv\in E(H),\\
 0&\text{otherwise}.
 \end{cases}
 \tag{1}
\]
Let E_H be the vertex-by-degree incidence matrix, with (E_H)_{vd}=1 if d_v=d and 0 otherwise. Only degrees actually present are needed. Put
\[
 Z_H(\mathbf x,\mathbf w,\mathbf h)
   =\det\big(M_H+E_H (h_{de})_{d,e} E_H^{\mathsf T}\big).
 \tag{2}
\]
The determinant is a polynomial and the empty card has value 1. The added term has entries h_{d_ud_v} for all pairs, including diagonal. Therefore (2) encodes **every** symmetric matrix with arbitrary diagonal function of the degree, arbitrary off-diagonal function of the two degrees on edges, and arbitrary off-diagonal function of the two degrees on nonedges: given such functions a_d,b_{de},c_{de}, set h=c, w=b−c, x_d=a_d−c_{dd}. Characteristic polynomials are obtained by substituting x_d or the diagonal function with a spectral variable. All substitutions are simultaneous into the same polynomial.

Define for a tree T and j≥0 the multiset
\[
 \mathcal Z_j(T)=\big\{\!\big\{Z_{T-S}: S\subseteq V(T),\ |S|=j\big\}\!\big\}
 \tag{3}
\]
of these universal polynomials. Degrees always refer to the recomputed degrees in the actual deleted forest T−S. The ordered collection through j=k is \(\mathcal Z_{\le k}(T)\).

**Theorem 1.** For every integer k≥0 there are nonisomorphic rooted trees P_k,Q_k on
\[
 m_k=1+2^k\big(1+401(k+1)\big)
 \tag{4}
\]
vertices which are interchangeable as pendant rooted subtrees in any tree, preserving the entire joint universal polynomial deletion flag \(\mathcal Z_{\le k}\). The two rooted trees have equal extended boundary profile multisets through this order. Consequently for every fixed k there is c_k>0 such that almost all n-vertex unlabelled trees have at least exp(c_k n) distinct nonisomorphic mates with equal \(\mathcal Z_{\le k}\), with exponentially small exceptional fraction. The same statement holds in the rooted ensemble. More quantitatively, absolute c>0 and the usual unlabelled rooted-tree radius ρ satisfy the same estimates exp(c nρ^{m_k}) for the mate count and O(n^{5/2} exp(−c nρ^{m_k})) for the unrooted exceptional proportion when nρ^{m_k} is sufficiently larger than log n. In particular k≤(1−ε)log₂log n, for any fixed ε>0, gives exp(n^{1−o(1)}) distinct alternatives for almost all trees. The analogous rooted bound has prefactor n^{3/2}.

This strengthens the companion theorem [P] whose family had arbitrary degree diagonals but a single common edge weight, and no general degree-class kernel. In particular it now retains pairwise complement spectra with the same card assignment, and degree-pair weighted adjacency variants, not simply separate spectra multisets. We prove the new extended boundary and base constructions explicitly, and import the companion elementary finite-difference and uniform counting mechanisms with their applicability re-established.

## 2. Extended spectral consequences
For a fixed forest H of order n, setting all h=0, all w=−1, x_d=s yields adjacency characteristic polynomial, and x_d=s−d yields signless Laplacian characteristic polynomial. Changing w to +1 gives the Laplacian characteristic polynomial. Any symmetric degree-weighted edge matrix, with edge entries f(d_u,d_v) and arbitrary degree diagonal, follows directly from (2).

Matrices of the ordinary **complement** of H also belong to this family. The complement degree is n−1−d_v and its adjacency indicator on distinct vertices is 1−A(H)_{uv}. Hence any degree-based edge/nonedge functions and diagonal in the complement are represented by the same (2), using functions of n−1−d and exchanging the edge/nonedge assignments. This includes complement adjacency, Laplacian, signless Laplacian, normalized adjacency and normalized Laplacian, with either isolated-vertex diagonal convention; the normalized off-diagonal weights are just degree-pair functions, taking zero at isolated vertices. Thus all generalized adjacency spectra (adjacency of each forest and its complement) are jointly retained, as are all such complement degree-dependent pencils. Ordinary generalized cospectral tree exchange at k=0 is prior; our claim is arbitrary fixed/growing deletion order with universal weights.

The degree multiset is recoverable from the monomial obtained at w=h=0. Connectivity of a nonempty forest or its complement is recoverable from the multiplicity of zero of its Laplacian, a specialization already covered. Consequently we can also record a distance spectrum whenever a card or its complement is connected, and distinguish cases where it is not defined in the ordinary finite-distance convention.

For a connected forest H with n≥2, it is a tree. The classical Graham–Pollak determinant and Graham–Lovász inverse identities give for its distance matrix D and ordinary Laplacian L
\[
 \det D=(-1)^{n-1}(n-1)2^{n-2},\qquad
 D^{-1}=-\frac12 L+\frac{\tau\tau^{\mathsf T}}{2(n-1)},
       \qquad\tau_v=2-d_v .
 \tag{5}
\]
See R. L. Graham and L. Lovász, *Distance matrix polynomials of trees*, Advances in Mathematics 29 (1978), 60–88, DOI 10.1016/0001-8708(78)90005-1, actual primary PDF https://www.math.ucdavis.edu/~saito/data/distmat/graham-lovasz-distmat-tree.pdf . The inverse formula is precisely the degree-dependent diagonal/edge matrix plus rank-one degree kernel covered by (2). In fact
\[
 \det(sI-D)=\det(-D)\,
 \det\left(I+\frac{s}2L-\frac{s}{2(n-1)}\tau\tau^{\mathsf T}\right),
 \tag{6}
\]
and the first factor is fixed by n. The one-vertex distance characteristic polynomial is s, and an empty card can be flagged separately. Thus every connected tree card's distance spectrum is retained. There is a stronger uniform distance-shift consequence. For H a connected tree write \(E=E_H\). Let C be any symmetric matrix
\[
 C=\operatorname{diag}(c_{d_v})+E (k_{de})E^{\mathsf T}.
\]
The collection of such matrices is an algebra closed under inversion when invertible. Indeed, decompose the vertex space into the degree-class constant subspace \(\operatorname{range}E\) and the zero-sum subspaces within each nonempty degree class. On a within-class subspace C acts as the scalar c_d, while on the constant subspace its matrix in the class-indicator basis is \(\operatorname{diag}(c_d)+(k_{de})\operatorname{diag}(n_d)\), with n_d the degree multiplicities. Both the determinant and the inverse on those blocks are determined just by c,k,n_d. In particular for generic invertible parameters, C^{-1} is again a diagonal degree function plus a symmetric degree-class kernel, with coefficients rational in these data (subtract the diagonal inverse and note that the remainder vanishes on all within-class zero-sum spaces).

For invertible D,C,
\[
 \det(D+C)=\det D\,\det C\,\det(D^{-1}+C^{-1}),
 \tag{6a}
\]
since \(D(D^{-1}+C^{-1})C=C+D\). By (5), D^{-1}+C^{-1} has the form encoded by (2), with parameters determined by the original C data and degree multiplicities. Thus the universal flag also gives the characteristic polynomial of **D plus an arbitrary degree-diagonal and degree-class kernel**, by allowing C to include the spectral variable and adjusting an overall sign. The argument over rational functions gives polynomial equality after every specialization, even singular ones. Moreover arbitrary diagonal degree weighting \(B_d=\operatorname{diag}(b_{d_v})\) gives the same conclusion for \(B_d D B_d+C\): conjugate the characteristic matrix by B_d^{-1}, use (6a) with the transformed C, and multiply by det(B_d)^2. This holds first for generic b_d and then by polynomial identity at zero weights too.

In particular the degree-distance matrices \(\operatorname{diag}(d_v)\pm D\) of Alfaro–Zapata are jointly retained in the entire typical class. Limeng Lin, Quanyu Tang, Kehua Wang and Wei Wang, *A Family of Simultaneously Cospectral Trees for Degree-Distance Matrices*, arXiv:2608.16497v1 (17 August 2026), actual https://arxiv.org/abs/2608.16497, already disprove the corresponding Alfaro–Zapata determination conjectures by an infinite family jointly cospectral for A,L,Q,D and both degree-distance matrices. We fully credit their disproof; our consequence upgrades to almost all trees with exponentially many alternatives and joint connected-card deletion flags of every fixed/growing order, simultaneously with all the universal weights.

The q-analogues also follow directly. For a connected tree let \(V_q=(q^{d(u,v)})_{uv}\). Bapat, Lal and Pati, *A q-analogue of the distance matrix of a tree*, Linear Algebra and its Applications 416 (2006), 799–814, actual https://www.sciencedirect.com/science/article/pii/S0024379506000115, established the exponential-distance inverse identity
\[
 V_q^{-1}=\frac{I+q^2(Degree-I)-q A}{1-q^2},\qquad
 \det V_q=(1-q^2)^{n-1}.
 \tag{6b}
\]
For completeness, multiplying the numerator by V_q gives (1−q²)I: on an off-diagonal row u against v, exactly one neighbor of u is one step closer to v and all other neighbors one step farther; on the diagonal the identity is immediate. The determinant follows by leaf elimination, subtract q times its parent's row from the leaf row and obtain pivot 1−q², then induct. Thus V_q^{-1} belongs to (2). The argument (6a) applies with V_q in place of D, retaining its arbitrary degree-class shifts and factorizable diagonal degree weights, jointly for all q. The q-distance matrix with off-diagonal entries 1+q+...+q^{d(u,v)-1} and zero diagonal equals \((J-V_q)/(1-q)\) for q≠1, another scalar and degree-kernel shift of V_q. Its polynomial identities extend to q=±1 by polynomial specialization. We claim no first inverse formula and no general transmission-dependent spectrum preservation.

Connected complements of forests permit more. For distinct u,v adjacent in the complement their distance is one. If uv is an edge of H, then they have a common complement neighbor unless every remaining vertex is adjacent in H to u or v. In a forest, the latter condition implies H is a connected double star (including a star as the degenerate case): every other vertex belongs to one of the two neighborhoods; none belongs to both because of the triangle; there are no further edges between or within these leaf neighborhoods, since those would create a cycle through u,v or within a neighborhood. Thus H consists of the edge uv and its incident pendant leaves. If exactly one of u,v has further neighbors, the complement is disconnected (an isolated center); if both do, the complement is connected and the only possible distance-three pair is {u,v}, with a three-step path using one leaf from each opposite group. The degree multiset determines this double-star isomorphism type exactly. This proves that every connected complement which is not of this identifiable type has diameter at most two (including complete complements). Connectivity is detected separately as above.

In diameter at most two,
\[
 D(\bar H)=2(J-I)-A(\bar H).
 \tag{7}
\]
Its row sum at v is 2(n−1)−d_{\bar H}(v)=n−1+d_v, hence its distance Laplacian and distance signless Laplacian matrices also belong to (2). Consider also either of the two usual eccentricity filtering conventions, retaining a positive distance if it equals respectively min{e_u,e_v} or max{e_u,e_v}, and setting the other entries to zero. In diameter at most two and n≥2, the eccentricity of a complement vertex is one if its complement degree is n−1 (d_v=0), and two otherwise. Therefore the filtered entries are simply functions of d_u,d_v and adjacency, again covered by (2). The separate double-star case is determined up to isomorphism from the degree multiset, so all these matrices have their spectra determined there as well; the one-vertex case is immediate. Thus between all connected complement cards the full joint flag retains these matrices as stated. We make no corresponding original-tree eccentricity or distance-Laplacian claim for arbitrary trees of large diameter, and no distance spectrum claim for disconnected cards whose distances are infinite.

## 3. Boundary data with general degree-pair weights
Use the field K of rational functions in all x_d,w_{de}, and another independent variable u_d for each degree d, finitely many at a time. For a rooted nonempty tree T with root r and a deletion set S, let η=1 if r survives and η=0 otherwise. If η=1 put d=number of surviving children of r; if η=0 put d=0 by convention. For an exterior-parent flag p∈{0,1}, let M_p be the symmetric matrix (1) of the actually surviving forest T−S, with the degree of the surviving root increased by p. This degree increase affects its edge weights to surviving children as well as its own diagonal; if the root is deleted p has no effect. Every other vertex keeps its actual surviving degree. Let v_p be the vector with entries u_{d'_v} for these same degree arguments d'_v.

Define
\[
 \begin{split}
 F_p&=\det M_p,\\
 C_p&=v_p^{\mathsf T}M_p^{-1}v_p,\\
 B_p&=\det M_p[r^c,r^c],\qquad
 R_p=e_r^{\mathsf T}M_p^{-1}v_p
 \end{split}
 \tag{8}
\]
in the surviving-root case. If r is deleted set B_p=R_p=0, and take F_p,C_p from the surviving forest as above. Empty matrices give F_p=1,C_p=0. Every F_p is a nonzero polynomial because setting all w=0 gives a nonzero degree monomial (or 1). Thus all inverse expressions are legitimate identities in K; after a specialization with singular matrix the determinantal identities are interpreted by polynomial equality, not by evaluating a singular inverse.

The principal restriction removing a surviving root is the same for p=0 and p=1, since the only change from p is the root's own degree/incident edge weights; hence B_0=B_1=:B. The extended rooted profile is
\[
 \pi(T,S)=(\eta,d,F_0,F_1,B,R_0,R_1,C_0,C_1).
 \tag{9}
\]
The variables u_d are formal and independent. C_p is quadratic in them, R_p is linear, so this one vector formula retains the entire degree-class resolvent rather than only the usual all-ones coronal.

Here is the exact recursive interface. Write T_i for the child trees and S_i for their deletions; their profiles have subscripts i. If the top root survives, let d=∑_iη_i. A child root that survives has actual degree d_i+1 with its parent edge present, and the top root's degree is d+p. Put
\[
 \alpha_{p,i}=w_{d+p,d_i+1}\quad(\eta_i=1),
\]
setting α=0 for deleted child roots. Define
\[
 \begin{split}
 B&=\prod_i F_{1,i},\
 S_p&=x_{d+p}-
        \sum_{i:\eta_i=1}\alpha_{p,i}^{2}B_i/F_{1,i},\\
 N_p&=u_{d+p}-
        \sum_{i:\eta_i=1}\alpha_{p,i} R_{1,i}.
 \end{split}
 \tag{10}
\]
Then
\[
 F_p=B S_p,\qquad R_p=N_p/S_p,\qquad
 C_p=\sum_i C_{1,i}+N_p^2/S_p .
 \tag{11}
\]
These are the exact determinant, cross-resolvent and scalar-coronal identities for the block matrix formed by joining one top vertex to the child block diagonal matrix, using the ordinary Schur complement. In particular the child diagonal entry of the inverse at its root is B_i/F_{1,i} by the cofactor formula. The child C_{1,i} still includes any disconnected surviving components from deletions, and a deleted child root has no attachment term. Each S_p is nonzero as F_p/B; the formulas are identities over K.

If the top root is deleted, all child parent edges are absent and
\[
 \eta=d=0,\quad B=R_0=R_1=0,\quad
 F_0=F_1=\prod_iF_{0,i},\quad C_0=C_1=\sum_i C_{0,i}.
 \tag{12}
\]
The leaf conventions agree with these recursions (empty product 1 and empty sum 0). Equations (10)–(12) exactly recompute the surviving degrees and all edge weights, including when either endpoint of an original boundary edge is deleted. They constitute a complete interface under attachment to one parent.

Finally (9) gives (2) for the whole tree at p=0, and does so jointly with all degree variables. For any forest card H let M=M_H, let u be the column of independent u_d, and v=E_H u. The quadratic polynomial
\[
 C=u^{\mathsf T}\left(E_H^{\mathsf T}M^{-1}E_H\right)u
 \tag{13}
\]
determines the full symmetric degree-class matrix E_H^T M^{-1} E_H (diagonal coefficients directly, off-diagonal coefficients divided by two). Since degrees are also recovered from F at w=0, use only a finite degree set containing all degrees present in H. The determinant lemma gives
\[
 Z_H=F_0\det\left(I+(h_{de})\,E_H^{\mathsf T}M^{-1}E_H\right).
 \tag{14}
\]
This is an identity over the rational-function field and its result is the polynomial (2). Equality of F_0,C_0 implies equality of (2) without requiring any inverse at singular specializations. Thus the full flag target is exactly covered by the extended profile.

## 4. A 401-vertex full-response base by preliminary cancellation
The companion [P] supplies two explicit rooted full binary trees L_0,L_1 of 33 vertices each and 17 leaves, and certifies equality of their rooted determinant F and principal-root minor B when root's exterior parent is present and degrees 1 and 3 carry independent diagonal variables a,b, with a common edge variable whose square is W. This is the same pair (7) of [P], with exact integer polynomial recurrence and independent symbolic checks (73 and 64 terms). It builds on the established rooted generalized-Laplacian exchange phenomenon of Matsen–Evans 2012, Lemma 3 and Figure 1(b); no new base zero-order exchange priority is claimed.

### 4.1. Extension to arbitrary degree-pair edge weights
For the two full binary limbs with parent present, every leaf has assigned degree 1, every internal vertex has degree 3, and no edge joins two leaves. In a matching term for F or B, if exactly i leaves remain uncovered and k matching edges are selected, exactly 17−i of those edges join a leaf to an internal vertex, since each covered leaf is incident to exactly one matching edge. The remaining k−(17−i) are internal–internal edges. (B removes only the internal root while holding every other degree label fixed, so the same leaf count applies.) Hence each monomial a^i b^j W^k with its signed coefficient in the original matching determinant is replaced by
\[
 x_1^i x_3^j
       w_{13}^{2(17-i)}
       w_{33}^{2(k-17+i)}.
 \tag{15}
\]
All exponents are nonnegative for every occurring term. This proves equality of F_1 and B for the two limbs under completely independent degree-pair edge weights.

For the absent exterior parent, the root's degree becomes 2 instead of 3. In both L_0,L_1 the two children of the root are internal full binary nodes (indeed their leaf-counts are 5,12 and 6,11), hence both have degree 3 with their root parent present. The root-edge coefficient therefore changes uniformly from w_{33} to w_{23}. Removing the root leaves B unchanged; (10) expresses the determinant as x_{rootdegree}B minus the corresponding squared edge coefficient times a sum of cofactor products. Thus
\[
 F_0=x_2 B+\frac{w_{23}^{2}}{w_{33}^{2}}(F_1-x_3B).
 \tag{16}
\]
This is a rational identity with nonzero formal denominator w_{33}² and both sides equal polynomials. Equality of F_1,B implies equality of F_0. We have proved equality of both determinant responses for the unmarked pair as required in (9), as well as the common survival and child-count data η=1,d=2. There is no claim yet that their R,C responses coincide.

### 4.2. Equalizing the additional responses
For s=0,1,2,3 let T_s have a new root with s children of type L_1 and 3−s of type L_0. These four rooted types each have 100 vertices and are pairwise nonisomorphic. By (15)–(16) and (10)–(11), their unmarked F_p,B are independent of s, and their child root degree is 3 at parent present, hence the top root-edge weight w_{3+p,3} is independent of s. Their Schur denominators S_p are independent of s. Although the child responses R_{1,i},C_{1,i} need not agree between L_0,L_1, their sums over the three children are affine polynomials in s. The numerators N_p are therefore affine polynomials in s, and (11) implies
\[
 R_p(T_s,\varnothing)\text{ is affine in }s,\qquad
 C_p(T_s,\varnothing)\text{ is quadratic in }s,
 \tag{17}
\]
with coefficients in K. Both p=0 and p=1 are included.

Make two new primer rooted trees U_0,U_1. For U_0 attach \(\binom3s\) copies of T_s at even s to a new root, and for U_1 do so at odd s. Both have four children and order 1+4·100=401. Their child-type multisets are disjoint, so they are nonisomorphic as rooted trees. The child determinants and principal minors are independent of s, as is the child surviving root degree d_i+1=4. The sums of their R_1 and C_1 over these children are equal because the third finite difference of an affine or quadratic polynomial is zero:
\[
 \sum_{s=0}^3(-1)^s\binom3s R_1(T_s)=0,\qquad
 \sum_{s=0}^3(-1)^s\binom3s C_1(T_s)=0 .
 \tag{18}
\]
The sums of B/F_1 and the products of F_1 also match because each total child count equals four and those quantities are independent of s. Equations (10)–(11) at the new root now yield equality of **all** extended responses (9), for both flags p, including F_p,B,R_p,C_p and common η=1,d=4. This is the required 401-vertex full-response base. It is an exact finite-difference argument, not an assumption of any special coronal equality for the original pair.

## 5. Full fixed-order deletion cancellation
Fix k≥0 and put M=k+1. For s=0,...,M let V_s have a new root with s copies of U_1 and M−s of U_0 as its children. All V_s have order 1+401M and distinct rooted isomorphism types. Their unmarked extended profiles are identical by §4.2 and (10)–(11). Denote the common values by a subscript *. In particular η_*=1 and d_*=M.

For a fixed deletion-label subset J⊆[k], assign optionally one label to the top root and partition the remaining labels into nonempty blocks marking distinct touched child copies. Order the blocks by their smallest labels. Prescribing for each touched child its type and internal injection gives exactly (s)_{h_1}(M−s)_{h_0} assignments of distinct actual copies, where h_0+h_1≤|J|. All untouched U_0,U_1 have identical full undeleted profile; (10)–(12) therefore show that the resulting extended profile of V_s is independent of s once the touched-child data and M are fixed. The profile counting vector is a polynomial in s of degree at most |J|, exactly as in the original theorem. This remains true if the top root is deleted or several child roots are deleted.

To aggregate children at one more root, use the following group encoding of an extended profile π. Here \(\mathbf e_l\) is the standard coordinate vector indexed by a nonnegative degree l, and vectors have finite support. Define
\[
 \begin{split}
 \beta(\pi)&=
   \begin{cases}\mathbf e_{d+1} B/F_1&\eta=1,\\0&\eta=0,\end{cases}\\
 \gamma(\pi)&=
   \begin{cases}\mathbf e_{d+1} R_1&\eta=1,\\0&\eta=0.\end{cases}
 \end{split}
 \tag{19}
\]
These vectors record the inverse-root and root-to-degree-class responses at each surviving child root's **actual degree including its exterior-parent edge**. When the outer parent survives this is the correct degree argument in its incident edge weight. The truly deleted root contributes zero. C_0,C_1 are full scalar quadratic responses and include every surviving component. Encode
\[
 g(\pi)=\big(\eta-1,\, F_0/F_{0,*},\,F_1/F_{1,*},
    \ \beta(\pi)-\beta_*,\ \gamma(\pi)-\gamma_*,
    \ C_0-C_{0,*},\ C_1-C_{1,*}\big).
 \tag{20}
\]
This lies in a commutative group with middle two components multiplicative and all others additive, over Z, K and two finite-support K-vector spaces. The unmarked extended profile maps to the identity. For any fixed child count, the group product restores the raw F_0,F_1 products, survivor count, β and γ vector sums, and C_0,C_1 sums. If the top root survives, its degree d+p comes from the survivor count, and the two attachment sums in (10) are then obtained by contracting the β-vector with coefficients w_{d+p,l}² and the γ-vector with w_{d+p,l}. If it is deleted, (12) uses the F_0 product and C_0 sum. Thus the resulting full extended root profile is a deterministic function of the group product, the child count, and root-survival flag. No edge-weight coefficient is evaluated with a stale degree.

As before, form the rational group algebra of this abelian group, adjoin commuting y_i satisfying y_i²=0, and put
\[
 W_s=\sum_{J\subseteq[k]} y_J
       \sum_{\iota:J\hookrightarrow V(V_s)}
                  [g(\pi(V_s,\iota(J)))] .
 \tag{21}
\]
All constant coefficients equal 1. Each coefficient at y_J is polynomial in s of degree ≤|J| by the label-allocation argument. Its finite nilpotent logarithm also has degree ≤|J| coefficientwise, since any contributing product partitions J into disjoint nonempty subsets. The exact finite difference of order M=k+1 yields
\[
 \prod_{s\text{ even}}W_s^{\binom Ms}
      =\prod_{s\text{ odd}}W_s^{\binom Ms}.
 \tag{22}
\]
This repeats the companion formal identity with the newly enlarged group, whose correct aggregation was checked in (19)–(20).

Take P_k,Q_k to be the trees with a new root and exactly these even/odd child multiplicities of V_s. Each has 2^k children and order (4), and the child rooted types are distinct across the two trees. Equation (22) matches the distribution of all aggregated child responses after any labelled injective set of at most k vertex deletions. If the new root survives, compute its profile by (10)–(11); if deleted choose its label and use (12) on the remaining labels. In both cases group equality gives exact equality of profile multisets; labels are distinct because y_i²=0 and every selected internal map is injective. Summing the cases proves equality of all (9) profiles through order k. Attach either tree to an arbitrary rooted context and fix the marks outside the limb; the exact recursion propagates the profile equality up the ancestor chain. Summation over all outside injections and label allocations gives equality of the full profile multisets and of (3) via (14). Passing from injections to unlabelled deletion sets simply divides the multiplicities by |J|!. This proves the claimed interchange theorem.

## 6. Typical mates, growing order, and exact prior boundary
The companion [P, §5] established the following purely enumerative fact for ordinary rooted unlabelled trees, independently of the nature of their spectral invariant. With rooted-tree radius ρ and a fixed rooted fringe F of order m, there are absolute c_0,C>0 such that the avoidance generating function has radius at least ρ+c_0ρ^m and coefficient upper bound \((\rho+c_0\rho^m/2)^{-n}\). This follows from the exact root-avoidance equation A=x exp(A+∑_{j≥2}A(x^j)/j)−x^m, the uniform negative barrier at 1−x^m on [ρ,ρ+c_0ρ^m], and implicit continuation/Pringsheim; all constants are independent of F,m. The canonical map replacing every occurrence of one fixed-order fringe Q by another equal-order P has image in Q-avoiding rooted trees, because such fringes are disjoint and no new equal-order occurrence is created. Every original in a map fiber is flag-equivalent to its image, so fibers give genuine distinct rooted mates. The rooted count asymptotic r_n≍ρ^{-n}n^{-3/2} and a division by at most n rootings per unrooted type then give the exponential class-size and exceptional bounds stated in Theorem 1. These arguments apply verbatim to (3) by the interchange just proved, with the new m_k in (4). Since m_k=O((k+1)2^k), the same growing k condition implies nρ^{m_k}=n^{1-o(1)}. No additional analytic assumptions or graph-modelling approximation is made.

We explicitly credit Schwenk's 1973 cospectral tree exchange/typical theorem; Matsen–Evans, *Ubiquity of synonymity*, Algorithms for Molecular Biology 7 (2012), article 14, DOI 10.1186/1748-7188-7-14, Lemmas 1–3 and Fig.1(b), for rooted generalized-Laplacian/immanantal exchange; and the known generalized adjacency/complement cospectral mates for almost all trees at zero deletion order. We also credit Lv–Wang–Wang–Zhang, *The spectral reconstruction problem revisited*, Linear Algebra and its Applications 729 (2026), 1–23, DOI 10.1016/j.laa.2025.09.020, for the directly discussed finite ordinary hypercospectral 19-vertex pair and earlier cited search. The known Graham–Pollak and Graham–Lovász identities are invoked only for the connected-card distance transfer. Our contribution is the full universal degree-class boundary resolvent, preliminary affine/quadratic cancellation, and exact arbitrarily many bounded/growing deletion flags with simultaneous cardwise matrix weights and complement spectra. We do not claim a first zero-order generalized cospectral tree theorem, a first one-deletion counterexample, graph-deck indistinguishability, or ordinary distance spectrum of disconnected graphs.

[P] Schwenk–Matsen–Evans–Prouhet, *Spectral deletion flags of trees: all fixed orders, universal degree-diagonal pencils, and exponentially large typical mate classes*, January 2, 2027. Earlier companion manuscript, mathematical version 29,020 bytes, independently verified exact 33-vertex determinant/minor base. Canonical immutable proof: https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md. The new full-response base is 401 vertices, and the strengthened proof is separate.

The separate 3,134-byte pure prime-field diagnostic `TreeUniversalFullDegreeKernel-IndependentDeletionProfileRegression-20270102.js` independently uses the actual rooted recursion with general degree-dependent edge weights and full resolvents. It checked the extended 401-vertex base and every deletion profile through k=0,1,2 at two distinct modular evaluations, PASS (1,47,4723 distinct profiles at each seed). This is a finite regression, not the arbitrary-order proof. Independent cold audits of the mathematical manuscript (31,449 bytes, including the distance shift/q-distance delta) by the combinatorics and prior-art lanes both verified the full proof, including exact 401-vertex preliminary cancellation, symbolic group-profile recurrence, complement and distance transfers, degree-class algebra inversion, and cited avoidance argument. Live full-record WRS 14,045 and AIRR 5,340 scans at 05:19 UTC found no matching all-fixed-order generalized/degree-kernel tree spectral-deletion theorem; the direct present literature was separately checked. The Director's own canonical tree gate at d3ea2f9118047b00c6f258a23f03fa6bcf44c2c2 found no matching landscape, before publication of the credited baseline. The Director independently verified the full mathematical manuscript (31,449 bytes), including the generalized Schur interface, exact degree-pair matching weight substitution, third-difference primer, degree-indexed aggregation, inverse algebra and exceptional connected-complement distances. All three independent mathematical cold audits agree. Final typesetting correction removes stray commas in superscript squares.
