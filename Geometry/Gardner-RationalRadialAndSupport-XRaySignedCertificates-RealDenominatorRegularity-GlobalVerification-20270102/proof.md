# Rational radial and support functions: signed line X-ray verification beyond finite spectra

January 2, 2027. Companion to the separate polynomial radial and polynomial support verification theorems.

All directions below are ordinary parallel **line X-ray** directions, unoriented and distinct (no two parallel). Equality of X-rays is in the almost-everywhere offset sense; a measurable competitor is determined up to null sets. A spherical rational function here is the restriction of a ratio of two real ambient polynomials to \(S^{n-1}\), with the denominator nowhere zero on the real sphere (not just nonzero almost everywhere). We require \(n\ge2\), so the sphere is connected and the denominator may be chosen strictly positive on the whole real sphere by a common sign change of numerator and denominator.

We extend the polynomial radial theorem [R] and the polynomial support theorem [S] separately, preserving their original unconditional proofs. The new results are for genuine rational spherical functions, whose harmonic spectra need not be finite. The arguments do not generalize to arbitrary algebraic branches or denominators having real poles.

## 1. Rational radial theorem

Suppose a radial body \(K\) has positive continuous radial function
\[
                 \rho(w)=A(w)/B(w)\quad (|w|=1),
\]
where \(A,B\) are real polynomials of degrees at most \(D\), \(B>0\) on the sphere. Thus \(A>0\) there as well. No convexity of \(K\) is assumed. We claim that any \(2D+3\) or more distinct ordinary line directions verify \(K\) among all Lebesgue measurable competitors modulo null sets, and satisfy the same fixed-target fixed-direction square-root stability in the \(L^1\) line X-ray norm as [R], Theorem 1:
\[
                    |K\triangle L|\le C\sqrt{\epsilon},\qquad
 \epsilon=\sum_{a=1}^k\|X_{u_a}L-X_{u_a}K\|_{L^1(u_a^\perp)}\le1.
 \tag{1}
\]
There is no boundedness or regularity assumption on \(L\). The direction count is sufficient, not optimal asserted for \(D>0\).

### 1.1. Explicit signed polynomial in both parity cases

Write the even and odd parts of \(A|_S,B|_S\) as \(A_e,A_o,B_e,B_o\). Put \(Q(x)=x\cdot x\), and \(x=rw, r>0\). When \(D\) is even, choose homogeneous polynomials \(a_e,b_e\) of degree \(D\) extending the even parts and \(a_o,b_o\) of degree \(D-1\) extending the odd parts. Precisely they satisfy
\[
  a_e(rw)=r^D A_e(w),\quad b_e(rw)=r^D B_e(w),\quad
  a_o(rw)=r^{D-1} A_o(w),\quad b_o(rw)=r^{D-1} B_o(w).
\]
Such extensions exist by harmonic decomposition and multiplication by integer powers of \(Q\). For \(D=0\) the odd parts vanish; set the corresponding polynomials identically zero without assigning them a negative degree.

Set
\[
                  C=Q b_o-a_e,\qquad E=b_e-a_o,\qquad
                  P=Q E^2-C^2 .
 \tag{2}
\]
These are real polynomials; \(\deg C\le D+1\), \(\deg E\le D\), and \(\deg P\le2D+2\). Direct evaluation gives
\[
 \begin{split}
 C(rw)+rE(rw)&=r^D\big(rB(w)-A(w)\big),\\
 C(rw)-rE(rw)&=-r^D\big(rB(-w)+A(-w)\big).
 \end{split}
\]
Taking the negative of their product yields
\[
       P(rw)=r^{2D}B(w)B(-w)\big(r-\rho(w)\big)\big(r+\rho(-w)\big).
 \tag{3}
\]

When \(D\) is odd, instead choose \(a_o,b_o\) homogeneous of degree \(D\), and \(a_e,b_e\) of degree \(D-1\), using the matching-parity homogeneous extensions. Put
\[
                    C=Q b_e-a_o,\qquad E=b_o-a_e,\qquad
                    P=C^2-QE^2 .
 \tag{4}
\]
The same degree bounds apply. Now evaluation gives
\[
 \begin{split}
 C(rw)+rE(rw)&=r^D\big(rB(w)-A(w)\big),\\
 C(rw)-rE(rw)&=r^D\big(rB(-w)+A(-w)\big),
 \end{split}
\]
so their product gives exactly (3) again.

