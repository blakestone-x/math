# The exceptional Pólya transition exponents: saddle classification in all dimensions

Blake Stone — collected mathematical research notes, 31 December 2026

# The exceptional local transition exponent of the Pólya functional is a saddle in every dimension at least three

Blake Stone — mathematical research note, 31 December 2026

## 1. Source, precise result, and scope

Vincenzo Amato, Carlo Nitsch, Cristina Trombetti and Federico Villone, *On some functionals involving torsional rigidity, principal eigenvalue and perimeter*, arXiv:2601.09592v1, https://arxiv.org/pdf/2601.09592v1, Theorem 1.6 (pp. 5–6), studies the scale-invariant functional
  F_q(Ω)=T(Ω)^q Λ(Ω) / V(Ω)^{α_q},
  α_q=((n+2)q−2)/n,
where T is ordinary Dirichlet torsional rigidity, Λ is the first Dirichlet Laplacian eigenvalue, and V is volume in R^n. Their Eq. (1.13) gives this normalization. Theorem 1.6(i)–(iii) establishes a stable local minimum for q<2/(n+2), saddle behavior for 2/(n+2)<q<q_*, and a stable local maximum for q>q_*, where
  q_* = [2/(n+2)](j_{n/2−1}²/n−1)
and j_ν is the first positive zero of the Bessel function J_ν. The exceptional value q=q_* itself is not included in that theorem's three ranges; the endpoint q=2/(n+2) has the classical Kohler–Jobin global inequality. A journal version of the source appeared in Potential Analysis (2026), DOI 10.1007/s11118-026-10328-2; the directly consulted full preprint states the open endpoint gap above.

We use exactly the nearly spherical class S_{δ,γ} of the source's Definition 1.4, with radial boundary r=1+h(ω), h∈C^{2,γ}(S^{n−1}), ||h||_{C^{2,γ}}≤δ, and the conditions ∫h=0 and ∫hω=0. Write B for the unit ball and use normalized sphere measure σ. Define
  j=j_{n/2−1},       x=j²/n.
  
**Theorem.** In every integer dimension n≥3, at q=q_* the ball is a saddle in the class S_{δ,γ} of the source, even restricting to smooth strictly convex domains. More explicitly for any real spherical harmonic f of degree two, put Ω_t={rω:0≤r<1+t f(ω)}. Then
  log[F_{q_*}(Ω_t)/F_{q_*}(B)]
     = −(2/3)[3x²−(n+8)x+4] (∫ f³ dσ) t³ + O(t⁴).        (1)
For n≥3 the prefactor in square brackets is nonzero, and f can be chosen so ∫f³ dσ≠0. For both opposite signs of arbitrarily small t the resulting F_{q_*}(Ω_t) is respectively greater and less than F_{q_*}(B). This proves the omitted local critical-type classification in all n≥3. No conclusion for the two-dimensional endpoint is made here; every real degree-two harmonic on S¹ has zero cubic mean, so the mechanism cannot settle that case. We do not claim a global shape optimization result or an endpoint stability inequality.

The derivation below uses finite-mode approximate Helmholtz solutions instead of an unproved high-order shape Taylor formula; all boundary errors are uniform for the fixed smooth perturbation f.

## 2. Geometric notation and the degree-two perturbation

Let S_n denote the area of S^{n−1}. Normalized integration on this sphere is denoted by ⟨g⟩=∫g dσ. Set M_k=⟨f^k⟩. Since f is a degree-two spherical harmonic, M_1=0 and ⟨f ω⟩=0 by orthogonality to constants and degree-one harmonics. Thus for sufficiently small |t|, the graph h=t f satisfies the exact source conditions. It is smooth, and its boundary is strictly convex for all sufficiently small |t| because its first and second derivatives converge uniformly to those of the sphere, whose principal curvatures are all one. This follows from the continuous dependence of the first and second fundamental forms on a smooth radial graph in the C² norm. In particular these are legitimate convex perturbations of arbitrarily small size.

The volume is exactly S_n/n times ⟨(1+t f)^n⟩. Hence
  log[V(Ω_t)/V(B)]
      = n(n−1) M_2 t²/2 + n(n−1)(n−2) M_3 t³/6 + O(t⁴).  (2)
Since the first-order term vanishes, taking logarithms does not alter its second and third coefficients.

## 3. Torsion through third order

Let Δ_S be the Laplace–Beltrami operator on the sphere. A finite spherical harmonic sum g=Σ_{l≥0}g_l has harmonic extension in the ball
  Hg(r,ω)=Σ_{l≥0} r^l g_l(ω),
and define its boundary radial derivative operator Dg=Σ_l l g_l. Such a finite sum extends harmonically across the unit sphere and is a polynomial in Euclidean coordinates, since r^l g_l is the homogeneous harmonic polynomial defining g_l. D is self-adjoint for σ by harmonic orthogonality, and Df=2f.

