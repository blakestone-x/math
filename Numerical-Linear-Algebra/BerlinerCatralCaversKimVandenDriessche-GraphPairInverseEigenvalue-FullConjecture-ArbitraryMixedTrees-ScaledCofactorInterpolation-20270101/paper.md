# The graph-pair inverse eigenvalue conjecture: arbitrary mixed trees and prescribed signs

## Abstract

For any finite simple graphs G,H on the same n vertices, prescribe an arbitrary sign on every edge in each graph, independently. Every conjugation-invariant multiset of 2n complex numbers is realized as the spectrum of the real block companion matrix
\[
\begin{pmatrix}A&B\\I&0\end{pmatrix},
\]
where A,B are real symmetric, with off-diagonal support exactly G,H respectively and precisely the prescribed signs on those nonzero entries. Diagonal entries are unrestricted. This proves the full graph-pair inverse eigenvalue conjecture of Berliner, Catral, Cavers, Kim and van den Driessche (2024), in a stronger signed form. The key is a regular nilpotent quadratic pencil on every tree whose edges are independently assigned to A or B. A scale-separated leaf extension uses the leading order of a principal cofactor, computed exactly from the distance between components of the B-edge forest. It gives a local analytic right inverse of the characteristic-polynomial map at the nilpotent pencil. If the graph union is connected, the companion may moreover be chosen cyclic, with a single Jordan block for each distinct eigenvalue. Small additional edges preserve this property. A weighted scaling then realizes every monic real polynomial, without assumptions about multiplicities.

## 1. Source and statement

The graph-pair inverse eigenvalue question is presented in Berliner, Catral, Cavers, Kim and van den Driessche, Linear Algebra and its Applications 699 (2024), 586–603, DOI 10.1016/j.laa.2024.07.007 [1]. The publisher's abstract states the conjecture that every conjugation-closed multiset of cardinality 2n occurs as the spectrum of the block companion of a pair of real symmetric matrices with given off-diagonal graph patterns. It reports results for n≤4, a Hamilton-path hypothesis, and restrictions on multiplicity. The authors' May 2026 ILAS contribution [2] restates the general problem. We use the convention that each graph specifies exactly the nonzero off-diagonal entries; the diagonal is free. Our theorem has arbitrary edge signs, stronger than the unsigned question. No claim of arbitrary diagonal prescriptions is made.

**Theorem 1.** Let G,H be any finite simple graphs on [n]. Let \(\epsilon_{ij}^A\in\{-1,1\}\) be prescribed on E(G), and \(\epsilon_{ij}^B\in\{-1,1\}\) on E(H). For every monic real polynomial p of degree 2n, there are real symmetric A,B such that
\[
 \det(z^2I-zA-B)=p(z),                                      \tag{1}
\]
and, for distinct i,j, \(A_{ij}=0\) iff ij is not in E(G), with sign \(\epsilon^A_{ij}\) otherwise; likewise for B and H.

By a block determinant, the characteristic polynomial of the companion matrix in the abstract equals the left side of (1) for z≠0, hence for all z by polynomial identity. A conjugation-invariant multiset gives exactly a monic real polynomial. The theorem therefore gives the desired spectrum with all algebraic multiplicities. In the connected-union case the companion can be chosen cyclic (one Jordan block per eigenvalue), as shown in Section 5; we do not assert arbitrary prescribed Jordan forms.

The proof is self-contained below. The construction also gives a stronger analytic local statement near the monomial for connected graph union.

## 2. Regular nilpotent pencils on mixed trees

A mixed tree on m vertices is an ordinary tree with each edge labelled e=0 or e=1. An e=0 edge occurs only in B, and an e=1 edge only in A. Thus each matrix has an off-diagonal support which is a subforest. Each edge has an independently chosen sign for its matrix.

Write \(a=(a_1,\ldots,a_{2m})\) and
\[
 P_a(z)=z^{2m}+\sum_{j=1}^{2m}a_jz^{2m-j}.                 \tag{2}
\]
For a fixed marked vertex u consider the following inductive property.

**Lemma 2.** For every signed mixed tree and any marked vertex u, there are real analytic functions A(a),B(a) on an open real neighborhood of a=0, with the exact signed tree supports throughout this neighborhood, satisfying
\[
 Q_a(z)=z^2I-zA(a)-B(a),\qquad \det Q_a(z)=P_a(z).
\]
Moreover \(Q_0(0)\) is positive semidefinite of rank m−1 and its kernel line has a nonzero coordinate at u.

