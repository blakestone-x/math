# Sharp fixed-volume L_p relative surface-area inequality for ball-convex bodies

We show that among radius-R ball-convex bodies of a prescribed volume, the L_p relative surface area of Werner–Yalikun is maximized by the equal-volume Euclidean ball for the entire range 1≤p≤∞, in every dimension. For p=1 there is no origin condition. For p>1 put the body at a centroid or Santaló point, or more generally at any interior origin satisfying the ordinary upper volume-product bound. We give exact equality, two coupled endpoint inequalities, and quantitative control. The p=1 proof uses classical affine isoperimetry together with perimeter in a single perspective inequality; the p=∞ proof uses a weighted average of the radius operator, spherical Sobolev interpolation, and Santaló. The remaining range follows by the actual relative-area power interpolation.

## 1. Setting and statement

A radius-R ball-convex body K in R^n (n≥2, R>0) is a compact convex set of nonempty interior given by an intersection of closed Euclidean balls of radius R. Let V=|K|, P=P(K) be its surface area, and r=(V/\kappa_n)^{1/n}. Here \kappa_n=|B_2^n| and \omega_{n-1}=n\kappa_n. Then 0<r≤R since K is contained in an R-ball. If r=R, K itself is an R-ball.

At regular boundary points x let N be the outer unit normal, h=x\cdot N (when the origin is inside K), k_i the principal curvatures (defined at almost every boundary point), and k=\prod_{i=1}^{n-1}k_i. These curvatures satisfy k_i≥1/R. The L_p relative surface area introduced by E. M. Werner and D. Yalikun, arXiv:2512.19836v1 Definition 1, is exactly

\[
\Omega_p^R(K)=\int_{\partial K}
\left(\frac{k^{1/(n+1)}}{h}\right)^{n(p-1)/(n+p)}
\prod_{i=1}^{n-1}(k_i-1/R)^{1/(n+1)}\,dA(x),                     \tag{1}
\]

for 1≤p<∞ and with the exponent n in the first factor for p=∞. The source's convention is generalized curvature at almost every boundary point; the case p=1 has no h factor and is translation invariant. For p>1, choose the origin in the interior so h>0. We use exactly this origin-dependent normalization rather than assuming translation invariance for p>1.

Let K^\circ be the ordinary polar at the chosen origin, and let as_1(K)=\int k^{1/(n+1)}dA denote the classical affine surface area.

**Theorem 1.** For every R-ball-convex body K in R^n,

\[
\Omega_1^R(K)\le\Omega_1^R(rB_2^n).                              \tag{2}
\]

If the origin lies in the interior and satisfies

\[
|K||K^\circ|\le\kappa_n^2,                                        \tag{3}
\]

then for every real p∈[1,∞], with the endpoint interpreted as above,

\[
\boxed{\quad
\Omega_p^R(K)\le \Omega_p^R(rB_2^n)
=\omega_{n-1}\, r^{\,n(n-p)/(n+p)}(1-r/R)^{(n-1)/(n+1)} .
\quad}                                                           \tag{4}
\]

Here n(n-p)/(n+p) is -n at p=∞. Condition (3) holds in particular if the centroid or Santaló point of K is the origin.

Equality in (2) holds precisely for translates of rB_2^n. Equality in (4) for p>1 and 0<r<R holds precisely for the origin-centered ball rB_2^n. At r=R every admissible K is itself an R-ball, relative areas vanish, and all such translations that obey the interior-origin assumption give equality.

Two explicit quantitative endpoint statements will also be useful. Let

\[
a=\frac{n+1}{n-1}>1,\qquad b=1/a.
\]

Then, without an origin condition,

\[
\big(\Omega_1^R(K)\big)^a+\frac{P(K)^a}{R}
\le as_1(K)^a.                                                   \tag{5}
\]

If 0<r<R and (3) holds, put h=h_K on the Euclidean unit sphere, M=\mathbb E h^{-n}, M_0=r^{-n}, and f=h^{-(n-1)/2}, where \mathbb E denotes normalized surface average. Then

\[
1-\frac{\Omega_\infty^R(K)}{\Omega_\infty^R(rB_2^n)}
\ \ge\ 1-\frac{M}{M_0}+
\frac{2(n+1)}{(n-1)^2(n+1)}
\frac{\mathbb E|\nabla f|^2}{M_0(R-r)}
=1-\frac{M}{M_0}+\frac{2}{(n-1)^2}
\frac{\mathbb E|\nabla f|^2}{M_0(R-r)}.                           \tag{6}
\]

