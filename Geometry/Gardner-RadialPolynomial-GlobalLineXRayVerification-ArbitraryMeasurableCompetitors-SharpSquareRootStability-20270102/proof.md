# Global line X-ray verification of spherical-polynomial radial bodies, with square-root stability

January 2, 2027. A global finite-direction result independent of the local reflection-group theorem.

## 1. Main result

Let \(n\ge2\), let \(D\ge0\) be an integer, and let a compact radial body with respect to the origin be given by
\[
                 K=\{rw:w\in S^{n-1},\ 0\le r\le\rho(w)\},
\]
where \(\rho:S^{n-1}\to(0,\infty)\) is a positive spherical polynomial of harmonic degree at most \(D\). Thus \(K\) is a star body with a continuous positive radial function; convexity is not required. A translation of such a body is allowed by translating coordinates.

For \(u\) a unit direction, \(p\in u^\perp\), and a Lebesgue measurable set \(A\), the ordinary parallel line X-ray is
\[
                  X_u A(p)=\int_{\mathbb R}\mathbf1_A(p+tu)\,dt ,
\]
defined for almost every offset. This means length along lines, not volume along hyperplanes. Let \(u_1,\ldots,u_k\) be any \(k\) distinct **unoriented** directions (no two parallel). We impose no general-position, cross-ratio, arithmetic, or angular-separation hypothesis for uniqueness.

**Theorem 1.** If \(k\ge 2D+3\), the line X-ray functions in these directions determine \(K\) among all Lebesgue measurable sets, up to changes of \(n\)-dimensional measure zero. If the competitor is also a full-dimensional closed convex body, equality is exact as sets.

More quantitatively, for the fixed target \(K\) and fixed direction set there is a finite constant \(C\) such that for every measurable competitor \(L\) with
\[
               \epsilon=\sum_{j=1}^k
                       \|X_{u_j}L-X_{u_j}K\|_{L^1(u_j^\perp)}\le1 ,
 \tag{1}
\]
one has
\[
                              |L\triangle K|\le C\sqrt{\epsilon}.
 \tag{2}
\]
No a priori boundedness, convexity, radial representation, or polynomial assumption on \(L\) is needed. The constant may depend on the actual directions, the radius profile and dimension; no uniform stability over direction sets approaching parallelism is asserted.

The exponent \(1/2\) cannot be improved in a bound valid throughout the claimed class of targets and direction sets, even allowing target-dependent constants. This already holds at the unit ball in dimension three (\(D=0\)) with three mutually orthogonal directions, with smooth full-dimensional convex competitors. The explicit examples below have total line X-ray \(L^1\) discrepancy \(O(\varepsilon^2)\) and symmetric difference \(\Omega(|\varepsilon|)\).

This gives a global finite-spectrum radial **verification** theorem: the target may have degree \(D\), but the competitor is completely arbitrary. The count \(2D+3\) is a sufficient universal bound, not asserted optimal for \(D>0\). It complements Gardner's historical Problem 2.1 (arbitrary seven line directions in general position for all convex bodies in \(\mathbb R^3\)); we do not claim the unrestricted seven-direction problem. The case \(D=0\) recovers the classical quadratic-moment verification of a ball by three distinct line directions, and the same sign-polynomial argument verifies ellipsoids using their quadratic defining polynomials. Ellipsoid verification is prior and not claimed new. Our local reflection-group finite-band theorem [L] is a different result (both target and competitor near a ball with a prescribed finite band; different exact threshold).

The proof explicitly constructs a polynomial of degree at most \(2D+2\) whose sign distinguishes the entire inside and outside of \(K\), and then uses the exact moment consequences of the line X-rays. The quantitative argument exploits the positivity of the certificate on added exterior mass together with volume balance, avoiding any degeneration of the polynomial at the radial origin.

## 2. A signed polynomial of controlled degree

Put \(Q(x)=x\cdot x\). Decompose the radial profile as
\[
                   \rho_e(w)=\tfrac12(\rho(w)+\rho(-w)),\qquad
                   \rho_o(w)=\tfrac12(\rho(w)-\rho(-w)).
\]
Both are spherical polynomials of the respective parities. In particular
\(\rho_e>|\rho_o|\) everywhere, by positivity of both radial values. Write \(x=rw\) with \(r>0\) and \(|w|=1\).