The last condition is essential to the induction. It is not asserted for all vertices: an A-only edge can connect the unique singular B-component to an inactive B-component.

For a one-vertex tree, take \(A(a)=[-a_1]\), \(B(a)=[-a_2]\). Then Q is the arbitrary monic quadratic, and at a=0 the zero scalar has rank m−1=0 and kernel coordinate nonzero. Empty matrices below are assigned determinant 1.

Two elementary observations will be used at each step.

(a) If real symmetric matrices yield a pencil Q with determinant \(z^{2m}\), then \(Q(z)\) is positive definite for each real z≠0. Indeed it is positive definite for sufficiently large |z| by its leading term \(z^2I\), and no eigenvalue can vanish on either connected real half-line. Thus \(Q(0)\) is positive semidefinite.

(b) Delete all A-edges from the mixed tree, leaving disjoint B-components. At z=0 the pencil is block diagonal across these components. In the inductive situation exactly one component is singular, it has nullity one, and it contains u. Call it the root component. Every other component is positive definite. Each component is a tree (possibly a singleton), with nonzero off-diagonal entries on its edges. A diagonal sign conjugation switches all off-diagonal entries of that block to negative; choose signs recursively along the tree. A singular irreducible positive-semidefinite block of this type has one-dimensional kernel with every coordinate nonzero: subtract it from sufficiently large tI to obtain an irreducible entrywise nonnegative matrix, with largest eigenvalue t; Perron–Frobenius gives a strictly positive switched kernel vector. For a positive-definite component block M the switched inverse is strictly positive entrywise: choose t sufficiently large so N=tI−M is nonnegative irreducible, with spectral radius <t, and use \(M^{-1}=t^{-1}\sum_{j\ge0}(N/t)^j\). Some walk between each pair contributes a strictly positive term. For a singleton both statements are immediate. Undoing sign switches shows every coordinate of the singular component's kernel and every entry of each nonsingular component's inverse is nonzero, irrespective of the initially prescribed edge signs.

## 3. Principal cofactor at an arbitrary vertex

Assume Lemma 2 for a signed mixed tree of size m. We show how to attach a leaf to any vertex v, which may lie in an inactive component far from u.

Put the root u first and write
\[
 Q_a(z)=\begin{pmatrix}q_a(z)&b_a(z)^T\\ b_a(z)&D_a(z)\end{pmatrix}.
\]
Since Q_0(0) is PSD with a one-dimensional kernel having coordinate u nonzero, the principal submatrix D_0(0) is positive definite. To see this, embed a vector of its coordinates with zero coordinate at u; zero quadratic form for a PSD matrix implies membership in its kernel, which would force that vector to vanish. Consequently D_a(z) is invertible for a near 0 and complex z near 0.

Define analytic functions
\[
 \gamma_u(a,z)=1,\quad
 \gamma_{-u}(a,z)=-D_a(z)^{-1}b_a(z),\qquad d_a(z)=\det D_a(z).
\]
In the one-vertex case these definitions use the empty D and give γ=1,d=1. For v let \(C_{v,a}(z)\) denote the principal cofactor (the determinant after deleting row and column v). Then the exact analytic identity is
\[
 C_{v,a}(z)=d_a(z)\gamma_v(a,z)^2+P_a(z)h_v(a,z),          \tag{3}
\]
where h_u=0 and \(h_v(a,z)=(D_a(z)^{-1})_{vv}\) for v≠u, with index v taken in the off-root coordinates. Indeed wherever Q is invertible its inverse equals
\[
 \begin{pmatrix}0&0\\0&D^{-1}\end{pmatrix}
 +(q-b^TD^{-1}b)^{-1}\gamma\gamma^T,
\]
and \(P_a=d_a(q-b^TD^{-1}b)\). Multiply by P_a to obtain its adjugate. Identity (3) extends across any zero of P_a by continuity since P_a is a nonzero monic polynomial for every a. All transposes here are ordinary transposes, also for complex z.

Contract each B-component of the mixed tree to a single vertex. The remaining A-edges form a tree on the components: contraction of connected disjoint subtrees preserves both connectedness and absence of cycles, including absence of parallel edges. Let s be the distance of the component containing v from the root component. In particular 0≤s≤m−1. We claim
\[
 \gamma_v(a,z)=z^s g_v(a,z),\quad g_v\text{ analytic},\qquad
 g_v(0,0)\ne0.                                            \tag{4}
\]

