# Freeness of maximal-minor determinantal arrangements: complete classification by a generic Jacobian obstruction

January 2, 2027. Mathematical manuscript.

## 1. Exact source question and theorem

Marek Janasz, *Geometry of some determinantal arrangements*, arXiv:2610.13291v1 (October 9, 2026), https://arxiv.org/html/2610.13291v1, studies the reduced divisor
\[
 D_{m,n}=\left\{\prod_{I\subset[n],\,|I|=m}\Delta_I=0\right\}
 \subset \mathbb C^{m\times n},\qquad 1\le m<n,
\]
where \(\Delta_I\) is the maximal minor on columns \(I\). A divisor is free at a point if its module of logarithmic vector fields is free over the corresponding local analytic ring. Janasz's literal Conjecture 7.4 asks whether freeness holds exactly for \(m\le2\) or \(n=m+1\), whether otherwise the nonfree locus contains every matrix of rank at most \(m-1\), and whether for \(m=n-2\) the nonfree locus is exactly that rank-deficient locus. His Theorem B settles nonfreeness and the exact nonfree locus in size \(3\times5\) by computer-assisted proof; Table 1 adds nonfreeness for \(4\times6,5\times7,3\times6\). Proposition 7.3 shows the generic rank-three transversal arrangement is itself nonfree. But freeness of a family divisor does not in general imply freeness of its transverse arrangements, so that proposition alone does not settle the conjecture.

**Theorem 1.** All three assertions of Conjecture 7.4 hold. In particular for \(3\le m\le n-2\), every rank-deficient matrix belongs to the nonfree locus, and when \(n=m+2\) every full-rank matrix belongs to the free locus.

We prove the missing negative direction by analyzing the **absolute** Jacobian of the generic three-dimensional arrangement family, including the parameter derivatives. A Hilbert-series identity for a free syzygy module contradicts explicit low-degree syzygies. The proof uses characteristic zero; it does not assume that a nonfree transverse arrangement implies a nonfree total divisor.

## 2. Generic three-dimensional pair-plane family

Let \(N\ge5\), and take \(N\) generic ordered projective points in \(\mathbb P^2\), represented by nonzero columns \(P_j\in\mathbb C^3\). The corresponding universal pair-plane arrangement family is
\[
 F(P,z)=\prod_{1\le i<j\le N}\det(P_i,P_j,z),\qquad z\in\mathbb C^3.
 \tag{1}
\]
On the open parameter set where the first four points form a projective frame, a projective transformation and independent rescalings reduce to
\[
 P_1=e_1,\quad P_2=e_2,\quad P_3=e_3,\quad
 P_4=(1,1,1)^T,\quad
 P_j=(1,t_{j,1},t_{j,2})^T\quad (5\le j\le N).
 \tag{2}
\]
The latter affine charts may be imposed generically. This is a rational local coordinate change on the generic parameter set: choose the three independent representative columns as a matrix, then scale diagonal coordinates by the components of the transformed fourth point, all nonzero, to fix its projective position. Rescale remaining representatives using their first component. The discarded coordinates (projective frame, representative scalings) give a smooth factor. The transformation of \(z\) is linear invertible depending on the frame, and the product (1) is multiplied by a nowhere-zero parameter factor. Thus the original family is locally isomorphic, up to a smooth factor and a unit in its reduced equation, to (1) in the normalized coordinates (2).

Put \(q=2N-8,\ L=\binom N2,\ K=\mathbb C(t_{5,1},t_{5,2},\ldots,t_{N,2})\), and write \(S=K[z_1,z_2,z_3]\), graded by z-degree. The absolute Jacobian ideal is
\[
 J=(F_{z_1},F_{z_2},F_{z_3},F_{t_1},\ldots,F_{t_q})\subset S .
 \tag{3}
\]
Here the last derivatives are taken in the indicated independent rational parameters before regarding the result as a polynomial over \(K\). Since \(F\) is homogeneous of z-degree \(L\), \(F=L^{-1}\sum z_iF_{z_i}\in J\). Under the coordinate changes and unit multiplication just described the absolute Jacobian ideal **including \(F\)** transforms by the chain rule, so it can be computed before or after frame normalization. In the original variables the additional derivatives along the discarded smooth factors contribute no new generators to this ideal after changing coordinates.

