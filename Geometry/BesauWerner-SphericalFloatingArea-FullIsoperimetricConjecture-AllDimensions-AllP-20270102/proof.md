# Full spherical floating-area inequality by a coupled Hölder–Jensen argument

We prove the spherical floating-area conjecture of Besau–Werner, in every dimension d≥2, for all proper spherical convex bodies and all p≥1, with equality precisely for geodesic balls. In particular, no containment or inradius condition, symmetry, or boundary smoothness is needed. We also obtain a global explicit quadratic spherical-volume stability estimate and settle their curvature entropy conjecture on S² without regularity or symmetry restrictions.

The new step is a coupled estimate of two radial averages in the argument of Besau and Werner, instead of estimating the numerator's average separately by its concavity. Its factorization into a globally convex and a globally concave radial function gives exactly the required exponents.

## 1. Statement

Use the unit sphere S^d in R^{d+1}, d≥2. A proper spherical convex body K is compact, geodesically convex, has nonempty interior, and is contained in an open hemisphere. Let V(K) be its spherical d-volume, P(K) its spherical boundary (d−1)-area, and H(K,u) its generalized spherical Gauss–Kronecker curvature, defined almost everywhere on the boundary. For p>0 put

\[
\Omega_p(K)=\int_{\partial K} H(K,u)^{p/(d+p)}\,dA_s(u).
\]

This is the normalization of Besau–Werner, arXiv:2411.01631, equation (1.6) and preceding definition. Let C_K be a geodesic ball having the same volume as K; its radius R lies in (0,π/2). Let o=o(K) be the Gao–Hug–Schneider center (GHS-center), the point for which the Euclidean gnomonic projection of K centered at o is a convex body with centroid zero. Existence, uniqueness, and the property that K is inside the open hemisphere centered at o and contains o in its interior are established in the GHS theory, as recalled by Besau–Werner in §2.

Write C=C_K(o) for the corresponding ball centered at o, so V(C)=V(K). Let \omega_{d-1}=d\kappa_d be the surface area of the Euclidean unit sphere S^{d-1}; \kappa_d is the volume of the Euclidean unit ball. Set

\[
\Delta_o(K)=V(K\triangle C)/\omega_{d-1},\qquad
\theta_p=(d+1)/(d+p).
\]

**Theorem 1.** For every d≥2, every proper spherical convex body K, and every finite p≥1,

\[
\Omega_p(K)\le\Omega_p(C)
=\omega_{d-1}\sin^{d(d-1)/(d+p)}R\,
                  \cos^{p(d-1)/(d+p)}R.                       \tag{1}
\]

Equality holds if and only if K is a geodesic ball. Moreover,

\[
1-\frac{\Omega_1(K)}{\Omega_1(C)}
\ \ge\ \frac{d-1}{2\sin^d R}\,\Delta_o(K)^2,                       \tag{2}
\]

and for every p≥1,

\[
1-\frac{\Omega_p(K)}{\Omega_p(C)}
\ \ge\ \theta_p\,\frac{d-1}{2\sin^d R}\,\Delta_o(K)^2.             \tag{3}
\]

For each fixed d,p,R, the quadratic exponent in this metric is optimal: along arbitrarily small smooth nonspherical variations of C of the same volume, the deficit is O(\Delta_o^2).

**Corollary 2.** In dimension d=2, the spherical curvature entropy inequality of Besau–Werner, equation (1.13) and Remark 8.5, holds for every proper spherical convex body, without central symmetry or smoothness:

\[
\mathcal E^s(K)\le \mathcal E^s(C)=\tan R,\qquad
E^s(K)\ge E^s(C)= -\log\tan R,                                    \tag{4}
\]

where \mathcal E^s is their entropy power and E^s=-\log\mathcal E^s, with +∞ allowed. Equality holds if and only if K is a geodesic ball. We do not claim the original (non-dual) entropy inequality in d≥3 or the Euclidean centro-affine entropy conjecture.

The unrestricted p≥1 statement (1) is exactly their conjectured equation (1.7), including the p=1 floating-area problem posed in their earlier 2016 work. The proof also removes the containment hypotheses from their Theorem 4.2 for positive constant-curvature space forms by scaling.