The exact unit-ball torsion solution is u_0(r)=(1−r²)/(2n). On Ω_t construct an approximate torsion solution
  u_t^app = u_0 + t H p_1 + t² H p_2 + t³ H p_3,
where
  p_1=f/n,         p_2=−3 f²/(2n),
  p_3=−f³/n − f Dp_2.                                     (3)
These are finite spherical polynomial sums. The function satisfies -Δu_t^app=1 exactly for all r because the correction terms are harmonic. Its boundary value at r=1+tf is O(t⁴) uniformly in ω: expand the u_0 part as −tf/n−t² f²/(2n); the degree-two p_1 correction is t(1+tf)² f/n and contributes tf/n+2t² f²/n+t³ f³/n; the p_2 term is t²(p_2+t f Dp_2)+O(t⁴), and the p_3 term is t³ p_3+O(t⁴). The choices (3) cancel all terms up to order three exactly.

The true torsion solution u_t solves -Δu_t=1, u_t|∂Ω_t=0. Their difference is harmonic and has boundary sup norm O(t⁴), so the maximum principle gives uniform O(t⁴) difference throughout Ω_t. Thus the torsional rigidity T(Ω_t)=∫_{Ω_t}u_t equals the integral of the approximate solution up to O(t⁴), since volumes are uniformly bounded near the ball.

We compute each contribution by integrating r^{n−1} dr to 1+t f(ω). The degree-l harmonic component p_{k,l} of p_k contributes
  t^k ⟨p_{k,l}(1+t f)^{n+l}/(n+l)⟩
to T/S_n. For u_0, its radial integrand value at r=1 is zero; its first radial derivative there is −1/n, and its second derivative is −(2n−1)/n. The respective coefficient contributions to T/S_n are therefore as follows:
  
  term                         t²                           t³
  u_0                          −M_2/(2n)                    −(2n−1)M_3/(6n)
  t H p_1                     M_2/n                        (n+1) M_3/(2n)
  t² H p_2                    −3M_2/(2n²)                  −3 M_3/(2n)
  t³ H p_3                    0                            ⟨p_3⟩/n

For the p_2 t² term, only its degree-zero harmonic has nonzero mean and the radial denominator is n. Its t³ term is ⟨f p_2⟩ because the derivative of the radial integral at the undeformed boundary is the boundary value. For the last term, by self-adjointness of D,
  ⟨p_3⟩=−M_3/n−⟨f Dp_2⟩
         =−M_3/n−2⟨f p_2⟩=2M_3/n.
There is no linear contribution by M_1=0. Summing the displayed coefficients gives
  T(Ω_t)/S_n = 1/[n²(n+2)]
       +(n−3)M_2 t²/(2n²)
       +(n²−5n+12) M_3 t³/(6n²)+O(t⁴).
Here the constant is the exact integral of u_0. Taking logarithms yields
  log[T(Ω_t)/T(B)]
    =(n+2)(n−3)M_2 t²/2
      +(n+2)(n²−5n+12)M_3 t³/6+O(t⁴).                    (4)

## 4. First eigenvalue through third order

Put ν=n/2−1 and let k be near j. For the radial regular Helmholtz solution write
  g(r,k)=r^{−ν}J_ν(k r).
It is smooth at the origin (use the power series, with k>0 near j), satisfies (−Δ−k²)g=0, and at (r,k)=(1,j) satisfies g=0, g_r=j J_ν′(j)≠0 and g_k=J_ν′(j), so g_r/g_k=j. Here simplicity of the first positive Bessel zero follows also from uniqueness for its second-order ODE.

For each l≥1 define the normalized radial mode
  w_l(r,k)=r^{−ν}J_{ν+l}(kr)/J_{ν+l}(k).
It times a degree-l spherical harmonic solves (−Δ−k²)u=0 regularly through the origin, and w_l(1,k)=1. The denominator is nonzero at k=j: otherwise a nonzero degree-l Dirichlet eigenfunction of the ball would have eigenvalue j², equal to its first eigenvalue, contrary to simplicity and radiality of the first Dirichlet eigenfunction. It is thus nonzero in a neighborhood of j, for any fixed finite set of l. For a finite nonconstant spherical harmonic sum p=Σ_{l≥1}p_l, let W_k[p]=Σ_{l≥1}w_l(r,k)p_l. Define D_j p=Σ_{l≥1} w_l′(1,j) p_l, where radial derivatives are denoted by primes in this notation. This is self-adjoint under σ.

For the needed degree-two mode put w=w_2′(1,j). Consider
  k(t)=j+k_2 t²+k_3 t³,
  v_t=g(r,k(t)) + t W_{k(t)}[p_1]
                 + t² W_{k(t)}[p_2] + t³ W_{k(t)}[p_3],   (5)
where all p_i are finite nonconstant spherical harmonic sums. This ansatz solves (−Δ−k(t)²)v_t=0 exactly. We choose its coefficients to make its boundary value on r=1+t f equal O(t⁴). No linear change in k is required because f has mean zero.