If \(D\) is even and \(D\ge2\), homogenize the even harmonics to obtain a real homogeneous polynomial \(A_e\) of degree \(D\), and the odd harmonics to a homogeneous polynomial \(A_o\) of degree \(D-1\), with
\[
                  A_e(rw)=r^D\rho_e(w),\qquad
                  A_o(rw)=r^{D-1}\rho_o(w).
\]
This is possible because each harmonic of the given parity has degree at most the selected degree: multiply its homogeneous representative by the requisite nonnegative integer power of \(Q\). Vanishing parts are represented by the zero polynomial. Define
\[
                  P(x)= Q(x)\big(Q(x)^{D/2}-A_o(x)\big)^2-A_e(x)^2.
 \tag{3}
\]
All exponents of \(Q\) are integers, and \(\deg P\le 2D+2\). For \(r>0\),
\[
 \begin{split}
 P(rw)
  &=r^2\big(r^D-r^{D-1}\rho_o(w)\big)^2
                      -r^{2D}\rho_e(w)^2\\
  &=r^{2D}\big((r-\rho_o(w))^2-\rho_e(w)^2\big).
 \end{split}
 \tag{4}
\]

If \(D\) is odd, use instead homogeneous polynomials \(A_o\) of degree \(D\) and \(A_e\) of degree \(D-1\), so \(A_o(rw)=r^D\rho_o(w)\), \(A_e(rw)=r^{D-1}\rho_e(w)\), and put
\[
                  P(x)=\big(Q(x)^{(D+1)/2}-A_o(x)\big)^2-Q(x)A_e(x)^2.
 \tag{5}
\]
Again its degree is at most \(2D+2\) and its value equals exactly (4). For \(D=0\), the profile is constant \(R>0\), and simply choose \(P(x)=Q(x)-R^2\); this is also the \(D=0\) specialization of (4) with \(\rho_o=0,\rho_e=R\).

Factoring (4) gives the decisive identity in all cases:
\[
                  P(rw)=r^{2D}\big(r-\rho(w)\big)\big(r+\rho(-w)\big)
                         \qquad(r>0).
 \tag{6}
\]
The last factor is strictly positive. Hence \(P\) is strictly negative in the nonzero interior rays of \(K\), zero at the radial boundary, and strictly positive at every point exterior to \(K\). For \(D>0\) the polynomial can also vanish at the origin (a single negligible point); for \(D=0\) it is strictly negative there. The radial boundary itself has \(n\)-volume zero, by polar coordinates and the fact that it contains just one radial value for each direction. Thus \(P\) distinguishes the signs of \(1_K\) and its complement almost everywhere. Importantly, there are no hidden extraneous real sheets from squaring: the factor \(r+\rho(-w)\) in (6) rules them out on positive rays. This exact factorization uses positivity of the given radial profile on the entire sphere.

The argument is translation invariant: if the designated radial center is \(a\ne0\), replace \(P(x)\) by \(P(x-a)\), still with degree at most \(2D+2\), and likewise translate coordinates throughout the X-ray data.

## 3. Finite line X-rays determine low moments

Let \(A,B\) be bounded measurable sets. For any nonnegative integer \(j\), define the homogeneous moment polynomial
\[
                 M_j(\xi)=\int_{\mathbb R^n}
                                (\xi\cdot x)^j(1_A(x)-1_B(x))\,dx
                              \quad(\xi\in\mathbb R^n).
 \tag{7}
\]
In particular \(M_0\) is their volume difference. For \(\xi\in u^\perp\), Fubini gives
\[
                    M_j(\xi)=\int_{u^\perp}
                                 (\xi\cdot p)^j(X_uA(p)-X_uB(p))\,dp .
 \tag{8}
\]
Thus equality of the two line X-rays in direction \(u\) almost everywhere implies that \(M_j\) vanishes on the linear hyperplane \(u^\perp\). A polynomial vanishing identically on a real hyperplane is divisible by its defining linear form, as one sees by choosing coordinates in which the hyperplane is the last-coordinate zero. With \(k\) distinct unoriented directions, their defining linear forms are pairwise nonassociate irreducibles. If all \(k\) line X-rays agree, \(M_j\) is divisible by \(\prod_{a=1}^k(u_a\cdot \xi)\). When \(j<k\), a degree-\(j\) polynomial cannot have that nonzero factor of degree \(k\) unless it vanishes identically. This proves:
\[
 \text{equals line X-rays in \(k\) distinct directions}
       \quad\Longrightarrow\quad
 \text{equals all coordinate moments of total degree \(<k\)} .
 \tag{9}
\]
The coefficients of (7) are exactly the coordinate moment differences multiplied by the nonzero multinomial coefficients, giving the last implication. This is a special elementary moment consequence of the usual Fourier-slice relation, with the degree and the exact arbitrary-direction requirement made explicit. We use only Fubini and polynomial divisibility.

