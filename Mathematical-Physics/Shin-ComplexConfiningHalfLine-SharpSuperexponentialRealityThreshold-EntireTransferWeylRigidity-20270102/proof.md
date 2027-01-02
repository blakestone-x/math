# Sharp decay-power threshold for spectrally real complex perturbations of a confining half-line Schrödinger operator

## Abstract

We prove a sharp decay-power threshold separating two distinct possibilities for complex perturbations of the power-law half-line Schrödinger operator. Let m>0 and q_j(x)=x^m+V_j(x), with bounded complex V_j, and independent separated Dirichlet or complex Robin conditions at zero. Suppose their difference satisfies |q₁−q₂|≤C exp(−c x^P) for some P>1+m/2. Unless the two operators have identical potentials and left boundary conditions, the number of common eigenvalues in |z|≤r, counted with minimum algebraic multiplicities, is O(r^{P/[2(P−1)]}). For a complex operator whose imaginary potential has this decay, the real eigenvalues are consequently of zero density at a fixed real boundary condition. In contrast, at the critical exponent P=1+m/2 we construct a bounded, genuinely non-real potential modification, satisfying that exponential decay with some c>0, for which the entire Dirichlet spectrum is unchanged and real. At the critical power, decay faster than every critical exponential also forces zero-density common spectrum (unless identical). The result is therefore sharp in the decay power, not in the constant c. The argument uses an entire transfer matrix at infinity, zero-free finite-order factorization, and an exact Weyl-function inverse proof. No self-adjoint inverse theorem is applied to the complex coefficients.

The compact-change theorem [1] gives the precise Cartwright support coefficient for perturbations with a last finite differing point. The present proof treats noncompact superfast decay and reaches the critical power. In particular it establishes a sharp restricted obstruction/existence transition related to Shin's 2015 AIM question [2], without claiming a first general solution to that question. The isospectral transformation in the endpoint construction is classical norming-constant machinery; the new scope is the rigorous inverse sparsity statement above the critical decay exponent and its exact opposition to the critical example.

## 1. Statements and realizations

Write s=1+m/2>1. Let q_j=x^m+V_j on [0,∞), where V_j∈L∞(0,∞;C), and suppose

	 |p(x)|:=|q₂(x)−q₁(x)| ≤ C_p exp(−c_p x^P),
	 C_p,c_p>0,  P>s.                                      (1)

For each j choose Dirichlet u(0)=0 or Robin u'(0)=h_j u(0), h_j∈C. Let H_j be the standard half-line sectorial form realization. Its form domain is H¹(0,∞)∩L²(x^m dx), restricted by the zero trace when Dirichlet; a Robin condition contributes h_j u(0)overline{v(0)} to the form. The bounded potential modification and the infinitesimally form-bounded boundary trace preserve closed sectoriality after a shift. The embedding of this domain into L² is compact by local Rellich and the confining weight, so H_j has compact resolvent. Every operator-domain element is in the form domain. The local ODE interpretation has continuous C¹ traces and locally absolutely continuous derivative in the homogeneous case; for inhomogeneous L² forcing and these locally bounded potentials it has H²_loc regularity. A homogeneous L² solution automatically has its derivative and x^{m/2}u in L², by the cutoff energy estimate below.

Let m_j(z) denote the algebraic multiplicity of an eigenvalue, zero off the spectrum; define

	 N_cap(r)=Σ_{|z|≤r} min(m₁(z),m₂(z)).

**Theorem 1 (supercritical inverse rigidity).** Either the two potentials and left boundary lines agree, or

	 N_cap(r)=O(r^ρ),    ρ=P/[2(P−1)].                       (2)

If p=0 and only the boundary lines differ, there are no common eigenvalues.

**Corollary 2 (sparse real spectrum).** Suppose q=x^m+V, V∈L∞, with |Im V(x)|≤C exp(−c x^P), P>s. If either its potential or its boundary line is genuinely non-real, its real-eigenvalue count with algebraic multiplicity is O(r^ρ), with ρ as in (2). For fixed real Robin or Dirichlet boundary, the reference Weyl exponent is

	 α_m=1/2+1/m,

and the bounded perturbation argument in [1, §5] gives N_H(r)~C_m r^{α_m}, C_m=π⁻¹∫₀¹ sqrt(1−t^m)dt. Because P>1+m/2, ρ=1/2+1/[2(P−1)]<α_m. Thus the non-real modification has an asymptotically vanishing real fraction. A potential entirely real with a non-real Robin boundary has no real eigenvalues. The count bound applies to complex Robin too; the total-count density conclusion is stated here only for the real boundary case, where the bounded-operator perturbation transfer is immediate.

**Corollary 2bis (critical all-constant decay).** The same inverse rigidity and zero-density conclusions hold under the weaker power-endpoint hypothesis that for every c>0 there exists C_c<∞ with

	 |p(x)| ≤ C_c exp(−c x^s),   s=1+m/2.                    (1′)

In this case the common count is o(r^{α_m}) unless the data are identical. The analogous real-spectrum conclusion holds for |Im V| in the class (1′) with the same stated scope. This condition includes e.g. a difference of order exp(−x^s log x) at large x, and need not imply a bound at any fixed P>s. It is not a statement about one arbitrarily chosen but finite decay constant c.

**Theorem 3 (critical exponent).** For every m>0 there exists a bounded non-real V with |V(x)|≤C exp(−c x^s), s=1+m/2, some constants C,c>0, such that the Dirichlet operator −∂²+x^m+V is boundedly similar to the self-adjoint Dirichlet operator −∂²+x^m. In particular its entire spectrum is real and is exactly unchanged, with algebraic multiplicity. Thus neither a density-zero obstruction nor eventual-reality rigidity valid for all potentials with the displayed decay can extend to the critical exponent (for arbitrary allowed c>0). Because the same example obeys weaker exponential-power bounds, the threshold in the power P is exact.