We shall show that the family is not free at the generic point \(z=0\), i.e. in the local ring \(S_{(z_1,z_2,z_3)}\) with the absolute logarithmic module inherited from all \(q+3\) coordinates. Nonfreeness of that module proves nonfreeness at generic complex points of the zero section. Indeed its algebraic nonfree locus is closed (by local presentation/Fitting ideals); formal/analytic freeness agrees with algebraic local freeness for this finite polynomial module by faithful flatness of completion, or by the analytic local criterion after extension. This permits using the generic field \(K\).

## 3. The exact saturated projective Jacobian length

For generic \(P_j\), the pair-lines in the projective \(z\)-plane have exactly two types of intersections: the \(N\) original points \(P_j\), each incident to \(M=N-1\) lines, and \(3\binom N4\) double points given by intersections of lines on two disjoint pairs. Each latter point is on exactly two lines and distinct from the others. This is Janasz Proposition 7.3; equivalently the remaining coincidences are proper closed conditions on generic point configurations. The counting is over an algebraic closure of \(K\), which preserves lengths and graded freeness by scalar extension.

At a double point, the Jacobian ideal localized there is the maximal ideal in two analytic coordinates: the reduced equation is a unit times a product of two transverse coordinate functions. Its projective scheme length is one.

At a vertex \(P_i\), use the unnormalized variables \(P_j\) temporarily, as allowed by the chain rule in §2. Choose a projective chart containing \(P_i\), and use moving centered affine \(z\)-coordinates \((u,v)\) with \(P_i\) at their origin. Every incident line is represented by a nonzero linear homogeneous form \(\ell_j(u,v;P)\), \(j\ne i\), and the other factors of \(F\) are units near this point. The equation is thus a unit times
\[
              g(u,v;P)=\prod_{j\ne i}\ell_j(u,v;P).
\]
At the fixed generic parameters the \(M\) linear forms are pairwise nonproportional. All derivatives of this equation, including parameter derivatives and the equation itself, generate the same local ideal as \(g,g_u,g_v\) and its parameter derivatives. The coordinates moving the center are included in the chain rule; they only contribute ordinary spatial derivatives. Consequently the ideal is contained in
\[
              (g_u,g_v)+(u,v)^M .                 \tag{4}
\]
We prove equality. In the raw parameter family an independent infinitesimal displacement of \(P_j\), \(j\ne i\), can rotate the line through \(P_i,P_j\) with nonzero first-order slope change while leaving all other incident line directions fixed. Concretely, in the centered affine chart choose a velocity of the representative \(P_j\) not tangent to the current line (or use a different chart for \(P_j\)); the projective line pencil through \(P_i\) then changes to first order, independently for each j. Therefore a corresponding parameter derivative of \(g\), at the fixed parameters, is
\[
           \widetilde\ell_j\prod_{k\ne i,j}\ell_k
\]
where \(\widetilde\ell_j\) is not proportional to \(\ell_j\). These \(M\) homogeneous forms of degree \(M\), together with \(g\), span the entire degree-\(M\) polynomial space in \(u,v\), of dimension \(M+1\): evaluation on a nonzero vector on each of the \(M\) distinct lines shows that the former forms are linearly independent modulo \(g\), vanishing on every such line except their own. Multiplication by local ring elements therefore gives all of \((u,v)^M\). Formula (4) is exact, also for the normalized absolute Jacobian, since the coordinate change only discarded smooth variables and its chain rule preserves the ideal including the equation.

