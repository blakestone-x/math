# The ball is a strong, quantitative local maximizer of acute-triangle probability in every dimension

Reviewed mathematical manuscript, December 25, 2026. Two separate internal mathematical audits passed the exact prior-gated v2 source (20,986 UTF-8 bytes, SHA256 1bad4e30fc0347a6b581a55d44515e0cff08d17badd1c7619a8a6230b5561ce6), one by the research director and one by the independent Taranenko2 review lane. Their detailed receipts are retained. This status-only reviewed version preserves the mathematical argument unchanged. No external acceptance, formal verification, global Hall resolution or absolute priority claim.

## 1. Statement and source

For a bounded measurable set K in R^d of positive Lebesgue volume let p(K) be the probability that three independent uniform points of K form an acute triangle (all three Euclidean angles strictly below π/2). Glen Richard Hall, *Acute triangles in the n-ball*, J. Appl. Probab. 19(3) (1982), 712–715, DOI 10.2307/3213533, computed this probability for balls and proposed their global extremality among convex bodies. Gabriel Khan, *Hall’s Conjecture on Extremal Sets for Random Triangles*, J. Geom. Anal. 30 (2020), 3413–3457, DOI 10.1007/s12220-019-00202-6, arXiv:1704.05913v4, proved weak local results in dimensions two and three, and a strong Hausdorff local result in dimension two. At the end of §3 (physical PDF p18) he explicitly leaves the higher-dimensional harmonic calculation undone; at the end of §4 (p22) he expects the strong local theorem in all higher dimensions, with technical estimates remaining. His 2025 MathOverflow answer https://mathoverflow.net/questions/501021/what-are-some-open-problems-in-geometric-probability reiterates the d2 Hausdorff and d3 C¹ scopes and the still-open global conjecture. We credit these prior results and Hall's/Khan's variational and angular-kernel ideas.

**Theorem.** For every fixed d≥2, let B be the closed unit Euclidean ball, κ_d its volume, and suppose K is measurable, |K|=κ_d, barycenter zero. There are constants ε_d,c_d>0, depending only on d, such that if

    (1−ε_d)B ⊂ K ⊂ (1+ε_d)B                  (1)

up to null sets, then

    p(B)−p(K) ≥ c_d |K △ B|².                 (2)

In particular every ball is a strict local maximizer modulo translations and positive dilations among convex bodies in the Hausdorff topology in every dimension. In dimension three this upgrades Khan's C¹ theorem to Hausdorff local maximality; for all d≥4 it supplies both previously missing local formulations. We also recover the earlier d2 local theorem by a more direct uniform expansion, and (2) applies beyond convex or star-shaped sets to arbitrary measurable sets satisfying (1). The full global Hall conjecture and the other angle thresholds in Khan's Strong Hall Conjecture are not claimed.

The proof uses an exact surface spectral gap and a signed shell-volume expansion which avoids differentiating a family of nonsmooth domains twice.

## 2. The two-boundary-point kernel in beta form

Let Q(x,y,z) be the indicator of all three strictly positive angle dot products,

    (y−x)·(z−x)>0, (x−y)·(z−y)>0, (x−z)·(y−z)>0.

This is an open polynomial condition and excludes all degenerate triangles. Define

    A(x,y)=∫_B Q(x,y,z) dz,
    F(x)=∫_(B²) Q(x,y,z) dy dz = F_0(|x|).

For u,v on the unit sphere S^(d−1), write t=u·v, s=sqrt((1−t)/2), c=sqrt((1+t)/2). By rotation invariance A(u,v)=κ_d a_d(t), defining the normalized kernel a_d. Here is its exact expression. For x=(1−t)/2 and

    f(x)=I_x(1/2,(d+1)/2)
        = [∫_0^x r^(−1/2)(1−r)^((d−1)/2) dr] / B(1/2,(d+1)/2),

where B(a,b) is the beta integral,

    a_d(t)=f(x)+(1/2)f(1−x)−1/2−(1/2)x^(d/2).          (3)