## 2. Gnomonic projection and the established first estimate

Identify the tangent space at o with R^d and let A=g_o(K) be the gnomonic projection centered there. Thus the inverse map is x↦(o+x)/\sqrt{1+|x|^2}, identifying x with its tangent vector in o^\perp. By the GHS choice, the Euclidean body A contains zero in its interior and has centroid zero. Its radial function \rho_A(v)>0, v∈S^{d-1}, is continuous. If r(v)∈(0,π/2) is the spherical radial length of K from o, then

\[
\rho_A(v)=\tan r(v).
\]

Write d\sigma(v) for the Euclidean spherical surface measure on S^{d-1}, and \mathbb E for normalized integration against d\sigma/\omega_{d-1}.

We recall explicitly the gnomonic transformation formula for the floating area, established in Besau–Werner (2018), as quoted in their 2024 equation (4.6), with curvature λ=1:

\[
\Omega_1(K)=\int_{\partial A}
 \kappa_e(A,x)^{1/(d+1)}(1+|x|^2)^{-(d-1)/2}\,dA_e(x).             \tag{5}
\]

This is valid for arbitrary convex bodies with generalized curvature. Here \kappa_e denotes the Euclidean Gauss curvature, dA_e the Euclidean surface area, and n_A(x) the outer Euclidean normal at a regular boundary point. The proof of their equation (4.9) then gives

\[
\Omega_1(K)
\le (d|A^\circ|)^{1/(d+1)}
 \left(\int_{S^{d-1}}
   \frac{\rho_A(v)^d}{(1+\rho_A(v)^2)^{(d^2-1)/(2d)}}\,d\sigma(v)
 \right)^{d/(d+1)}.                                               \tag{6}
\]

For clarity, this step does not require any upper bound on \rho_A, and can be checked directly. Split the integrand (5) into the factor \big(\kappa_e/(x\cdot n_A)^d\big)^{1/(d+1)} and the factor (x\cdot n_A)^{d/(d+1)}(1+|x|^2)^{-(d-1)/2}; apply Hölder with exponents d+1 and (d+1)/d. The integrated first factor is bounded by \int_{S^{d-1}} h_A^{-d}\,d\sigma=d|A^\circ| via the Euclidean Gauss-map area formula. Restrict to regular boundary points with positive curvature; for a general body this gives an inequality rather than requiring an inverse in every normal direction. The second factor is exactly the radial integral in (6), since (x\cdot n_A)dA_e corresponds to \rho_A(v)^d d\sigma. These are the same established generalized-curvature and radial transformations used in the source. They apply in every d≥2, including its d=2 endpoint. No smoothing or upper-semicontinuity argument is needed to bound \Omega_1 itself.

Ordinary Euclidean Blaschke–Santaló for centroid-zero A gives |A^\circ||A|≤\kappa_d^2. Since |A|=\kappa_d\mathbb E\rho_A^d, (6) becomes

\[
\left(\frac{\Omega_1(K)}{\omega_{d-1}}\right)^{d+1}
\le
\frac{\left[
\mathbb E\, \rho_A^d(1+\rho_A^2)^{-(d^2-1)/(2d)}
\right]^d}{\mathbb E\rho_A^d}.                                    \tag{7}
\]

Indeed d|A^\circ|≤d\kappa_d/\mathbb E\rho_A^d=\omega_{d-1}/\mathbb E\rho_A^d, and the other integral in (6) is \omega_{d-1} times its normalized mean. All factors are finite and positive except that \Omega_1(K) itself may vanish (which only strengthens the inequality).

## 3. The coupled radial inequality

Define

\[
J(r)=\int_0^r\sin^{d-1}t\,dt,\qquad
T(v)=J(r(v)),\quad t_0=\mathbb E T= V(K)/\omega_{d-1}=J(R).
\]

For t∈(0,J(π/2)), put z=J^{-1}(t) and define three scalar functions

\[
H_0(t)=\tan^d z,\quad
X(t)=\sin^d z,\quad
G(t)=\sin^d z\cos^{-1/d}z.                                         \tag{8}
\]