We prove the three assertions in sequence.

## 2. Basic analytic ODE estimates and transfer at infinity

Let Y_j(x,z) be the fundamental 2×2 matrix whose columns are the value/derivative vectors of c_j(x,z),s_j(x,z), with initial data (1,0) and (0,1), respectively. It solves

	 ∂_x Y_j = A_j(x,z)Y_j,
	 A_j(x,z) = [[0,1],[q_j(x)−z,0]],
	 Y_j(0,z)=I.

The solution at every finite x, including both rows, is entire in z by Picard iteration on finite intervals. Since tr A_j=0, det Y_j(x,z)=1. Put b_j=(0,1)^T in the Dirichlet case and b_j=(1,h_j)^T in the Robin case. The regular left solution φ_j has value/derivative vector Y_j b_j.

### 2.1. Global growth

For all x≥0 and z∈C the fundamental matrices and their inverses satisfy

	 ||Y_j(x,z)|| + ||Y_j(x,z)⁻¹||
	 ≤ C(1+x+|z|)^M exp(C(1+x)^s + C(1+|z|)^{1/2}(1+x)),  (3)

for constants independent of x,z. To prove it set R(x,z)=[1+|z|+(1+x)^m]^{1/2}≥1 and scale the value/derivative vector to U=(u,u'/R). Its equation is

	 U' = [[0,R],[(q_j−z)/R,−R'/R]] U.

Since |q_j−z|≤C R², the matrix norm is at most C R+C|R'|/R. The function R is increasing; Gronwall and ∫₀^x R≤ C(1+|z|)^{1/2}(1+x)+C(1+x)^s give the desired bound on U, and restoring u' costs at most a polynomial factor R(x,z) (as does the initial scaling). Also ∫₀^x R'/R=log[R(x,z)/R(0,z)], another polynomial factor. This gives (3) for Y_j. Its inverse has the same kind of bound, either by its determinant-one 2×2 adjugate or by solving the inverse equation. This proof does not use any asymptotic smoothness of the bounded perturbations.

### 2.2. Entire transfer and its inverse

Set

	 C(x,z)=Y₁(x,z)⁻¹ Y₂(x,z).
	 ∂_x C(x,z)=Y₁(x,z)⁻¹ [[0,0],[p(x),0]] Y₂(x,z).       (4)

Integrating (4) from 0 gives an entire locally uniform limit as x→∞,

	 C∞(z)=I+∫₀^∞ Y₁(x,z)⁻¹ [[0,0],[p(x),0]]Y₂(x,z)dx,   (5)

because the bound (3) and (1) make the integrand absolutely integrable uniformly on compact z-disks: P>s. In particular det C∞=1 by continuity from det C(x,z)=1. The same estimate and Young's inequality give a global finite-order bound,

	 ||C∞(z)|| ≤ C (1+|z|)^M exp(C(1+|z|)^ρ),
	 ρ=P/[2(P−1)].                                         (6)

Indeed absorb exp(C(1+x)^s) into exp(c_p x^P/4) times a fixed constant, and bound C(1+|z|)^{1/2}(1+x) by c_p x^P/4+C'(1+|z|)^{P/[2(P−1)]}. The remaining integral in x is a polynomial times exp(−c_p x^P/2), and the stated powers of |z| can be factored out. The constants can depend on the fixed data and c_p but not on z.