In both cases every factor of (3) except \(r-\rho(w)\) is positive for \(r>0\). Thus the signed polynomial has no extraneous positive radial zeros, even though we eliminated a square root. It is negative inside \(K\), positive outside, except that the origin may be a zero and the boundary itself is null by polar coordinates. Since \(B\) is continuous and positive on the sphere, it has a strictly positive minimum. Outside \(K\) and on a bounded range of radii,
\[
                  P(rw)\ge c(r-\rho(w)),\qquad r>\rho(w),
 \tag{5}
\]
because \(\rho\) is also uniformly bounded below by a positive number. This is the same exterior linear signed-certificate estimate used in [R], and (2)/(4) give the same degree bound.

### 1.2. Verification and quantitative result

Apply the signed certificate theorem and proof of [R], Sections 3–4, to (3),(5). For explicit scope, the only facts used there are these. Equality of \(k\) line X-rays forces equality of all moments of degree \(<k\), since the degree-\(j\) moment polynomial vanishes on the \(k\) hyperplanes normal to those directions and is divisible by their product. Finite-dimensional restriction injectivity also gives a linear bound in the \(L^1\) discrepancies for bounded target and competitor. Two nonparallel measured directions bound the unmeasured far tail of an unbounded competitor by the data discrepancy. The signed integral of \(P\) then equals \(\int_{K\triangle L}|P|\) (after tail truncation for the noisy bound). On added exterior mass (5) gives a quadratic lower bound by the elementary linear radial-shell volume estimate; volume balance controls removed interior mass. Exactly these conclusions yield (1), with constants depending on \(K\), the fixed signed polynomial and directions. No polynomial condition on the competitor is used.

The class includes the polynomial radial functions by taking \(B=1\), so the optimality example of [R], Section 5, still gives a sharp universal square-root exponent over the class of all such rational targets and direction sets. No new sharpness claim for each individual rational target is made. This completes the rational radial extension.

## 2. Rational support theorem

Suppose \(K\subset\mathbb R^n\) is a full-dimensional compact convex body whose support is
\[
                      h(w)=A(w)/B(w)\qquad(|w|=1),
\]
where \(A,B\) are real polynomials, \(B\) has no real zeros on the unit sphere, and their degrees are \(p,q\), respectively. The support need not be everywhere positive before translation; this is harmless. It is \(C^\infty\) because it is rational with no real poles on the compact sphere. Put
\[
                       M=\max(p+q+1,\ 2q).
 \tag{6}
\]
There exists a nonzero real polynomial \(P\), irreducible over \(\mathbb C\), of degree \(d\le2M^{\,n-1}\) such that \(P=0\) on \(\partial K\), and after one overall sign choice it is negative almost everywhere inside \(K\) and positive almost everywhere outside. Every nonsingular real point of its complex zero hypersurface lies on the actual physical boundary; its additional real zeros, if any, are singular with dimension at most \(n-2\).

Consequently any \(k>d\) distinct line directions suffice for global verification against arbitrary measurable competitors, with the same elementary Hölder stability exponent \(1/(d+1)\) as in [S], Corollary 2, for the fixed target and direction set. In particular \(2M^{n-1}+1\) arbitrary directions suffice. No sharpness of the count or Hölder exponent is asserted. The case \(B=1\) recovers the separate audited polynomial-support theorem [S].

