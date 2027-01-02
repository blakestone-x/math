# A signed implicit polynomial for finite-spectrum convex support functions, and global line X-ray verification

January 2, 2027. The complex inverse-Gauss image supplies a signed boundary certificate.

## 1. Statements

Let \(K\subset\mathbb R^n\), \(n\ge2\), be a convex body with nonempty interior, and suppose its support function \(h\) on \(S^{n-1}\) is a spherical polynomial of degree at most \(D\). This means that it is the restriction of a real polynomial to the sphere, or equivalently a finite sum of spherical harmonics. No central symmetry, positive-curvature assumption, or restriction on the radial function is imposed. If \(D\le1\), \(K\) is a translated Euclidean ball, and the classical quadratic signed polynomial suffices. In general we prove the following.

**Theorem 1 (signed irreducible algebraic boundary).** There exists a nonzero real polynomial \(P\) of degree
\[
                         d=\deg P\le 2(D+1)^{\,n-1}
 \tag{1}
\]
such that \(P=0\) on the whole boundary of \(K\), and after choosing its sign,
\[
                        P<0\text{ a.e. on }\operatorname{int}K,\qquad
                        P>0\text{ a.e. on }\mathbb R^n\setminus K.
 \tag{2}
\]
In fact the complex affine hypersurface given by \(P=0\) is the irreducible Zariski closure of the polynomial inverse-Gauss image of the complex unit quadric. The polynomial can be chosen irreducible over \(\mathbb C\). Every nonsingular real point of this hypersurface lies on the actual convex boundary. All extraneous real zeros, if any, lie in the singular locus of real semialgebraic dimension at most \(n-2\); they cannot change the sign in either of the two open sides. Thus \(P\) is a single signed defining polynomial almost everywhere, not merely an algebraic equation vanishing on the boundary with uncontrolled other sheets.

For \(u\) a unit direction and \(p\in u^\perp\) write the ordinary parallel **line X-ray**
\[
                      X_u A(p)=\int_{\mathbb R} 1_A(p+t u)\,dt
\]
for a Lebesgue measurable set \(A\). Define equality and the \(L^1\) discrepancy up to null sets of offsets, and use unoriented distinct directions.

**Corollary 2 (global verification).** For the fixed polynomial-support target above, any set of \(k>d\) distinct line directions verifies \(K\) against every Lebesgue measurable competitor, modulo changes on sets of \(n\)-volume zero. In particular \(2(D+1)^{n-1}+1\) arbitrary distinct directions suffice, with no general-position requirement. If the competitor is a full-dimensional closed convex body, equality is exact as sets. For fixed \(K\) and directions, with
\[
                \epsilon=\sum_{a=1}^k
                  \|X_{u_a}L-X_{u_a}K\|_{L^1(u_a^\perp)}\le 1,
\]
there exists a constant \(C\) independent of the measurable competitor \(L\) such that
\[
                               |L\triangle K|\le C\epsilon^{\,1/(d+1)}.
 \tag{3}
\]
In particular no a priori boundedness or any regularity of the competitor is required. The quantitative exponent in (3) is a guaranteed, not an asserted sharp, exponent for this polynomial-support class.