There is also a uniform stability estimate for a fixed finite direction set. Fix a common radius bound \(T>0\) for \(A,B\). For \(j<k\), the finite-dimensional linear map sending a homogeneous degree-\(j\) polynomial to the list of its restrictions on the unit disks in the hyperplanes \(u_a^\perp\) is injective by exactly the same divisibility argument. Therefore the norm of its coefficient vector is bounded by a constant (depending on \(j,n,\{u_a\}\)) times the maximum supremum norm of those restrictions; this is finite-dimensional norm equivalence, not an assumed uniform condition number. By (8), for \(\xi\in u_a^\perp\) with \(|\xi|\le1\),
\[
 |M_j(\xi)|\le T^j\|X_{u_a}A-X_{u_a}B\|_{L^1(u_a^\perp)} .
\]
Hence for every fixed ambient polynomial \(P\) of degree less than \(k\) there is a constant \(C_{P,T,\mathcal U}\) such that
\[
       \left|\int_{\mathbb R^n} P(x)(1_A(x)-1_B(x))\,dx\right|
              \le C_{P,T,\mathcal U}
                     \sum_{a=1}^k\|X_{u_a}A-X_{u_a}B\|_1 .
 \tag{10}
\]
No compactness property of the competitor other than the common fixed radius bound has entered this quantitative estimate.

## 4. Exact verification and quantitative control against arbitrary competitors

First suppose \(L\) is bounded. Since \(k\ge2D+3>\deg P\), exact equality of the \(k\) line X-rays yields equality of the integrals of \(P\) by (9), so
\[
 0=\int P(x)(1_L(x)-1_K(x))\,dx
      =\int_{L\setminus K}|P(x)|\,dx
         +\int_{K\setminus L}|P(x)|\,dx .
 \tag{11}
\]
Here the signs are precisely those of (6). Because \(P\) is nonzero away from the radial boundary and possibly the origin, both sets on the right have measure zero. This establishes exact determination modulo measure zero among bounded measurable sets. For two full-dimensional closed convex bodies, equality almost everywhere implies exact equality: each is the closure of its interior, and any interior point of one outside the other would give an open ball of positive-volume difference by closedness. Thus no extra exceptional boundary points can differ in that class.

We next give the tail reduction which both removes boundedness and handles the noisy stability statement. Choose \(R>\max\rho\), so \(K\subset B_R\). Select two nonparallel directions among the given ones (there are at least three). Their orthogonal projections \(P_1,P_2\) onto the respective normal hyperplanes have no common nonzero kernel. Hence the continuous positive function \(\max(|P_1w|,|P_2w|)\) on the unit sphere has a strictly positive minimum \(c_0\). For a fixed \(T>R/c_0\), if \(|x|>T\) then at least one of \(|P_1x|,|P_2x|\) exceeds \(R\). On lines with projected offset norm \(>R\) the target X-ray is zero. Fubini and nonnegativity therefore imply
\[
 |L\setminus B_T|
 \le |L\cap\{|P_1x|>R\}|+|L\cap\{|P_2x|>R\}|
 \le \|X_{u_1}L-X_{u_1}K\|_1+
             \|X_{u_2}L-X_{u_2}K\|_1
 \le\epsilon .
 \tag{12}
\]
This is valid for unbounded measurable competitors of finite data discrepancy; Fubini also shows they have finite volume because \(X_uK\) is integrable and the difference in (1) is integrable. When \(\epsilon=0\), (12) shows \(L\) is bounded modulo null sets, proving the exact theorem already.