The two homogeneous derivatives \(g_u,g_v\) of degree \(M-1\) are linearly independent. A constant linear dependence would make \(g\) a power of one linear form after a change of coordinates, contradicting the existence of \(M\ge4\) distinct lines. Thus the quotient of the local plane ring by (4) has length
\[
         \sum_{k=0}^{M-2}(k+1)+(M-2)
              =\frac{M(M-1)}2+M-2 .
\]
There are no additional projective points in its support because at a point belonging to just one reduced factor, an ordinary spatial derivative is a unit. It follows that the Hilbert polynomial of \(S/J\) is the constant
\[
 \tau=N\left(\frac{(N-1)(N-2)}2+N-3\right)
                           +3\binom N4 .           \tag{5}
\]
This calculation does not require \(J\) to be saturated; a possible embedded contribution at the homogeneous maximal ideal affects only finitely many graded pieces. In particular \(\dim(S/J)=1\).

## 4. Minimal generators and the first possible syzygy degree

The three spatial partials in (3), each of degree \(L-1\), are independent over \(K\). Otherwise a constant vector \(c\ne0\) would satisfy \(c\cdot\nabla_z F=0\); reducing the product derivative modulo each distinct linear factor \(\ell_{ij}\) gives \(\ell_{ij}(c)=0\) for every pair. The arrangement is essential, so \(c=0\), contradiction.

We claim there is no nonzero homogeneous syzygy of degree \(L\) between these three partials and the \(q\) degree-\(L\) parameter partials. Such a syzygy would be
\[
           (Az)\cdot \nabla_z F+\sum_{\nu=1}^q b_\nu F_{t_\nu}=0,
           \qquad A\in K^{3\times3},\ b_\nu\in K .
 \tag{6}
\]
Write \(\delta=\sum b_\nu\partial_{t_\nu}\). Reducing (6) modulo each distinct linear factor yields
\[
           \delta\ell_{ij}+\ell_{ij}A
                       =\lambda_{ij}\ell_{ij}
 \tag{7}
\]
as linear forms, since the other factors are relatively prime to that factor. Differentiate the identities \(\ell_{ij}(P_i)=0\). By (7),
\(\ell_{ij}(\delta P_i-AP_i)=0\). The intersection of the planes on all the lines incident to \(P_i\) is precisely \(\mathbb C P_i\), so \(\delta P_i-AP_i\in K P_i\). At the first four fixed frame points this implies that \(A\) preserves their projective directions. A matrix preserving \(e_1,e_2,e_3,(1,1,1)\) is scalar. It then follows at the remaining normalized points that \(\delta P_j\in K P_j\), and their first component is fixed to be one, so \(\delta P_j=0\). Therefore all \(b_\nu=0\). Finally Euler homogeneity in (6) forces the scalar \(A\) to be zero. This proves the claim.

In particular all \(q\) parameter partials are minimal generators and linearly independent modulo the span of the spatial partials with linear coefficients. The ideal \(J\) has exactly the minimal homogeneous generators in (3), of degrees \(L-1,L-1,L-1,L,\ldots,L\). All nonzero homogeneous syzygies have degree at least \(L+1\).

## 5. At least \(N-3\) independent syzygies of degree \(L+1\)

In the unnormalized family, the vector field which moves only \(P_i\) with velocity \(z\) annihilates (1) exactly. Each derivative of a determinant containing \(P_i\) gives a repeated column \(z\), and all other determinants are unchanged. Denote these \(N\) elementary vector fields by \(D_i\).

Pass to the normalized moving frame (2). The induced moduli parameter velocities have z-degree one: all frame transformations and representative rescalings depend rationally only on the point parameters, and the raw velocities are linear in \(z\). The velocity of the transformed \(z\) has degree two, by differentiating the parameter-dependent linear frame transformation. The normalized equation differs from the raw equation by a parameter unit. Thus the induced vector field \(E_i\) satisfies
\[
          E_i F = b_i(z)F
\]
for a linear homogeneous \(b_i(z)\in S\); the discarded smooth coordinate components only differentiate the unit factor, not the normalized equation. Subtract the vector field \((b_i(z)/L)\sum z_j\partial_{z_j}\). The result \(Y_i\) annihilates \(F\), has parameter coefficients of degree one and spatial coefficients of degree two, and gives a homogeneous syzygy of degree \(L+1\) among (3).