This is a global verification result, not unrestricted body-to-body uniqueness from seven general-position directions (Gardner's Problem 2.1). It is distinct from the local finite-band reflection classification [L] and from our global polynomial **radial** certificate [R] with degree \(2D+2\) and sharp square-root data stability. Polynomial support does not generally give polynomial radial function, so the theorem here uses an independent signed implicit polynomial construction, via a complex Gauss map.

Classical algebraic-boundary theory of convex semialgebraic sets usually gives that the Zariski closure of a convex boundary is a hypersurface; it does not by itself guarantee that the signs of one irreducible equation separate the entire interior and exterior. The essential point here is that a real regular point of the complex inverse-Gauss image closure must already come from a real unit normal, giving precisely the boundary-sheet control needed for moment verification. The numerical degree bound is a simple complex Bézout bound and is not claimed optimal.

## 2. The complex inverse-Gauss map and its image

Use the Euclidean bilinear form \(x\cdot y=\sum_{\ell=1}^n x_\ell y_\ell\), extended complex bilinearly when the coordinates are complex. Write \(Q(u)=u\cdot u\). Choose homogeneous real harmonic polynomials \(H_j\) such that
\[
                   h(u)=\sum_{j=0}^D H_j(u)\qquad(|u|=1).
\]
A degree-one term simply translates the body and is harmless.

Consider the affine complex unit quadric
\[
                     \mathcal Q=\{u\in\mathbb C^n:Q(u)=1\}.
\]
It is smooth of dimension \(n-1\) since the gradient \(2u\) does not vanish there. It is irreducible for \(n\ge2\): the homogenization of \(Q(u)-1\) is a nondegenerate quadratic form in \(n+1\ge3\) variables, whose rank is too large to factor as a product of two linear forms.

Define the polynomial map
\[
             T:\mathcal Q\longrightarrow \mathbb C^n,\qquad
             T(u)=\sum_{j=0}^D
                           \big(\nabla H_j(u)+(1-j)H_j(u)u\big).
 \tag{4}
\]
Every coordinate of \(T\) is a polynomial of degree at most \(D+1\). On the real unit sphere this is exactly the classical support parametrization \(h(u)u+\nabla_S h(u)\); indeed \(\nabla_S H_j=\nabla H_j-jH_j u\) on the sphere by homogeneity. A differentiable convex support function has a unique supporting point for each normal \(u\), equal to this parametrization (the gradient of the degree-one homogeneous support function). Conversely every boundary point of a full-dimensional compact convex body has at least one supporting normal. Since the support is smooth here, its unique contact point for that normal is the boundary point itself. Thus
\[
                           T(S^{n-1})=\partial K.
 \tag{5}
\]

There exists a real point on the sphere where the differential of \(T\) has rank \(n-1\). To justify this without assuming strictly positive original curvature, \(T|_{S^{n-1}}\) is smooth and in particular locally Lipschitz. If its \((n-1)\)-dimensional Jacobian vanished at every point, the ordinary area formula in local sphere charts would give zero \(\mathcal H^{n-1}\)-measure of its image. But \(\partial K\) has positive \((n-1)\)-measure: its orthogonal projection onto any hyperplane is the full shadow of \(K\), which contains a projected positive-radius interior ball. Orthogonal projection is 1-Lipschitz, so that shadow's positive measure is a lower bound for the measure of the boundary. This contradicts (5). Therefore the real rank is \(n-1\) somewhere, and the complex differential rank of (4) is \(n-1\) at such a point as well.

Let \(Y\subset\mathbb C^n\) be the Zariski closure of \(T(\mathcal Q)\). Closure of the image of an irreducible variety under a morphism is irreducible, so \(Y\) is irreducible. Its dimension is \(n-1\): it is at most \(\dim\mathcal Q=n-1\), and at least \(n-1\) since the full-rank complex differential at a point gives a local complex immersed \((n-1)\)-dimensional image. Thus \(Y\) is an irreducible affine hypersurface. Its prime ideal is generated by one irreducible polynomial \(P\in\mathbb C[x_1,\ldots,x_n]\), by the height-one prime property of the polynomial unique factorization domain. The map (4) has real coefficients and the domain \(\mathcal Q\) is conjugation invariant, so \(Y\) is conjugation invariant. Consequently the coefficientwise conjugate \(\overline P\) generates the same prime ideal as \(P\); it is a nonzero constant multiple \(cP\). Conjugating twice gives \(|c|=1\), and multiplying \(P\) by a scalar of phase half that of \(c\) makes its coefficients real. Hence we may write
\[
                              Y=\{P=0\}\subset\mathbb C^n
 \tag{6}
\]
with a real polynomial \(P\) irreducible even over \(\mathbb C\). Equation (5) gives \(\partial K\subset Y(\mathbb R)\).

## 3. Full-rank image points, Bézout bound, and real regular points

Let \(\mathcal Q_{\rm good}\) be the set of complex points in \(\mathcal Q\) at which the differential has rank \(n-1\) and whose image is in the complex smooth locus \(Y_{\rm reg}\). The full-rank locus is a nonempty Zariski open subset by the rank calculation. The inverse image of \(Y_{\rm reg}\) is also a nonempty Zariski open subset, because \(Y_{\rm reg}\) is nonempty for an irreducible hypersurface in characteristic zero and the image is Zariski dense in \(Y\). Thus their intersection \(\mathcal Q_{\rm good}\) is open dense and nonempty in the irreducible quadric. Its image is Zariski dense in \(Y\): continuity in the Zariski topology gives \(T(\overline{\mathcal Q_{\rm good}})\subseteq\overline{T(\mathcal Q_{\rm good})}\), so its closure contains \(T(\mathcal Q)\). By Chevalley's theorem this image is constructible; a dense constructible subset of an irreducible variety contains a dense Zariski open set. Fix such a set
\[
                          Y^\circ\subset T(\mathcal Q_{\rm good})
                                       \subset Y_{\rm reg}.
 \tag{7}
\]
These are standard algebraic-geometric properties of a morphism; we require good lifts for every point of \(Y^\circ\), not a false assertion that the polynomial map is necessarily closed or surjective on all complex points.

### 3.1. Degree bound

A generic affine complex line \(\ell\subset\mathbb C^n\) intersects the irreducible hypersurface \(Y\) transversely in exactly \(d=\deg P\) distinct affine points, all lying in \(Y^\circ\). We recall why the additional condition causes no problem: the complement of \(Y^\circ\) in the hypersurface has complex dimension at most \(n-2\), so a generic line avoids it, as well as any point-at-infinity issue from a direction in the zero set of the highest homogeneous part of \(P\). The remaining transversality and count are the usual generic linear-section definition of degree for a hypersurface.

Write the \(n-1\) independent affine linear equations defining this line as
\[
                                a_j\cdot x=b_j,\quad 1\le j\le n-1.
\]
For each of the \(d\) intersection points \(x\), choose one good lift \(u\) supplied by (7). This is a solution of the \(n\) polynomial equations in the \(n\) variables \(u\):
\[
                  Q(u)-1=0,\qquad a_j\cdot T(u)-b_j=0
                                       \quad(1\le j\le n-1).
 \tag{8}
\]
These chosen lifts are distinct for distinct \(x\); each is an isolated solution. Indeed the differential of \(T\) is an isomorphism from the tangent space \(T_u\mathcal Q\) onto \(T_xY\), by its good rank. Transversality of \(\ell\) to \(Y\) makes the restrictions of the \(n-1\) linear forms \(a_j\) a linear isomorphism on \(T_xY\) to \(\mathbb C^{n-1}\). Hence the latter \(n-1\) equations in (8) have invertible restricted differential on \(T_u\mathcal Q\), and \(Q-1\) has nonzero differential giving the complementary equation. The full complex Jacobian is invertible. Thus even in the event of unrelated positive-dimensional exceptional solution sets, every chosen lift is an isolated simple solution.

The standard affine Bézout bound on the number of isolated common zeros of \(n\) polynomials in \(n\) variables is the product of their degree bounds (isolated points, counted with multiplicity, are bounded by this product even if other components occur). The degrees in (8) are at most \(2,D+1,\ldots,D+1\). It follows that
\[
                          d\le 2(D+1)^{n-1},
\]
as asserted. This estimate did not assume a one-to-one complex inverse-Gauss parametrization globally; one good isolated lift per section point is sufficient.

### 3.2. The normal identity

On \(\mathcal Q\), for any complex tangent vector \(v\) at \(u\) (so \(u\cdot v=0\)), homogeneous Euler differentiation gives
\[
 \begin{split}
 u\cdot D(\nabla H_j(u)+(1-j)H_j(u)u)[v]
 &= (j-1)\nabla H_j(u)\cdot v\\
 &\quad +(1-j)(\nabla H_j(u)\cdot v)(u\cdot u)
      +(1-j)H_j(u)(u\cdot v)=0 .
 \end{split}
\]
This also covers the constant and the linear term. We therefore have the exact complex identity
\[
                      u\cdot DT(u)[v]=0\qquad (v\in T_u\mathcal Q).
 \tag{9}
\]
At a good lift \(u\) of a regular image point \(x=T(u)\), the image of the differential equals the tangent hyperplane \(T_xY\). Both \(u\) and \(\nabla P(x)\) annihilate that hyperplane under the complex bilinear pairing, which is nondegenerate. Since \(u\cdot u=1\) and \(\nabla P(x)\ne0\), these are nonzero proportional normals, and specifically
\[
                    u=\lambda\nabla P(x),\qquad
                    \lambda^2 Q(\nabla P(x))=1.
 \tag{10}
\]
In particular \(Q(\nabla P(x))\ne0\) at all points of \(Y^\circ\).

### 3.3. Every regular real image-closure point is on the actual boundary

Let \(x\in\mathbb R^n\) satisfy \(P(x)=0\) and \(\nabla P(x)\ne0\). Since \(P\) has real coefficients, \(\nabla P(x)\) is a real nonzero vector, so
\[
                           Q(\nabla P(x))>0 .
 \tag{11}
\]
We cannot simply assume \(x\) is in the polynomial image. Instead approximate it by points \(x_j\in Y^\circ\) converging to \(x\) in the ordinary complex Euclidean topology. Such an approximation exists: \(x\) is a complex regular point, with a local complex manifold neighborhood of dimension \(n-1\) in \(Y\); the proper algebraic complement of \(Y^\circ\) has complex dimension at most \(n-2\) and hence cannot contain an open piece of that manifold. Choose any good lift \(u_j\in\mathcal Q_{\rm good}\) with \(T(u_j)=x_j\), provided by (7). By (10),
\[
                        u_j=\lambda_j\nabla P(x_j),\qquad
                        \lambda_j^2=\frac1{Q(\nabla P(x_j))}.
\]
Condition (11) and continuity show that the complex scalar sequence \(\lambda_j\) is bounded and bounded away from zero. Any convergent subsequence has limit one of the two real numbers \(\pm Q(\nabla P(x))^{-1/2}\). After such a subsequence, \(u_j\) therefore converges to a real unit vector \(u\). The continuity of the polynomial map gives \(T(u)=x\). By (5) this is an actual physical boundary point.

This proves
\[
                 Y_{\rm reg}\cap\mathbb R^n\subseteq\partial K
                                        \subseteq Y\cap\mathbb R^n .
 \tag{12}
\]
The argument does not claim that nonreal complex normals with real image are impossible at singular points. It proves exactly the needed statement at nonsingular real points by the normalized Gauss normal and limiting good lifts.

## 4. Sign separation despite possible singular real zeros

Let
\[
                   S=\{x\in\mathbb R^n:P(x)=0,\ \nabla P(x)=0\}.
\]
This is a closed real algebraic set of real semialgebraic dimension at most \(n-2\). Indeed the complex singular locus of the reduced irreducible hypersurface (6) has complex dimension at most \(n-2\) (the regular locus is nonempty), and the semialgebraic dimension of the real points of a complex algebraic set is at most its complex dimension. This standard dimension bound can be seen by real/complex algebraic stratification or by finite coordinate projections on the algebraic strata. In particular \(S\) has zero \(n\)-dimensional measure.

By (12), \(P\) has no zeros on either \(\operatorname{int}K\setminus S\) or \((\mathbb R^n\setminus K)\setminus S\). We claim each of these two sets is path connected. The underlying open sets before removing \(S\) are connected: the interior is convex; for the exterior, choose an interior point \(a\), move each exterior point radially away from \(a\) to a sufficiently large enclosing sphere, and connect the resulting points on that sphere (which is connected since \(n\ge2\)). Convexity guarantees that continuing outward on such a ray stays outside \(K\).

For completeness a closed semialgebraic set of dimension at most \(n-2\) cannot disconnect a connected open subset \(U\subset\mathbb R^n\). Here is an elementary path-avoidance proof. On any open Euclidean ball \(B\subset U\), with two given points \(x,y\in B\setminus S\), the sets of possible intermediate points \(z\) such that the segment \([x,z]\) or \([y,z]\) meets \(S\) are contained in
\[
 \{x+t(s-x):s\in S,\ t\ge1\}
                 \quad\text{or}\quad
 \{y+t(s-y):s\in S,\ t\ge1\},
\]
respectively. These semialgebraic images have dimension at most \(n-1\), by the product dimension bound and non-increase of dimension under semialgebraic maps. Their union has empty interior in the ball. Choose \(z\in B\) outside it. Then both segments are contained in \(B\setminus S\), so this set is polygonally path connected. A connected open \(U\) is polygonally path connected before deletion; covering an initial path by a finite chain of overlapping convex balls inside \(U\), and choosing points outside \(S\) in each overlap, gives a path in \(U\setminus S\). This proves the claim, and applies equally to the unbounded exterior since only finitely many balls on a compact path are used.

As \(P\) is continuous and nonzero on each of the two path-connected complements, its sign is constant separately in the interior and exterior after removal of \(S\). To show these constants are opposite, choose a real point \(u_0\) with rank \(n-1\) and such that \(x_0=T(u_0)\) is a regular point of \(Y\). Such a real point exists: the full-rank real locus is open and nonempty as proved in Section 2, so a small real chart of it maps immersively to a real smooth patch of dimension \(n-1\). The real singular set \(S\) of dimension at most \(n-2\) cannot contain this patch. Thus some point of the chart has regular image. By (9) and the full rank at \(u_0\), \(\nabla P(x_0)\) is a nonzero real multiple of the actual outward supporting normal \(u_0\).

For any fixed \(b\) in the interior of \(K\), the nearby points \(x_0+t(b-x_0)\) with \(0<t<1\) lie in the interior by convexity (use a positive interior ball about \(b\)); the points \(x_0+t u_0\) with \(t>0\) lie outside by the supporting-hyperplane inequality. Furthermore \(u_0\cdot(b-x_0)<0\), strictly, because \(b\) is interior, while \(u_0\cdot u_0=1\). Taylor expansion of \(P\) at its zero \(x_0\) thus has nonzero derivatives of opposite signs on these two rays. For sufficiently small positive \(t\), the values of \(P\) at these actual interior and exterior test points have opposite nonzero signs. This identifies the two globally constant signs just established. Replace \(P\) by \(-P\) if necessary to take the negative sign inside.

The boundary \(\partial K\) has zero \(n\)-dimensional measure as for any convex body with nonempty interior (also follows from the Lipschitz parametrization (5)), and so does \(S\). Therefore the resulting single irreducible real polynomial satisfies exactly (2), with all possible extraneous real zero sets confined to \(S\). This proves Theorem 1.

## 5. Line X-ray verification and elementary Hölder stability

We recall the signed-certificate moment argument in the needed generality (also developed for explicit radial polynomials in [R]).

For bounded measurable sets \(K,L\) and each integer \(j\ge0\), consider the homogeneous polynomial
\[
        M_j(\xi)=\int_{\mathbb R^n}
                     (\xi\cdot x)^j(1_K(x)-1_L(x))\,dx .
\]
When \(\xi\in u^\perp\), Fubini identifies this with the integral of \((\xi\cdot p)^j\) against the difference of the two line X-rays in direction \(u\). Equality of \(k\) distinct line X-rays implies that \(M_j\) vanishes on each of their \(k\) distinct hyperplanes \(u^\perp\). Therefore it is divisible by the product of the \(k\) distinct linear forms defining those hyperplanes. For \(j<k\) this forces \(M_j=0\) because its degree is smaller than \(k\). Its coefficients are the coordinate moment differences times their multinomial constants. In particular equality of all such data with \(k>d\) yields equality of the integral of \(P\) over the two sets.

If the competitor is initially unbounded, the same tail reduction as in [R] removes this issue, also in the stability argument. Choose a fixed radius \(R>0\) containing \(K\). For two nonparallel measured directions their two normal-hyperplane orthogonal projections have common kernel zero; the maximum of their two projection norms on a unit vector has a strictly positive minimum \(c_0\). Thus for \(|x|>T>R/c_0\), at least one projected offset has norm \(>R\), where the target line X-ray vanishes. Fubini, nonnegativity, and the data discrepancy give \(|L\setminus B_T|\le\epsilon\). Let \(L_0=L\cap B_T\). By nonnegativity its line X-ray discrepancy from \(L\) in any single direction has \(L^1\) norm equal to this removed mass, so the total discrepancy between \(L_0\) and \(K\) is at most \((k+1)\epsilon\). Finiteness of volume follows from any one of the integrable line X-ray data; null unbounded remainders are permitted.

For the bounded pair \(K,L_0\), the restrictions of \(M_j\) to unit disks in the measured hyperplanes have supremum norms bounded by \(T^j\) times the corresponding line X-ray \(L^1\) discrepancy, by Fubini. The restriction map on homogeneous degree-\(j\) polynomial spaces is injective for every \(j\le d<k\), by the divisibility argument. Norm equivalence on this finite-dimensional space bounds each moment coefficient by a constant times the maximum of these restriction norms. Consequently
\[
                  \left|\int P(1_{L_0}-1_K)\right|\le C_1\epsilon .
\]
But by the signs (2) this integral is exactly the nonnegative weighted symmetric difference
\[
                       \int_{L_0\triangle K}|P(x)|\,dx .
 \tag{13}
\]
When \(\epsilon=0\) equality forces symmetric difference of measure zero, since \(P\) is nonzero almost everywhere off the boundary. The removed tail is null by the same reduction. If \(K,L\) are both full-dimensional closed convex bodies, equality modulo null sets is exact (each is the closure of its interior, so a differing interior point outside the other closed set would produce a positive-volume difference).

For \(\epsilon>0\) we give an elementary sublevel estimate that avoids any unverified uniform curvature or regularity of the algebraic singular points. For a nonzero real polynomial \(P\) of degree \(d\ge1\), choose a real unit vector \(e\) at which its top homogeneous part has nonzero value \(a\). Along any line \(y+t e\), \(y\perp e\), the univariate polynomial \(t\mapsto P(y+t e)\) has degree \(d\) and the same leading coefficient \(a\), independently of \(y\). By factorization into complex roots counted with multiplicity, the condition \(|P(y+t e)|\le\tau\) implies that at least one root is at complex distance at most \((\tau/|a|)^{1/d}\) from the real parameter \(t\). For any fixed complex root the corresponding real interval has length at most \(2(\tau/|a|)^{1/d}\). Thus the total real line length of this sublevel set is at most \(2d(\tau/|a|)^{1/d}\), uniformly in \(y\). Intersect with the fixed ball \(B_T\) and integrate in \(y\) to get
\[
                   |\{x\in B_T:|P(x)|\le\tau\}|
                                          \le C_2\tau^{1/d}.
 \tag{14}
\]
No continuity or selection of the individual roots as functions of \(y\) is needed; the sublevel set is measurable and the fiber bound holds pointwise.

Split \(L_0\triangle K\) into its part with \(|P|\le\tau\) and its complement. Equations (13),(14) yield
\[
                         |L_0\triangle K|
                                  \le C_2\tau^{1/d}+C_1\epsilon/\tau .
\]
Take \(\tau=\epsilon^{d/(d+1)}\) for \(0<\epsilon\le1\), and add the removed tail of measure at most \(\epsilon\). This proves (3). The exponent can be replaced by the weaker universal degree-bound exponent \(1/(2(D+1)^{n-1}+1)\) if only \(D,n\) are specified; the fixed-target constants remain as above. Unlike [R]'s explicit radial certificate, the present polynomial may have singular real zeros away from the physical boundary, so we do not transfer that square-root estimate or its sharpness claim to this class.

## 6. Sources and claim boundary

[G] R. J. Gardner, *Geometric Tomography*, second ed., Cambridge University Press, 2006, Chapter 2; and actual *Corrections and Update*, v3.0, September 14, 2026, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . The old Problem 2.1 concerns unrestricted convex bodies and seven general-position ordinary line X-rays; the ellipsoid verification Problem 2.12 is a separate prior quadratic-profile result. No unrestricted claim or first moment-method/ellipsoid verification assertion is made here.

[GG] R. J. Gardner and P. Gritzmann, *Successive Determination and Verification of Polytopes by their X-Rays*, J. London Math. Soc. 50 (1994), 375–391, https://doi.org/10.1112/jlms/50.2.375 . Classical body-dependent finite X-ray verification of polytopes.

[AB] Classical algebraic hypersurface boundary theory for convex semialgebraic sets, including the Zariski closure terminology. For example C. Meroni, K. Ranestad and R. Sinn, *Convex hulls of surfaces in fourspace*, Collectanea Mathematica 76 (2025), 545–574 (online May 2024), https://doi.org/10.1007/s13348-024-00444-w , discusses boundary closure and its components in a different parametrized convex-hull setting. We use the standard complex algebraic tools (Chevalley constructibility, generic linear section degree and Bézout, irreducible hypersurface ideals) and the elementary inverse-support parametrization, not a new claim about those tools.

[R] B. Stone, *Global line X-ray verification of spherical-polynomial radial bodies, with square-root stability*, January 2, 2027, companion using explicit signed polynomial in the radial class and the same elementary moment restriction principle. It does not supply the present signed algebraic boundary of a polynomial support function.

[L] B. Stone, *The reflection-group threshold for local finite-harmonic line X-ray tomography*, January 2, 2027, distinct local companion; no part of its nonlinear local theorem is used in the present global verification argument.

The contribution here is the regular-real-point inverse-Gauss normal argument closing the possible-extra-sheet problem for this particular algebraic image, and its signed-certificate/moment consequence in all dimensions. No claim is made that a general convex algebraic or semialgebraic boundary admits such an irreducible signed polynomial, or about optimal direction counts or sharp data stability for polynomial support.

## Final independent and current-prior checks
All three independent cold audits (prior, discovery, comb) reconstructed the full 26,327-byte mathematical baseline, including real-sheet closure from the normalized complex gradient, isolated-lift Bézout count, codimension-two sign propagation and arbitrary-measurable moment stability. No gap found. Native dual current search 14:40 UTC January 2, 2027 (AIRR 5,394 and WRS 14,045 records), direct and Hexagon checks, found no exact signed implicit boundary and finite ordinary line verification theorem in this scope. Closest actual AIRR-6Z0MJ Eriksson v1 December 29 concerns the dynamical Gauss map x↦{p/x}, weighted transfer spectra and Alkauskas conjecture, not a convex inverse-Gauss map. WRS nearest signed-distance polygon and graphical support derivative results are unrelated. Classical support and algebraic-boundary context in the text is credited. No priority assertion beyond this scoped search.

Immutable related parents: [R] global polynomial-radial sign certificate and sharp square-root stability, https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Geometry/Gardner-RadialPolynomial-GlobalLineXRayVerification-ArbitraryMeasurableCompetitors-SharpSquareRootStability-20270102/proof.md (blob a808b8b811f0084d4ac13144411ae94631a74a56); [L] exact local finite-band reflection-group criterion, https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Geometry/Gardner-Problem21-LocalFiniteHarmonicXRay-ReflectionGroupExactThreshold-AllDimensions-20270102/proof.md (blob a6ae02fb16197761254938fe035671bc19cc1aab). The present support-body implicit degree and real-sheet theorem is independent of the local result and distinct from radial polynomiality. Root cold audit of the full 27,288-byte pre-pin text also reconstructed the proof without a gap.