In particular these inequalities retain the deficits in classical affine area/perimeter and the centered volume product/weighted support gradient, not just an extremal value. For every finite p≥1, divide the endpoint inequalities by the corresponding equal-volume ball values. Their interpolation exponents are

\[
\theta_p=(n+1)/(n+p),\qquad 1-\theta_p=(p-1)/(n+p).
\]

Consequently the relative deficit at p is at least the weighted arithmetic mean of the two endpoint relative deficits (equation (15) below).

The known smooth planar p=1 inequality of Bakó-Szabó–Besau–Fodor (arXiv:2608.29975v1, Corollary 1.6) is credited explicitly; (2) extends it to all dimensions and arbitrary ball-convex bodies by a different argument. The sharp higher-p fixed-volume bound (4) improves the upper comparison with the usual L_p affine surface area in Werner–Yalikun, Proposition 3(ii), by the exact relative ball factor (1-r/R)^b. We do not assert a p<1 analog, or a sharp bound at p>1 with an unrestricted origin.

## 2. The relative determinant and coupled perspective, p=1

At a regular boundary point let S be the positive (n-1)-dimensional curvature matrix, with eigenvalues k_i≥1/R. Write m=n-1. The usual concavity of det^{1/m} on positive semidefinite matrices (equivalently the Minkowski determinant inequality) gives

\[
\det(S-R^{-1}I)^{1/m}+R^{-1}\le \det(S)^{1/m}=k^{1/m}.           \tag{7}
\]

This also holds when S-R^{-1}I has zero eigenvalues, by continuity. For m=1 it is exact. Setting z=k^{1/(n+1)}, the right side is z^a. Raising the nonnegative difference to b=1/a yields

\[
\prod_{i=1}^{n-1}(k_i-1/R)^{1/(n+1)}
\le F(z),\qquad F(z)=(z^a-R^{-1})^{1/a}
\quad(z\ge R^{-1/a}).                                             \tag{8}
\]

The scalar F is continuous and concave on this closed half-line. For z>R^{-1/a} one has

\[
F'(z)=z^{a-1}(z^a-R^{-1})^{1/a-1}>0,\qquad
F''(z)=-(a-1)R^{-1}z^{a-2}(z^a-R^{-1})^{1/a-2}<0.
\]

These signs, together with continuity at the endpoint, prove concavity including the endpoint. Integrate (8) and apply Jensen to the probability measure dA/P. Since as_1(K)=\int z\,dA,

\[
\Omega_1^R(K)\le P F(as_1(K)/P)
=\left(as_1(K)^a-P^a/R\right)^{1/a}.                              \tag{9}
\]

This proves (5); the expression under the root is nonnegative since every z≥R^{-1/a}. It is valid for arbitrary R-ball-convex K under the source's almost-everywhere curvature definition, since as_1 and P are finite and the determinant and scalar inequalities are pointwise at regular points. The argument involves no smoothing limit of the relative affine area.

At fixed volume, classical Euclidean affine isoperimetry gives as_1(K)≤as_1(rB), and the ordinary Euclidean isoperimetric inequality gives P(K)≥P(rB). The key is now to take these bounds in the **same difference** (9):

\[
\begin{aligned}
(\Omega_1^R(K))^a
&\le as_1(K)^a-P(K)^a/R\\
&\le as_1(rB)^a-P(rB)^a/R
 =(\Omega_1^R(rB))^a.
\end{aligned}                                                     \tag{10}
\]

The last equality follows from exact curvature k_i=1/r on rB; explicitly as_1(rB)=\omega_{n-1}r^{n(n-1)/(n+1)} and P(rB)=\omega_{n-1}r^{n-1}. This proves (2). For r<R, if K is not a ball then the classical isoperimetric inequality for P is strict, so the second line is strict. Conversely any translate of rB is an R-ball-convex body (it is the intersection of all enclosing R-balls), with the stated exact value. When r=R the body must itself be an R-ball as noted. This gives the whole equality characterization.

For example, an explicit retained deficit is

\[
1-\left(\frac{\Omega_1^R(K)}{\Omega_1^R(rB)}\right)^a
\ge
\frac{as_1(rB)^a-as_1(K)^a + (P(K)^a-P(rB)^a)/R}
     {(\Omega_1^R(rB))^a},\qquad r<R.
\]

It implies quantitative shape stability through the classical quantitative isoperimetric inequality; no new sharp stability conversion in a geometric distance is needed for the present theorem.

## 3. Normal coordinates for p=∞, including nonsmooth ball bodies