Still by (3),(4), for fixed z and, in fact, uniformly on a compact z-set,

	 ||Y₂(x,z)−Y₁(x,z)C∞(z)|| ≤ C_z exp(−c'_z x^P)         (7)

for sufficiently large x. To see this integrate the derivative of C from x to ∞; the tail bound after absorbing exp(Cx^s+C_z x) is at most C_z exp(−c_p x^P/2), with harmless polynomial absorbed by diminishing the exponent. Multiplication by Y₁(x,z), of growth exp(Cx^s+C_z x) times polynomial, preserves a positive exponential-power decay because P>s.

Thus for any initial vector a₂∈C², the solution Y₂a₂ differs in both rows from Y₁C∞a₂ by an L² tail. In particular the transfer C∞ maps the line of initial vectors giving L² solutions for q₂ onto the corresponding line for q₁. This assertion is bidirectional because C∞ is invertible, and does not require the two tails to coincide exactly.

### 2.3. Tail L² uniqueness and existence on the needed rays

For clarity we justify the L² uniqueness that will be used. If u solves the homogeneous equation for either q_j and belongs to L²(x₀,∞), test it against η_N² overline u, with cutoffs vanishing near x₀ and N+1 and equal to one on [x₀+ε,N]. Taking real parts, Re q_j≥x^m−C, and using 2|η_Nη_N'u'u|≤(1/2)η_N²|u'|²+2|η_N'|²|u|², gives

	 (1/2)∫η_N²|u'|²+∫η_N² x^m|u|²
	 ≤ C_z∫η_N²|u|²+2∫|η_N'|²|u|².

The right side is bounded uniformly in N; take limits and use local regularity near x₀. Consequently u'∈L² and the weighted form energy is finite. Two L² solutions have constant Wronskian; their values and derivatives tend simultaneously to zero along a sequence, forcing this Wronskian to vanish. Hence at most one independent L² solution exists for any z.

For sufficiently large z in any fixed sector separated from the positive real axis, and also for sufficiently negative real z, an L² solution normalized by value one at any x₀≥0 exists and is unique. Consider the tail Dirichlet operator on [x₀,∞) with potential x^m+V_j. It is a bounded perturbation of the nonnegative self-adjoint Dirichlet operator with potential x^m. Off the positive ray the latter has resolvent norm bounded by dist(z,[0,∞))⁻¹, so a Neumann series for the bounded V_j gives resolvent existence and bound uniform in x₀ when |z| is sufficiently large in that sector. On the sufficiently negative axis the same follows (also directly from the real-part lower bound). Choose a smooth compactly supported function χ with χ(x₀)=1 and define the normalized tail solution

	 w_{j,x₀}(t,z)=χ(t)−(H_{j,x₀}^D−z)⁻¹(−∂²+q_j−z)χ(t).

Its boundary value is one, it is a homogeneous L² solution, and uniqueness was proved just above. Any nonzero L² solution in the wider half-line cannot vanish at x₀ in these regimes: otherwise its tail would give an eigenfunction of the separated Dirichlet operator at a resolvent point. Hence normalized solutions at arbitrary x₀ are consistent under division by the value at x₀. For high-energy z in these regimes denote by w_j(x,z) the normalized L² solution with w_j(0,z)=1 and by M_j(x,z)=w_j'(x,z)/w_j(x,z) its logarithmic derivative. We will use no assertions about poles of M_j within its exceptional sector.

## 3. Infinite Wronskian and algebraic common zeros

Put W(u,v)=uv'−u'v. By (4),(5), the entire function

	 G(z)=det[b₁,C∞(z)b₂]
	      =W(φ₁,φ₂)(0,z)+∫₀^∞ p(x)φ₁(x,z)φ₂(x,z)dx       (8)

is well defined. The equality follows either by differentiating the scalar Wronskian on finite intervals and taking the limit, or by det Y₁=1. All derivatives can be taken through this limit locally uniformly in z, by (3),(1) or the analytic convergence in (5).

We need to count zeros with multiplicity rather than only distinct spectral points. The proof uses generalized eigenfunctions of the operator, which belong to its fixed form domain; this avoids any assumption that eigenvalues of either complex operator are simple algebraically.

**Lemma 4.** If z₀ is a common eigenvalue and d=min(m₁(z₀),m₂(z₀)), then G vanishes to order at least d at z₀.

**Proof.** For either operator the geometric eigenspace at a spectral point is one-dimensional: a local solution with the separated left boundary lies on the unique regular initial line. Thus on its finite-dimensional algebraic eigenspace there is one Jordan chain U₀,…,U_{d_j−1} with d_j=m_j(z₀), normalized U₀=φ_j(·,z₀), and (H_j−z₀)U_l=U_{l−1}.

The regular derivatives φ_j^{[l]}=(1/l!)∂_z^l φ_j(·,z₀), for 0≤l<d_j, belong to the operator domain. This follows inductively: differentiated local ODEs have (H_j−z₀)φ_j^{[l]}=φ_j^{[l−1]} and homogeneous left boundary, with differentiated initial data zero for l≥1. Assume φ_j^{[l−1]} has been realized as U_{l−1} plus a linear combination of lower U's. Lift that combination by one step in the chain to construct a domain element V_l with (H_j−z₀)V_l=φ_j^{[l−1]}. The difference V_l−φ_j^{[l]} solves the homogeneous local ODE and left boundary, hence is a constant multiple of U₀. Subtracting it gives φ_j^{[l]} in the domain. Thus every required derivative and its spatial derivative is in L².

For l<d, the lth spectral derivative of W(φ₁,φ₂)(x,z) at z₀ is a finite sum of products of these regular derivatives and their spatial derivatives. Because the finitely many functions all belong to L², on a common sequence x_n→∞ all their absolute values tend to zero. The Wronskian derivative tends to zero on the sequence. But its limit as x→∞ is exactly G^{(l)}(z₀) by the local uniform convergence in (8). Thus this derivative is zero for each l<d, as claimed. ∎

If G is not identically zero, its finite-order bound from (6) and Jensen imply n_G(r)=O(r^ρ). To see this explicitly remove a possible finite zero at the origin, apply Jensen at radius 2r, use n_G(r)log 2≤∫_r^{2r}n_G(t)dt/t and the growth bound on the circle. The finite order at zero does not affect the conclusion. Lemma 4 then gives (2).

It remains to prove the substantive inverse uniqueness: **G≡0 forces identical coefficients and boundary conditions.** We establish this in the next two sections, with all asymptotic estimates needed for the entire-function argument.

## 4. High-energy Weyl estimates and a real negative-axis comparison

### 4.1. Elementary uniform local Weyl asymptotics

Fix L>0 and an angular separation ε>0 from the positive real ray. Let κ=sqrt(−z) with Reκ>0, so on this sector Reκ≥c_ε |κ| and |κ|=sqrt|z|. We claim

	 M_j(x,z)=−κ+O_{L,ε}(1/|κ|),
	 uniformly for 0≤x≤L, |z|→∞ outside the positive sector.         (9)

This is proved directly from the cutoff resolvent construction above. At starting point x, choose χ(t)=η(t−x)e^{−κ(t−x)} with a fixed smooth cutoff η equal one on [0,1/2] and zero on [1,∞). Its boundary trace is 1. The forcing f=(−∂²+q_j−z)χ is q_jχ plus the cutoff derivative terms (the free exponential solves −u''=z u). Since q_j is bounded uniformly on [0,L+1] and Reκ≥c_ε|κ|,

	 ||f||₂ = O(|κ|^{−1/2})

uniformly in x∈[0,L]; the derivative cutoff contributions are exponentially small, including their possible |κ| factor. The tail Dirichlet resolvent norm is O_ε(|κ|^{-2}), independently of x, by the bounded perturbation estimate in §2.3. Its correction r=−(H^D_{j,x}−z)⁻¹f satisfies

	 r(x)=0,  ||r||₂=O(|κ|^{-5/2}).

On [x,x+ℓ] with ℓ=1/|κ| (take |κ|≥1), the distributional ODE r''=(q_j−z)r+f gives ||r''||_{L²(x,x+ℓ)}=O(|κ|^{-1/2}). We use the following elementary trace estimate for an H² function with r(x)=0:

	 |r'(x)| ≤ C ℓ^{-3/2}||r||_{L²(x,x+ℓ)}
	                     + C ℓ^{1/2}||r''||_{L²(x,x+ℓ)}.             (10)

Indeed choose u∈[ℓ/2,ℓ] for which |r(x+u)|≤(2/ℓ)^{1/2}||r||₂ and use r(x+u)=u r'(x)+∫₀^u(u−t)r''(x+t)dt. Divide by u and apply Cauchy–Schwarz. Substitution into (10) yields r'(x)=O(|κ|^{-1}). The normalized Weyl solution at x is χ+r and hence its derivative there is −κ+O(|κ|^{-1}). By consistency of the normalized tail solutions this is exactly M_j(x,z). Thus (9) is proved.

In particular, for each fixed x>0, integrating the logarithmic derivative (there are no zeros) gives

	 w_j(x,z)=e^{-κx}(1+O_x(|κ|^{-1})),
	 w_j'(x,z)=−κ e^{-κx}(1+O_x(|κ|^{-1})),                (11)

in any such high-energy sector. For the fixed regular Dirichlet solution s_j(x,z), the elementary Volterra formula

	 s_j(x,z)=sinh(κx)/κ
	        +∫₀^x [sinh(κ(x−t))/κ] q_j(t)s_j(t,z)dt

and local boundedness of q_j give, by Gronwall after multiplication by e^{−Reκ x},

	 s_j(x,z)=sinh(κx)/κ + O_x(|κ|^{-2}e^{Reκ x}),
	 s_j'(x,z)=cosh(κx)+ O_x(|κ|^{-1}e^{Reκ x}).           (12)

In particular for fixed x>0, as |z|→∞ in the sector,

	 s_j(x,z)=e^{κx}/(2κ)(1+O_x(|κ|^{-1})),
	 s_j'(x,z)=e^{κx}/2(1+O_x(|κ|^{-1})),                 (13)

with the exponentially small opposite hyperbolic terms absorbed. The same local ODE growth estimate (3) at fixed x shows that all regular fundamental entries are entire of order at most 1/2 in z.

### 4.2. Negative-axis ratio at infinity

We require a stronger statement on z=−κ² for real κ sufficiently large, to identify an entire nonzero scalar in the transfer matrix. Let w_j(t)=w_j(t,−κ²) normalized at zero; it is nonzero at every starting point as in §2.3. Choose C₀≥max_j||Re V_j||∞ and set γ=sqrt(κ²−C₀)>0.

For t≥x≥0,

	 |w_j(t)/w_j(x)| ≤ e^{-γ(t−x)}.                        (14)

Here is a direct proof even with complex q_j. The positive function a(t)=|w_j(t)|/|w_j(x)| is locally C¹, has locally absolutely continuous derivative because the solution has no zeros, and a''≥Re(q_j+κ²)a≥γ² a almost everywhere. The first inequality follows by differentiating the modulus; its second derivative has an additional nonnegative term (the squared component of the derivative transverse to the complex phase). A nonnegative convex L² function on [x,∞) tends to zero: its slopes cannot be positive anywhere sufficiently far out, and its decreasing limit must vanish by integrability. Thus a(t)→0, and compare with the free exponential e^{-γ(t−x)}. Their difference has zero boundary value at x, tends to zero at infinity, and satisfies h''−γ²h≥0. The elementary maximum principle, or finite-interval testing with its positive part and then exhausting the half-line, yields h≤0. For the finite-interval version one can first subtract the positive endpoint peak times the normalized homogeneous sinh function and then let the endpoint→∞. This proves (14).

The Wronskian of the two normalized decaying solutions has derivative p w₁ w₂ and tends to zero at infinity: their values and derivatives belong to L², and since p is bounded its derivative is integrable, so the limit is zero by a common sequence of vanishing traces. Consequently their logarithmic derivatives satisfy

	 M₂(x,−κ²)−M₁(x,−κ²)
	 = −∫_x^∞ p(t) [w₁(t)/w₁(x)] [w₂(t)/w₂(x)]dt.         (15)

Taking absolute values and using (14), Fubini gives

	 ∫₀^∞ |M₂−M₁|(x,−κ²) dx
	 ≤ ∫₀^∞ |p(t)|∫₀^t e^{-2γ(t−x)}dx dt
	 ≤ ||p||₁/(2γ).                                        (16)

Let r(x)=w₂(x)/w₁(x). It obeys r(0)=1 and r'/r=M₂−M₁. Therefore

	 r(x)→B(κ):=exp(∫₀^∞ (M₂−M₁)(x,−κ²)dx)
	                =1+O(κ^{-1}),                         (17)

and r remains bounded in x. Also (15),(1) imply for fixed κ that r'(x) decays superfast, bounded in absolute value by C_κ exp(−c' x^P) for large x. This last assertion follows by discarding the factor e^{-2γ(t−x)}≤1, and bounding the tail integral of |p| by an exponential with a smaller positive constant.