Below radial derivatives of g are evaluated at (1,j) and radial derivatives of w_l at (1,j). The t term of the boundary expansion is g_r f + p_1, so choose p_1=−g_r f. At order t² the residual before choosing p_2 is
  g_k k_2 + (g_rr/2) f² − g_r w f².
Its mean is canceled by taking
  g_k k_2=−(g_rr/2−g_r w) M_2,                            (6)
and the nonconstant remainder by taking
  p_2=−(g_rr/2−g_r w)(f²−M_2).
These are finite harmonic sums. At order t³, before choosing p_3, the boundary expansion is
  g_k k_3 + g_{rk} k_2 f + (g_rrr/6) f³
    − (g_r w_2″/2) f³ + f D_j p_2.
There are no extra terms from the k-variation of the normalized nonconstant boundary basis because ∂_k w_l(1,k)=0; evaluating at r=1+tf makes those k-variation terms at least order t⁴ after multiplication by t or t². The mean contribution of g_{rk} k_2 f is zero. Self-adjointness gives
  ⟨f D_j p_2⟩=⟨D_j f p_2⟩
     =−w(g_rr/2−g_r w)M_3.
Hence take
  g_k k_3 = −g_r C M_3,
  C=g_rrr/(6g_r)−w_2″/2−w g_rr/(2g_r)+w².                 (7)
Finally let p_3 be the negative of the remaining nonconstant boundary residual at this order. This residual is a finite spherical polynomial with mean zero, so W_{k(t)}[p_3] is defined. These choices make the actual smooth boundary trace of (5) O(t⁴) in the C² norm on the sphere, by ordinary Taylor expansion of the finite smooth mode sums. The same observation justifies all preceding coefficient operations without an infinite expansion.

### 4.1. Why the eigenvalue Taylor coefficients are exact

The approximate solution (5) is an actual smooth Helmholtz solution defined in a neighborhood of the varying closed domains. Let b_t(ω)=v_t((1+t f(ω))ω), its boundary trace. Subtract E_t(r,ω)=χ(r)b_t(ω), where χ is a fixed smooth radial cutoff zero near the origin and identically one in a neighborhood of r=1 that contains every perturbed boundary for small |t|. Then E_t is smooth on Ω_t, equals b_t on its boundary, and its H² norm is O(t⁴) there because b_t is O(t⁴) in C², the radial support is bounded away from zero, and the domains stay uniformly bounded. Thus z_t=v_t−E_t belongs to the Dirichlet Laplacian domain H²∩H¹_0 on this smooth domain and
  ||(−Δ−k(t)²)z_t||_2=O(t⁴).
Moreover ||z_t||_2 stays bounded below by a positive constant: on a fixed smaller ball its limit is the nonzero regular radial solution g(r,j). This smaller ball is contained in Ω_t for all sufficiently small |t|. The spectral theorem gives distance from k(t)² to the Dirichlet spectrum at most the residual norm divided by ||z_t||_2, hence O(t⁴).

The spectrum near j² is separated from the remaining Dirichlet eigenvalues for all sufficiently small t. Indeed the inclusion of concentric balls of radii 1±|t| ||f||∞ and scaling monotonicity squeeze each fixed Dirichlet eigenvalue of Ω_t to that of the ball. The first ball eigenvalue j² is simple and has a positive gap to its second eigenvalue. Since k(t)²→j², the eigenvalue within O(t⁴) supplied above is therefore Λ(Ω_t), not any higher eigenvalue. Consequently
  Λ(Ω_t)=k(t)²+O(t⁴).
This argument avoids assuming analytic dependence of a shape eigenfunction beyond the varying domain; it establishes the needed coefficients through a direct finite-mode residual estimate.

### 4.2. Explicit coefficients

The radial ODE at r=1 gives
  g_rr/g_r=−(n−1),       g_rrr/g_r=n(n−1)−j²,
  w_2″=−(n−1)w−j²+2n.
For the first two identities use g_rr=−(n−1)g_r/r−j² g and its derivative, with g(1,j)=0. For the last use the degree-two spherical eigenvalue 2n in its radial ODE, with w_2(1,j)=1. The Bessel derivative identity gives w=2−j J_{ν+3}(j)/J_{ν+2}(j). Recurrence at J_ν(j)=0 yields
  J_{ν+2}(j)=(n/j)J_{ν+1}(j),
  J_{ν+3}(j)=[(n+2)n/j²−1]J_{ν+1}(j).
Therefore
  w=j²/n−n=x−n.
Substituting these into (7),
  C=(n²−7n+2j²)/6+(n−1)w+w².                            (8)
Equation (6) and g_r/g_k=j give k_2/j=[w+(n−1)/2]M_2; equation (7) gives k_3/j=−C M_3. Since Λ(Ω_t)=k(t)²+O(t⁴) and Λ(B)=j², taking logarithms gives
  log[Λ(Ω_t)/Λ(B)]
        =(2w+n−1) M_2 t² − 2C M_3 t³ + O(t⁴).           (9)