For the quantitative result set \(L_0=L\cap B_T\). All line X-ray differences between \(L_0\) and \(L\) have \(L^1\) norm equal to \(|L\setminus B_T|\), by nonnegativity. Hence
\[
              \sum_a\|X_{u_a}L_0-X_{u_a}K\|_1
                       \le (k+1)\epsilon .
 \tag{13}
\]
In particular \(\big||L_0|-|K|\big|\le(k+1)\epsilon\), and (10),(11) yield a bound on the nonnegative signed-certificate gap:
\[
  \eta:=\int_{L_0\setminus K}|P|+\int_{K\setminus L_0}|P|
        =\int P(1_{L_0}-1_K)\le C_1\epsilon .
 \tag{14}
\]

The polynomial might vanish to high order at the origin, so a direct sublevel-volume argument on all of the symmetric difference would give a weaker exponent. Instead control only the added exterior mass and then use the volume difference. Set \(a_0=\min\rho>0\), and \(b=|L_0\setminus K|\). For any point \(x=rw\notin K\) with \(r\le T\), \(r>\rho(w)\ge a_0\); by (6),
\[
                        P(rw)\ge c_1(r-\rho(w)),\qquad
                        c_1=a_0^{2D+1}>0.
 \tag{15}
\]
For \(s\ge0\) the volume of the exterior radial shell
\[
 \{rw: \rho(w)<r\le T,\ r-\rho(w)\le s\}
\]
is at most \(C_2s\), where for example \(C_2=|S^{n-1}|T^{n-1}\). Indeed for each direction the radial interval has length at most \(s\), and the polar volume Jacobian is \(r^{n-1}\le T^{n-1}\). If \(b>0\), taking \(s=b/(2C_2)\) leaves at least \(b/2\) of the added exterior mass outside this shell. By (15),(14),
\[
                         C_1\epsilon\ge\eta
                                    \ge c_1\,s\, b/2
                                    = (c_1/(4C_2))\,b^2 .
 \tag{16}
\]
For \(b=0\) the same final inequality is immediate. Thus \(b\le C_3\sqrt\epsilon\).

The removed interior mass is \(|K\setminus L_0|=b+|K|-|L_0|\), and the absolute volume difference is bounded by (13). Therefore
\[
 \begin{split}
 |K\triangle L|
    &\le |K\triangle L_0|+|L\setminus B_T|\\
    &\le 2b+(k+1)\epsilon+\epsilon
      \le C_4\sqrt\epsilon\qquad (0\le\epsilon\le1).
 \end{split}
\]
This proves the full quantitative statement (2), with no a priori competitor radius and despite the possible high-order vanishing of \(P\) at the origin.

The same proof works for any compact star body with a positive radial function and a signed ambient polynomial certificate satisfying (almost everywhere) the exact signs in Section 2 and the linear exterior radial lower bound (15), provided the number of distinct line directions exceeds that polynomial's degree. Our construction (3)–(6) supplies this under the finite radial spectrum assumption without any additional algebraic-boundary or smoothness hypotheses.

## 5. Sharpness of the square-root exponent in the stated data norm

Let \(n=3\), target \(K=B^3\), and measurement directions \(e_x,e_y,e_z\). This is the \(D=0,k=3\) instance of Theorem 1. For small real \(t\) define
\[
                  L_t=\{(x,y,z):(x-t yz)^2+y^2+z^2\le1\}.
 \tag{17}
\]
The map \((x_0,y,z)\mapsto(x_0+t yz,y,z)\) is a smooth volume-preserving diffeomorphism of \(\mathbb R^3\), with the indicated polynomial inverse, and sends \(B^3\) onto \(L_t\). In particular \(L_t\) is compact with nonempty interior. It is also strictly convex for sufficiently small \(|t|\): all of \(L_t\) is contained in \(B_2^3\) (from \(|y|,|z|\le1\) and \(|x|\le1+|t|\)), and the Hessian of the defining function \(F_t(x,y,z)=(x-t yz)^2+y^2+z^2\) is uniformly \(2I+O(|t|)\) on that fixed ball. Hence it is positive definite there for small \(|t|\), and its sublevel set is convex on the entire containing convex ball. Its boundary is smooth since \(F_t\) is the squared Euclidean norm after a diffeomorphism, with nonzero gradient on the level one. Positive Hessian gives positive boundary curvature there.