The vectors d_j=(1,M_j(0,−κ²))^T are the initial data of w_j. Relation (17) identifies their exact transfer coefficient:

	 C∞(−κ²)d₂ = B(κ) d₁.                                  (18)

Indeed (w₂,w₂')^T = r(x)(w₁,w₁')^T+(0,r'(x)w₁(x))^T. Multiply by Y₁⁻¹. The first term is r(x)d₁, tending to B d₁; the second tends to zero because of the superfast r' decay, the growth bound (3), and (14) with x=0. The left side is C(x,−κ²)d₂, tending to C∞d₂. This proves (18), without any unproved comparison of divergent growing solutions.

## 5. Exact inverse rigidity when G is identically zero

Assume henceforth that G in (8) vanishes identically. Then its determinant identity reads

	 C∞(z)b₂ = A(z)b₁                                     (19)

for an entire scalar A. The scalar is obtained by choosing any nonzero fixed component of b₁ and dividing the same component of C∞b₂ by it. It never vanishes since det C∞=1 and b₂≠0. Its growth has finite order by (6). The standard Hadamard factorization theorem for zero-free entire finite-order functions implies A=e^{Q(z)} with a polynomial Q (possibly constant). This includes finite orders greater than one; no restriction ρ<1 is needed.

### 5.1. Left boundary types and elimination of the scalar

Combine (19) with (18) on z=−κ². Since det C∞=1,

	 det(b₂,d₂)= A(−κ²) B(κ) det(b₁,d₁).                  (20)

If the boundary is Dirichlet the determinant det(b_j,d_j)=−1. If it is Robin this determinant equals M_j(0,−κ²)−h_j=−κ−h_j+O(κ^{-1}) by (9). If the two boundary types differ, (20),(17) would give |A(−κ²)| = κ^{±1}(1+o(1)), which is impossible: log|A(−κ²)|=Re Q(−κ²) is a real polynomial in κ², and cannot equal ±log κ+o(1). Thus the types must agree.

If both boundary types are the same, (20) instead gives A(−κ²)→1. Hence A≡1. For explicitness its modulus limit forces Re Q(−κ²)≡0 (the real polynomial has limit zero), while a nonconstant real polynomial Im Q(−κ²) would be eventually monotone and unbounded; its exponential on the unit circle cannot have a limit, as one sees by picking points at the two opposite phases. Thus Im Q(−κ²) is constant, with exponential one. A therefore equals one as an entire function. We have proved

	 C∞ b₂=b₁.                                            (21)

### 5.2. Entire residual transfer and Weyl equality

Choose an additional fixed vector a_j so that det(b_j,a_j)=1:
in the Dirichlet case a_j=(−1,0)^T; in the Robin case a_j=(0,1)^T. Let B_j be the constant 2×2 matrix with columns (b_j,a_j). By (21) and det C∞=1 we have exactly

	 B₁⁻¹ C∞(z) B₂ = [[1,β(z)],[0,1]],                   (22)

where β is entire of finite order (at most ρ by (6)). For large z off the positive ray use the Weyl initial line and normalize its a_j coefficient to one; its representation is a_j+ℜ_j(z)b_j, where elementary coordinates give

	 ℜ_j(z)=−M_j(0,z)     in the Dirichlet case,
	 ℜ_j(z)=1/[M_j(0,z)−h_j]    in the Robin case.      (23)

The denominator in the second is nonzero for the large z under consideration by (9). The transfer property from (7) maps L² lines exactly. Applying (22) to these coefficient vectors yields

	 β(z)=ℜ₁(z)−ℜ₂(z).                           (24)

By (9) and the agreement of boundary *types*, β(z)→0 uniformly as |z|→∞ in every region separated by a fixed positive angle from the positive real ray. For Dirichlet this difference is O(|z|^{-1/2}); for Robin both reciprocals are O(|z|^{-1/2}) independently of the Robin parameters.

We now use the elementary Phragmén–Lindelöf theorem in a sufficiently narrow sector about the positive real axis. Choose t>ρ and 0<ε<π/(2t). The finite-order bound (6) implies β has growth bounded by exp(C(1+|z|)^t); the sector |arg z|<ε has opening 2ε<π/t. Its two boundary rays have β bounded by (24),(9), including near zero by continuity. The usual sector Phragmén–Lindelöf principle therefore gives a bound throughout the sector. Outside it β is already bounded, again by (24),(9) and continuity on the remaining compact region. Liouville's theorem then gives a constant, which is zero by the decay. Thus β≡0.

Equation (24) gives equality of the ℜ functions off the positive sector for large z. For Dirichlet it yields M₁(0,z)=M₂(0,z) directly. For Robin it gives M₁(0,z)−h₁=M₂(0,z)−h₂; by (9) the difference M₁−M₂ tends to zero, so h₁=h₂, and then the Weyl logarithmic derivatives agree. We have therefore established both agreement of the actual left boundary lines, and

	 M₁(0,z)=M₂(0,z)                                      (25)

for all sufficiently large z away from a chosen positive sector. No complex Weyl-function inverse theorem has yet been used.

### 5.3. Self-contained local inverse Weyl uniqueness

For each fixed x>0 define the ordinary fundamental comparison matrix

	 K(x,z)=Y₁(x,z)Y₂(x,z)⁻¹.

At fixed x all entries are entire in z of order at most 1/2 by the finite-interval bound (3) and determinant-one inverse. Denote by M the common number in (25) whenever it is defined in the high-energy sector. Since the two normalized Weyl solutions are

	 w_j(x,z)=c_j(x,z)+M s_j(x,z),

the first row of K can be expressed there as

	 K₁₁ = c₁ s₂'−s₁ c₂' = w₁ s₂'−s₁ w₂',
	 K₁₂ = −c₁ s₂+s₁ c₂ = −w₁ s₂+s₁ w₂.                 (26)

The common M cancels exactly. Inserting (11),(13) into (26) yields, for fixed x>0 as |z|→∞ uniformly away from the positive ray, K₁₁→1 and K₁₂→0. The growing and decaying exponents cancel in the two products, so the errors are O_x(|κ|^{-1}) in K₁₁ and O_x(|κ|^{-1}) or better in K₁₂. Their entire growth order at most 1/2 and the same narrow-sector Phragmén–Lindelöf/Liouville argument imply

	 K₁₁(x,z)≡1,   K₁₂(x,z)≡0                              (27)

for each x>0. Thus the first rows of Y₁ and Y₂ coincide, i.e. c₁(x,z)=c₂(x,z) and s₁(x,z)=s₂(x,z) for every x>0 and every z. Taking spatial derivatives gives the same derivatives, by equality of these C¹ functions. At any fixed z their ODEs then imply, almost everywhere,

	 (q₁−q₂)c₁=0,    (q₁−q₂)s₁=0.

The two functions cannot both vanish at any x, since their Wronskian is one. Therefore q₁=q₂ almost everywhere on the whole half-line. This is the required inverse uniqueness, proved directly with complex potentials. It is closely related to the classical spectral mapping method for inverse Sturm–Liouville problems; no assertion of novelty for that general method is made.

We have proved G≡0 iff the two coefficients and left boundary lines agree. If the potentials are identical but the boundary conditions differ, C∞=I directly and G=det(b₁,b₂) is nonzero constant.

Combining §3 with §§4–5 completes Theorem 1. For Corollary 2 take q₂=overline q₁ and conjugate the Robin coefficient if present. The operators are antiunitarily conjugate. Every real eigenvalue is common with the same algebraic multiplicity, so (2) gives the stated sparsity unless the full data are real. The total-count consequence follows from the reference real-boundary Weyl law and trace-ideal bounded-perturbation argument established in [1].

### 5.4. Critical all-constant decay: minimal type and zero density

We prove Corollary 2bis without any new inverse uniqueness assumption. Suppose (1′) holds. In (3) the coefficient C multiplying (1+x)^s is fixed by the operator data, not by the chosen decay bound on p. Choose c as large as necessary and use the corresponding constant C_c from (1′). The integrand in (5) is then absolutely integrable locally uniformly in z, exactly as before, since c can dominate any fixed coefficient of x^s in (3). The remainder bound (7) becomes a tail decaying faster than every exp(−d x^s), d>0, for each fixed compact z-set: given d, choose c sufficiently larger than d and all fixed growth coefficients, absorb the linear term in x into an arbitrarily small multiple of x^s (s>1), and integrate the remaining exponential tail. Thus the transfer maps L² lines exactly, as previously.

We need a more precise global entire growth conclusion. Put α=s/[2(s−1)]=1/2+1/m. In (5) the product bound for the two matrices gives, up to polynomial factors in x and |z|, an integrand bounded by

	 C_c exp(−c x^s+C₁(1+x)^s+C₂(1+|z|)^{1/2}(1+x))

with C₁,C₂ fixed independently of c. For c sufficiently large absorb C₁(1+x)^s into (c/4)x^s plus a finite constant depending on c. Apply Young's inequality to get

	 C₂(1+|z|)^{1/2}x
	 ≤ (c/4)x^s + D_s C₂^{s/(s−1)} c^{-1/(s−1)}(1+|z|)^α,

with D_s independent of c,z. The residual C₂(1+|z|)^{1/2} from the factor 1+x is o(|z|^α), since α>1/2. Integrate the remaining polynomial in x times exp(−c x^s/2); the integral, C_c, and the absorbed constants depend on c but *not on z*. Thus for every sufficiently large c,

	 limsup_{r→∞} r^{-α} log max_{|z|=r} ||C∞(z)||
	 ≤ D_s C₂^{s/(s−1)} c^{-1/(s−1)}.

Send c→∞ to obtain minimal type at order α, that is, log max_{|z|=r}||C∞(z)||=o(r^α) (the norm is at least one because det C∞=1). In particular C∞ has finite order, which is all the inverse proof in §§4–5 required.

The common-zero multiplicity argument is unchanged: local-uniform convergence of C(x,z) and (8) gives all derivatives, and the chain functions are in the same domains. Similarly the negative-axis comparison (14)–(17) holds since ∫|p|<∞. To pass to (18), r'(x) now decays faster than every fixed exp(−d x^s), by using (15),(1′); it therefore dominates the fixed x-growth bound on Y₁⁻¹ for that z. The zero-free scalar factorization and narrow-sector Weyl argument depend on finite order, not a particular value of that order. So G≡0 iff identical data, as before.

For distinct data, G is nonzero and has log max_{|z|=r}|G(z)|≤o(r^α) by (8) and the matrix bound. Jensen at radius 2r, after division by its finite zero at the origin as in §3, gives n_G(r)=o(r^α). Lemma 4 then gives the same estimate for the common spectral count. Conjugate pairs give the real-eigenvalue statement, and the bounded-real-boundary total-count Weyl law gives density zero. This proves Corollary 2bis. The endpoint example in §6 shows why a condition of this kind cannot simply be replaced by an arbitrary single finite constant c at P=s.

## 6. Critical exponent: an exact non-real isospectral perturbation

We now prove Theorem 3, which explains why the threshold P>s cannot be extended in general to P=s. This uses a classical double-commutation/norming change, with the exact operator similarity and decay details supplied so that there is no assumption of a mere formal isospectrality.

Let H₀ be the nonnegative Dirichlet operator −∂²+x^m on (0,∞), of compact resolvent. Let ψ>0 on (0,∞) be its real normalized ground-state eigenfunction at energy λ₀. It has ψ(0)=0, ψ'(0)>0. These standard properties follow from the one-dimensional Sturm ground-state variational positivity and uniqueness; the first eigenfunction can be chosen nonnegative by the form inequality for its modulus, and cannot have an interior zero by local ODE uniqueness. At the endpoint, nonzero derivative is forced by the same uniqueness.

### 6.1. Decay at the critical power

For any sufficiently small a>0 with a²s²<1, take g(x)=exp(−a x^s) for x large. Direct differentiation gives

	 (−∂²+x^m−λ₀)g
	 = [(1−a²s²)x^m+a s(s−1)x^{s−2}−λ₀] g,

which is nonnegative for all sufficiently large x. Here 2s−2=m. The positive ground state ψ is convex on a large tail because ψ''=(x^m−λ₀)ψ>0 there, and ψ∈L², hence ψ decreases to zero on that tail. The comparison maximum principle with a multiple of g matching at the left tail endpoint and both tending to zero at infinity gives

	 0<ψ(x)≤C e^{−a x^s}    for large x.                   (28)

For instance if ψ−Cg had a positive interior maximum then at this point (−∂²+x^m−λ₀)(ψ−Cg)>0, contrary to its nonpositive supersolution inequality; the same argument can be written in weak positive-part form on truncated intervals. Its limit at infinity is zero, so the comparison extends to the tail.

As ψ decreases convexly to zero, its derivative tends to zero. Integrating ψ''=(x^m−λ₀)ψ and using (28) gives

	 |ψ'(x)|≤∫_x^∞ (t^m+|λ₀|)ψ(t)dt ≤ C' e^{−a' x^s}     (29)

for a smaller a'>0. The last estimate follows by absorbing the polynomial into part of the exponential and integrating its remaining tail. Thus ψ and ψ' have the critical exponential power, with no precise leading constant asserted.

### 6.2. Complex norming transform and exact similarity

Choose a nonzero real ε and let c=iε. Put

	 F(x)=1+c∫₀^x ψ(t)²dt,   b(x)=cψ(x)/F(x),
	 ℓ(x)=F'(x)/F(x)=b(x)ψ(x),
	 V(x)=−2(log F(x))''=−2ℓ'(x).                         (30)

Since Re F=1 and ∫ψ²=1, F and F⁻¹ are uniformly bounded and nonvanishing as required, and log F is unambiguous using its branch in the right half-plane. By (28),(29), V is bounded and |V(x)|≤C exp(−c' x^s) for some c'>0: indeed ℓ'=2cψψ'/F−c²ψ⁴/F². Local regularity keeps it bounded near zero. V is not real-valued identically. Since ψ(0)=0 and ψ'(0)=A>0, ψ(x)=Ax+o(x), ψ'(x)=A+o(1), F(x)=1+O(x³), and

	 V(x)=−4iε A² x+o(x)

near zero, so the imaginary part is nonzero on a sufficiently short positive interval.

Define the Volterra operator on L²,

	 (Tf)(x)=f(x)− b(x)∫₀^x ψ(t) f(t)dt.                 (31)

It is bounded: the absolute-square integral of the triangular kernel b(x)ψ(t)1_{t<x} is at most ||b||₂²||ψ||₂²<∞, so the perturbation is Hilbert–Schmidt. It is boundedly invertible, with explicit inverse

	 (T⁻¹g)(x)=g(x)+c ψ(x)∫₀^x [ψ(t)/F(t)]g(t)dt.        (32)

To check this, if g=Tf and I(x)=∫₀^x ψf, then I'=ψg+ψbI=ψg+ℓ I and I(0)=0; hence I=F∫₀^x ψg/F. Substitution yields (32). Conversely the same linear ODE proves T applied to the expression (32) gives g. Both sides are well-defined for all L² functions using Cauchy–Schwarz and local absolute continuity of the integrals. The inverse perturbation kernel is again Hilbert–Schmidt.

Let H_c=−∂²+x^m+V with Dirichlet at zero. We verify exact intertwining

	 H_c T f = T H₀ f,   f∈D(H₀).                         (33)

As in the compact companion, direct differentiation in (30) gives

	 (−∂²+x^m+V)b = λ₀ b,                                 (34)

using ℓ'=2cψψ'/F−ℓ² and the ground-state equation. This identity holds locally pointwise wherever derivatives exist (indeed the potential background is continuous and ψ is C²). Let I(x)=∫₀^x ψ f and W=ψ f'−ψ' f. For f∈D(H₀) we have local H² regularity and zero Dirichlet trace. Integration by parts, or differentiation of W, yields

	 ∫₀^x ψ H₀ f = λ₀ I(x)−W(x),                         (35)

because W(0)=ψ(0)f'(0)−ψ'(0)f(0)=0. Using T f=f−bI, (34), I'=ψf, I''=ψ'f+ψf', we compute in distributions

	 H_c T f = H₀ f−2ℓ'f−λ₀ bI +2b'ψf+bψ'f+bψf'
	         = H₀ f−λ₀ bI + b W
	         = T H₀ f,

because −2ℓ'+2b'ψ+ bψ'=−bψ' and (35) applies. This proves the differential intertwining for every domain f, including the boundary compatibility.

We also check that Tf lies in the operator domain of H_c, not just its formal differential expression. First Tf∈L² by boundedness, and Tf is locally H²; its zero trace at 0 follows from f(0)=ψ(0)=0 and I(0)=0. More directly, I is globally bounded by ||ψ||₂||f||₂, b and b' are in L², bψ is bounded, and x^{m/2} b∈L² by (28),(29). Differentiating Tf locally thus gives its derivative in L² and weighted x^{m/2} Tf∈L², since f is in the form domain. So Tf is in the Dirichlet form domain. Its differential expression H_c Tf is in L² by the right side of (33). Testing against compactly supported smooth functions with zero boundary (or equivalently C_c∞ of the open half-line) gives the form identity by integration by parts; these test functions are a form core. To justify that last assertion explicitly, approximate any Dirichlet form-domain function by cutting off near infinity (first-order cutoffs and weighted tail), then by the usual H¹_0 smooth compact approximation on bounded intervals, where x^m is bounded. The bounded V term preserves density. Thus the distributional identity extends to the full form domain, proving membership in D(H_c) and (33) as an operator identity.

Finally H₀ and H_c both have a resolvent point z on a sufficiently negative real axis, since H_c differs from H₀ by a bounded multiplication and the reference resolvent norm there tends to zero. For f in D(H₀), (33) implies (H_c−z)Tf=T(H₀−z)f. Taking f=(H₀−z)⁻¹g for arbitrary g∈L² gives

	 (H_c−z)⁻¹ T = T(H₀−z)⁻¹.

Since T is boundedly invertible, this equality of resolvents proves exact operator similarity H_c=T H₀ T⁻¹, including equality D(H_c)=T D(H₀). Thus all eigenvalues and their algebraic multiplicities agree with the self-adjoint H₀; in fact they are the simple ordinary Dirichlet spectrum. This establishes Theorem 3, with the required bounded non-real perturbation at power s.

The example has the real half-line Dirichlet boundary and an unbounded real background x^m. No non-real boundary or unphysical finite-dimensional truncation is involved. In particular the obstruction above the critical exponent cannot be strengthened to include all critical-power modifications without also imposing an additional restriction on the decay constant, which is outside the scope of this note.

## 7. Scope and attribution

The compact-initial-change theorem [1] obtains an exact Cartwright auxiliary zero type and coefficient; the present theorem yields a lower precision but more general finite-order count for superfast noncompact differences. The global argument is not a direct application of the compact result or of the Cartwright theorem: it uses the existence and finite-order growth of the transfer matrix at infinity, the zero-free scalar elimination through the negative-axis decaying solution ratio, the residual transfer's entire Weyl comparison, and the explicit critical counterexample. The endpoint construction uses the classical norming change (double commutation); no new generic isospectral construction is asserted.

The threshold is in the stipulated power P with arbitrary positive c_p. Faster-than-every-critical-exponential decay at the endpoint has the stronger minimal-type zero-density conclusion of Corollary 2bis. We do not claim the best constant within the critical class, nor optimality of the upper exponent ρ for noncompact actual common spectra, nor a full characterization of non-real potentials with entirely real spectra. The theorem is specific to the half-line with a fixed separated *geometric endpoint*; the full line, with its independent tail matching, is not covered. The general Shin question already has related PT-symmetric and isospectral examples; the result here distinguishes precisely when superfast bounded changes relative to a real power-law confining background cannot have an eventually real spectrum.

## References

[1] B. Stone, *Common-spectrum rigidity for compact changes of confining half-line Schrödinger operators*, companion manuscript dated 2 January 2027. Published immutable repository pin a84fc2511d2c27cf6f521c74fed201a47e468334: https://github.com/blakestone-x/math/tree/a84fc2511d2c27cf6f521c74fed201a47e468334/Mathematical-Physics/Shin-GesztesySimon-ComplexHalfLineConfiningSchrodinger-ExactCartwrightCommonSpectrumDensity-RealEigenvalueRigidity-20270102 . Its Section 5 proves the bounded-potential perturbation total Weyl count via trace-norm Dyson expansion, bounded imaginary parts, and Karamata's theorem. Its compact Wronskian argument and partial-inverse antecedents are explicitly credited.

[2] K. Shin, *Non-polynomial complex potentials*, original 2015 AIM problem 2015-24:
https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-24/2015-24_AIM_Shin.pdf . The original question is an existence question on the half-line or full line, not the quantitative sharp-tail rigidity statement formulated here.

[3] F. Gesztesy and B. Simon, *Inverse spectral analysis with partial information on the potential, II. The case of discrete spectrum*, Trans. Amer. Math. Soc. 352 (2000), 2765–2787, especially finite-interval and full-line real-coefficient partial inverse results. We credit this classical Weyl/entire-function methodology and Hochstadt–Lieberman 1978. The present proof uses the standard spectral mapping identities directly and includes the complex endpoint and global-transfer arguments.

[4] Classical Hadamard entire factorization and Phragmén–Lindelöf sector theorem (e.g. B. Ya. Levin, *Lectures on Entire Functions*, AMS 1996). We use zero-free finite-order factorization and sector boundedness; these are not claimed new.

[5] Classical Gel'fand–Levitan and norming-constant/double-commutation transformations. The explicit operator proof in Section 6 uses this classical transformation as an antecedent, and its novelty is only the sharp opposite regime of the supercritical rigidity theorem.
## Verification and scoped priority receipt (2 January 2027 UTC)

The discovery, prior and director lanes independently cold-reconstructed the complete 41,528-byte mathematical manuscript (the 37,452-byte core and the additional all-constant critical-decay proof). All reported HARD: the scaled ODE growth and entire transfer at infinity, two-row rapid remainder and algebraic Jordan derivative multiplicity, exact high-energy Weyl cutoff/derivative estimate, negative-axis convex modulus comparison and integrable ratio, determinant/Hadamard scalar elimination including mixed boundary lines, narrow-sector Phragmén–Lindelöf and local spectral mapping, arbitrary-c critical minimal type and Jensen little-o count, and the critical norming transformation's bounded inverse, precise domain intertwining and resolvent similarity. The prior lane's fresh live gate on WRS 14,045 and AIRR 5,327 titles/abstracts for confining half-line/isospectral, superexponential spectral/Schrödinger, Cartwright and common-spectrum aliases found no relevant exact record; direct current targeted queries recovered classical transformation/Weyl and finite-interval partial inverse results, but no exact supercritical confining difference rigidity or sharp decay-power classification. Classical Darboux/norming methods and the compact parent are explicitly credited. The director's canonical own scan for the Shin/Weyl reality aliases before the parent publication found no matching work; the published compact parent is a distinct finite-interval-support predecessor, now cited immutably. This receipt is a scoped priority review and internal independent proof reconstruction, not a universal novelty guarantee or an externally peer-reviewed theorem. No first overall Shin resolution, optimal critical constant, or optimal noncompact count coefficient is claimed.