The subscript on H_0 distinguishes it from the boundary curvature H(K,u). Then

\[
\rho_A^d=H_0(T),\qquad
\frac{\rho_A^d}{(1+\rho_A^2)^{(d^2-1)/(2d)}}=G(T).
\]

The second equality is immediate using 1+\tan²z=\cos^{-2}z. Thus (7) reads

\[
\left(\frac{\Omega_1(K)}{\omega_{d-1}}\right)^{d+1}
\le \frac{(\mathbb E G(T))^d}{\mathbb E H_0(T)}.                   \tag{9}
\]

The source separately estimates \mathbb E H_0(T) below by H_0(t_0) and \mathbb E G(T) above by G(t_0), where the latter concavity is unavailable at large radii. We instead exploit the exact algebraic structure of their quotient.

Differentiating with respect to t, using dz/dt=\sin^{1-d}z,

\[
H_0'(t)=d\cos^{-(d+1)}z,\qquad
H_0''(t)=d(d+1)\cos^{-(d+2)}z\,\sin^{2-d}z>0,\qquad
X'(t)=d\cos z,\qquad X''(t)=-d\sin^{2-d}z\le -d.                 \tag{10}
\]

These signs hold over the *entire* admissible range in every d≥2. In particular,

\[
\mathbb E H_0(T)\ge H_0(t_0),\qquad \mathbb E X(T)\le X(t_0).
\]

Most importantly, the exact identity

\[
G(t)=H_0(t)^{1/d^2}\,X(t)^{1-1/d^2}                              \tag{11}
\]

is valid pointwise: both sides equal \sin^d z\,\cos^{-1/d}z. Applying Hölder on the probability sphere with conjugate exponents d² and d²/(d²−1) and then retaining the common denominator gives

\[
\begin{aligned}
\frac{(\mathbb E G(T))^d}{\mathbb E H_0(T)}
&\le (\mathbb E H_0(T))^{1/d-1}
        (\mathbb E X(T))^{d-1/d}\\
&\le H_0(t_0)^{1/d-1}X(t_0)^{d-1/d}
 = \frac{G(t_0)^d}{H_0(t_0)}.                                   \tag{12}
\end{aligned}
\]

The second step uses the *negative* exponent 1/d−1 and the *positive* exponent d−1/d; hence the respective convex and concave Jensen estimates have exactly the desired directions. This single coupled inequality replaces the restriction on the separate concavity of G.

By (9)–(12),

\[
\frac{\Omega_1(K)}{\omega_{d-1}}
\le \left[\frac{\sin^{d^2} R\cos^{-1}R}
                   {\sin^d R \cos^{-d}R}\right]^{1/(d+1)}
=\sin^{d(d-1)/(d+1)}R\,\cos^{(d-1)/(d+1)}R.                       \tag{13}
\]

A geodesic sphere of radius R has boundary area \omega_{d-1}\sin^{d-1}R and constant principal curvatures \cot R; multiplying by the curvature power gives exactly (13). This proves (1) for p=1.

If T is not constant, both Jensen inequalities in (12) are strict because the functions in (10) are strictly convex/concave on the interval of values. If equality holds in (13), T must therefore be constant almost everywhere, hence everywhere by continuity of the radial function; its value is J(R), and K=C. Conversely balls give equality. This proves uniqueness for arbitrary proper convex bodies, not merely smooth ones.

## 4. Uniform stability at every fixed volume

We keep both normalized factors in (12). Dividing (9) by the ball value and extracting the (d+1)-st root gives

\[
\frac{\Omega_1(K)}{\Omega_1(C)}
\le
\left(\frac{\mathbb E H_0(T)}{H_0(t_0)}\right)^{-\frac{d-1}{d(d+1)}}
\left(\frac{\mathbb E X(T)}{X(t_0)}\right)^{\frac{d-1}{d}}
\le \left(\frac{\mathbb E X(T)}{X(t_0)}\right)^{\frac{d-1}{d}}.      \tag{14}
\]

Here the first normalized mean is at least one. Since X''≤−d, the tangent-line estimate with the quadratic remainder yields

\[
X(t)\le X(t_0)+X'(t_0)(t-t_0)-\frac{d}{2}(t-t_0)^2.
\]