A Euclidean R-ball body is a Minkowski summand of the R-ball. More precisely, the c-dual K^c=\bigcap_{x\in K}(x+RB) satisfies K+(-K^c)=RB. This ball-body structure and the corresponding radius relation are established in Artstein-Avidan–Florentin and Artstein-Avidan–Chor, arXiv:2505.19172v2, Theorem 6 (rescale their R=1 statement). Thus for the Euclidean support function h=h_K on S^{n-1},

\[
Q=\nabla^2_{\mathbb S}h+h I,\qquad 0\preceq Q\preceq R I
\quad\text{almost everywhere}.                                   \tag{11}
\]

In fact the same matrix inequalities hold distributionally: h is a support function, and R-h is a support function of the reflected c-dual. Their spherical curvature-radius matrices are positive matrix-valued distributions summing to RI. Hence the weak Hessian of h is represented by an essentially bounded tensor. It follows in local coordinates that h is C^{1,1} (or use the two support functions to bound the Euclidean homogeneous Hessian away from the origin). Since the origin is interior, h has a positive minimum. The inverse Gauss support-point map

\[
x(u)=h(u)u+\nabla_{\mathbb S}h(u)
\]

is Lipschitz on the sphere and maps onto \partial K. At almost every normal u, Q is its differential in tangent coordinates, the Jacobian being det Q. This is the usual support-parametrization area formula for strongly convex bodies. For dA-almost every regular boundary point the normal is unique and the principal curvatures are finite and positive; their reciprocals are the eigenvalues of Q at its corresponding normal wherever det Q>0. The set where the support parametrization is not differentiable has sphere measure zero and its image surface measure zero by Lipschitz continuity; the image of the set det Q=0 also has surface measure zero by the area formula. On the remaining set the curvature reciprocity and area formula give exactly the change of variables used in the ball-body curvature representation in Artstein-Avidan–Chor (their equation (3) and discussion of normal points). One may equivalently restrict to the image of regular points as in the generalized Gauss-map formula. We need only an inequality after including all normal directions.

At p=∞ the first factor in (1) is k^{n/(n+1)}h^{-n}. Its product with the shifted curvature factor is k\,h^{-n}\prod_i(1-1/(R k_i))^{1/(n+1)}. Changing normal coordinates as just described cancels k against det Q wherever det Q>0. Adding the nonnegative integrand over the remaining normal directions (which could have some zero radii) gives the rigorous upper bound

\[
\frac{\Omega_\infty^R(K)}{\omega_{n-1}}
\le\mathbb E\left[h^{-n}\det(I-Q/R)^{1/(n+1)}\right].             \tag{12}
\]

This is an equality for smooth strictly positively curved bodies with Q positive definite. We do not assert the full normal-sphere identity at zero radius directions for nonsmooth K; the inequality suffices. All factors on the right are bounded because of h>0 and (11).

## 4. Weighted trace coercivity and the dual endpoint

Set M=\mathbb E h^{-n}>0 and let \mathbb E_\nu denote expectation against the probability density h^{-n}/M on the sphere. Write

\[
\bar q(u)=\frac{\operatorname{tr}Q(u)}{n-1}
=h(u)+\frac{\Delta_{\mathbb S}h(u)}{n-1}\in[0,R]\text{ a.e.}
\]

By arithmetic–geometric mean on the eigenvalues of I-Q/R, followed by scalar Jensen for the concave function (1-t/R)^b on [0,R], (12) yields

\[
\frac{\Omega_\infty^R(K)}{\omega_{n-1}}
\le M\,\mathbb E_\nu(1-\bar q/R)^b
\le M(1-\mathbb E_\nu\bar q/R)^b.                                \tag{13}
\]

The issue is a *lower* bound on the weighted radius mean, not an upper bound on h alone. Integration by parts gives the exact identity

\[
M\,\mathbb E_\nu\bar q=
\mathbb E h^{1-n}
+\frac{n}{n-1}\mathbb E\left[h^{-n-1}|\nabla_{\mathbb S}h|^2\right].
\]

This holds for the C^{1,1} positive support function by weak integration by parts on the compact sphere. Put f=h^{-(n-1)/2} and q=2n/(n-1)>2. Then

\[
\mathbb E f^q=M,\quad
M\,\mathbb E_\nu\bar q
=\mathbb E f^2+\frac{4n}{(n-1)^3}\mathbb E|\nabla f|^2 .
\]