For the \(e_x\)-direction, at fixed \(y,z\) with \(y^2+z^2\le1\) the chord of \(L_t\) is
\[
          [\,t yz-\sqrt{1-y^2-z^2},\ t yz+\sqrt{1-y^2-z^2}\,].
\]
It is just the corresponding \(B^3\) chord translated by \(t yz\). Thus \(X_{e_x}L_t=X_{e_x}B^3\) identically.

For the \(e_y\)-direction, fix \(x,z\) and put \(A=1+t^2z^2\), \(r^2=1-z^2\). If \(|z|>1\), both fibers are empty. Otherwise the inequality in \(y\) is
\[
                      A y^2-2t x z\,y+x^2-r^2\le0 .
\]
Its discriminant is \(4(Ar^2-x^2)\), giving the exact chord lengths
\[
 X_{e_y}L_t(x,z)=\frac2A\sqrt{(Ar^2-x^2)_+},\qquad
 X_{e_y}B^3(x,z)=2\sqrt{(r^2-x^2)_+}.
 \tag{18}
\]
For a fixed \(z\in[-1,1]\), put \(U(x)=2\sqrt{(Ar^2-x^2)_+}\), \(V(x)=2\sqrt{(r^2-x^2)_+}\). Because \(A\ge1\), \(U\ge V\) pointwise. Their integrals over the real \(x\)-line equal \(\pi Ar^2\) and \(\pi r^2\), respectively, by semicircle area. Hence the triangle inequality gives
\[
 \begin{split}
 \int_{\mathbb R}|X_{e_y}L_t-X_{e_y}B^3|(x,z)\,dx
   &=\int_{\mathbb R}|U/A-V|\,dx\\
   &\le (1-1/A)\int U+\int(U-V)\\
   &=2\pi r^2(A-1)=2\pi(1-z^2)t^2z^2 .
 \end{split}
 \tag{19}
\]
Integrating in \(z\) yields \(\|X_{e_y}L_t-X_{e_y}B^3\|_1\le (8\pi/15)t^2\). Interchanging \(y,z\) gives the identical bound for the \(e_z\)-direction. Thus the total discrepancy in (1) is \(O(t^2)\).

On the other hand the \(x\)-fibers of \(L_t,B^3\) have the same length and translate by \(t yz\). Wherever both chords overlap, their symmetric-difference length is exactly \(2|t yz|\); in general it is \(2\min(|t yz|,2\sqrt{1-y^2-z^2})\) for \(y^2+z^2\le1\). Restricting to, for instance, \(1/4\le y,z\le1/3\), the chords have a common uniformly positive length and the shifts are small for small \(t\). Integrating there gives
\[
                           |L_t\triangle B^3|\ge c|t|
 \tag{20}
\]
for a fixed \(c>0\) and all sufficiently small nonzero \(t\). (The exact equality of the formula near that rectangle is enough.) Equations (19)–(20) contradict any proposed bound \(|L\triangle B^3|\le C\epsilon^\gamma\) with \(\gamma>1/2\) for this fixed target and fixed three directions as \(t\to0\). Thus the exponent in Theorem 1 is sharp as a general theorem; we do not claim sharpness separately for every target, degree, dimension or set of more directions.

## 6. Fewer directions for same-parity radial differences

As a separate bounded-degree observation, suppose \(K,L\) are two star bodies with positive continuous radial functions about a common origin and the difference \(\rho_K-\rho_L=f\) is a finite spherical polynomial of a single parity, of highest degree \(d\) (odd or even accordingly). Let \(H\) be its homogeneous polynomial representative of degree \(d\), obtained by homogenizing its harmonics of matching parity with powers of \(Q\). No requirement of polynomial support or polynomial radial profiles individually is needed if their difference has this property.

