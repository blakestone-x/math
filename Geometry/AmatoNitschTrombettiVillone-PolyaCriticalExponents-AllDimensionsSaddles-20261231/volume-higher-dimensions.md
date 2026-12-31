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