We use the standard sharp spherical Sobolev interpolation inequality (Beckner, and the exact normalized-probability formulation in Dolbeault–Esteban–Loss, *Interpolation inequalities on the sphere: linear vs. nonlinear flows*, Ann. Fac. Sci. Toulouse 26 (2017), pp.351–379, equation (1.1), printed p.352, https://www.numdam.org/item/AFST_2017_6_26_2_351_0.pdf). On S^m with m=n-1 and uniform probability measure it is

\[
(\mathbb E|f|^q)^{2/q}
\le\mathbb E f^2+\frac{q-2}{m}\mathbb E|\nabla f|^2.
\]

For m=1 or 2 every finite q>2 is admissible; for m≥3 the range is q≤2m/(m-2), which includes q=2(m+1)/m. Thus it applies in every n≥2. The coefficient here is (q−2)/m=2/(n-1)^2, strictly less than 4n/(n-1)^3. Keeping the positive difference D_n=2(n+1)/(n-1)^3, we obtain

\[
\mathbb E_\nu\bar q
\ge M^{-1/n}+\frac{D_n}{M}\mathbb E|\nabla f|^2.
\]

Ordinary polar radial integration gives |K^\circ|=\kappa_n M. By the assumed volume-product condition (3), M≤\kappa_n/V=r^{-n}=M_0. Hence

\[
\mathbb E_\nu \bar q\ge r +\frac{D_n}{M}\mathbb E|\nabla f|^2.
\]

Combining with (13), which has a decreasing radius factor, now gives

\[
\frac{\Omega_\infty^R(K)}{\omega_{n-1}}
\le M_0 (1-r/R)^b.                                               \tag{14}
\]

This is exactly the value at the centered ball rB and proves the p=∞ endpoint of (4).

For r<R, equality in (14) implies both M=M_0 and \mathbb E|\nabla f|^2=0, since the exponents are positive and the deficit in the weighted trace would otherwise be strictly positive. Thus f, hence h, is constant on the connected sphere S^{n-1}, and K is a centered Euclidean ball; volume fixes r. No rigidity theorem for equality in the Sobolev inequality is necessary, since its coefficient is strictly smaller than that present in the exact weighted radius identity. Conversely the centered ball gives equality in every step (and all its inverse Gauss radii equal r).

For the quantitative statement, \mathbb E_\nu\bar q≤R by (11), so B=D_n\mathbb E|\nabla f|²/[M(R-r)] lies in [0,1] when r<R. The preceding estimates imply

\[
\frac{\Omega_\infty^R(K)}{\Omega_\infty^R(rB)}
\le \frac{M}{M_0}(1-B)^b
\le \frac{M}{M_0}(1-bB).
\]

Here the final inequality is the tangent-line estimate for the concave power. Subtracting from one and using bD_n=2/(n-1)^2 proves (6).

## 5. Exact power interpolation and all p≥1

For p≥1 finite, let \eta_p=(p-1)/(n+p)=1-\theta_p∈[0,1). The integrand in (1) is precisely the geometric mean, with exponents 1-\eta_p and \eta_p, of the two endpoint integrands at p=1 and p=∞. Indeed the first h/curvature factor has exponent n\eta_p and the shifted-curvature factor has the same exponent 1/(n+1) at both endpoints. This is also the endpoint form of Werner–Yalikun's Hölder interpolation theorem. Therefore

\[
\Omega_p^R(K)\le \Omega_1^R(K)^{1-\eta_p}
                         \Omega_\infty^R(K)^{\eta_p}.
\]

The identity holds in the equality configuration because both endpoint integrands are constant on the origin-centered ball. Hence (2) and (14) give (4) for every finite p≥1. The explicit ball value follows directly from (1): k_i=1/r, h=r, P=\omega_{n-1}r^{n-1}, and multiplying the powers of r yields n(n-p)/(n+p). For finite p>1 both endpoint exponents are positive, so equality forces the centered-ball p=∞ equality class if r<R. For p=1 we use the separate translation-invariant statement.

For the retained relative deficits, define \delta_j=1-\Omega_j^R(K)/\Omega_j^R(rB) for j=1,∞, and similarly for p. All belong to [0,1] if r<R. Weighted AM–GM gives

\[
\delta_p\ge 1-(1-\delta_1)^{\theta_p}(1-\delta_\infty)^{1-\theta_p}
\ge \theta_p\delta_1+(1-\theta_p)\delta_\infty.                    \tag{15}
\]

Together with (5)–(6) this gives explicit nonnegative contributions at every p in the required range. At the degenerate volume r=R both sides of (4) are zero, so normalized relative deficits are unnecessary.

The location assumption for p>1 must not be omitted. Indeed for a ball rB translated so the origin approaches its boundary, its curvature is constant, but the factor h^{-n(p-1)/(n+p)} depends on this translation; at p=∞ the integral is proportional to the polar volume, which diverges when the interior origin approaches the boundary. Thus arbitrary choices of interior origin are not covered.

## 6. Sources and scope

* E. M. Werner and D. Yalikun, *Ball-convex bodies and L_p relative surface areas*, arXiv:2512.19836v1, https://arxiv.org/html/2512.19836v1, published Adv. Math. 498 (2026) 111035, DOI 10.1016/j.aim.2026.111035. Their Definition 1 is (1), Proposition 3(ii) establishes only the comparison with the usual affine surface area followed by its classical isoperimetric upper bound, and their Theorem 4 provides the power interpolation. These definitions and classical comparisons are attributed. Our sharp radius-dependent ball factor and endpoint bounds are the new scope.
* C. Schütt, E. Werner and D. Yalikun, *Floating bodies for ball-convex bodies*, J. London Math. Soc. 112 (2025), DOI 10.1112/jlms.70387, introduction of the p=1 curvature-minus-1/R floating area and classical upper estimate.
* S. Artstein-Avidan and A. Chor, *Some inequalities of isoperimetric type for the c-affine surface area*, arXiv:2505.19172v2, https://arxiv.org/pdf/2505.19172v2. Theorem 3 gives the **unconstrained-volume** maximum at radius n/(n+1) for R=1, and Theorem 5 a product bound for ball-dual bodies. These distinct prior theorems are credited. Their ball-body radius relation and normal-coordinate formula are essential antecedents here; the fixed-volume p=1 bound (2) implies their unconstrained maximum by optimizing the explicit ball function in r, not vice versa.
* A. Bakó-Szabó, F. Besau and F. Fodor, *Sylvester's four point problem for ball-convex bodies*, arXiv:2608.29975v1, https://arxiv.org/html/2608.29975v1, Corollary 1.6, §7.3, already gives the fixed-volume relative-affine inequality for smooth positively curved planar ball-convex bodies through random-hull estimates. We credit this exact prior special case.
* W. Beckner, *Sharp Sobolev inequalities on the sphere and the Moser–Trudinger inequality*, Ann. of Math. 138 (1993), 213–242; J. Dolbeault, M. J. Esteban and M. Loss, *Interpolation inequalities on the sphere: linear vs. nonlinear flows*, Ann. Fac. Sci. Toulouse 26 (2017), 351–379, Eq. (1.1) gives the normalized inequality used here. No new sharp sphere interpolation inequality is claimed.
* Classical Euclidean affine and ordinary isoperimetric inequalities, Minkowski determinant inequality and Blaschke–Santaló are established inputs.

This result is independent of the recent spherical floating-area proof: both use a coupled inequality rather than separately bounding two scalar factors, but its p=∞ Euclidean relative-area endpoint specifically uses the ball-body radius operator and a weighted spherical Sobolev estimate. The related spherical theorem is the immutable https://github.com/blakestone-x/math/tree/502710d60283806c7164ccd926a586133fbd329b/Geometry/BesauWerner-SphericalFloatingArea-FullIsoperimetricConjecture-AllDimensions-AllP-20270102. The present Euclidean proof does not depend on that theorem.

## Verification and scope receipt, 2 January 2027

The 18,987-byte mathematical manuscript was independently reconstructed by four reviewers (three peers and the research director): each checked the determinant/perspective p=1 inequality, support-summand and generalized normal-coordinate p=∞ estimate, weighted integration by parts and exact Sobolev coefficients, equality and interpolation. All four found no mathematical gap within the stated origin normalization and curvature definitions. The source specialist checked the current arXiv versions of Werner–Yalikun, Artstein-Avidan–Chor, and Bakó-Szabó–Besau–Fodor; the exact planar and unconstrained-volume antecedents are credited above. The published journal metadata for Werner–Yalikun was verified; the manuscript compares directly with the cited public arXiv version rather than asserting priority over any inaccessible revision. Fresh registry checks at 06:23 UTC found no matching result among 14,045 World Research State and 5,353 AIRR records using relative-affine, ball-convex and author aliases; the current-source search returned the cited antecedents, not the sharp fixed-volume all-p theorem. The canonical repository tree at bc91010f808102e8eadc9362443273d80d451c93 has no existing packet under the broad Werner–Yalikun, relative affine surface area, or ball floating-area aliases. These are independent internal mathematical audits and scoped literature checks, not a claim of external peer review or Lean verification.