## 5. Combining and proving the saddle

Combine (2), (4), (9) by the definition F_q=T^q Λ / V^{α_q}. The coefficient of M_2 t² is
  (2w+n−1)+q(n+2)(n−3)/2−α_q n(n−1)/2
       =2(x−1)−(n+2)q.
This vanishes exactly at q_* as in the source. The coefficient of M_3 t³ is
  −2C + q(n+2)(n²−5n+12)/6 − α_q n(n−1)(n−2)/6.
At q=q_*, substitute α_q=((n+2)q−2)/n, q(n+2)=2(x−1),
j²=nx, w=x−n and (8). Direct expansion gives
  −2C + [2(x−1)(−2n+10)]/6 +(n−1)(n−2)/3
       = −(2/3)(3x²−(n+8)x+4).
This proves (1) for every real degree-two harmonic including the case of vanishing M_3.

The remaining nonvanishing is exact rather than numerical. Siegel's classical theorem on Bessel function zeros states that every nonzero zero of J_ν is transcendental for rational ν; see C. L. Siegel, *Über einige Anwendungen diophantischer Approximationen*, Abhandlungen der Preußischen Akademie der Wissenschaften, Phys.-Math. Klasse (1929), and the explicit statement of his result in L. Lorch and M. E. Muldoon, *Transcendentality of zeros of higher derivatives of functions involving Bessel functions*, International Journal of Mathematics and Mathematical Sciences 18 (1995), DOI 10.1155/S0161171295000706, https://onlinelibrary.wiley.com/doi/10.1155/S0161171295000706. In particular ν=n/2−1 is rational and j is nonzero, so j is transcendental. If x=j²/n were algebraic, then j would be algebraic by the algebraic extension property, contradiction. The quadratic polynomial 3x²−(n+8)x+4 with integer coefficients and nonzero leading coefficient cannot vanish at this transcendental x. Thus the cubic coefficient prefactor in (1) is nonzero in every integer n≥2.

Finally take f(ω)=ω_1²−1/n, the restriction of the harmonic homogeneous quadratic x_1²−||x||²/n. The standard sphere-coordinate moments are ⟨ω_1²⟩=1/n, ⟨ω_1⁴⟩=3/[n(n+2)], and ⟨ω_1⁶⟩=15/[n(n+2)(n+4)], obtained for instance by a uniformly distributed direction of a standard Gaussian or the beta density of the squared coordinate. Substitution gives
  M_3 = 8(n−1)(n−2)/[n³(n+2)(n+4)] > 0
for n≥3. Equation (1) therefore has a genuinely nonzero cubic leading term, with opposite signs when t changes sign. For arbitrarily small nonzero positive and negative t the perturbed domains are in the exact source class and strictly convex, and yield respectively greater and smaller values of F_{q_*} than the ball. This proves the saddle assertion.

## 6. Priority, dependencies and limitations

Primary source: arXiv:2601.09592v1, Eq. (1.13), Definition 1.4 and Theorem 1.6, exact q_* formula and open endpoint range verified in the full preprint. The journal abstract DOI10.1007/s11118-026-10328-2 was located but the full revised publisher body has not been independently read here; do not overstate whether the journal version retains the exact gap without that check. The preprint's existing second-order sign ranges and classical Kohler–Jobin endpoint are credited, and no first second-order computation is claimed. Classical harmonic-polynomial extensions, Bessel/Helmholtz radial separation, first-eigenvalue domain monotonicity and simplicity, the maximum principle, approximate-eigenfunction spectral estimates and Siegel's theorem are standard dependencies with precise stated uses. The proposed contribution is the explicit third-order coefficient at the exceptional local transition and consequent saddle in every n≥3. No first assertion about the global Pólya optimization conjecture is made.

Initial own exact source ID query returned zero, and raw WRS/AIRR exact source/title queries returned no matching records. Current and historical targeted searches for q_* endpoint, critical Pólya functional, third derivative ball, and source ID found the original preprint and journal abstract but no matching endpoint cubic classification. The case n=2 has zero cubic for all degree-two harmonics and is excluded from this theorem.

# The exceptional Pólya exponent in the plane: a positive fourth-order direction

Blake Stone — 31 December 2026

Companion to the companion note *The exceptional local transition exponent of the Pólya functional is a saddle in every dimension at least three*. Together these notes classify the exceptional local endpoint in all dimensions n≥2 of Amato–Nitsch–Trombetti–Villone, arXiv:2601.09592v1, Theorem 1.6, in precisely their nearly spherical class (smooth strictly convex witnesses suffice). The journal DOI is 10.1007/s11118-026-10328-2; the directly consulted preprint omits this exceptional exponent. No global optimum conclusion is claimed.

## 1. Claim and normalization