Proof. If u,v are neither equal nor opposite, their chord midpoint has length c and the chord half-length is s. The angle at u and the angle at v are both acute precisely when z lies in the open slab between the two hyperplanes through u,v perpendicular to their chord. The slab is centered at the origin in the chord coordinate and has half-width s. The angle at z is acute precisely outside the closed ball of radius s centered at their midpoint m. This forbidden ball is entirely within the closed slab, except tangencies. Its intersection with B splits into the half of the small ball on the side z·m≤c² and the cap of the large unit ball on the side z·m≥c²: compare |z−m|²−s² with |z|²−1, whose difference is 2(c²−z·m). Thus the excluded measure within the slab is (1/2)κ_d s^d plus the unit-ball cap with axial coordinate≥c. The slab volume divided by κ_d is f(s²); the cap volume divided by κ_d is (1−f(c²))/2 by the usual cross-section integral. Subtracting gives (3). At t=±1 use continuity or the fact that all eligible acute z have zero measure; (3) also yields zero there. This is the Hall/Khan angular-kernel geometry in normalized beta coordinates.

## 3. All-dimensional spherical spectral gap

Let σ be surface area measure and σ_0=σ/(dκ_d) the normalized measure on the sphere. The bounded symmetric zonal operator

    (T_0 h)(u)=∫ a_d(u·v) h(v) σ_0(dv)

acts as a scalar λ_l on spherical harmonics of each degree l≥0 (the classical Funk–Hecke theorem). We will show

    λ_1>0,    sup_(l≥2) λ_l < λ_1.                       (4)

This is the exact spectral inequality needed; it does not demand every higher harmonic coefficient be nonpositive. For d≥3 our argument is a uniform analytic bound rather than dimension-by-dimension computer quadrature.

### 3.1. Dimension two

In the plane put t=cos θ, 0≤θ≤π. The beta integral in (3) gives f(sin²(θ/2))=(θ+sin θ)/π. Hence

    a_2(cos θ)= θ/(2π)+3sinθ/(2π)−1/4+cosθ/4.

On the circle λ_l=(1/π)∫_0^π a_2(cos θ) cos(lθ)dθ. For l=1 the elementary integrals yield

    λ_1 = 1/8 − 1/π² > 0.

For l≥2, the linear-angle term contributes [(-1)^l−1]/(2π² l²); the sine term contributes 3[1+(-1)^l]/(2π²(1−l²)); other contributions vanish. These are strictly negative in sum for every l≥2, proving (4). This Fourier case is consistent with Khan's prior planar calculation; it is included to make the uniform expansion proof self-contained.

### 3.2. Zonal integration by parts in d≥3

For d≥3 let P_(l,d)(t) denote the normalized Gegenbauer polynomial for the sphere S^(d−1), i.e. parameter (d−2)/2 and P_(l,d)(1)=1. If T has the distribution of u·V for a fixed unit u and uniform V, its probability density is proportional to (1−t²)^((d−3)/2) on (−1,1). The Funk–Hecke eigenvalue is

    λ_l = E[a_d(T) P_(l,d)(T)].

The normalized Gegenbauer derivative identity (equivalently its Rodrigues formula) is, for l≥1 and d≥3,

    d/dt [(1−t²)^((d−1)/2) P_(l−1,d+2)(t)]
      = −(d−1)(1−t²)^((d−3)/2) P_(l,d)(t).             (5)