Here is an explicit proof, including the variation in a. The vector γ satisfies \((Q_a(z)\gamma(a,z))_i=0\) for every i≠u. Partition its coordinates into B-components. For any component J other than the root component, write \(M_J(a,z)=(Q_a(z))_{JJ}\). This is invertible near (a,z)=(0,0), because M_J(0,0) is positive definite. Its component equation is
\[
 \gamma_J(a,z)=z M_J(a,z)^{-1}
       \sum_{K\sim J} A_{JK}(a)\gamma_K(a,z).               \tag{5}
\]
There is exactly one A-edge between neighboring components; its coefficient is nonzero at a=0. Inside the root component γ is analytic by its original definition, without needing (5).

Expand every analytic function of z into its convergent Taylor series near zero with coefficients analytic in a. For any integer j≥0, an inactive component at graph distance greater than j has all coefficients through order j equal to zero. For j=0 this follows immediately from (5). For j>0, every neighbor of distance greater than j has distance at least j; apply the induction through order j−1 to the right side of (5), which starts with a factor z and multiplies analytic M_J^{-1}. This proves the stated vanishing for every a in a possibly smaller open neighborhood and establishes the analytic factor in (4).

For the leading coefficient at a=0, the root component γ(0,0) is its kernel vector normalized to coordinate u=1: this follows from the off-root equations and P_0(0)=0, and the other components vanish. All its root-component coordinates are nonzero by observation (b). If J is at distance s≥1, the coefficient of z^s in (5) is
\[
 M_J(0,0)^{-1} A_{JK}(0) [z^{s-1}]\gamma_K(0,z),          \tag{6}
\]
where K is its unique neighbor at distance s−1. The other neighbors have distance s+1, so their coefficients at order s−1 vanish; lower orders in J's right side vanish as well, so only the constant term of M_J^{-1} contributes. The matrix A_JK consists of one nonzero entry, and the parent endpoint coordinate in (6) is nonzero by induction. Thus the right side is a nonzero scalar times one column of \(M_J(0,0)^{-1}\), all of whose entries are nonzero by observation (b). Induction on s proves (4) for every vertex.

Combining (3) and (4), set \(c_a(z)=d_a(z)g_v(a,z)^2\). We obtain the critical identity
\[
 C_{v,a}(z)=z^{2s}c_a(z)+P_a(z)h_v(a,z),\qquad
 c_0(0)=\det D_0(0)\,g_v(0,0)^2>0.                       \tag{7}
\]
All functions are analytic in a and z near the origin and real on real arguments. The exponent 2s depends only on the distance through A-edges, not on the sign choices. Equation (7) is exact even away from the nilpotent parameter.

## 4. Scale-separated leaf extension

Attach one new leaf to vertex v by an edge of type e∈{0,1}, with prescribed sign. Its diagonal polynomial is chosen as
\[
 q_\mathrm{leaf}(z)=z^2-2r\cos\theta\,z+r^2,\qquad r>0.
\]
The new edge entry is \(-wz^e\) in the pencil; choose w of the prescribed sign. Set t=w². A bordered determinant gives
\[
 P_\mathrm{new}(z)
   =q_\mathrm{leaf}(z)P_a(z)-t z^{2e}C_{v,a}(z).           \tag{8}
\]
This identity holds without invertibility assumptions by expansion, or first away from the finite roots of P_a and then polynomial continuation.

Scale the old polynomial coefficients and the edge square according to
\[
 a_j=r^j\widetilde a_j,\qquad
 t=r^{N}\tau,\qquad N=2m+2-2s-2e.
\]
Here \(N\ge2\), since s≤m−1 and e≤1. Write
\(\widetilde P(\zeta)=\zeta^{2m}+\sum_{j=1}^{2m}\widetilde a_j\zeta^{2m-j}\).
For r≠0, substitute z=rζ into (8), use (7), and divide by \(r^{2m+2}\). Exactly,
\[
 \widetilde P_\mathrm{new}(\zeta)
 =(\zeta^2-2\cos\theta\,\zeta+1)\widetilde P(\zeta)
  -\tau\zeta^{2s+2e}c_a(r\zeta)
  -r^{2m-2s}\tau\zeta^{2e}\widetilde P(\zeta)h_v(a,r\zeta).
                                                               \tag{9}
\]
Since \(2m-2s\ge2\), the right side extends analytically to r=0 for every fixed ζ in a bounded set. To justify analyticity of the polynomial coefficient map, evaluate the right side at any 2m+3 distinct fixed real ζ, and recover the coefficients by the fixed inverse Vandermonde matrix. In a neighborhood of any finite \(\widetilde a,\theta,\tau\) at r=0, each such evaluation is analytic: the arguments \(a_j=r^j\widetilde a_j\), rζ lie near the origin. For r≠0 these are exactly the coefficients of the monic degree 2m+2 polynomial in (8) after scaling. At r=0, the right side is itself the monic polynomial
\[
 F_0(\zeta)=q_\theta(\zeta)\widetilde P(\zeta)
                 -c\tau\zeta^{2s+2e},
 \quad q_\theta(\zeta)=\zeta^2-2\cos\theta\,\zeta+1,\quad
 c=c_0(0)>0.                                            \tag{10}
\]
Thus the same analytic coefficient functions at r=0 are exactly those in (10), and the leading coefficient remains 1. This evaluation argument avoids any assumption that the coefficients of the analytic functions c_a(rζ), h_v(a,rζ), taken separately as formal series in ζ, are polynomials.

