# Two few-facet reconstruction questions from AIM 2013: sharp-order moment degree and a sharp facet-budget boundary for sectional stability

January 2, 2027. Exact and worst-case quantitative results.

## 1. The historical questions and the answers

The AIM workshop *Sections of convex bodies* in August 2013 collected two explicit reconstruction questions in §10 of its proposed problems [AIM, pp. 5–6]. The first considers the normalized moment tensors of the uniform probability distribution on a \(d\)-dimensional polytope with \(dt\) facets, for fixed positive integer \(t\), and asks whether some number \(k(t)\) of its first moment tensors suffices for injectivity, independently of \(d\). The second asks whether, for each such \(t\), relative central sectional areas known uniformly to within an inverse polynomial \(d^{-t'}\) determine an isotropic centrally symmetric \(d\)-polytope with at most \(dt\) facets to Hausdorff error \(1/10\). The precise relative sectional data are
\[
 S_P(u)=\frac{|P\cap u^\perp|_{d-1}}{|P|_d},\qquad |u|=1 .
 \tag{1}
\]
Both general questions have negative answers. We give dimension-order optimal moment bounds, an exact reconstruction certificate, and a stronger superpolynomial counterexample for section data. We also determine the positive/vacuous lower facet-count regime of the second question, for the usual two isotropic conventions (volume one with scalar covariance, or covariance equal to the identity).

For a full-dimensional convex body \(K\subset\mathbb R^d\), let
\[
 M_\alpha(K)=|K|^{-1}\int_K x^\alpha\,dx,\qquad
 \alpha\in\mathbb Z_{\ge0}^d.
\]
Equality of moment tensors through degree \(k\) is precisely equality of these scalar moments for \(|\alpha|\le k\).

**Theorem 1 (moment identification).** Every full-dimensional \(d\)-polytope \(P\) with \(m\) facets is uniquely determined among **all** convex bodies with nonempty interior in \(\mathbb R^d\) by its normalized moments through degree \(2m\). The same data recover its facet hyperplanes by a positive semidefinite boundary moment matrix and exact polynomial factorization. In contrast, for every fixed integer \(t\ge2\) and every \(d\ge3\), there are distinct \(d\)-polytopes having exactly \(dt\) facets whose normalized moments agree through degree
\[
                         (t-1)d .                                  \tag{2}
\]
Thus the least worst-case number of degrees required for injectivity on this exact-facet class is between \((t-1)d+1\) and \(2td\), of optimal order \(\Theta_t(d)\). In particular no \(k(t)\) independent of \(d\) exists for any \(t\ge2\). The \(t=1\) class is empty, since a bounded full-dimensional polytope has at least \(d+1\) facets.

The explicit examples in (2) are rotated regular polygons times a common simplex; the underlying rotation-moment construction is already in our earlier Blakeslee manuscript [B], cited below. The new application is the exact linear facet budget and dimension obstruction, together with the matching-order upper certificate. Those explicit examples are congruent; literal injectivity in [AIM] concerns bodies in fixed coordinates. We also give in §4 a separate construction of **non-affinely-equivalent** pairs with matching degrees of order \(\sqrt d\), which disproves even injectivity up to affine equivalence with a dimension-independent degree budget. No claim is made that the linear lower bound holds modulo affine equivalence.

Call a centrally symmetric body isotropic in the volume-one convention if \(|P|=1\) and its uniform covariance is a scalar multiple of the identity. Alternatively fix covariance exactly equal to the identity. We prove the following for both conventions, applied consistently to both bodies.

**Theorem 2 (negative sectional stability).** For every fixed integer \(t\ge3\) and arbitrarily large dimensions \(d\), there are isotropic origin-symmetric polytopes \(P_d,Q_d\) with at most \(dt\) facets such that
\[
 d_H(P_d,Q_d)\ge\tfrac12,\qquad
 \sup_{u\in S^{d-1}} |S_{P_d}(u)-S_{Q_d}(u)|
 \le C^d d^{-d/2+C},                                                \tag{3}
\]
with numerical constants independent of dimension (depending at most on the choice of isotropic convention). In particular the sectional data are closer than every inverse polynomial, so the proposed stability implication in [AIM, §10.2] is false for every \(t\ge3\). The counterexample uses just \(2d\) and \(2d+2\) facets, respectively, and consists of an isotropic cube and the same cube with two opposite vertices truncated and then isotropized. No noisy reconstruction algorithm can distinguish these two bodies to error \(1/10\) on the stipulated uniform polynomial-accuracy input class: their corresponding data neighborhoods overlap for all large dimensions.

**Theorem 3 (positive \(t=2\) regime).** A centrally symmetric isotropic \(d\)-polytope with at most \(2d\) facets is an orthogonal image of a fixed cube, with scale fixed by the chosen isotropic convention. For any two such bodies, with \(\varepsilon=\sup |S_P-S_Q|\), one has the bound
\[
                         d_H(P,Q)\le C d\sqrt{\varepsilon}          \tag{4}
\]
for all \(d\ge2\), as a direct consequence of the already known quantitative cube-minimum theorem of Tang–Tkocz [TT, Theorem 3] and the elementary axis matching argument below. We also give a self-contained but weaker bound \(Cd^2\varepsilon^{1/4}\) by an elementary variance/fourth moment method. Consequently the literal inverse-polynomial stability assertion holds in this class, e.g. with some absolute integer \(t'\) large enough, since the constant in (4) is dimension independent. We do not claim an optimal exponent or an efficient oracle reconstruction algorithm in this exceptional positive case. For \(t=1\) the centrally symmetric class is also empty. Thus the exact integer facet-density boundary for the existence of a polynomial stability implication as stated is \(t=2\).

The results use two independent mechanisms. Cone-probability boundary moments give a polynomial vanishing certificate from normalized volume moments; oppositely truncated cube corners are nearly invisible in every central section uniformly in its normal, despite a fixed Hausdorff defect. These arguments do not infer arbitrary-measurable uniqueness from the convex-body result, do not assume a uniform density approximation from samples, and do not replace the two historical questions by different section or moment data.

## 2. Exact boundary moment matrix from normalized body moments

First center any full-dimensional convex body at its centroid. This point is strictly interior: a supporting hyperplane through a putative boundary centroid would have the body strictly on one side on an open set of positive volume, contradicting the first moment equality in that normal. Translation to this origin is permitted and determined by the first moments; the moments of translated coordinates through degree \(k\) are computed from the given ones by binomial expansion.

Let \(\rho_K(u)=\max\{r:ru\in K\}\). It is continuous strictly positive, and \(u\mapsto\rho_K(u)u\) is a homeomorphism from the sphere onto the boundary. Define the cone probability measure on the **physical boundary**, rather than its pushforward onto the space of normal directions, by
\[
 \nu_K=(u\mapsto\rho_K(u)u)_\#
 \left(\frac{\rho_K(u)^d\,d\omega(u)}
              {\int \rho_K(w)^d\,d\omega(w)}\right).
 \tag{5}
\]
This is supported on the entire \(\partial K\): every nonempty relatively open boundary patch corresponds to a nonempty open spherical patch, of positive spherical measure, and \(\rho_K>0\). Polar integration gives the exact identity
\[
 \int_{\partial K}x^\alpha\,d\nu_K(x)
 =\frac{d+|\alpha|}{d} M_\alpha(K)
 \tag{6}
\]
for every multi-index. Indeed both numerator integrals have angular factor \(u^\alpha\rho_K(u)^{d+|\alpha|}\); the radial integral in the body moment introduces \(1/(d+|\alpha|)\), while volume introduces \(1/d\). Equation (6) is also the divergence identity for \(x x^\alpha\), with normalized boundary flux measure \(x\cdot\nu\,dS/(d|K|)\), but the radial formula avoids any boundary differentiability assumption.

For \(r\ge0\) set up the matrix indexed by all multi-indices \(\alpha,\beta\) with \(|\alpha|,|\beta|\le r\),
\[
 H_r(K)_{\alpha,\beta}=
       \frac{d+|\alpha+\beta|}{d} M_{\alpha+\beta}(K).
 \tag{7}
\]
This is computable from the given body moments through degree \(2r\). By (6) it is positive semidefinite, and for any polynomial \(p(x)=\sum_{|\alpha|\le r}c_\alpha x^\alpha\),
\[
 c^T H_r(K)c=\int_{\partial K}p(x)^2\,d\nu_K(x).
\]
Since the integrand is continuous and the support is all of \(\partial K\), this vanishes iff \(p\) vanishes on the entire boundary. The equivalence \(c^TH_rc=0\iff H_rc=0\) follows from positive semidefiniteness. Thus the nullspace is exactly the coefficient vectors of polynomials of degree at most \(r\) vanishing on \(\partial K\). This is a body-volume-moment method; it does not use the distinct moments of surface area measures as functions of their outward normals.

### 2.1. The first nullspace identifies all facet planes

Suppose that \(P\) has exactly \(m\) facets with distinct supporting affine hyperplanes \(\ell_j(x)=0\), \(1\le j\le m\), with nonzero affine linear equations. Set
\[
                         p_P(x)=\prod_{j=1}^m \ell_j(x).
 \tag{8}
\]
Its degree is exactly \(m\), and it vanishes on all of \(\partial P\). Conversely, a polynomial \(p\) vanishing on \(\partial P\) vanishes on each facet, which contains a nonempty relatively open subset of its affine hyperplane. The restriction of a polynomial to an affine space is a polynomial in its affine coordinates, so vanishing on such a relatively open subset makes it vanish on the whole hyperplane. Therefore each distinct irreducible affine linear polynomial \(\ell_j\) divides \(p\). This divisibility follows after an affine coordinate transformation turning the hyperplane into \(x_1=0\), where zero restriction means the constant-in-\(x_1\) coefficient is the zero polynomial. The distinct factors are pairwise nonassociate primes in the real polynomial ring, so their product divides \(p\).

It follows that \(H_r(P)\) is nonsingular for \(r<m\), and \(H_m(P)\) has a one-dimensional nullspace generated by the coefficient vector of \(p_P\). More generally its higher-degree nullspace consists of polynomial multiples of (8) within the degree budget. With moments through \(2m\), one recovers a nonzero vector in this first kernel by exact linear algebra, factors it into its affine linear factors, and selects for each factor the halfspace that contains the known centroid (our origin) in its interior. Their intersection is exactly \(P\) by its facet representation. Restore the original centroid to recover it in the original coordinates.

This is an exact algebraic reconstruction procedure in terms of the number of moments supplied; no polynomial running-time claim in dimension with \(m=td\) is intended, since there are already exponentially many moments of the requisite degrees and arbitrary exact real input is not a bit-model input without further assumptions. If only an upper bound on \(m\) is given, find the first nonzero nullspace up to that bound. The method is a specialized convex-origin refinement of algebraic-boundary moment matrix ideas (see sources); the kernel correspondence follows directly from (5)–(7).

### 2.2. Uniqueness even against arbitrary convex competitors

Let \(Q\) be any full-dimensional convex body with the same normalized moments as \(P\) through \(2m\), with no bound on its number of facets or any smoothness assumption. Their centroids coincide; translate both as above. By (7) their matrices \(H_m\) coincide, so the polynomial \(p_P\) vanishes on the entire boundary of \(Q\). Thus
\[
                  \partial Q\ \subseteq\ \bigcup_{j=1}^m H_j,
           \quad H_j=\{\ell_j=0\}.                                \tag{9}
\]
We now show \(Q\) is itself a polytope with facet planes a subset of these \(m\) planes.

Distinct parallel planes have no intersections; every other pair intersection has affine dimension at most \(d-2\). The set \(\partial Q\cap H_i\cap H_j\) is relatively closed in \(\partial Q\) and has empty relative interior there. One way to see the latter without a regularity assertion about boundary parametrization is to use the radial homeomorphism from the sphere: if an open boundary patch lay in a dimension-\((d-2)\) affine space, all its radial directions would lie in the linear span of that affine space and the origin, of dimension at most \(d-1\). This is impossible for a nonempty open patch of the sphere. Hence the boundary points that lie on just one of the \(H_j\)'s are relatively dense, by the finite union of these nowhere dense closed sets.

Fix such a point \(y\). There is a neighborhood of \(y\) disjoint from every other \(H_i\), so the local boundary of the convex body lies in \(H_j\). We verify that this plane is supporting. Choose a supporting hyperplane \(J\) at \(y\), which exists by convexity. Near \(y\), radial directions from our interior origin form an open spherical neighborhood and hit \(\partial Q\) in \(H_j\); the plane \(H_j\) does not contain the origin (it is a facet plane of \(P\)). The radial projection restricted to the open hemisphere pointing toward \(H_j\) is a local homeomorphism from that plane to the sphere, with inverse obtained by solving its affine equation along each ray. Consequently the local patch of \(\partial Q\) in \(H_j\) contains a relative open neighborhood of \(y\) in \(H_j\). If \(J\ne H_j\), the plane \(H_j\) has points on both strict sides of \(J\) arbitrarily near \(y\), contradicting that supporting \(J\) has \(Q\) on one closed side. Thus \(H_j=J\) is supporting for \(Q\). This argument also covers boundary corners without assuming differentiability.

Let \(I\) be the subset of indices of the \(H_j\)'s that support \(Q\). By density and closedness, \(\partial Q\subseteq\bigcup_{j\in I}H_j\). The intersection \(Q'=\bigcap_{j\in I}H_j^+\), taking the closed sides containing the common interior origin, contains \(Q\). If it contained a point \(z\) outside \(Q\), the radial segment from the origin to \(z\) would leave \(Q\) at \(y=az\) for some \(0<a<1\); but that \(y\) lies strictly on the origin side of every selected plane because the origin does and \(z\) lies in their closed halfspaces. This contradicts the boundary containment. Thus \(Q=Q'\), and it is a bounded full-dimensional polytope with at most \(m\) facets, all from P's original planes and all with the same selected sides since the origin is interior to both.

We may now apply the same kernel argument in reverse, since the degree \(2m\) also covers \(2m_Q\), where \(m_Q\le m\) is Q's number of facets. Alternatively, the product \(p_Q\) of Q's facet factors belongs to the nullspace of \(H_{m_Q}(Q)=H_{m_Q}(P)\), so it must be divisible by all \(m\) distinct factors of \(p_P\). This forces \(m_Q\ge m\); hence all original facet planes occur and their sides coincide. Therefore \(P=Q\). This proves the stronger arbitrary convex competitor upper assertion in Theorem 1.

## 3. Exact linear lower bound with exactly \(dt\) facets

Fix \(t\ge2,d\ge3\), and set \(N=(t-1)d+1\ge4\). In the complex plane let \(A_N\) be a regular \(N\)-gon centered at zero, and let \(A_N'\) be its rotation by \(\pi/N\), which is not a symmetry of \(A_N\). For normalized uniform measure on \(A_N\), invariance under rotation by \(2\pi/N\) implies
\[
 \int z^a\overline z^{\,b}\frac{\mathbf1_{A_N}\,dz}{|A_N|}
 =0\quad\text{unless }N\mid(a-b).
\]
For \(a+b<N\), the only possibility for a nonzero value is \(a=b\), in which case the monomial itself is rotation invariant. Therefore \(A_N,A_N'\) have identical normalized moments of every degree at most \(N-1\). Complex monomials span real-coordinate polynomials of the same degree, so this gives precisely the tensor data in question.

This rotation moment obstruction, including ordinary Cartesian product extension in fixed dimension, is a known ingredient already used in our own [B] fixed-dimension sharp noisy-moment paper. We use it here with a different factor to meet the **exact** changing-dimension facet budget of [AIM], and claim no priority on the basic angular observation.

Let \(S\) be a full-dimensional simplex in \(\mathbb R^{d-2}\), with \(d-1\) facets. Set
\[
                         P=A_N\times S,\qquad Q=A_N'\times S .
\]
Facets of a Cartesian product of full-dimensional polytopes are precisely facets of one factor times the other full factor, because the exposed face for a split linear functional is the product of the corresponding exposed faces, and face codimensions add. Thus both have exactly \(N+(d-1)=dt\) facets. Their uniform probability measures are products, since Lebesgue measure factors. Hence their normalized moments through degree \(N-1=(t-1)d\) coincide, though the bodies are not equal in fixed coordinates. This proves (2).

For arbitrary fixed \(t\ge2\) and any proposed \(k(t)\), take \(d\) sufficiently large that \((t-1)d\ge k(t)\). The stated map cannot be injective. If it were asked to approximate these bodies from exact moments to a fixed absolute Hausdorff error rather than identify them exactly, we could dilate the two bodies by a common arbitrarily large factor, preserving all corresponding equalities of moments while making their strictly positive Hausdorff separation exceed any fixed tolerance. Since [AIM, §10.1] places no bound on scale, this also prevents that uniform fixed-degree approximation interpretation. We do not use dilation to prove any isotropic sectional instability; that next result works at fixed isotropic scale.

Together with §2, these examples establish the claimed dimension-order exact identification threshold. The exact least degree for every pair \(d,m\) is not determined by these bounds.

## 4. Even modulo affine equivalence, no dimension-independent degree count

For clarity about the congruence issue in §3, we prove a separate non-affine-equivalence obstruction. In the plane, consider strictly convex labeled \(N\)-gons with the labels in cyclic order, \(N\ge5\). Choose one such base polygon whose only affine automorphism is the identity. Such a polygon exists: the signed absolute areas of the consecutive triangles on triples \((i,i+1,i+2)\) can be made pairwise distinct. Start in the open set of strictly convex cyclically ordered coordinates, with positively oriented nondegenerate consecutive triples. The difference of any two such areas is a nonzero polynomial on this open set: one can vary a vertex belonging to one triple and not the other, and its triangle area changes nontrivially while the other does not. Thus outside finitely many proper algebraic zero sets all the consecutive triangle areas are distinct. Every affine automorphism of the polygon preserves ordinary area (absolute determinant one) and sends consecutive triangles to consecutive triangles, possibly reversing cyclic order. It must preserve each such triple as a set. For \(N\ge5\) the intersection of the three consecutive triples containing a specified vertex is exactly that vertex, so the vertex permutation is the identity. Fixing any three noncollinear vertices makes the affine map itself the identity.

Fix the first three vertices at the base positions and let the remaining coordinates vary in a small open neighborhood \(U\subset\mathbb R^{2N-6}\), preserving strict convexity and the cyclic vertex order. We may choose \(U\) so that no two distinct polygons in \(U\) are affinely equivalent. To verify this, if such pairs existed arbitrarily close to the base, take sequences converging to it and affine equivalences between the corresponding polygons. Each equivalence induces a vertex permutation. Pass to a subsequence on which that finite permutation is fixed. The affine map is determined by images of the three fixed noncollinear vertices, which converge to three distinct noncollinear base vertices, so the maps converge to an invertible affine automorphism of the base polygon. It must be the identity by construction. Hence the permutation is identity, and already each original map fixes our three fixed vertices and so is the identity, a contradiction to distinct polygons. This proves the small-neighborhood assertion.

The map taking a polygon in \(U\) to its normalized moments of positive degrees at most \(k\) is continuous. Indeed continuous changes of its finitely many vertex coordinates give Hausdorff convergence of the polygons, and their uniform probability moments converge because the bodies stay uniformly bounded, their boundaries have zero planar area, and their areas stay bounded away from zero. The target dimension is
\[
                              D_k=\binom{k+2}{2}-1.
\]
If \(2N-6>D_k\), this continuous map from a nonempty open subset of \(\mathbb R^{2N-6}\) to \(\mathbb R^{D_k}\) cannot be injective, by invariance of domain: otherwise compose it with the standard inclusion of the smaller Euclidean space into the larger one, obtaining an injective continuous map with non-open image, a contradiction. Thus two distinct members of \(U\) share all those moments; by construction they are not affinely equivalent.

With \(N=(t-1)d+1\) as in §3, take their products with the same \((d-2)\)-simplex. The products have exactly \(td\) facets and preserve the moment agreement. Any affine equivalence between them maps two-dimensional faces to two-dimensional faces with the same vertex count. For \(N\ge5\) the only \(N\)-gonal two-faces of the product are the polygon factor times a vertex of the simplex: every two-face of the simplex itself is triangular and a product of two edges is a quadrilateral. Hence the hypothetical equivalence restricts on one such face to an affine equivalence of the original two polygons, a contradiction. Thus the products are not affinely equivalent. For fixed \(t\), choose \(k=\lfloor c_t\sqrt d\rfloor\) with a suitable positive fixed \(c_t\) (e.g. \(c_t=\sqrt{t-1}\) for all sufficiently large \(d\)) so that \(2N-6>D_k\). This gives a lower bound of order \(\sqrt d\) even for identification modulo all affine transformations, in addition to the explicit \(\Theta(d)\) scope of literal injectivity in §3. No constructive algorithm for these existence examples is claimed.

## 5. Superpolynomial invisibility of two truncated cube corners

We now turn to the distinct central-section metrics of [AIM, §10.2]. Let \(a>0\) be a fixed scale and \(c=1\). For large \(d\) put
\[
 P=[-a,a]^d,\qquad
 Q=P\cap\{|\langle x,e\rangle|\le a\sqrt d-c\},\qquad
 e=\frac1{\sqrt d}(1,\ldots,1).
 \tag{10}
\]
Here \(P,Q\) are centrally symmetric and full-dimensional. \(Q\) has at most \(2d+2\) facets, so both fall under every fixed budget \(td\), \(t\ge3\), when \(d\) is large. The two corner caps are disjoint for \(a\sqrt d>c\). The point \(a(1,\ldots,1)\) of \(P\) has support excess \(c\) over \(Q\) in direction \(e\): indeed \(h_P(e)=a\sqrt d\) and \(h_Q(e)=a\sqrt d-c\), the second value attained at \(x=(a-c/\sqrt d)(1,\ldots,1)\) for large dimensions. Thus
\[
                               d_H(P,Q)\ge c.                        \tag{11}
\]
The point will remain far after isotropic adjustment despite the tiny volume of the removed caps.

Let \(\epsilon_d=(|P|-|Q|)/|P|\). In the positive cap use \(y_i=a-x_i\ge0\), so membership in that cap implies \(\sum_i y_i<c\sqrt d\). Ignoring the other coordinate upper bounds, the cap lies in a standard simplex of volume \((c\sqrt d)^d/d!\). The negative cap is congruent, hence
\[
                \epsilon_d\le \frac{2(c\sqrt d)^d}{d!(2a)^d}.       \tag{12}
\]
For every unit \(u\), uniformly bound the removed sectional volume in \(u^\perp\). Choose \(j\) with \(|u_j|=\max_i|u_i|\ge 1/\sqrt d\). Orthogonal coordinate projection onto the other \(d-1\) coordinates, restricted to \(u^\perp\), is a linear bijection with \((d-1)\)-Jacobian \(|u_j|\); equivalently graph parametrization over those coordinates has Jacobian \(1/|u_j|\). In the chosen cap coordinates, ignoring the missing coordinate \(y_j\) only enlarges its projected domain to \(\{y_i\ge0:i\ne j,\ \sum_{i\ne j}y_i<c\sqrt d\}\). Thus
\[
 0\le |P\cap u^\perp|_{d-1}-|Q\cap u^\perp|_{d-1}
 \le B_d:=\frac{2\sqrt d\,(c\sqrt d)^{d-1}}{(d-1)!}                  \tag{13}
\]
for every \(u\), even if a given section does not meet a cap. This uniform estimate is the key: it does not require that \(u\) be a generic normal or that the cap be remote from all central sections.

By the same projection parametrization, \(|P\cap u^\perp|_{d-1}\le\sqrt d(2a)^{d-1}\), so \(S_P(u)\le\sqrt d/(2a)\) uniformly. Since \(|Q|=(1-\epsilon_d)|P|\), formulas (12)–(13) imply
\[
 \sup_u |S_Q(u)-S_P(u)|
 \le\frac{\epsilon_d\sqrt d/(2a)+B_d/(2a)^d}{1-\epsilon_d}.           \tag{14}
\]
The right side is superpolynomially small in \(d\). The relative denominator in the historical problem is included exactly.

## 6. Isotropic normalization preserves the counterexample

The uniform covariance matrix of \(P\) is \(\beta I\), with \(\beta=a^2/3\). Because the sets are centrally symmetric, their centroids are exactly zero. Let \(\Sigma_Q=|Q|^{-1}\int_Q xx^Tdx\). Its difference from \(\beta I\) is bounded in operator norm by
\[
 \|\Sigma_Q-\beta I\|
 \le\frac{\epsilon_d\,\beta+\epsilon_d\,a^2 d}{1-\epsilon_d}
 =O_a(d\epsilon_d).                                                \tag{15}
\]
Indeed the total removed covariance integral is bounded by removed volume times \(\sup_{x\in P}|x|^2=a^2d\), and the adjustment of the volume factor contributes \(\epsilon_d\beta\).

For the covariance-identity convention choose \(a=\sqrt3\), so \(\beta=1\), and set \(B= \Sigma_Q^{-1/2}\); then \(BQ\) has covariance \(I\). For the volume-one scalar-covariance convention choose \(a=1/2\), so \(|P|=1\); first set \(A=\sqrt\beta\,\Sigma_Q^{-1/2}\) so \(AQ\) has scalar covariance \(\beta I\), and then \(B=|AQ|^{-1/d} A\), giving volume one and still scalar covariance. In either case
\[
                         \|B-I\|=O_a(d\epsilon_d).                  \tag{16}
\]
For the first step this follows by spectral calculus and (15), whose eigenvalues stay close to the positive \(\beta\). For the optional volume correction, \(|\log\det A|\le C_a d^2\epsilon_d\) by summing the log eigenvalues, and \(|\log(|AQ|)|\le C_a d^2\epsilon_d\) since \(|Q|=1-\epsilon_d\) in the volume-one case. Dividing its logarithm by \(d\) proves (16) for the additional scalar factor.

Let \(Q_d=BQ\), \(P_d=P\) with the appropriate scale \(a\). These are truly isotropic in the specified convention and have the same respective facet bounds as before. Moreover
\[
 d_H(Q_d,Q)\le\|B-I\|\,a\sqrt d=O_a(d^{3/2}\epsilon_d),
\]
so (11) gives \(d_H(P_d,Q_d)\ge1-o(1)\), in particular at least \(1/2\) for large \(d\).

It remains to control every direction of the relative section function **after** isotropic normalization. For any invertible \(B\), write \(v=B^Tu/|B^Tu|\); the restriction \(B:v^\perp\to u^\perp\) has \((d-1)\)-Jacobian \(|\det B|/|B^Tu|\). Indeed extend an orthonormal basis of \(v^\perp\) by \(v\); the volume of its image is that restriction Jacobian times \(|u\cdot Bv|=|B^Tu|\). Thus the exact normalized formula is
\[
                         S_{BQ}(u)=\frac{S_Q(v)}{|B^Tu|}.           \tag{17}
\]
It accounts for both possible scalar volume correction and anisotropic correction. By (16), \(|B^Tu|^{-1}=1+O_a(d\epsilon_d)\) and \(|v-u|=O_a(d\epsilon_d)\), uniformly in \(u\).

We need a dimension-controlled orientation estimate for the original cube, rather than a dimension-dependent radial Lipschitz estimate with exponentially large constants. Choose a rotation \(R\) taking \(u\) to \(v\), acting only on their span when they are distinct, with \(\|R-I\|\le C |u-v|\) (in fact equality for the planar rotation when they are not antipodal). For \(x\in P\), \(|x|\le a\sqrt d\), so \(|(Rx)_i|\le a(1+\sqrt d\,\|R-I\|)\). The same applies to \(R^{-1}\). Therefore, with \(\xi=\sqrt d\,\|R-I\|\),
\[
                  (1+\xi)^{-1}P\subset R^{-1}P\subset(1+\xi)P.
\]
Since \(|P\cap v^\perp|=|R^{-1}P\cap u^\perp|\), the two relative sectional quantities for \(P\) at \(u,v\) are within multiplicative factors \((1+\xi)^{\pm(d-1)}\). Here \(\xi=O_a(d^{3/2}\epsilon_d)\). The product \(d\xi\to0\) superpolynomially, and the earlier uniform bound of order \(\sqrt d\) for \(S_P\) yields
\[
                         |S_P(v)-S_P(u)|=O_a(d^3\epsilon_d).        \tag{18}
\]
This includes the possible isotropic axis rotation effects without requiring any differentiability of the cube's section function.

Combine (14), (17), (18), the bounds on \(|B^Tu|\) and \(\sup S_P\). Uniformly in \(u\),
\[
 |S_{Q_d}(u)-S_{P_d}(u)|
 \le C_a\left(d^3\epsilon_d+\frac{B_d}{(2a)^d}\right).               \tag{19}
\]
By \(d!\ge(d/e)^d\) or Stirling, (12) gives \(\epsilon_d\le 2(C_a/\sqrt d)^d\); similarly (13) divided by \((2a)^d\) is bounded by \(C_a^d d^{-d/2+O(1)}\). Thus (19) proves (3). For any fixed \(t'\), this bound is smaller than \(d^{-t'}\) for all sufficiently large \(d\), while the Hausdorff separation stays at least \(1/2\). This refutes the exact normalized relative central-section claim in [AIM, §10.2] for every fixed integer \(t\ge3\) in each isotropic convention. If the input is allowed polynomial additive error, take the pointwise average of the two exact relative-section functions as the common reported data; its error from each is smaller than the prescribed tolerance, but no single output can have Hausdorff error \(1/10\) from both by the triangle inequality. This also addresses the specified uniform-error reconstruction version for the negative facet regime, regardless of computational cost. No random-sample observation model is assumed.

## 7. Precisely the positive \(t=2\) sectional regime

A full-dimensional origin-symmetric polytope has facets in opposite parallel pairs, whose normal directions span \(\mathbb R^d\) because it is bounded. Thus it has at least \(2d\) facets. If at most \(2d\), there are exactly \(d\) pairs with independent normals, so it is a parallelepiped, a nonsingular linear image of the standard cube. If its uniform covariance is scalar, writing \(P=T[-1,1]^d\) gives covariance \(TT^T/3\) scalar, so \(T=aO\) for an orthogonal \(O\). The scale \(a\) is fixed to \(\sqrt3\) in the covariance-identity convention and to \(1/2\) in the volume-one one. Hence the class consists of rotated cubes of a fixed scale. The remaining issue is to prove a **polynomially stable** inverse for their relative section functions. We first give a direct stronger consequence of the known cube minimum stability theorem, then a separate elementary argument that already suffices for the qualitative polynomial assertion.

### 7.0. Direct consequence of the existing Tang–Tkocz theorem

The actual recent [TT, Theorem 3] states for the unit cube and a hyperplane H that its section volume ratio to the coordinate hyperplane section is at least \(1+\tfrac1{24}\min\{1,\delta(H)^2\}\), where \(\delta(H)\) is the minimum Hilbert–Schmidt distance of its orthogonal projection to a coordinate hyperplane projection. The estimate is dimension independent, and its hyperplane stability antecedent is Chasapis–Nayar–Tkocz [CNT]. We credit both theorems in this positive case; the present use is simply a consequence for the specified full-body data.

Let \(u_j\) be a P coordinate axis, and write its coordinates in the Q cube's orthonormal basis \(v_i\). Then \(S_P(u_j)=1/(2a)\), and the ratio of Q's section at \(u_j\) to its coordinate minimum equals \(2a S_Q(u_j)\le1+2a\varepsilon\). Apply [TT]: \(\min\{1,\delta^2\}\le48a\varepsilon\). For \(\varepsilon<1/(96a)\), some coordinate axis \(v_i\) satisfies \(\|u_ju_j^T-v_i v_i^T\|_{HS}^2=2(1-(u_j\cdot v_i)^2)\le48a\varepsilon\). Choose its sign to make the scalar product nonnegative. Then \(\|u_j-\sigma v_i\|^2=2(1-|u_j\cdot v_i|)\le48a\varepsilon\). For sufficiently small absolute \(\varepsilon\) these chosen axes are distinct, since two orthogonal unit vectors cannot both lie within distance \(1/4\) of one signed axis up to sign. Absorb signs and permutation into Q's orthogonal basis. Frobenius comparison of the two basis matrices now gives operator error at most \(\sqrt{48ad\varepsilon}\); the cube radius is \(a\sqrt d\), so matching corresponding points yields \(d_H(P,Q)\le C_a d\sqrt\varepsilon\). For larger errors the trivial diameter bound gives the same inequality with a larger fixed constant. This proves (4) exactly using [TT]. No first quantitative minimum theorem is claimed.

### 7.1. Near-minimal central cube sections pin a coordinate axis

Let \(U_1,\ldots,U_d\) be independent uniform variables on \([-1,1]\), and let \(w=(w_1,\ldots,w_d)\) be a unit vector. Put \(X_w=\sum_i w_i U_i\) and let \(f_w\) be its density. Zero coefficients may be omitted. Its density is symmetric and unimodal, by convolution of symmetric unimodal densities: this can be seen by writing each as a layer-cake mixture of uniform densities on centered intervals, whose convolutions are symmetric and decreasing away from zero; iteration preserves this property. In particular \(m=f_w(0)\) is its maximum. For a single nonzero coefficient use the usual uniform density at its interior point zero. The variance is \(1/3\), since \(\sum w_i^2=1\).

We use the elementary sharp variance lower bound under a uniform density cap. Put \(b=(2m)^{-1}\) and \(f_0=m\,\mathbf1_{[-b,b]}\), a probability density. Since \(f_w\le m\), the product
\[
              (x^2-b^2)(f_w(x)-f_0(x))\ge0
\]
almost everywhere (inside the interval both factors are nonpositive, outside both nonnegative). Integrating and using equal masses gives
\[
                     \Delta:=\tfrac13-\frac{b^2}{3}\ge0.
\]
Therefore \(b\le1\), \(m\ge1/2\), and equality forces \(f_w=f_0\) almost everywhere.

Suppose now \(m\le1/2+\eta\) with \(0<\eta\le1/2\). Then \(b\ge1/2\), \(1-b=O(\eta)\), and \(\Delta=O(\eta)\) with absolute numerical constants. For \(\xi=\sqrt\eta\), bound the mass outside \([-b,b]\) by splitting its near shell and its far part. On \(b<|x|\le b+\xi\) it is at most \(2m\xi\), and on \(|x|>b+\xi\) the weighted variance difference integral bounds it by \(\Delta/[(b+\xi)^2-b^2]\le C\eta/\xi\). Hence the outside mass is \(O(\sqrt\eta)\). Since inside \(f_w\le f_0\) and total masses coincide, their \(L^1\) difference is twice this mass, i.e.
\[
                               \|f_w-f_0\|_1\le C\sqrt\eta.
 \tag{20}
\]
Both densities are supported in \([-\sqrt d,\sqrt d]\), because \(\sum|w_i|\le\sqrt d\) and \(b\le1\). It follows that their fourth moments differ by at most \(C d^2\sqrt\eta\). Since the fourth moment of \(f_0\) is \(b^4/5=1/5+O(\eta)\), we have
\[
                  |\mathbb E X_w^4-1/5|\le C d^2\sqrt\eta.
 \tag{21}
\]
Direct independence and symmetry show
\[
 \mathbb E X_w^4
 =\frac15\sum_i w_i^4+\frac{6}{9}\sum_{i<j}w_i^2w_j^2
 =\frac13-\frac{2}{15}\sum_i w_i^4.
\]
Combining with (21), and \(\max_i w_i^2\ge\sum_i w_i^4\) (since \(\sum w_i^2=1\)), gives
\[
                    1-\max_i w_i^2\le C d^2\sqrt\eta.              \tag{22}
\]
The limiting case \(\eta=0\) follows from the exact variance equality and fourth moment identity (or by continuity in this inequality). Thus a near-minimal central section density, with a polynomially small excess, forces its normal polynomially close to a signed coordinate axis. We do not require a sharp general stability theorem for cube section minima. The underlying minimum bound is classical, while the explicit rough polynomial stability suffices here.

### 7.2. Recovering the orthogonal axes and Hausdorff control

Let \(P=aO[-1,1]^d,\ Q=aO'[-1,1]^d\) be the two fixed-scale cubes. Write \(u_1,\ldots,u_d\) for P's orthonormal edge directions and \(v_1,\ldots,v_d\) for Q's. For any body the relative central section function is the density at zero of its one-dimensional uniform projection (by Fubini or the slicing formula, valid at zero for these cubes). At P's coordinate axis \(u_j\), its density is \(1/(2a)\). Consequently if \(\sup |S_P-S_Q|\le\varepsilon\), the density at zero of \(\sum_i (u_j\cdot v_i)U_i\) is at most \(1/2+a\varepsilon\). The lower bound is always \(1/2\) as just proved. Apply (22) with \(\eta=a\varepsilon\) for small \(\varepsilon\). For each \(u_j\), some signed Q axis \(\sigma_j v_{i_j}\) satisfies
\[
 |u_j-\sigma_jv_{i_j}|^2=2(1-|u_j\cdot v_{i_j}|)
 \le 2(1-|u_j\cdot v_{i_j}|^2)\le C_a d^2\sqrt\varepsilon .
\]
Thus the distance is at most \(\zeta=C_a d\varepsilon^{1/4}\). If \(\zeta<1/4\), no two distinct orthogonal \(u_j\)'s can correspond to the same Q axis up to sign: after choosing signs, the two vectors would both be within \(\zeta\) of the same unit vector, giving absolute scalar product at least \(1-2\zeta-\zeta^2>0\), contrary to orthogonality. Hence all \(i_j\) are distinct, and signs and permutation can be absorbed into Q's orthogonal matrix without changing its cube. Their orthogonal matrices \(O,\widetilde O'\) then have corresponding column differences bounded by \(\zeta\), so the operator norm of their difference is at most its Frobenius norm \(\sqrt d\,\zeta\). Pair image points of the two cubes using the same \([-1,1]^d\) parameter. The resulting bound is
\[
          d_H(P,Q)\le a\sqrt d\,\|O-\widetilde O'\|
                  \le a d\zeta\le C_a d^2\varepsilon^{1/4}.
\]
If \(\zeta\ge1/4\) or the error was not in the small range necessary for (20), the trivial bound \(d_H(P,Q)\le2a\sqrt d\), together with that error's positive lower bound (\(\varepsilon^{1/4}\ge c_a/d\) in the first case), gives the same inequality with a larger numerical constant. Thus the independent weaker bound \(Cd^2\varepsilon^{1/4}\) holds in all regimes, while (4) already follows more sharply from §7.0. Taking an integer \(t'\) sufficiently large that \(C d^{2-t'/4}\le1/10\) for every \(d\ge2\) proves the requested polynomial stability implication in the \(t=2\) class. The one-dimensional fixed isotropic interval case is trivial; the historical growing-dimensional question is concerned with \(d\ge2\). This completes the exact integer-\(t\) boundary in Theorem 3.

## 8. Sources, precise credits, and scope

[AIM] *List of Proposed Problems for August, 2013 A.I.M.*, Workshop on sections of convex bodies, actual https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=5, §10. Problem 10.1 asks normalized uniform moment tensors and injectivity for \(dt\) facets, plus a potential reconstruction algorithm. Problem 10.2 uses relative central sectional **areas divided by body volume**, isotropic origin-symmetric polytopes with at most \(dt\) facets, uniform inverse-polynomial precision and Hausdorff error \(1/10\), plus a potential oracle algorithm. We preserve these exact quantities. Our counterexamples apply with exact \(dt\) in the first question and the at-most-\(dt\) bound in the second.

[B] Our own earlier manuscript *Sharp Hausdorff stability for convex bodies from exact and noisy moments*, December 30, 2026, immutable https://github.com/blakestone-x/math/blob/69b9aa62c795e5fe20fe19abac506c400920538a/Geometry/Blakeslee-ConvexBodyMomentReconstruction-SharpExactNoisyHausdorffStability-20261230/manuscript.tex (README blob 25b06040052dc17aabe122b3ea866327a043b1e0). It gives the exact rotated regular polygon moment identity and the extension by products with fixed-dimension boxes, as part of sharp fixed-dimensional Hausdorff stability under noisy moments. We expressly credit that lower example, not claim a new angular harmonic calculation. Here the replacement of the box by a simplex meets the specific exact facet-density budget in the growing dimension and combines with a new boundary kernel upper theorem. Section 4 gives a separate non-affine obstruction.

[LP] Jean-Bernard Lasserre and Mihai Putinar, *Reconstruction of algebraic-exponential data from moments*, actual arXiv:1401.6831v2, February 6, 2014. Their Stokes/Hankel method recovers a polynomial vanishing on the algebraic boundary of general bounded domains of given boundary degree \(D\) using moments through \(3D\), with related prior inverse-moment work. We credit this algebraic-boundary moment-matrix technique. For origin-centered convex bodies the specific positive cone-probability boundary moments (6) yield the \(2m\)-degree exact nullspace certificate and convex competitor uniqueness given here. We do not assert first general boundary-polynomial reconstruction.

[KS] Astrid Kousholt and Julia Schulte, *Reconstruction of convex bodies from moments*, DCG 65 (2021), actual arXiv:1605.06362v3. Their §3 uniqueness results for sets given by a polynomial sign on a known compact domain, and density of finitely determined convex bodies, concern a different signed polynomial condition. The product of facet equations can change sign outside a polytope, so such a sign certificate is not assumed in §2. Related exact finite surface tensor reconstruction results concern moments of the surface area measure in the space of outer normals; they are not the normalized **volume** moments of [AIM] or the physical cone boundary moments (6).

[GLPR] Nick Gravin, Jean Lasserre, Dmitrii V. Pasechnik and Sinai Robins, *The inverse moment problem for convex polytopes*, DCG 48 (2012), 596–621, as cited in [AIM] and [KS]. Their exact identification and reconstruction by moments in terms of the number of vertices are antecedents to the general subject; a polytope given few facets need not have few vertices in high dimension. Our upper bound depends on facet count instead.

[TT] Colin Tang and Tomasz Tkocz, *Quantitative stability of Vaaler–Meyer–Pajor extremal volume sections*, actual arXiv:2612.43008v1, December 26, 2026, Theorem 3 (https://arxiv.org/html/2612.43008v1#S2). In the cube case their exact dimension-free ratio gain is \(\frac1{24}\min\{1,\delta(H)^2\}\), with Hilbert–Schmidt projection distance to the coordinate subspaces. [CNT] Giorgos Chasapis, Piotr Nayar and Tomasz Tkocz, *Slicing \(\ell_p\)-balls reloaded: stability, planar sections in \(\ell_1\)*, Ann. Probab. 50 (2022), 2344–2372, develops earlier hyperplane minimum stability. The stronger rotated-cube bound (4) is a direct application of [TT] and elementary axis matching, not a new extremal section inequality. The alternative density cap/variance and fourth-cumulant proof in §§7.1–7.2 provides a wholly elementary but weaker polynomial bound. Neither minimum stability nor its sharp exponent is claimed first here. The negative isotropic truncated-corner examples for \(t\ge3\) are distinct. The isotropic truncated-corner counterexample is a separate negative relative-section result for facet budgets \(t\ge3\).

Proof scope: exact normalized moment identification of an \(m\)-facet reference among full-dimensional convex competitors; linear-order literal degree threshold in the fixed facet-density class, weaker \(\sqrt d\) obstruction even modulo affine equivalence; superpolynomial relative-section instability for every integer \(t\ge3\) and positive stability for the cube regime \(t=2\) in either stated convention. No general measurable competitor identification, sharp constant in the linear degree threshold, optimal rotated-cube error exponent, efficient oracle algorithm in the positive regime, or sampled-data approximation result is asserted.

Independent cold audits and final current/source receipts pending.


## Final independent audit and scope receipt (January 2, 2027)

At 17:09 UTC the director completed a cold reconstruction of the full 43,577-byte mathematical manuscript (HARD), in addition to the geometry, prior-art, combinatorics, and discovery lanes. Independent current gates at 16:52–16:53 UTC and 16:58 UTC screened the two statements separately and the physical cone-moment method more narrowly using direct primary-source searches, the complete 14,045-record WRS cache and the fresh 5,406-record AIRR catalogue; no matching result was found in those sources. The canonical own-repository check of main 69b9aa62c795e5fe20fe19abac506c400920538a included the actual Blakeslee manuscript (the preceding rotated regular polygon moment construction), acknowledged in the text. This does not claim novelty for that construction by itself or for the Tang–Tkocz cube-section stability theorem. The director also independently reconstructed the arbitrary convex competitor upper bound, exact facet budget, affine inequivalence variant, both isotropic normalization conventions, uniform truncated-cube section discrepancy, and the t=2 reconstruction. The mathematical results are complete as stated; this is an internal proof audit, not external peer review or a full Lean formalization.