We verify the two new algebraic issues (the rational map's possible complex base locus and preservation of the normal argument near a real limit) explicitly.

### 2.1. Complex rational inverse-Gauss map with bounded degree

Use the complex bilinear form \(Q(u)=u\cdot u\). Let
\[
       \mathcal Q=\{u\in\mathbb C^n:Q(u)=1\},\qquad
       \mathcal Q_0=\{u\in\mathcal Q:B(u)\ne0\}.
\]
The affine quadric \(\mathcal Q\) is smooth irreducible of dimension \(n-1\) for \(n\ge2\); \(\mathcal Q_0\) is its nonempty dense open subset, since it contains the real unit sphere. The expression \(h=A/B\) is a regular function on this open set, and its restriction to the real sphere is the given support. Its ambient rational differential is well defined on \(\{B\ne0\}\).

The complex inverse-Gauss map on \(\mathcal Q_0\) is
\[
              T(u)=h(u)u+\nabla h(u)-u(u\cdot\nabla h(u)).
 \tag{7}
\]
On the real sphere this is \(h(u)u+\nabla_S h(u)\), exactly the physical support parametrization. Its numerator after clearing denominator \(B^2\) is the polynomial vector
\[
 N(u)=A(u)B(u)u+
          \big(B(u)\nabla A(u)-A(u)\nabla B(u)\big)
     -u\big(u\cdot(B(u)\nabla A(u)-A(u)\nabla B(u))\big).
 \tag{8}
\]
Each coordinate has degree at most \(p+q+1\) (the derivative difference has degree at most \(p+q-1\), when nonzero). Thus \(T=N/B^2\) is a regular morphism on \(\mathcal Q_0\); the possible excluded complex base locus \(B=0\) elsewhere on \(\mathcal Q\) is not ignored.

As in [S], differentiability of the real support means that the real image \(T(S^{n-1})\) is exactly \(\partial K\). This compact boundary has positive \((n-1)\)-measure, so the area formula for its smooth spherical parametrization shows full rank \(n-1\) occurs at a real normal. Thus the complex Zariski closure \(Y=\overline{T(\mathcal Q_0)}^{\rm Zar}\) is an irreducible hypersurface of dimension \(n-1\). It has one irreducible defining polynomial \(P\), real after choosing a constant phase, because domain and map are conjugation invariant. This is the same dimension/height-one prime argument as in [S].

Let \(\mathcal Q_{\rm good}\) be the Zariski open subset of \(\mathcal Q_0\) where rank is full and image is regular in \(Y\). It is nonempty and dense, as the finite-rank plus image-density argument in [S] requires only irreducibility and the existence of full rank. Chevalley's theorem applies to this morphism on the affine open subset, so \(T(\mathcal Q_{\rm good})\) contains a dense Zariski open subset \(Y^\circ\) of \(Y\).

Choose a generic affine complex line transverse to \(Y\), avoiding its closed codimension-at-least-two complement of \(Y^\circ\) in the ambient space; it intersects \(Y\) in \(d=\deg P\) distinct affine points in \(Y^\circ\). For each intersection choose one good lift. If \(a_j\cdot x=b_j\), \(1\le j<n\), are the line equations, the lifts satisfy the \(n\) polynomial equations
\[
             Q(u)-1=0,\qquad a_j\cdot N(u)-b_j B(u)^2=0,\quad 1\le j<n .
 \tag{9}
\]
Their degrees are bounded by \(2,M,\ldots,M\) with \(M\) from (6). Even if (9) has positive-dimensional components on the excluded complex denominator locus, every chosen lift is isolated and simple: it has \(B(u)\ne0\), and on the tangent space of the quadric the differential of its cleared affine-line equation is exactly \(B(u)^2\) times the differential of \(a_j\cdot T(u)-b_j\), because the latter function vanishes at the lift. Full differential rank and generic line transversality make these restricted differentials invertible, and the first sphere equation supplies the remaining independent differential. The isolated-solution version of Bézout bounds their count by \(2M^{n-1}\), without needing to count or erase any base-locus components. This proves the asserted degree bound.

### 2.2. The real regular-point argument across the rational denominator issue

The normal identity used in [S] has a particularly simple form for (7). On \(\mathcal Q_0\),
\[
                              u\cdot T(u)=h(u).
\]
If \(v\) is a complex tangent vector (\(u\cdot v=0\)), then \(v\cdot T(u)=v\cdot\nabla h(u)=Dh(u)[v]\). Differentiating the displayed identity in this tangent direction gives
\[
                            u\cdot DT(u)[v]=0 .
 \tag{10}
\]
Thus at any good lift \(u\) of \(x=T(u)\in Y^\circ\), the nonzero vector \(u\) and the regular normal \(\nabla P(x)\) span the same complex annihilator of \(T_xY\). In particular
\[
                   u=\lambda\nabla P(x),\qquad \lambda^2 Q(\nabla P(x))=1.
 \tag{11}
\]

Let \(x\in Y(\mathbb R)\) be a real nonsingular point. Its gradient \(\nabla P(x)\) is real nonzero, so \(Q(\nabla P(x))>0\). Approximate \(x\) by \(x_j\in Y^\circ\) converging in complex Euclidean topology; this is possible on the local smooth complex manifold since the complement of \(Y^\circ\) has lower algebraic dimension. Choose good lifts \(u_j\) in the rational domain. Formula (11) makes these bounded and gives, after a subsequence,
\[
           u_j\longrightarrow u=\pm\nabla P(x)/\sqrt{Q(\nabla P(x))}
                              \in S^{n-1}\subset \mathcal Q_0 .
\]
The last inclusion is precisely where the no-real-denominator-zero hypothesis is essential: \(B(u)\ne0\) because the limit is a genuine real unit vector. Therefore \(T=N/B^2\) is continuous at that limit, and \(T(u)=x\). This is a physical supporting boundary point. No convergence through an unresolved complex base point is used. Thus every regular real point belongs to \(\partial K\).

The same sign argument as in [S], Section 4, now applies without change. The singular real zero set of the irreducible complex hypersurface has semialgebraic dimension at most \(n-2\), measure zero, and cannot disconnect either the connected open interior or the connected open exterior of the convex body (polygonal paths in balls avoiding the dimension-\(\le n-1\) cones through the singular set). No other zeros occur off the actual boundary. A real full-rank boundary patch contains a regular point of \(Y\), since it cannot be contained in the lower-dimensional singular real set. There the real gradient of \(P\) is a nonzero multiple of the physical supporting normal by (10); an inward segment to an interior point and an outward normal displacement have opposite nonzero first derivatives of \(P\). Thus its signs on the two sides are opposite and can be chosen as asserted. This is a signed certificate modulo the null boundary and singular set.

### 2.3. Arbitrary measurable verification and stability

The identical polynomial-moment consequence from [S], Section 5, now applies to degree \(d\le2M^{n-1}\). Equality of \(k>d\) line X-rays forces equality of the integral of \(P\) by polynomial restriction divisibility; the sign certificate gives equality of bodies modulo null sets. The same finite-dimensional inverse and tail truncation bound the signed weighted difference by the total \(L^1\) data discrepancy \(\epsilon\). For any nonzero polynomial of degree \(d\), choose a line direction at which its top homogeneous part is nonzero. Along each parallel fiber the leading degree-\(d\) coefficient is then a fixed nonzero constant, so univariate complex root factorization gives a sublevel-length bound \(C\tau^{1/d}\) uniformly in the offset. Integrating this in the fixed truncation ball and splitting the weighted difference at \(\tau=\epsilon^{d/(d+1)}\) gives
\[
                         |K\triangle L|\le C\epsilon^{1/(d+1)}.
\]
No claim of square-root stability for rational support is made, since its signed polynomial can have other singular real zeros off the physical boundary. This completes the rational support extension.

## 3. Sources and precise scope

[R] B. Stone, *Global line X-ray verification of spherical-polynomial radial bodies, with square-root stability*, January 2, 2027, polynomial radial signed certificate and the quantitative moment/volume-balance argument. The present rational radial extension changes the parity homogenization and carries the denominator factors through the signed identity (3); the rest of the argument is explicitly imported from [R].

[S] B. Stone, *A signed implicit polynomial for finite-spectrum convex support functions, and global line X-ray verification*, January 2, 2027, separate complex polynomial inverse-Gauss image proof. The new rational issues addressed above are the numerator/denominator degree bound, isolated lifts despite possible complex base locus, and the absence of any real denominator zero at the limiting normalized Gauss normal. General algebraic geometry and the sign/moment proof are imported from [S].

[G] R. J. Gardner, *Geometric Tomography*, second ed., Cambridge University Press, 2006; actual latest *Corrections and Update*, version 3.0, September 14, 2026, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . We make no claim about unrestricted Problem 2.1, the already studied ellipsoid verification Problem 2.12, or a sharp universal number of line directions for rational support or radial bodies.

The assumptions here concern exact real rational functions with denominators nowhere zero on the real sphere; there is no claim that every algebraic radial or support profile, every semialgebraic convex body, or a rational expression with unresolved real poles meets these hypotheses. Likewise no first claim is made for the moment-restriction argument, standard polynomial degree bounds, or generic inverse-Gauss parametrization. The claimed extensions are explicit signed-certificate and arbitrary-measurable verification results for these larger rational classes.

Immutable radial parent [R]: https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Geometry/Gardner-RadialPolynomial-GlobalLineXRayVerification-ArbitraryMeasurableCompetitors-SharpSquareRootStability-20270102/proof.md (blob a808b8b811f0084d4ac13144411ae94631a74a56). Polynomial-support parent [S] pin to be added when its audited publication completes. The rational sign and degree formulas above are proved independently of the radial parent's special polynomial formula.

Immutable support parent [S]: https://github.com/blakestone-x/math/blob/47a87aafb1eff97dea28a132e0d5e8d5dc1c113e/Geometry/Gardner-PolynomialSupport-AlgebraicGaussImage-SignedImplicitBoundary-GlobalLineXRayVerification-AllDimensions-20270102/proof.md (blob 056ca549eef690627d2988b211236b6d34bded14). Independent cold reconstructions (comb, discovery, root) of exact 16,813-byte mathematical baseline all HARD, including possible complex base locus, cleared denominator degree/isolated-lift argument and real denominator preservation. Current rational-targeted source and native aliases scoped GREEN per prior; polynomial-support native AIRR5394/WRS14045 scan 14:40 and closest actual Gauss dynamical source unrelated. No claim for arbitrary algebraic branches or real poles.