Taking means and using \mathbb E T=t_0,

\[
1-\frac{\mathbb E X(T)}{X(t_0)}
\ge\frac{d}{2X(t_0)}\mathbb E(T-t_0)^2.
\]

The elementary scalar inequality 1-s^\gamma≥\gamma(1-s) for s∈[0,1], \gamma=(d-1)/d∈(0,1), follows by the tangent line of the concave function s^\gamma at s=1. Therefore

\[
1-\frac{\Omega_1(K)}{\Omega_1(C)}
\ge\frac{d-1}{2\sin^d R}\mathbb E(T-t_0)^2.                        \tag{15}
\]

Radial integration about o gives

\[
\frac{V(K\triangle C)}{\omega_{d-1}}=\mathbb E|T-t_0|,
\]

because each ray contributes the absolute difference of its radial volume primitives. By Cauchy–Schwarz, (15) proves (2). Notice that its constant depends only on dimension and the prescribed volume (through R), not on a geometric containment condition or the individual body. Formula (14) additionally controls the excess Euclidean gnomonic volume \mathbb E H_0(T)/H_0(t_0).

## 5. Extension to all p≥1

Denote spherical polarity by K^* in the source's convention; using the alternative antipodal convention changes neither perimeter nor curvature area integrals. We need two established facts, neither of which is a new claim:
* The total integrated generalized Gauss curvature is at most P(K^*); for smooth positively curved bodies it equals P(K^*). This is the inequality preceding Besau–Werner Theorem 6.3 (the total curvature measure, equation (6.3)).
* The spherical dual isoperimetric inequality P(K^*)≤P(C^*) is established for C^2_+ proper spherical bodies in d≥3 by the spherical Alexandrov–Fenchel inequalities, as summarized in their Proposition 3.2 (using C. Chen–Guan–J. Li–Scheuer or M. Chen–Sun). In d=2 it is an exact identity for every proper body: P(K^*)=2π−V(K)=P(C^*).

For use in nonsmooth d≥3, the dual perimeter upper bound extends by approximation and continuity. Here are the details of that passage. Fix an interior point whose open hemisphere contains K, so its gnomonic image A is a Euclidean compact convex body with zero in the interior. Smooth A by averaging its support function over small rotations and adding a small positive constant; the resulting Euclidean convex bodies have smooth support and positive definite curvature-radius matrices, converge in Hausdorff distance, and remain uniformly bounded and uniformly containing a neighborhood of zero. Their gnomonic inverse images K_j have smooth positively curved spherical boundaries (the projective curvature formula has positive factors), and K_j→K. Their spherical polars correspond, up to the fixed antipodal convention, to the ordinary Euclidean polars in this same chart. Uniform inner/outer bounds ensure polar Hausdorff convergence. Spherical volumes and spherical perimeters are continuous on such sequences of convex bodies; for example use the gnomonic chart and continuity of Euclidean convex support measures to integrate the continuous volume and boundary-area Jacobians on a fixed compact set. Thus P(K_j^*)→P(K^*), V(K_j)→V(K), and the equal-volume cap radii converge by strict monotonicity of J. Passing the smooth dII bound to the limit proves it in the required generality. This limiting argument is only for the continuous perimeters and volumes, not for the upper-semicontinuous floating area.

For finite p≥1 put \alpha=p/(d+p), \alpha_1=1/(d+1), and \theta_p=(1-\alpha)/(1-\alpha_1)=(d+1)/(d+p)∈(0,1]. The pointwise power identity

\[
H^\alpha=(H^{\alpha_1})^{\theta_p} H^{1-\theta_p}
\]

is exact (for p=1 interpret the zero exponent by simply omitting the factor). Hölder gives

\[
\Omega_p(K)
\le \Omega_1(K)^{\theta_p}
      \left(\int_{\partial K}H\,dA_s\right)^{1-\theta_p}
\le\Omega_1(K)^{\theta_p}P(K^*)^{1-\theta_p}
\le\Omega_1(C)^{\theta_p}P(C^*)^{1-\theta_p}=\Omega_p(C).           \tag{16}
\]