At r=0 set \(\theta_*=\pi/N\), \(\alpha=e^{i\theta_*}\), \(\tau_*=1/c\). The number α is nonreal and \(\alpha^N=-1\). Hence
\[
 \widetilde P_*(\zeta)=
 \frac{\zeta^{2m+2}+\zeta^{2s+2e}}
      {\zeta^2-2\cos\theta_*\,\zeta+1}                    \tag{11}
\]
is a monic real polynomial of degree 2m: the numerator vanishes at the distinct roots α,\(\overline\alpha\). With these parameters, \(F_0(\zeta)=\zeta^{2m+2}\).

We now check the full derivative, not merely a chosen trace direction. Consider the coefficient map of (10) from the 2m old coefficients, θ and τ to its 2m+2 nonleading coefficients. If a real variation has zero derivative polynomial, it obeys
\[
 q_{\theta_*}\delta\widetilde P+
  2\sin\theta_*\,\zeta\widetilde P_*\,\delta\theta
  -c\zeta^{2s+2e}\delta\tau=0.                            \tag{12}
\]
Put \(d=2s+2e\), so N=2m+2−d. By differentiating the numerator and denominator in (11) at α,
\[
 \widetilde P_*(\alpha)
  =\frac{-N\alpha^{d-1}}{2i\sin\theta_*}
  =\frac{iN\alpha^{d-1}}{2\sin\theta_*}.
\]
This formula is also valid when d=0: the derivative of the constant term is zero and α is nonzero. Evaluate (12) at α and divide by \(\alpha^d\). It reduces to
\[
 iN\,\delta\theta-c\,\delta\tau=0.
\]
The variations are real, so both vanish. Then \(q_{\theta_*}\delta\widetilde P=0\), so all 2m remaining variations vanish. The real derivative is square and injective, hence invertible.

By the analytic inverse function theorem with r as a parameter, for all sufficiently small real r and target scaled coefficient vectors near zero, there exist real analytic functions \(\widetilde a(r,\widetilde b),\theta(r,\widetilde b),\tau(r,\widetilde b)\) solving (9) with \(\widetilde P_\mathrm{new}(\zeta)=\zeta^{2m+2}+\sum \widetilde b_j\zeta^{2m+2-j}\), with values at \((r,\widetilde b)=(0,0)\) equal to (11), θ*, τ*. In particular τ is positive in a sufficiently small open neighborhood.

Choose a sufficiently small fixed positive r. Return to unscaled target coefficients \(b_j=r^j\widetilde b_j\), an invertible linear rescaling. Then we have a real analytic local right inverse for the new tree near its monomial. Its matrices use the old analytic right inverse at \(a_j=r^j\widetilde a_j\), which tends to a=0 as r→0 at b=0. The new leaf has \(A_{\mathrm{leaf},\mathrm{leaf}}=2r\cos\theta\), \(B_{\mathrm{leaf},\mathrm{leaf}}=-r^2\); its edge in the chosen matrix equals the prescribed sign times \(r^{N/2}\sqrt{\tau}\). All other new off-diagonal entries are zero. By positivity of τ and openness of the old signs, these are exactly the required signed supports in a whole neighborhood of the new target monomial.