Let j be the first positive zero of J_0, set X=j² and q_*=(X−2)/4. This is the source critical exponent in dimension two. Their scale-invariant functional is F=T^q Λ V^{1−2q}. The disk is a saddle at q=q_*. We prove the strict increasing direction with the perturbation r=1+t cos(2θ), while a degree-four perturbation gives strict decrease at quadratic order by the source's second variation (see below). Both satisfy the zero mean and first-harmonic conditions exactly and are smooth strictly convex for sufficiently small |t|.

Write f=cos(2θ), h=cos(4θ). Normalized angular average is denoted by brackets. In particular ⟨f²⟩=1/2, ⟨f⁴⟩=3/8, ⟨f²h⟩=1/4. Rotation θ→θ+π/2 sends t to −t, so the functional along the single-mode family is even.

## 2. Torsion and volume to fourth order

As in the companion proof, H is the harmonic extension of a finite trigonometric sum, and D its boundary radial derivative, multiplying frequency l by l. The finite approximate torsion is
 u=(1−r²)/4+Σ_{i=1}^4 t^i H p_i.
Using the boundary r=1+t f gives successive equations
 p_1=f/2,
 p_2=f²/4−f Dp_1=−3f²/4,
 p_3=−(f²/2)D(D−1)p_1−f Dp_2
     =(3/8) cos(2θ)+(5/8) cos(6θ),
 p_4=−(f³/6)D(D−1)(D−2)p_1−(f²/2)D(D−1)p_2−f Dp_3.
Here the first term of p_4 vanishes, and ⟨p_4⟩=9/16−3/8=3/16. These finite trigonometric polynomials extend harmonically throughout the plane. The approximate torsion has exactly −Δu=1 and boundary error O(t⁵), so by the maximum principle its difference from true torsion is uniformly O(t⁵).

For T/(2π), integrate radial powers with measure r dr and average in θ. The base term contributes (1+t f)²/8−(1+t f)^4/16, and each frequency l of p_i contributes t^i (p_i)_l (1+t f)^{l+2}/(l+2). At second order the respective base, p1, p2 contributions are −1/8, +1/4, −3/16, hence −1/16. At fourth order the respective base, p1, p2, p3, p4 contributions are
 −3/128, 3/16, −21/64, 3/16, 3/32.
For p2, the constant and cos(4θ) parts contribute −3/32 and −15/64. For p3 one obtains ⟨f p_3⟩=3/16. All odd coefficients vanish by rotation, and the constant is 1/16. Consequently
 T/(2π)=1/16−t²/16+15 t⁴/128+O(t⁵),
 log(T/T(B))=−t²+(11/8)t⁴+O(t⁵).
The exact volume divided by 2π is 1/2+t²/4, so log(V/V(B))=t²/2−t⁴/8+O(t⁶).

## 3. Eigenvalue expansion by a finite Helmholtz residual

All Bessel functions and derivatives below are evaluated at j unless an argument is displayed. Set k=j+A t²+B t⁴. Use the finite exact Helmholtz solution
 v_t(r,θ)=J_0(kr)/J_0'(j)
   + (−j t+c_0 t³) f J_2(kr)/J_2(j)
   + A t² h J_4(kr)/J_4(j)
   + d_6 t³ cos(6θ) J_6(kr)/J_6(j)
   + t⁴ Σ_{l=2,4,6,8} d_l' cos(lθ) J_l(kr)/J_l(j).
The denominators are nonzero because the disk ground state is radial and its eigenspace is simple; a zero of J_l(j) for l≥1 would supply an independent angular eigenfunction. J_0'(j)≠0 by uniqueness for its ODE. Coefficients d_6,d_l' will simply cancel the remaining nonconstant residual. We derive all three essential constants A, c_0, B exactly, so no high-order shape derivative theorem is assumed.

Write G_m=J_0^{(m)}(j)/J_0'(j), U_m=J_2^{(m)}(j)/J_2(j), W_m=J_4^{(m)}(j)/J_4(j). On the boundary, the Taylor increment from j is e=j t f+A t²+A t³ f+B t⁴+O(t⁵). The first-order radial contribution j t f cancels the chosen −j t f. At second order the remaining residual is
 A + (G_2 j²/2−j² U_1)f² + A h.
Since f²=(1+h)/2, it vanishes identically if
 A/j=a=1/4+u/2, where u=j U_1 and G_2=−1/j.
At third order the coefficient of f is canceled by choosing
 c_0=−[A+G_2 j A−j U_1 A
            +(3/4)(G_3 j³/6−j³ U_2/2)+ A W_1 j/2].
The remaining term is purely cos(6θ), hence can be canceled by d_6. In particular there is no constant term.