In the last equality the cap has constant curvature and hence Hölder is exact; or substitute the explicit sine/cosine cap formulas. Since \theta_p>0, equality requires equality in the p=1 theorem, forcing K to be a ball. Dividing by the cap value in (16) and using 1-s^{\theta_p}≥\theta_p(1-s) for 0≤s≤1 proves (3).

The quadratic exponent cannot be improved for fixed d,p,R. To see this, fix a nonzero even degree-two spherical harmonic f on S^{d-1}, with mean zero. Take spherical radial profiles r_\varepsilon(v)=R+\varepsilon f(v)+b(\varepsilon), where the scalar b(0)=0 is chosen by the implicit function theorem so that \mathbb E J(r_\varepsilon)=J(R). The derivative with respect to b is \sin^{d-1}R>0, and b'(0)=0 because f has mean zero. For small \varepsilon these profiles are smooth proper positively curved bodies (in the gnomonic chart they are smooth C²-small radial perturbations of a Euclidean ball). They are even in the tangent coordinate v, so their gnomonic centroids are zero and their GHS-center stays o. Moreover,

\[
\Delta_o(K_\varepsilon)=|\varepsilon|\sin^{d-1}R\,
  \mathbb E |f|+O(\varepsilon^2).
\]

The function \Omega_p(K_\varepsilon) is smooth in \varepsilon because on these smooth strictly curved radial graphs curvature and boundary area are smooth functions of the positive-radius profile and its derivatives through order two. Its first derivative at zero vanishes: the shape functional is invariant under rotations of the sphere fixing o, so its continuous linear first differential at the constant profile is invariant under the rotation group on S^{d-1}; averaging f over this group gives its constant mean zero. The correction b has zero first derivative. Hence \Omega_p(C)-\Omega_p(K_\varepsilon)=O(\varepsilon²), with volume fixed and bodies nonspherical for small nonzero \varepsilon. Together with (3) this shows the quadratic exponent is sharp.

By scaling spherical distances, the same result applies to every space form of constant positive sectional curvature \lambda: rescale the unit sphere metric by \lambda^{-1}, so perimeter scales by \lambda^{-(d-1)/2} and curvature H by \lambda^{(d-1)/2}, giving the same fixed-p inequality for bodies of equal \lambda-volume. Thus the dimension and containment restrictions in the positive-curvature version of Theorem 4.2 are removed as well.

## 6. Entropy consequence on S²

Besau–Werner define spherical entropy power for arbitrary proper K in their equation (8.1),

\[
\mathcal E^s(K)=\lim_{q\downarrow0}
\left(\frac{\Omega_q(K^*)}{P(K^*)}\right)^{1+d/q},
\qquad E^s(K)=-\log \mathcal E^s(K).
\]

Their Theorem 8.6 derives from monotonicity and polarity the implication: for any p>0, if

\[
\frac{\Omega_p(K)}{\Omega_p(C)}
 \le \frac{P(K^*)}{P(C^*)},
\]

then \mathcal E^s(K)≤\mathcal E^s(C). More explicitly their proof bounds \mathcal E^s(K) by \left(\Omega_p(K)/P(K^*)\right)^{1+p/d}. This comparison is asserted and proved there for arbitrary proper bodies; equivalently it follows from their duality and monotonicity formulas.

For d=2, the dual perimeter ratio is exactly one by the spherical Gauss–Bonnet identity described above, so our new p=1 theorem implies their hypothesis for every K. Thus

\[
\mathcal E^s(K)\le
\left(\frac{\Omega_1(K)}{\Omega_1(C)}\right)^{3/2}
\mathcal E^s(C)\le \mathcal E^s(C)=\tan R.
\]

Strictness of the floating-area theorem gives strictness whenever K is not a cap; if \mathcal E^s(K)=0 then E^s(K)=+\infty, also strict. This proves (4), and even gives its direct stability estimate by (14). In dimensions d≥3 the dual perimeter ratio is generally less than one, so the established implication does *not* by itself prove the original entropy conjecture there. We do not claim that extension.

## 7. Sources and exact scope