It remains to verify the inductive rank and root condition. At b=0, the new determinant equals the monomial, so the new Q(0) is PSD by observation (a). The leaf diagonal at zero is r²>0. Eliminate it by symmetric Schur complement. The remaining m-dimensional block is
\[
 S_r=
 \begin{cases}
 Q_a(0)-r^{N-2}\tau\, e_v e_v^T,&e=0,\\
 Q_a(0),&e=1 .
 \end{cases}
\]
For e=0, \(N-2=2m-2s\ge2\). Hence in both cases \(S_r\to Q_0(0)\) as r↓0 (along the analytic solution at b=0). It has m−1 positive eigenvalues for sufficiently small r, by their positivity at the limit and continuity. It is PSD as a Schur complement, and its determinant is zero by (8) at z=0 and the leaf's nonzero diagonal. Therefore its rank is exactly m−1. Its kernel line tends to the old kernel line. For example a convergent subsequence of unit kernel vectors must tend to a unit vector in the old simple kernel, which proves that the squared root coordinate stays bounded away from zero. The kernel of the full new Q(0) is obtained by taking the old coordinates in \(\ker S_r\) and solving the leaf equation; in particular the old root coordinate is nonzero. The new rank is 1+(m−1)=m by Schur congruence. All inductive conditions are preserved.

Any rooted finite tree can be built from its root by successive leaf attachments: order vertices by their distance to the root, so a newly added vertex has exactly its parent among earlier vertices. The construction imposes no restriction on the edge type or on the parent component. Lemma 2 follows by induction.

## 5. Adding every prescribed edge and realizing arbitrary spectra

First suppose the union G∪H is connected. Select a spanning tree T. For each of its edges choose one graph containing it, assigning the tree edge type e=1 for G or e=0 for H, and use its prescribed sign. If the tree edge belongs to both graphs, the other copy is not included yet. The remaining prescribed independent matrix entries (all edges outside the mixed T, including any other copy) form a finite vector y. Put those entries equal to y, symmetrically, while keeping all permanently absent entries zero.

By Lemma 2, we have a real analytic pair A(a),B(a) for the mixed T with exact signed supports and coefficient map a. Add y to the indicated matrix positions to define \(A(a,y),B(a,y)\), and let \(\mathcal C(a,y)\) be their characteristic coefficient vector. This is real analytic, since determinant coefficients are polynomials in matrix entries. At y=0 one has exactly \(\mathcal C(a,0)=a\); in particular its partial derivative in a at (0,0) is the identity. Apply the analytic inverse function theorem to solve \(\mathcal C(a,y)=b\) for a as a real analytic function of (b,y) in an open neighborhood of (0,0). Choose a fixed sufficiently small y with its every entry nonzero and of the required sign; if no edges remain to add, take the empty vector. Then for an entire open neighborhood of b=0, the pair has all requested edges with the correct signs: the old tree edge signs persist by continuity near a=0, and the remaining ones are fixed. Diagonals remain unrestricted. This proves the connected union local statement.

The connected local statement has an additional important property. Fix the marked root u used in Lemma 2. At (a,y,z)=(0,0,0) its complementary principal submatrix is invertible. By continuity of its determinant in the real parameters (a,y) and the complex variable z, there is a neighborhood of (a,y)=(0,0) and some radius ρ>0 such that this submatrix remains invertible for every complex |z|<ρ. Shrink the above parameter neighborhoods and choose the fixed y sufficiently small to lie within this neighborhood for all target b sufficiently close to zero. Then at any root z of the realized determinant with |z|<ρ, the pencil has rank exactly n−1, because its determinant vanishes and the complementary (n−1)-square block is invertible. This also holds for n=1 with the empty block convention.

For an arbitrary target monic real p of degree 2n, let \(p_R(z)=R^{-2n}p(Rz)\). Its coefficient vector tends to zero as R→∞. Therefore for sufficiently large positive R the connected union construction realizes \(p_R\) by A,B in the prescribed signed classes. Replace A by RA and B by \(R^2B\). Then
\[
 \det(z^2I-z(RA)-R^2B)
  =R^{2n}\det((z/R)^2I-(z/R)A-B)
  =R^{2n}p_R(z/R)=p(z).
\]
Positive scaling preserves every sign and zero. No bound on the magnitude of the entries was imposed or is claimed. We may further increase R so that all roots of the scaled polynomial p_R lie within |z|<ρ. For each such root, the eigenspace of the block companion is precisely the set of vectors (zv,v) with v in the pencil kernel, by its two block equations. Its dimension is therefore one. Over the complex numbers this is equivalent to a single Jordan block for each distinct eigenvalue, so the companion is cyclic (nonderogatory). The scaling above preserves this property: the final companion is similar to R times the scaled companion by the block diagonal matrix diag(RI,I). Thus, if G∪H is connected, the theorem realizes every spectrum with maximal Jordan-chain length at each eigenvalue. This is a particular realized Jordan form, not a claim of arbitrary prescribed Jordan structure.