For example this follows from the normalized derivative P'_(l,d)=l(l+d−2)P_(l−1,d+2)/(d−1) and the standard Gegenbauer differential equation. Integrating by parts once and twice (the second time for l≥2) gives

    λ_1 = E[(1−T²) a_d'(T)]/(d−1),
    λ_l = E[(1−T²)² a_d''(T) P_(l−2,d+4)(T)]/[(d−1)(d+1)],
          l≥2.                                           (6)

All derivative singularities are integrable at the endpoints with these weights and boundary terms vanish: from (3) the kernel is bounded, a_d'(t)=O((1−|t|)^(−1/2)), a_d''(t)=O((1−|t|)^(−3/2)) as |t|→1, and the weights in (5) or its d+2 version have the indicated positive exponents. On the open interval, f''(x)<0 and the term −x^(d/2)/2 is concave, hence a_d''(t)<0. In particular λ_2<0.

The random variable X=(1−T)/2 has distribution Beta(a,a), where a=(d−1)/2. Set b=d/2 and

    I=E[X(1−X) f'(X)]
      = B(d/2,d)/[B(a,a) B(1/2,(d+1)/2)],
    J=b E[X^b(1−X)]
      = b B(d−1/2,(d+1)/2)/B(a,a).

These are strictly positive. By (3) and (6), and symmetry of X about 1/2,

    λ_1 = (J−I)/(d−1).                                  (7)

Indeed a_d'(t)=−(1/2)[f'(x)−(1/2)f'(1−x)−(b/2)x^(b−1)] and 1−t²=4x(1−x). The beta identity for the second derivative is

    E[X²(1−X)² (−f''(X))] = I (d+1)/6,
    b(b−1) E[X^b(1−X)²] = J (d−2)(d+1)/(6d).

To verify the first, use −f''(x)=f'(x)[1/(2x)+a/(1−x)]. Under the tilt by X(1−X)f'(X), X is Beta(d/2,d), with mean1/3. The multiplying factor is (1−X)/2+aX, whose tilted expectation is (a+1)/3=(d+1)/6. The second follows by increasing the second beta parameter of the J integral by 1. Substitution into (6) gives

    λ_2 = −[I+J(d−2)/(3d)]/(d−1).                        (8)

Put R_d=J/I. Using beta-gamma cancellation,

    R_d = sqrt(π) Γ(d−1/2) Γ((d+1)/2)² /
                     [Γ(d) Γ(d/2)²].

In particular R_3=3/2, R_4=45π²/256>5/3, R_5=35/18>5/3. The exact two-step ratio

    R_(d+2)/R_d = (d²−1/4)(d+1)/d³ > 1   for d≥3

shows R_d>5/3 for all d≥4. (The inequality for R_4 uses only π>3.1.) Equations (7)–(8) imply, in d=3 exactly and in larger dimensions by bounding (d−2)/(3d)≤1/3,

    λ_1/|λ_2| = (R_d−1)/(1+R_d(d−2)/(3d)) ≥ 3/7.         (9)

Thus λ_1>0.

### 3.3. Controlling every higher degree at once

Define a probability measure ν on (−1,1) by weighting the zonal probability law of T by (1−T²)²(−a_d''(T)), and normalizing. By (6),

    λ_l = λ_2 ∫ P_(l−2,d+4)(t) ν(dt),      l≥2.           (10)

We need only two elementary moments:

    ∫ t ν(dt) ≥ −1/3,
    ∫ t² ν(dt) ≤ 1/4.                                   (11)

To verify them, work in X=(1−T)/2. After removal of a common positive factor the weighting is the sum of three positive parts from −f''(X), −f''(1−X)/2, and b(b−1)X^(b−2)/2, each multiplied by X²(1−X)². The normalized law of the first part is the mixture of Beta(d/2,d+1) and Beta(d/2+1,d) with probabilities 1/(a+1) and a/(a+1); this follows from the preceding tilt and the two factors (1−X)/2, aX. The second part is its reflected law and has half its total mass. The mean of T for the first part is nonnegative (both beta second parameters at least first for d≥3); combined with the half reflected part it is nonnegative. The normalized third part is Beta(d−1/2,(d+3)/2), so its T mean is (4−d)/(3d+2)≥−1/3. This proves the first inequality in (11).

For a Beta(A,B) variable, E(1−2X)²=1−4AB/[(A+B)(A+B+1)]. The normalized first and reflected second parts have identical T² moment

    q_F=(d³+3d²+26d+8)/[(d+1)(3d+2)(3d+4)],

and the third part has

    q_J=(d²−2d+20)/[(3d+2)(3d+4)].

Both are at most 1/4 when d≥3. Indeed multiplying the difference 1/4−q_F by 4(d+1)(3d+2)(3d+4) gives 5d³+15d²−78d−24, which at d=3+y equals 5y³+60y²+147y+12>0 for y≥0. Multiplying 1/4−q_J by 4(3d+2)(3d+4) gives (d−2)(5d+36)>0. Thus every component, and their mixture, satisfies the second inequality in (11).

The normalized Gegenbauer polynomial in dimension D has the classical Laplace integral representation

    P_(m,D)(t)=E[(t+i sqrt(1−t²) Z)^m],

where Z is one coordinate of the uniform sphere in R^(D−1), so E Z²=1/(D−1). For completeness, the representation can be obtained by averaging the homogeneous harmonic polynomial (x_1+i x·ζ)^m over unit ζ perpendicular to e_1: the complex coefficient vector has complex quadratic norm zero, so its power is harmonic; rotation invariance about e_1 and value one there identify the unique normalized zonal harmonic. Since |t+i sqrt(1−t²)Z|≤1, for all m≥2 it implies

    |P_(m,D)(t)|≤t²+(1−t²)/(D−1).                       (12)

For l=3, (10) gives λ_3=λ_2∫t ν(dt)≤|λ_2|/3 by (11). For every l≥4 use (12) with D=d+4 and (11) to get

    |λ_l| ≤ |λ_2|(d+6)/[4(d+3)] ≤ (3/8)|λ_2|.

Together with λ_2<0 and (9), this proves the uniform strict gap (4), without any sign assumption on λ_3 or higher coefficients.

For use below set L= dκ_d² λ_1>0 and choose Δ>0 so that all degree≥2 eigenvalues of the unnormalized operator

    (A_S h)(u)=∫_(S^(d−1)) A(u,v) h(v) σ(dv)

are at most L−Δ. This follows since A(u,v)=κ_d a_d(u·v), σ=dκ_d σ_0; hence its eigenvalues are dκ_d² λ_l. All functions on the sphere below are integrated with σ.

## 4. Uniform first-order regularity of the interior kernels

We next avoid second derivatives of moving rough boundaries.

**Lemma.** A(x,y) is continuous jointly on bounded x,y regions, including coincident pairs, and F(x)=F_0(|x|) is continuously differentiable in a neighborhood of the unit sphere.

Proof. If x≠y, the exceptional z where any of the three angle inequalities becomes equality is a union of zero sets of nonzero polynomials in z, hence Lebesgue-null. Dominated convergence gives continuity of A there. If x=y, then any acute triple with nearby x',y' has z in the slab between their perpendicular endpoint planes, width |x'−y'|. Its intersection with B has measure at most κ_(d−1)|x'−y'|, uniformly over orientations and plane locations. So A→0=A(x,x).

For F make the simultaneous translation y−x=u,z−x=v. Let C_x=B−x and H(u,v)=Q(0,u,v), so F(x)=∫_(C_x²)H. Write

    G_x(u)=∫_(C_x) H(u,v) dv.

For u≠0, continuity in u follows by dominated convergence on v since all angle-equality polynomials are nonzero. At u=0 the same slab estimate gives continuity, uniformly for x in a bounded region (C_x is a translate of a unit ball). Dependence on x is jointly continuous: at fixed u changing x changes the integral by at most |C_x △ C_x'|, tending to zero uniformly in u. Thus G_x is continuous jointly on compact regions.

For a small vector h put δ_x,h=1_(C_(x+h))−1_(C_x), a signed function of L¹ norm O(|h|). Expanding the two product factors gives exactly

    F(x+h)−F(x)
        =2∫ δ_x,h(u) G_x(u) du
         +∫ δ_x,h(u)δ_x,h(v) H(u,v) du dv.

The second term is O(|h|²). In polar coordinates about the center −x of C_x, the translated ball C_(x+h) has radial endpoint

    r_h(w)=−h·w + sqrt(1−|h|²+(h·w)²)
          =1−h·w+O(|h|²),     |w|=1,

uniformly for |h| small. The signed radial integral therefore equals

    ∫ δ_x,h G_x = − ∫_(S^(d−1)) G_x(−x+w) (h·w) σ(dw)
                     + o(|h|),

by uniform continuity on the thin shell. The resulting derivative is continuous in x by joint continuity of G_x. Rotation invariance makes F radial, so F_0 is C¹ near radius1 as required. No unproved smoothness of angle indicator is used.

## 5. Uniform signed shell expansion

Let K be as in (1) with |K|=κ_d; for the moment barycenter irrelevant. Write δ(X)=1_K(X)−1_B(X) (capital X is a spatial point, not the beta variable). It vanishes outside a shell of thickness ε. Along each radial unit direction u use the signed radial-volume coordinate

    q=(r^d−1)/d,     dq=r^(d−1) dr,
    δ_u(q)=δ(r u).

Up to null sets δ_u(q)≥0 for q>0 and δ_u(q)≤0 for q<0. Define the nonnegative radial masses p_+(u)=∫_(q>0)δ_u(q)dq and p_−(u)=−∫_(q<0)δ_u(q)dq, their signed difference h(u)=p_+(u)−p_−(u), and the transport moment

    D(K)=∫_(S^(d−1))∫ q δ_u(q) dq σ(du) ≥ 0.

We use these elementary facts:

    ∫ h dσ=|K|−|B|=0,
    D(K) ≥ 1/2 ∫ (p_+²+p_−²)dσ ≥ 1/2 ||h||_2²,
    ||δ||_1=∫(p_++p_−)dσ,
    ||δ||_1² ≤ 4σ(S^(d−1)) D(K).                     (13)

The moment bound follows because any density between zero and one on a positive half-line of mass p has first moment at least p²/2, attained by the initial interval [0,p]. Apply separately on each sign after reflection; the remaining inequalities follow by Cauchy–Schwarz and (p_+−p_−)²≤p_+²+p_−². Also each radial mass O_d(ε), and D(K)=O_d(ε²), uniformly. D=0 iff K=B a.e.

Write I(K)=∫_(K³)Q, the numerator of p(K). Exact cubic expansion of the three indicator factors, using symmetry of Q, gives

    I(K)−I(B)=3∫ F(X) δ(X)dX
               +3∫ A(X,Y)δ(X)δ(Y)dX dY
               +∫ Q(X,Y,Z)δ(X)δ(Y)δ(Z)dX dY dZ.

Since F_0((1+d q)^(1/d)) =F_0(1)+F_0'(1)q+o(|q|) uniformly for |q|=O_d(ε), and δ has the sign of q, the first term is 3F_0'(1)D+o(D) (the constant cancels by equal volume). The second term equals 3⟨h,A_S h⟩+o(D): A is uniformly continuous on the compact shell pair region by the lemma, so replacing X,Y by their unit directions incurs error o(1)||δ||_1², which is o(D) by (13). The third term bounded by ||δ||_1³ is O(ε D). Thus

    I(K)−I(B) =3 F_0'(1)D(K)+3⟨h,A_S h⟩+o(D(K)),      (14)

where the relative error tends uniformly to zero as ε→0 over every measurable K in the shell of equal volume, with no shape differentiability or star-shaped condition.

## 6. Translation identifies the first-variation coefficient

For an actual translated ball K=B+tw with a fixed nonzero vector w, volume is unchanged and I(K)=I(B). Its radial endpoint around the origin is 1+t w·u+O(t²) uniformly in u, and h_t(u)=t w·u+O(t²) in the q-coordinate. Each ray has either pure addition or pure removal, a single interval adjacent to zero, so D(K)=||h_t||_2²/2 exactly. Divide (14) by t² and let t→0. Since u↦ w·u is a nonzero degree-one spherical harmonic, A_S acts by L on it, and translation invariance gives

    F_0'(1)/2 = −L.                                     (15)

This also proves strict negativity of the radial derivative, independently of any explicit third-boundary calculation.

## 7. Centering and conclusion

Now use barycenter zero for K. The ball has barycenter zero as well. In radial coordinates the barycenter constraint is

    ∫ u ∫ r(q) δ_u(q) dq σ(du)=0.

Hence ∫ u h(u)dσ = −∫ u ∫ (r(q)−1)δ_u(q)dq dσ. In the thin shell |r(q)−1|≤C_d |q|, so the norm of this vector is O_d(D(K)). The functions u_i form an orthogonal basis for degree-one spherical harmonics up to common normalization; thus the orthogonal projection h_1 onto degree one has

    ||h_1||_2² = O_d(D(K)²).                            (16)

Degree zero vanishes by equal volume. By (4), for h=h_1+h_(≥2) the quadratic term is bounded by

    ⟨h,A_S h⟩ ≤ L||h||_2² − Δ ||h_(≥2)||_2².

Combining (14)–(16) and (13),

    I(B)−I(K)
      ≥ 3L(2D−||h||_2²)+3Δ||h_(≥2)||_2²−o(D)
      ≥ 6 min(L,Δ) D − O(D²)−o(D).

Indeed 2D≥||h||_2² and ||h_(≥2)||_2²=||h||_2²−||h_1||_2². For sufficiently small ε depending only on d, the last bound is at least 3 min(L,Δ)D. Dividing by κ_d³ (equal volumes) and using (13) proves (2) and strictness if |K△B|>0.

Finally if K is a full-dimensional compact convex body close to B in Hausdorff distance ε, support-function characterization gives (1−ε)B⊂K⊂(1+ε)B. Its volume equals κ_d(1+O_d(ε)) and its barycenter has norm O_d(ε), by the sandwich and bounded integrand in the integral of X over the symmetric difference. Translate to center and rescale to volume κ_d; the resulting body lies between (1−C_d ε)B and (1+C_d ε)B. Since acute-triangle probability is invariant under similarity, (2) applies to the normalized body. If its symmetric difference from B has zero volume, two full-dimensional compact convex bodies equal (their closed interiors determine them), hence the original K was a ball. This proves the strict Hausdorff local theorem modulo translations and dilations in every dimension. The proof for general measurable sets makes no assertion that arbitrary Hausdorff-near such sets, without the interior inclusion, satisfy (2).

## 8. Scope and prior limitations

The new main conclusion is Khan's proposed higher-dimensional strong local theorem, with quadratic quantitative deficit and extension to possibly nonconvex shell-contained domains. The global inequality for arbitrary convex bodies remains open here. The planar local theorem and d3 perturbative theorem, Hall's ball probability, the original boundary-point kernel framework and standard Funk–Hecke theory are credited to prior work. The all-dimensional spectral gap proof uses a beta-form angular kernel, two zonal integrations by parts, normalized harmonic polynomial averaging and exact beta moments, rather than asserting the stronger and unnecessary sign condition on every higher coefficient. The signed-shell product expansion provides a uniform C⁰ neighborhood estimate without a smooth homotopy.

Conventional exact author/title and source ID searches, later citation searches, Khan's 2025 public statement of the problem, and recent local-extremality queries identified the primary results above, not a subsequent all-dimensional strong proof. Direct WRS supplementary screen by a separate research lane across 12,447 works gave zero exact source ID hits (1704.05913) and zero hits for 'Hall conjecture higher dimensional local maximum ball', 'acute triangle Hausdorff local maximum all dimensions', and 'Khan acute triangle Gegenbauer second variation'; broad 'acute triangles' returned 14 unrelated works. The separate source check also confirmed Khan's own research statement https://faculty.sites.iastate.edu/gkhan/files/inline-files/Research_Statement.pdf#page=5 explicitly describes the higher-dimensional strong local extension as future work. Priority is provisional, not a universal novelty assertion. Internal audit receipts: Hall-Khan-All-Dimensional-Strong-Local-Taranenko2-Independent-Cold-Audit-20261225.md (7,489 bytes SHA256 306004d519f3994cea622dc4bbce07062c583cfafd8f5c0d74fe8d35a5fcb6d2) and Hall-Khan-All-Dimensions-Strong-Local-Director-Independent-Cold-Audit-20261225.md (3,869 bytes). Both mathematically passed the exact v2 proof; no external peer review is implied.