* Florian Besau and Elisabeth M. Werner, *The spherical convex floating body*, Advances in Mathematics 301 (2016), 867–901, DOI 10.1016/j.aim.2016.07.001, existing conjectural isoperimetric inequality and earlier estimates.
* Florian Besau and Elisabeth M. Werner, *The L_p-floating area, curvature entropy, and isoperimetric inequalities on the sphere*, arXiv:2411.01631v1, 3 November 2024, primary PDF https://arxiv.org/pdf/2411.01631 ; subsequent published version J. Reine Angew. Math. 840 (2026), 69–113, DOI 10.1515/crelle-2026-0056. The actual arXiv primary explicitly states the conjecture as (1.7), the restrictive Theorem 1.1, and the containment-dependent Theorem 4.2. The geometric transform (4.6), initial Hölder bound (4.9), and GHS/Santaló normalization are their antecedents, with the new coupled factorization (11) and quotient estimate (12) here. Their Proposition 3.2 and Theorem 6.3 provide dual perimeter/curvature and Hölder interpolation ingredients; Theorem 8.6 identifies the stronger hypothesis needed for the entropy conjecture, automatic on S². Their earlier Theorem 5.4 stability result requires a containment condition. We remove it and get the explicit global bound (2).
* Florian Besau and Elisabeth M. Werner, *L_p-floating area and curvature entropy*, Oberwolfach Report No. 58/2024, pp.3349–3351, §4 open questions, https://ems.press/content/serial-article-files/50771 ; confirms full floating-area isoperimetry and spherical entropy as separate open questions.
* B. Basit, S. Hoehner, Z. Lángi and J. Ledford, *Steiner symmetrization on the sphere*, arXiv:2406.10614, established a smooth symmetric S² case; this is expressly credited by Besau–Werner. We do not claim that prior special case.
* Classical centroid-centered Euclidean Blaschke–Santaló inequality, GHS gnomonic center and the established spherical Alexandrov–Fenchel dual perimeter inequality are credited inputs.

The original 2016 primary, https://arxiv.org/pdf/1411.7664 (printed p.23, Conjecture 7.5, equation (7.1)), states the p=1 inequality. Its floating-area definition (printed p.4) assigns zero to nonproper bodies. At a prescribed volume strictly between zero and hemisphere volume, these therefore have a strictly smaller floating area than the proper equal-volume cap. At hemisphere volume a convex set contained in a closed hemisphere and having that entire volume equals the hemisphere by closedness and density of interior. This accounts for the nonproper case in the original positive-volume, hemisphere-volume-or-less convention. We make no uniqueness claim for zero-volume degenerate sets.

The contribution addresses the entire conjectured p≥1 range for proper spherical convex bodies as stated in the 2024 preprint, not the separate general 0<p<1 regime, the stronger mixed inequality (6.8), or original spherical entropy for d≥3. Besau's current research page (https://sites.google.com/site/florianbesau/research) links the paper to the same arXiv v1 plus the 2026 publisher DOI. The TU Wien repository record (https://repositum.tuwien.at/handle/20.500.12708/233841) and journal public abstract give the 2026 publication metadata but no accessible revised full text. The full text of the 2024 arXiv v1 and 2016 primary were read and their precise conjectures verified; we cannot independently exclude changes in the closed-access 2026 journal revision and make no unsupported historical priority assertion about that inaccessible text. Current exact literature searches and live WRS (14,045 records) / AIRR (5,353 records) alias screening on 2 January 2027 found no later matching unrestricted result. The proof stands independently of priority.

Independent cold audit: the director and three additional proof reviewers independently reconstructed the 20,173-byte mathematical manuscript, including the primary-source initial estimate, coupled exponent identity, signed Jensen/Hölder passage, global variance bound, interpolation with continuous dual perimeter, sharp-exponent same-volume perturbation, and exact two-dimensional entropy consequence. All found the core proof valid. A reviewer corrected the displayed two-dimensional entropy-power exponent to 3/2 (from 1+p/d with p=1,d=2); this editorial correction appears above and does not change any stated inequality (1)–(4). The director independently checked the precise cap ratio. The original primary and current registry scope were checked separately. No assertion of formal proof-assistant verification is made here.