If the union is disconnected, let its component sizes be \(n_1,\ldots,n_k\) with sum n. Every monic real polynomial of even degree 2n can be factored over the reals into n monic real quadratics: pair nonreal roots with their complex conjugates, and pair the remaining real roots arbitrarily (their number is even), respecting all multiplicities. Assign \(n_i\) of the factors to component i. Apply the connected construction to each component with the product polynomial of its factors. The block diagonal pair A,B in the common component decomposition has the full required signed support, and its determinant is the product p. This proves Theorem 1. In the disconnected case each allocated component companion is cyclic by the connected argument, although the whole companion need not be cyclic when a repeated root is allocated across multiple components.

## 6. Mechanism and relation to the star case

The star case admits a particularly direct residue construction: unit-circle conjugate leaf roots can be ordered with A-leaf and B-leaf types assigned different starting angles; the cofactor sign alternates exactly so that the edge squares are positive. That route also constructs regular monomial pencils. The preceding arbitrary-tree induction subsumes the star result, so no separate hypothesis on dominating vertices, Hamilton paths, or vertex symmetries remains.

The general new mechanism is not just the operation of adding small edges. It is the exact order decomposition (7). Attachments across an A-edge forest may be invisible at zero; the cofactor vanishes to a geometrically determined order, but its first nonzero term after factoring the determinant has a strictly positive coefficient. Choosing a matching power of r in the edge square makes that term survive in the scaled polynomial. The limiting residue condition is always a single conjugate pair with angle \(\pi/N\), for an even positive integer N. Its two real degrees of freedom have independent real and imaginary coefficient derivatives. This is what makes arbitrary attachment sites possible.

The constructive argument is local and existential. It gives algebraic/analytic existence without numerical conditioning estimates, bit complexity, rationality of entries, restrictions on diagonals, or arbitrary prescribed companion Jordan forms beyond the cyclic connected realization above. It does not assert that both matrices can be simultaneously made positive or negative definite, or that the signs of their diagonal entries can be prescribed.

## References

[1] A. H. Berliner, M. Catral, M. Cavers, S. Kim, P. van den Driessche, *An inverse eigenvalue problem for structured matrices determined by graph pairs*, Linear Algebra and its Applications 699 (2024), 586–603. DOI: https://doi.org/10.1016/j.laa.2024.07.007. Publisher abstract read; journal full article body was not accessible in the current research session, so antecedent details beyond the abstract are not asserted.

[2] ILAS 2026 meeting, contribution on the inverse eigenvalue problem for graph pairs, 21 May 2026, https://indico.math.vt.edu/event/2/contributions/142/ . The meeting material restates the arbitrary graph-pair question, with the precise companion matrix and arbitrary conjugation-invariant spectrum; see also actual Book of Abstracts p. 65, https://ilas2026.math.vt.edu/docs/ILAS2026-Book-Of-Abstracts.pdf#page=65 .

## Verification and prior-art scope

This full proof was derived after an independently reviewed dominating-union/star proof. The latter is subsumed here and is not proposed as a separate publication. The current exact source search found the primary 2024 article abstract and the 2026 conference question; the latest independent raw WRS index (14,045) and AIRR registry (5,279) at 20:59 UTC, January 1, 2027, returned no exact title/author/graph-pair inverse-eigenvalue match. Three independent cold proof audits passed the exact 22,959-byte full-tree draft: each reconstructed the principal cofactor identity and all-parameter distance vanishing, signed leading coefficient, scaled analytic interpolation and invertible residue Jacobian, positive semidefinite rank and kernel preservation, signed surplus edges, scaling and disconnected factor grouping. The connected cyclic refinement adds a complementary-principal-submatrix argument in Section 5. A cold audit reconstructed its uniform complex-root neighborhood, eigenspace kernel correspondence, one-block conclusion and weighted similarity, with no gap. Fresh own-repository recursive tree e723cfc95efae943c3f93b65eb750ccd74c219d8 at 21:02 UTC, January 1, 2027, returned no matching path under case-insensitive graph-pair inverse and Berliner–Catral aliases. No first-priority claim is made beyond the literal theorem and explicitly scoped source check.