All of these assertions may be checked on the normalized frame itself, regarding the original \(P\)- and \(z\)-variables as freely varying before applying the frame chart. The normalization is a rational coordinate change defined on an open neighborhood of every generic frame, and its differential in the \(P\)-variables is well defined over \(K\).

We prove that the span over \(K\) of the \(N\) syzygies \(Y_i\) has dimension at least \(N-3\). Suppose \(\sum c_iY_i=0\) for constants \(c_i\in K\). Its parameter coefficients vanish, so the original point motion \(\delta P_i=c_i z\) induces no motion of normalized projective moduli. The common infinitesimal projective frame motion must then realize all point velocities: there is a common matrix \(B(z)\), depending linearly on \(z\) up to a scalar ambiguity, with
\[
                    c_i z-B(z)P_i\in K[z]P_i
                    \quad\text{for every }i
 \tag{8}
\]
as a polynomial identity (the scalar coefficient on the right may depend on \(z\)). This follows directly by differentiating the normalizing common projective matrix and representative scalars, or simply by the characterization of a zero tangent vector in the normalized moduli coordinates.

Use the fixed frame. Its first three columns in (8) imply
\[
          B(z)=z(c_1,c_2,c_3)+\operatorname{diag}(d_1(z),d_2(z),d_3(z)).
\]
At \(P_4=(1,1,1)\), we obtain
\[
          d_j(z)=\big(c_4-c_1-c_2-c_3\big)z_j+d(z)
\]
with the same scalar function \(d(z)\). For a remaining generic point \(P_i=(p_1,p_2,p_3)^T\), all entries nonzero, (8) at each \(z=e_j\) requires
\[
            c_i-(c_1p_1+c_2p_2+c_3p_3)
                       =(c_4-c_1-c_2-c_3)p_j.
 \tag{9}
\]
Indeed after dropping the common scalar \(d(z)P_i\), the vector in (8) is supported only on coordinate \(j\), and \(e_j\) is not parallel to \(P_i\). The generic \(P_5\) has distinct coordinates, so (9) forces \(c_4=c_1+c_2+c_3\). Then for every \(i\ge5\) equation (9) forces \(c_i=c_1p_1+c_2p_2+c_3p_3\). Thus the kernel has dimension at most three, as desired.

There are no syzygies of lower degree by §4. These \(N-3\) independent degree-\(L+1\) syzygies must therefore be members of a minimal graded generating space of at least that dimension in this degree. This argument does not need any classification of higher-degree logarithmic generators.

## 6. Hilbert-series contradiction to freeness

Suppose the absolute logarithmic derivation module were free at the generic zero-section point. Euler homogeneity splits it as the direct sum of the free Euler direction and the module of syzygies of the row (3): a log derivation \(D\) satisfies \(DF=aF\); subtract \((a/L)\sum z_j\partial_{z_j}\) to obtain a derivation annihilating \(F\). The splitting is valid in the local ring \(S_{(z)}\), with the parameter derivations interpreted as inherited absolute directions.

A direct summand of a finite free module over this local ring is free. Thus the localization of the graded syzygy module at \(z=0\) is free. Its homogeneous minimal generating set globally has the same size as the localized minimal generating set, by graded Nakayama. It follows that the global graded module is free: map a graded free module on these minimal generators onto the syzygies, whose free local rank is \(q+2\) (one nonzero row of length \(q+3\)); the map has zero kernel because the ranks agree over the fraction field and a free module is torsion-free. This supplies a graded resolution of \(S/J\)
\[
 0\to\bigoplus_{i=1}^{q+2}S(-L-d_i)
 \to S(-(L-1))^3\oplus S(-L)^q\to S\to S/J\to0 .
 \tag{10}
\]
By §4 every \(d_i\ge1\); by §5 at least \(N-3\) of them equal one.