If their line X-rays agree in \(k\ge d+1\) distinct directions, their moments through degree \(d\) agree by (9). Thus
\[
 \begin{split}
 0 &=\int_{\mathbb R^n} H(x)(1_K(x)-1_L(x))\,dx\\
   &=\frac1{n+d}\int_{S^{n-1}}
           f(w)\left(\rho_K(w)^{\,n+d}-\rho_L(w)^{\,n+d}\right)dS(w).
 \end{split}
\]
The integrand is nonnegative everywhere, and strictly positive wherever \(f\ne0\), because the power on positive arguments is strictly increasing. Continuity then forces \(f=0\). In particular any two centrally symmetric (about a common known origin) radial-polynomial star bodies of degree at most \(D\) are determined within that class by any \(D+1\) distinct directions; if \(D\) is odd their actual even degree is at most \(D-1\), which gives the corresponding bound. This assertion is global pairwise recovery, not arbitrary-competitor verification, unlike Theorem 1. The local threshold from [L] involves the different reflection-group phenomenon.

## 7. References and scope

[G] R. J. Gardner, *Geometric Tomography*, Cambridge University Press, second ed., 2006, especially Chapter 2 (higher-dimensional parallel line X-rays and verification). Actual *Corrections and Update*, v3.0, September 14, 2026, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf , printed pp.1,7, discusses the open unrestricted Problem 2.1 and the distinct ellipsoid verification/determination Problem 2.12. The update gives a reported solution of Problem 2.12 by quadratic restrictions; its ellipsoid count and classical moment verification are not claimed new here. The present result concerns an explicit signed polynomial for a spherical-polynomial radial profile, not just an ellipsoid quadratic form.

[GG] R. J. Gardner and P. Gritzmann, *Successive Determination and Verification of Polytopes by their X-Rays*, J. London Math. Soc. 50 (1994), 375–391, https://doi.org/10.1112/jlms/50.2.375 . Classical finite polytope verification with body-dependent direction selection and successive determination, a distinct setting from arbitrary distinct directions for a radial-spectrum target against all measurable competitors.

[L] B. Stone, *The reflection-group threshold for local finite-harmonic line X-ray tomography*, January 2, 2027, separate companion on local exact mirror-count criterion and sharp rank-three finite-band thresholds. No result from it is required for Theorem 1, and its exact local thresholds are not asserted as global counts here.

The projection-slice/moment identity itself is classical (we give the needed finite-degree proof directly); sign-test verification is elementary once a suitable polynomial is available. The contributions here are the explicit no-extraneous-real-sheet polynomial certificate for arbitrary parities of a finite radial profile, its arbitrary-direction global verification and quantitative square-root estimate versus an unrestricted measurable competitor, and a fully explicit sharp convex shear example in the corresponding \(L^1\) data norm. We make no claim that every semialgebraic domain admits such a single signed polynomial, that the bound \(2D+3\) is the optimal number for \(D>0\), that the square-root exponent is optimal for every direction set, or that unrestricted Problem 2.1 is resolved.

## Independent audits and prior-art receipt
All three independent cold audits (prior, discovery, comb) reconstructed the full 21,637-byte mathematical baseline without finding a gap. Native dual current searches at 14:32 UTC January 2, 2027 (AIRR 5,394 and WRS 14,045 records), direct and Hexagon checks, found no exact theorem in this scope. Closest actual AIRR-2026-79HZ November 25 concerns discrete integer-grid reconfiguration and m-basic polynomial decomposition (not continuous ordinary X-rays); AIRR-2026-2JZ December 15 concerns radial Minkowski class density and affine ellipsoid obstructions. Eriksson ARR-2026-40F2JGWPWE9PR905 v1, December 15, gives an adjacent Daurat–Gardner four-direction ridge/switching obstruction: planar convex uniqueness sets admitting measurable nonuniqueness (even an algebraic boundary), so verification against arbitrary measurable competitors is not automatic from convex uniqueness. This is not a conflicting result with the present explicit radial sign polynomial and threshold of arbitrarily chosen distinct directions. No priority claim beyond this scoped search.