For the fourth-order angular mean list all contributions from the first five displayed modes:
* J_0/J_0': B+G_2(A²/2+jA/2)+G_3 j² A/4+G_4 j⁴/64.
* −j t f mode: −j(U_1 A/2+U_2 j A/2+U_3 j³/16).
* c_0 t³ f mode: c_0 U_1 j/2.
* A t² h mode: A W_2 j²/8, since ⟨f²h⟩=1/4 and ⟨h⟩=0.
* d_6 t³ mode: zero, since ⟨f cos(6θ)⟩=0.
The t⁴ modes themselves have mean zero. Thus choose B so that the sum is zero, and choose each d_l' to cancel the remaining nonconstant frequencies, which are even and at most eight. All boundary modes vanish through degree four. They are finite fixed smooth modes of analytic functions, so the boundary error is O(t⁵) in C². This part also verifies that no unknown fifth-order or higher coefficient enters any of the computed constants.

Each term of v_t solves −Δv_t=k²v_t exactly. Write the actual boundary error b_t(θ)=v_t(1+t f,θ). Extend it as E_t(r,θ)=χ(r)b_t(θ) with a fixed smooth radial cutoff equal to one on a collar containing the perturbed boundaries and zero near the origin. Then E_t has H² norm O(t⁵) uniformly. The corrected v_t−E_t belongs to H²∩H¹_0(Ω_t), has L² norm bounded below as t→0 (its radial limit is J_0(jr)/J_0'(j)), and has (−Δ−k²)-residual O(t⁵) in L². By the spectral theorem some Dirichlet eigenvalue lies within O(t⁵) of k². The disk inclusions B_{1−|t|}⊂Ω_t⊂B_{1+|t|} and domain monotonicity of all eigenvalues show that the first two eigenvalues tend to their distinct corresponding disk values. Thus the eigenvalue near k² is the first, and Λ(Ω_t)=k²+O(t⁵).

## 4. Exact rational formulas and positive sign

The Bessel ODE and recurrence yield
 G_2=−1/j, G_3=(2−X)/j², G_4=(2X−6)/j³,
 u=jU_1=X/2−2,
 u_2=j²U_2=6−3X/2,
 u_3=j³U_3=−u_2+(5−X)u−8,
 w=jW_1=X(8−X)/[8(6−X)]−4,
 w_2=j²W_2=−w−X+16.
For verification, J_2=(2/j)J_1, J_3=(8/j²−1)J_1, and J_4=(48/j³−8/j)J_1 at j by the three-term recurrence. Then J_l'=J_{l−1}−l J_l/j yields u and w. The ODE for mode l is J_l''=−J_l'/j−(1−l²/j²)J_l, and its derivative gives u_3 and G_3; differentiating once more for l=0 gives G_4. These formulas also agree with the nonzero denominators above.

Put a=A/j, c=c_0/j, b=B/j. The coefficients of Section 3 simplify to
 a=1/4+u/2,
 c=a u−(3/4)[(2−X)/6−u_2/2]−a w/2,
 b=−S, where
 S=−(a²+a)/2+(2−X)a/4+(2X−6)/64
       −(u a/2+u_2 a/2+u_3/16)+c u/2+a w_2/8.
Therefore log(Λ/Λ(B))=2a t²+(2b−a²)t⁴+O(t⁵).
With q=(X−2)/4 the total second coefficient is
 2a−q+(1−2q)/2=0.
The total fourth coefficient is
 L=2b−a²+(13q−1)/8.
We now prove L>0 entirely with rational inequalities.

The Bessel series J_0(x)=Σ_{m≥0}(−1)^m (x²/4)^m/(m!)² is alternating with decreasing magnitudes after m=1 for 0≤x≤2.405. Define S_m(x) as the partial sum through m. Exact rational evaluation gives
 S_7(24048/10000)>13/10^6>0,
 S_8(24049/10000)<−38/10^6<0.
These inequalities may be checked by multiplying through by 10^6 (4·10000²)^m(m!)² and summing integer products. The odd and even truncations bound the true series in the appropriate directions. Moreover J_0'(x)=−J_1(x)<0 for 0<x≤2.405: the alternating series for J_1(x)/(x/2) has terms decreasing from the beginning and is bounded below by 1−x²/8>0. Thus this locates the first positive zero, 2.4048<j<2.4049, and gives 5.783<X<5.784.

Every following decimal denotes an exact terminating rational. Directly from the displayed rational formulas with X in this interval,
 .8915<u<.892, −2.676<u_2<−2.6745,
 −6.026<u_3<−6.021, 3.37<w<3.43,
 6.786<w_2<6.847, .69575<a<.696.
The bounds for w follow using 5.783·2.216<X(8−X)<5.784·2.217 and 1.728<8(6−X)<1.736. The bounds for u_3 follow by multiplying the interval 5−X by the positive interval for u, then subtracting u_2 and 8. Further,
 c<.621−.529−.69575·3.37/2<−1.08.
In particular c u/2<−.48. Term by term, the six terms defining S satisfy the strict upper bounds
 −.58, −.65, .088, 1.001, −.48, .60.
For the fourth bound use −a(u+u_2)/2−u_3/16<.696·1.7845/2+6.026/16<1.001. For the sixth use .696·6.847/8<.60. All the bounds are rational, and their sum −.021 is negative. Hence b>0. Since a<.70 and q>.94, we obtain
 L>−.49+(13·.94−1)/8>0.
This proves strict increase for arbitrarily small nonzero t, with no reliance on floating-point evaluation.

## 5. Strict decreasing direction and conclusion

For completeness the decreasing direction follows without an additional source estimate. For g=cos(4θ) and radial graph 1+t g, normalized angular mean M2=1/2. The general second-order eigenvalue calculation in the dimension-at-least-three companion works for arbitrary single harmonic l: k_2/j=[w_l'(1)+(n−1)/2] M2, where w_l(r)=r^{−ν}J_{ν+l}(jr)/J_{ν+l}(j); this uses only the first and second boundary balances, with degree-two-specific recurrence unnecessary. In dimension two and l=4, w_l'(1)=w. The second-order torsion follows from p_1=g/2, p_2=(1/4−l/2)g². Integrating as in Section 2 gives its normalized second coefficient as follows: base contribution −M2/4, p_1 contribution M2/2, p_2 contribution (1/8−l/4)M2, total (3/8−l/4)M2 divided by baseline 1/16 gives (6−4l)M2. Volume log coefficient is M2; the combined coefficient is [2w+2+q(4−4l)] M2. At l=4 this is 2w+2−12q<2·3.43+2−12·.94<0. (For l=2 this reproduces the vanishing second coefficient.) This establishes strict decrease along smooth strictly convex admissible graphs 1+t cos(4θ). Hence the disk is a saddle at q=q_*. Combined with the cubic proof for n≥3, the missing endpoint classification holds in every dimension of the source.

# The perimeter-normalized Pólya functional is also a saddle at its exceptional exponent in every dimension

Blake Stone — 31 December 2026

This note is a short companion to *The exceptional local transition exponent of the Pólya functional is a saddle in every dimension at least three* and *The exceptional Pólya exponent in the plane: a positive fourth-order direction*. The two earlier finite-residual eigenvalue and torsion expansions apply unchanged. We settle the analogous exceptional exponent for the perimeter-normalized functional in the same source, and correct a missing square in the displayed preprint threshold. Together the three notes close both omitted local classifications in all n≥2.

## 1. Statement, source and threshold

Amato–Nitsch–Trombetti–Villone, arXiv:2601.09592v1, Eq. (6.1), define
  G_q(Ω)=T(Ω)^q Λ(Ω)/P(Ω)^β,    β=[q(n+2)−2]/(n−1).
Here P is perimeter (surface area), T and Λ as before. Their Theorem 6.3, printed p.30, omits the upper transition exponent. The actual PDF is https://arxiv.org/pdf/2601.09592v1#page=30 and was visually inspected. It prints j_{n/2−1}/n−2 at this exponent, with no square on j, where j is the first positive Bessel zero. However, their Remark 5.10 states c_2=n+2−j²/n, and their derivation of Corollary 6.7(iv), printed p.33, uses
  2−q′(n+2)=−4(n−1)(n−c_2)/(3n−1).
Thus the squared formula is what their proof requires. We do not infer whether this typographical issue persists in the journal version (full text inaccessible).

Write x=j²/n. The correct upper transition exponent, uniquely making the degree-two Hessian zero, is
 Q=[2+4(n−1)(x−2)/(3n−1)]/(n+2).              (1)
It exceeds 2/(n+2) because j²>2n (the source Remark 1.7 quotes this classical bound). We prove that the ball is a saddle for G_Q for every integer n≥2, in the exact class S_{δ,γ} of source Definition 1.4, even among smooth strictly convex domains. The source's analogous gap for volume-normalized F_q is explicit in Remark 5.15, last sentence; the earlier notes classify that endpoint. The conclusion here is local only.

## 2. Perimeter expansion and cubic in n≥3

Let f be a real spherical harmonic of degree two, Ω_t the radial graph r=1+t f, and M_i=⟨f^i⟩ with normalized sphere measure. The surface area divided by that of the unit ball is exactly
 ⟨(1+t f)^{n−1} (1+t²|∇_S f|²/(1+t f)^2)^{1/2}⟩.
There is no first-order term (⟨f⟩=0). Since −Δ_S f=2n f, integration by parts gives ⟨|∇_S f|²⟩=2n M2 and ⟨f |∇_S f|²⟩=n M3. Expansion of the exact surface integral through order three therefore yields
 log(P(Ω_t)/P(B))
  = [(n²−n+2)/2] M2 t² + [(n−3)(n²+2)/6] M3 t³ + O(t⁴).    (2)
Indeed the third coefficient is (n−1)(n−2)(n−3)/6+(n−3)n/2. All remainders are uniform since f is fixed smooth, and taking logarithms does not alter these coefficients.

From the earlier dimension-at-least-three note (its expansions apply also to n=2 through cubic), the second and third log coefficients of torsion are (n+2)(n−3) M2/2 and (n+2)(n²−5n+12) M3/6. For the eigenvalue they are (2w+n−1) M2 and −2C M3 with
 w=x−n,   C=(n²−7n+2nx)/6+(n−1)w+w².
Putting y=q(n+2)−2, the quadratic coefficient of log(G_q/G_q(B)), divided by M2, equals
 2x−n−1 + q(n+2)(n−3)/2 − β(n²−n+2)/2
 = 2(x−2)− [(3n−1)/(2(n−1))] y.
This independently verifies (1), and shows that omitting the square in the source's printed exponent changes the asserted transition. In particular the printed value is less than 2/(n+2) (by the source Remark 1.7 upper bound j²<n(n/2+2)), whereas the actual transition is greater.

Set q=Q and β=β_Q. The cubic coefficient divided by M3 is exactly
 D_n(x)=−2[(n²−7n+2nx)/6+(n−1)(x−n)+(x−n)²]
          + Q(n+2)(n²−5n+12)/6
          − β_Q(n−3)(n²+2)/6.                         (3)
Here Q and β_Q are affine rational polynomials in x, while the squared term (x−n)² has coefficient −2. Thus D_n is a nonzero quadratic polynomial with rational coefficients (leading coefficient −2), for each integer n≥3. The classical Siegel theorem that all nonzero zeros of J_ν of rational order ν are transcendental implies x=j²/n transcendental; hence D_n(x)≠0. For precise antecedent see Lorch–Muldoon, *Transcendence of the zeros of Bessel functions*, Int. J. Math. Math. Sci. 18 (1995), DOI 10.1155/S0161171295000706, which records the Siegel result, as in our companion. Choose f=ω_1²−1/n, for which M3=8(n−1)(n−2)/(n³(n+2)(n+4))>0. Then
 log(G_Q(Ω_t)/G_Q(B))=D_n(x) M3 t³+O(t⁴).
For opposite sufficiently small nonzero signs of t this has opposite strict signs. The perturbations are smooth, strictly convex and have zero mean and first harmonic, as justified in the companion. This proves the n≥3 assertion.

## 3. Planar fourth order and opposite direction

In the plane write X=j²=2x, so
 Q=[2+4(x−2)/5]/4=(X+1)/10,   β_Q=4Q−2=(2X−8)/5.
For the perturbation r=1+t f, f=cos(2θ), use the exact coefficients in the planar companion:
 log(T/T(B))=−t²+(11/8)t⁴+O(t⁵),
 log(Λ/Λ(B))=2a t²+(2b−a²)t⁴+O(t⁵),
 with a=1/4+(X/2−2)/2, b>0, and a<.70.
The b>0 conclusion and interval 5.783<X<5.784 were proved entirely rationally there. For perimeter the exact radial formula now gives
 P/P(B)=⟨1+t f + t² f'^2/[2(1+t f)]
                −t⁴ f'^4/[8(1+t f)^3]⟩+O(t⁶).
Expand the denominator factors: ⟨f'^2⟩=2, ⟨f f'^2⟩=0, ⟨f² f'^2⟩=1/2, and ⟨f'^4⟩=6. Thus
 P/P(B)=1+t²−t⁴/2+O(t⁵),
 log(P/P(B))=t²−t⁴+O(t⁵).
Consequently the second coefficient for log(G_Q/G_Q(B)) is 2a−Q−β_Q=0 by (1), while the fourth coefficient is
 2b−a²+11Q/8+β_Q>−.49+11(.5)/8>0,
using b>0, Q>.5, β_Q>0. The perturbation increases G_Q strictly.

For the decreasing direction use r=1+t g with g=cos(4θ), M2=⟨g²⟩=1/2. The second-order eigenvalue and torsion coefficients divided by M2 are 2w_4+1 and 6−4·4=−10, where
 w_4=jJ_4'(j)/J_4(j)=X(8−X)/[8(6−X)]−4.
The planar companion derives these facts using the finite Helmholtz and harmonic torsion expansions and establishes the exact bound w_4<3.43. The perimeter coefficient divided by M2 is 4²/2=8, by expanding the exact radial integral. The combined coefficient is therefore
 2w_4+1−10Q−8β_Q < 2·3.43+1−10(.67)−8(.70)<0.
The strict bounds Q>.67, β_Q>.70 follow immediately from X>5.783 and the formulas above. Thus the perturbation decreases G_Q strictly. Both families again lie in the source nearly spherical class and are strictly convex for sufficiently small nonzero t. This completes the all-dimensional endpoint classification.

## 4. Scope

We retain the source's spectral second-order classification outside the exceptional exponent, after interpreting its upper transition by the squared expression substantiated by its own derivation. We do not claim new proofs of those off-endpoint stability theorems, the global Kohler–Jobin inequality, or a global shape optimization result. This note uses the higher-order finite Helmholtz residual calculations of the two companion notes without any additional spectral regularity assumptions.