The Hilbert series of (10) has numerator
\(P(t)=1-3t^{L-1}-qt^L+\sum_i t^{L+d_i}\)
and denominator \((1-t)^3\). By (5) the quotient has dimension one with eventual Hilbert function \(\tau\). Consequently \(P(1)=P'(1)=0\), \(P''(1)=2\tau\). Direct expansion gives
\[
     \sum_i d_i=L-3,\qquad
     \sum_i d_i^2=2\tau-L^2+3 .
 \tag{11}
\]
For clarity, the second relation follows by substituting the first into
\(\sum_i(L+d_i)(L+d_i-1)-3(L-1)(L-2)-qL(L-1)=2\tau\).

Put \(a=N-3\ge2\). Then \(q+2=2a\), and the explicit values from (5) are
\[
      \sum d_i=\frac{a(a+5)}2,\qquad
      \sum d_i^2=\frac{3a^2+7a}2 .
 \tag{12}
\]
Select \(a\) of the \(d_i\) equal to one. By Cauchy–Schwarz the other \(a\) satisfy
\[
       \sum_i d_i^2\ \ge\ a+
                   \frac{\big(a(a+5)/2-a\big)^2}{a}
           =a+\frac{a(a+3)^2}{4}
           =\frac{3a^2+7a}{2}+\frac{a(a^2-1)}4 .
\]
This contradicts (12) since \(a\ge2\). The generic three-dimensional pair-plane **family** is therefore not free. Note that the argument is wholly at the generic family point and includes moduli directions. It does not infer a statement about the total family from nonfreeness of its fixed-parameter transversal.

## 7. Determinantal arrangement charts and all ranks

Return to \(D_{m,n}\), \(3\le m\le n-2\). At a generic matrix of rank \(m-1\), choose \(m-1\) independent columns and trivialize them by invertible row operations, in a smooth local chart. Explicitly, the matrix with these chosen columns admits a smoothly varying invertible extension to a full basis; applying its inverse on the left makes the first \(m-1\) columns \(\begin{pmatrix}I_{m-1}\\0\end{pmatrix}\). The remaining block consists of arbitrary entries \(X\in\mathbb C^{(m-1)\times r}\) and a last row \(z\in\mathbb C^r\), where \(r=n-m+1\ge3\). The original chosen-column coordinates give a smooth factor and the row operations multiply each maximal minor by a local unit. This is precisely Janasz's rank-\((m-1)\) chart, Proposition 7.1.

The divisor in this chart is the family of hyperplanes in \(\mathbb C^r\) spanned by every \(r-1\) of the \(n\) generic Gale vectors consisting of the \(m-1\) rows of \(X\) and the \(r\) coordinate vectors. To check this directly, each maximal minor has a linear form in \(z\), vanishing if \(z\) equals a selected row of \(X\) that duplicates a row in the minor, or an omitted coordinate vector. These account for exactly \(r-1=n-m\) independent vectors. Conversely every such subset is associated with the complementary maximal minor. This is the chart formula of Proposition 7.1.

If \(r=3\), there are precisely \(N=n=m+2\) generic Gale points and (after the three coordinate frame points) freely varying other point coordinates. Removing representatives and normalizing the fourth point as in §2 gives the same family as (1)–(2) times a smooth factor. §§3–6 prove generic rank-\((m-1)\) nonfreeness.

If \(r>3\), fix the subspace \(U=\operatorname{span}(e_1,\ldots,e_{r-3})\) of the Gale coordinate frame. At generic \(X\), every \(r\) Gale vectors are independent. Hence a spanning hyperplane from an \(r-1\)-subset contains \(U\) if and only if the subset includes all of \(e_1,\ldots,e_{r-3}\): if it omits one, independence excludes that vector from the hyperplane. Choose \(z_0\in U\) outside every hyperplane that does not contain all of \(U\), possible because finitely many proper subspaces cannot cover \(U\). At this point every factor from a hyperplane not containing \(U\) is a unit, also in a sufficiently small parameter and spatial neighborhood.

The remaining hyperplane factors are exactly those spanned by \(U\) and pairs from the remaining \(N=n-(r-3)=m+2\) Gale vectors. They depend, up to unit factors, only on the three-dimensional quotient by \(U\): extend the coordinate vectors spanning \(U\) to the fixed full coordinate basis and expand the determinant along these coordinate columns. The quotient variable \(z'\) is zero at \(z_0\), the surviving coordinate vectors are the three remaining basis vectors, and the projected rows of \(X\) vary freely in three dimensions. All other coordinates, including the \(U\)-coordinates of \(z\) and of the remaining rows of \(X\), are smooth factors. Thus near generic such \((X,z_0)\) the divisor is precisely the nonfree generic pair-plane family of §§2–6 times a smooth factor.

Freeness of a divisor germ is unchanged by adding smooth product coordinates or multiplying its local reduced equation by a unit. The unit case is immediate from \(D(uf)\in(uf)\iff Df\in(f)\) for invertible \(u\); the product case follows from the direct sum with the free derivatives of the extra coordinates and faithful flatness/local projectivity (see also Janasz Lemma 2.1). Accordingly these points are nonfree. Since \(z_0\) can be chosen arbitrarily close to zero in \(U\) (homogeneous scaling preserves the finite excluded subspaces), and the nonfree locus of a coherent logarithmic module is closed, the point with \(z=0\) and the same generic \(X\) is nonfree. Equivalently this reasoning holds over a nonempty Zariski open parameter set of \(X\)'s on which the three-dimensional pair-plane family has nonfree zero sections; the free locus is open and nonfreeness extends to its closure. Thus in either case \(r=3\) or \(r>3\) the generic rank-\((m-1)\) stratum consists of nonfree points. Its closure is the entire irreducible determinantal rank-\(\le m-1\) variety, so every rank-deficient matrix is nonfree. Irreducibility follows, for example, by the dense parameterization as products of full-rank \(m\times(m-1)\) and \((m-1)\times n\) matrices, whose product image has precisely rank at most \(m-1\) and includes every such matrix.

For completeness, the positive direction is entirely prior: \(D_{1,n}\) is a normal-crossing divisor; \(D_{m,m+1}\) is a linear free divisor by the classical Buchweitz–Mond result cited by Janasz; and \(D_{2,n}\) is free by Yim's Theorem 3.3 (also proved in Janasz Appendix B). Finally if \(m=n-2\), at every full-rank point the determinantal germ is smoothly equivalent to the \(D_{2,n}\) germ by local Gale duality (Janasz Theorem C(1), Corollary 5.2). This supplies the exact nonfree locus in that case. All the positive results and chart descriptions are explicitly imported, not claimed as new.

The classification, the full containment of the rank-deficient locus, and the exact codimension-two-column case therefore establish all assertions of Conjecture 7.4.

## 8. Antecedents and verification

[J] Marek Janasz, *Geometry of some determinantal arrangements*, arXiv:2610.13291v1, actual source §1 Theorems B/C, §7 Proposition 7.1, Proposition 7.3, Table 1 and Conjecture 7.4. https://arxiv.org/html/2610.13291v1 . Credits the prior computer-assisted small cases, transversal nonfreeness, charts, and full-rank Gale duality. The key distinction is the absolute parameter-derivative Jacobian and forced graded syzygies, which avoid assuming freeness of the total family from freeness of a single transverse slice.

[Y] Arnold Yim, *Homological Properties of Determinantal Arrangements*, arXiv:1506.05145v2 (July 12, 2015), Theorem 3.3 and Question 3.4, https://arxiv.org/abs/1506.05145v2 .

The ordinary commutative-algebra tools used are homogeneous Nakayama, finite free module rank, Euler splitting, Hilbert series of a free graded resolution, and local analytic/algebraic freeness of coherent sheaves. No computational Gröbner certificate is used in this proof. Independent verification by the director, combinatorics, and prior-art lanes reconstructed the generic Jacobian family, Hilbert-series obstruction, larger Gale quotient reduction and component corollary (HARD).


## 9. Additional codimension-three components of the nonfree locus

**Corollary.** For \(3\le m\le n-2\), each subset \(I\subset[n]\) of cardinality \(m+2\) gives a distinct irreducible codimension-three component of the nonfree locus:
\[
       Z_I=\{M:\operatorname{rank} M_I\le m-1\}.
 \tag{13}
\]
In particular there are at least \(\binom n{m+2}\) irreducible components of the nonfree locus. If \(n>m+2\) then each of these components has a dense open subset of full-rank matrices. We do not assert that these are all components.

**Proof.** Choose the columns indexed by \(I\) generically within a fixed \((m-1)\)-dimensional subspace, so every \(m-1\) of them are independent. Choose the other columns generically in \(\mathbb C^m\). Every maximal minor not contained in \(I\) is nonzero for a nonempty open set of these choices: its at most \(m-1\) selected special columns are independent and can be extended to a basis using its selected extra columns. Each such nonvanishing is a nonempty Zariski open condition on the extra columns, so all the finitely many conditions hold simultaneously. The germ of the full divisor at a generic such matrix is therefore the germ of \(D_{m,m+2}\) on the columns in \(I\), times a smooth factor and a unit. Theorem 1 proves nonfreeness. The closed nonfree locus contains the entire irreducible \(Z_I\), by density of these choices within the rank-\((m-1)\) stratum of that submatrix (one can vary the chosen subspace, equivalently apply invertible common left row changes). The standard determinantal dimension formula, or the free \((m-1)\)-column chart of §7, gives codimension \((m-(m-1))((m+2)-(m-1))=3\).

The logarithmic derivation module of a reduced divisor in smooth affine space is reflexive, and therefore free at every codimension-at-most-two point. Here the standard reflexivity fact has a direct verification. With \(R\) the polynomial coordinate ring (or a regular local coordinate ring), view the module \(D=\{v\in R^{mn}:v(f)\in(f)\}\) inside the fraction-field vector space. Both ordinary coefficients and divisibility by the reduced equation \(f\) can be checked at every height-one localization of the normal domain \(R\). Thus \(D=\bigcap_{\mathrm{ht}\,\mathfrak p=1}D_{\mathfrak p}\) within that vector space; the height-one modules are torsion-free and free over the corresponding discrete valuation rings. This is the usual normal-domain criterion for reflexivity of a finite torsion-free module. Over a regular local ring of dimension at most two, a finite reflexive module is free (Serre depth \(S_2\) and the Auslander–Buchsbaum formula, with the cases of dimensions zero and one immediate). It follows that every component of the nonfree locus has codimension at least three. An irreducible codimension-three subvariety \(Z_I\) contained in that locus must consequently be an entire irreducible component, since strict inclusion of irreducible closed subvarieties increases dimension. For \(J\ne I\) of the same size, a generic point of \(Z_I\) chosen above has a nonzero mixed maximal minor supported in \(J\), so does not belong to \(Z_J\); hence the components are distinct. When there are extra columns at all, the same mixed-minor condition gives full rank generically. \(\square\)

## 10. Independent exact finite diagnostic

The supplementary diagnostic at \(\texttt{JanaszPairPlaneJacobianExactFiniteFieldDiagnostic-20270102.js}\) constructs the actual normalized polynomial \(F\), its three spatial and \(2N-8\) parameter derivatives, then computes exact sparse column ranks modulo the prime 100003. For \(N=5,6,7,8,9,10\) the observed dimensions of homogeneous syzygies of degree \(L\) are all zero, and those of degree \(L+1\) are exactly \(2,3,4,5,6,7\) respectively. This is an independently executed sanity check of the degrees, not a proof over characteristic zero or for every N; §§3–6 supply that proof. The companion script is portable JavaScript (Node or V8).

## 11. Current source and independent novelty gate

The actual source arXiv:2610.13291 is still at its October 9, 2026 v1 (submission history directly checked January 2, 2027). Focused present searches for Janasz/Yim maximal-minor arrangement freeness and Conjecture 7.4 returned that paper and adjacent selected-minor arrangements, not an exact resolution of the full three clauses. Fresh broad screening at 11:36 UTC January 2, 2027 of WRS 14,045 and AIRR 5,377 records using determinantal divisor, maximal-minor freeness, Jacobian syzygy and author aliases produced no direct match. The complete own repository tree at the independently checked pin be6d1f6178 also contained no corresponding result. The original positive cases, transverse arrangements, exact small computer-assisted cases and Gale charts are explicitly credited. No external peer review or Lean formalization is claimed.
