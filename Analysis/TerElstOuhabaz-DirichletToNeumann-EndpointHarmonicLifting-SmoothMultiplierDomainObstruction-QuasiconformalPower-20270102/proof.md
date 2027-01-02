# Endpoint harmonic lifting for complex elliptic coefficients and complete failure of smooth multiplier invariance for a real symmetric Dirichlet-to-Neumann operator

2 January 2027.

## Abstract

Ter Elst and Ouhabaz (Integral Equations and Operator Theory 97, 14, 2025) ask five questions on Dirichlet-to-Neumann operators. We record two complementary answers with distinct priority. Their Question 1 has an affirmative answer under the stated regular smooth-coefficient regime, in fact for complex Hölder principal coefficients on bounded C^{1+κ} domains; this is also a corollary of earlier real-system Green bounds after realification and is recorded here as a short derivation from the authors' own estimates, not as its first proof. The proof retains the Dirichlet boundary vanishing of the Green kernel when estimating its conormal derivative, obtaining the integrable sharp-order Poisson kernel bound C dist(x,Γ)/|x−z|^d from their own mixed Green derivative estimates. In the general merely measurable complex-coefficient regime the answer is negative by the classical Frehse-type singular-solution mechanism, which is credited rather than claimed new. Their Question 2 has a negative answer even on a disk for one real symmetric uniformly elliptic coefficient field that is smooth everywhere except for a single boundary point. For this one field, **every nonconstant smooth boundary multiplier fails to preserve the actual L² domain of the Dirichlet-to-Neumann operator**. We exhibit smooth boundary data in that domain with their multiplied data outside it. The construction is an explicit quasiconformal radial-power pullback, whose conormal derivative carries the precise boundary Jacobian. The example deliberately does not claim failure in the globally Hölder real symmetric coefficient regime, where positive commutator results are known.

## 1. Source, definitions and scope

The original paper is [EO25], A. F. M. ter Elst and E. M. Ouhabaz, *Five Open Problems on the Dirichlet-to-Neumann Operator with Variable Coefficients*, IEOT 97 (2025), article 14, DOI 10.1007/s00020-025-02796-9, actual full text at https://link.springer.com/article/10.1007/s00020-025-02796-9 .

Let Ω be a bounded Lipschitz open set in R^d, d≥2, with boundary Γ carrying its usual (d−1)-dimensional Hausdorff measure. Let C=(c_kl) be bounded measurable complex matrix coefficients with uniform strong ellipticity

    Re⟨C(x)ξ,ξ⟩ ≥ μ|ξ|²

for almost every x and every complex vector ξ. We use inner products linear in their first slot, and define the operator by the energy form

    𝔞(u,v)=∫_Ω ⟨C∇u,∇v⟩ dx,
    𝒜u=−div(C∇u).

By Poincaré and Lax–Milgram, the zero-Dirichlet operator A_D is invertible, and each φ∈H^{1/2}(Γ) has its unique harmonic lifting γφ∈H¹(Ω). The Dirichlet-to-Neumann operator N acting on the usual unweighted L²(Γ) has domain exactly those φ∈H^{1/2}(Γ) for which there exists ψ∈L²(Γ) satisfying

    𝔞(γφ,v)=∫_Γ ψ overline(Tr v) dσ       for all v∈H¹(Ω);

then Nφ=ψ. This is the exact weak conormal-derivative definition in [EO25], not a distributional realization on a different boundary measure.

[EO25, p.3, Question 1] asks for an L∞ bound on harmonic lifting uniformly over φ∈H^{1/2}∩L∞, and expressly singles out the unresolved smooth-domain constant-complex-coefficient case. Their p.3, Question 2 asks whether every smooth multiplier g preserves D(N) and whether [N,M_g] is bounded in L², and describes earlier positive answers requiring additional coefficient regularity. The present theorems address exactly these two regimes. We do not claim any result about their other open questions beyond the scope explicitly given below.

## 2. Boundary vanishing restores the Poisson estimate and the L∞ endpoint

The principal-part endpoint is consistent with, and follows also from, the classical real-system estimates of Avellaneda–Lin and Kenig–Lin–Shen [AL87,KLS12]. Those estimates already include the boundary-distance factor. Indeed a complex scalar principal-part equation realifies to a real two-component strongly elliptic system, with the real quadratic form exactly the real part of the original complex energy form. For Hölder coefficients on a bounded domain, one can extend the real matrix values componentwise to a larger periodic cell, project onto a fixed closed convex set of uniformly strongly elliptic bounded matrices (the finite-dimensional Euclidean projection is Lipschitz), and blend with an elliptic constant matrix away from the original domain. The periodic Hölder systems Green bound of [KLS12, equation (3.1)] at fixed scale then supplies the same endpoint. Constant complex coefficients are the simplest instance of this older route. We do not claim first priority for that principal-part corollary. The direct proof below additionally uses exactly the mixed complex Green bounds already present in [EO24] itself, and applies to its lower-order class under its inverse assumption.

Theorem 1. Let 0<κ<1, Ω be bounded of class C^{1+κ} and c_kl be C^κ up to its closure, uniformly strongly elliptic, with complex values allowed. There is a constant C, depending on the domain and coefficient bounds but not on φ, such that

    ||γφ||_{L∞(Ω)} ≤ C ||φ||_{L∞(Γ)}
               for all φ∈H^{1/2}(Γ)∩L∞(Γ).                    (1)

In fact the conormal kernel K_γ of the harmonic lift satisfies

    |K_γ(x,z)| ≤ C δ(x)/|x−z|^d,
              x∈Ω, z∈Γ, δ(x)=dist(x,Γ).                        (2)

The same argument applies to the full lower-order class of [EO24, Theorems 5.2 and 6.5] if its zero-Dirichlet realization is invertible; we state the principal-part case of [EO25] explicitly.

Proof. We import the actual Green kernel and exact kernel representation from [EO24], A. F. M. ter Elst and E. M. Ouhabaz, *Commutator estimates and Poisson bounds for Dirichlet-to-Neumann operators with variable coefficients*, Calc. Var. PDE 64, 58 (2025), DOI 10.1007/s00526-024-02899-y, arXiv:2404.18272v2, actual full text https://arxiv.org/html/2404.18272v2 .

Specifically [EO24, Theorem 5.2, equation (14)] gives a Green kernel G of A_D^(-1) differentiable in each variable, with mixed derivative and all these derivatives extending continuously up to the closure away from the diagonal, and the pointwise estimates

    |∂_{y_l}G(x,y)|≤C |x−y|^(1−d),
    |∂_{x_k}∂_{y_l}G(x,y)|≤C |x−y|^(−d).                       (3)

The constants are valid for complex coefficients under the stated Hölder domain/coefficients hypotheses; the inverse norm required in that theorem is finite here by ellipticity and Poincaré. By continuity (3) also holds when one or both variables are boundary points, provided they are distinct. Neither estimate requires nonnegativity of G.

We will use a boundary vanishing fact before differentiating. For a fixed x0∈Γ and interior y0∈Ω, choose a relatively compact interior neighborhood of y0 that has positive distance from x0. For arbitrary smooth f supported in that neighborhood, A_D^(-1)f∈H¹_0(Ω). Its representation as ∫ G(x,y) f(y)dy is continuous on a sufficiently small closed-boundary neighborhood of x0 by the away-diagonal kernel continuity. The representation agrees almost everywhere with the zero-trace variational solution, so its boundary restriction there is zero almost everywhere in the trace measure; continuity and the full support of surface measure give zero everywhere in that patch, in particular at x0. Since f was arbitrary and G is continuous in y away from x0, we obtain

    G(x0,y)=0              for every x0∈Γ and y∈Ω.             (4)

For completeness this reasoning does not assume a pointwise boundary representation of A_D^(-1)f globally at points in the diagonal singularity. The support was chosen away from x0, where the kernel is jointly continuous and bounded. The trace of the continuous representative on a Lipschitz patch equals its continuous boundary restriction, which follows from the usual trace theorem or from the inner parallel-surface trace construction.

Equation (4) implies

    ∂_{y_l}G(x0,y)=0        for y∈Ω, and also y∈Γ\{x0},         (5)

where boundary derivatives mean the continuous extensions of the interior derivatives in (3). To justify (5) rather than differentiate a priori on the closed set, take x_n∈Ω→x0, and any short interior coordinate segment in y away from x0. The fundamental theorem of calculus for G(x_n,·) holds on that segment. Pass to x0 using uniform convergence of the function and derivative on the compact away-diagonal segment. The resulting derivative of G(x0,·), identically zero by (4), equals the extended ∂_{y_l}G(x0,·). Finally let interior y approach a distinct z∈Γ and invoke continuity of the derivative. This proves (5).

Fix x∈Ω and z∈Γ. If |x−z|≤2δ(x), the first bound of (3) itself gives

    |∂_{y_l}G(x,z)|≤2 C δ(x)/|x−z|^d.

If instead |x−z|>2δ(x), choose a closest x0∈Γ, with |x−x0|=δ(x). The segment from x0 to x, except for its initial endpoint, lies in Ω because all its other points belong to the open ball B(x,δ(x))⊂Ω. Also for any ξ on that segment,

    |ξ−z|≥|x−z|−δ(x)>|x−z|/2.

Thus (5), the mixed bound of (3), and the fundamental theorem of calculus along this segment give

    |∂_{y_l} G(x,z)|
         ≤ ∫_0^1 |x−x0| |∇_x∂_{y_l}G(x0+t(x−x0),z)|dt
         ≤ C' δ(x) |x−z|^(−d).                                 (6)

The formula at a boundary y=z is justified first for interior y near z, then by continuous extension on the entire segment, away from diagonal. The initial point at x0 is justified by a limit from t>0. The Hessian bound is integrable there since the distance to z is uniformly positive. This handles the segment even if Ω is nonconvex.

By [EO24, Theorem 6.5 (b)] the harmonic lifting agrees almost everywhere with

    γφ(x) = ∫_Γ K_γ(x,z) φ(z) dσ(z),
    K_γ(x,z)=−Σ_{k,l} n_k(z)c_{lk}(z) ∂_{y_l}G(x,z).           (7)

This is the authors' formula for possibly nonsymmetric complex coefficients in the principal-part case, including the coefficient transpose in the displayed indices. In the lower-order class the extra kernel term is a bounded coefficient times G(x,z); it vanishes at boundary y=z by the same reasoning as (4) applied to the adjoint kernel, so (7) still suffices for the stated bound. Alternatively an estimate by integrating the gradient in x gives the same or a weaker integrable bound for that term on bounded Ω. In particular no new kernel existence or general coefficient regularity theorem is asserted here.

Combining (6), bounded coefficients, and bounded normals proves (2).

The boundary is compact Lipschitz and hence there is a constant C_Γ with

    σ(Γ∩B(x,R))≤C_Γ R^(d−1)

for all x∈R^d and all R>0. (A finite cover by Lipschitz graphs gives the bound for small R, and finite total surface measure gives it for large R.) With δ=δ(x)>0 use annuli 2^j δ≤|x−z|<2^(j+1)δ, j≥0; there are no boundary points at distance less than δ. Then

    ∫_Γ δ |x−z|^(−d) dσ(z)
       ≤ C_Γ Σ_{j≥0} δ (2^j δ)^(-d)(2^(j+1)δ)^(d−1)
       ≤ C'' Σ_{j≥0} 2^(−j) <∞,

uniformly in x. Equation (7) now gives (1). It also defines a bounded extension from L∞(Γ) to bounded continuous functions on Ω, with continuity on compact interior sets following from the away-diagonal kernel continuity and dominated convergence. No boundary continuity for arbitrary L∞ data is claimed. This completes the endpoint assertion. ∎

The key distinction from directly integrating the first estimate in (3) is that it alone gives only a logarithmic bound as x approaches Γ. The vanishing in (5) and mixed derivative in (3) remove that logarithm. This uses the established results of the very same authors, rather than importing an unproved stronger Green bound.

## 3. The measurable complex regime: exact negative answer by the classical singular mechanism

We record a self-contained Frehse-type example to make the distinction between the general and smooth Question 1 precise. Irregular unbounded weak solutions of this class were constructed previously; see [F08,HMM11] below, so this part is not a novelty claim.

Let d≥3 and Ω the unit ball. Choose s=−1/4+i. Set

    ρ=s(s+d−2)/(d−1),
    a=exp[−i arg(ρ)/2],      b=aρ,

using the principal argument in (−π,π). The imaginary part of s(s+d−2) is d−5/2>0, so ρ is nonzero and not on the negative real axis. Both a and b have positive real part: their arguments are −argρ/2 and +argρ/2, respectively. For x≠0 let P_r(x) be the real orthogonal projection onto the line spanned by x and set

    C(x)=aP_r(x)+b(I−P_r(x)).

At x=0 assign any matrix; this single point is immaterial. C is bounded measurable, complex symmetric and uniformly strongly elliptic because the two real orthogonal components have coefficients with strictly positive real parts.

Express x in polar form rθ and define

    U(rθ)=r^s θ_1     (r>0).

This function satisfies U∈H¹(Ω), because near zero its magnitude is O(r^(−1/4)) and gradient O(r^(−5/4)), giving square-integrable derivatives for d≥3. It is not essentially bounded, since |U|=r^(−1/4)|θ_1|, which grows on a cone of positive solid angle. On Γ its trace is the smooth bounded function θ↦θ_1.

For r>0 direct spherical-coordinate differentiation using Δ_{S^{d−1}}θ_1=−(d−1)θ_1 yields

    div(C∇U)
      = r^(s−2) θ_1 [a s(s+d−2)−b(d−1)] =0.

There is no singular source at zero. Integrate by parts outside a ball of radius ε for compact smooth tests; the possible small-sphere flux term in absolute value is at most C ε^(d−2+Re s)→0. The volume form converges by square integrability of ∇U. Thus U is a weak harmonic function over the full ball. The variational uniqueness for the bounded boundary trace shows that the harmonic lift of θ_1 is exactly U, violating (1) for measurable complex coefficients. This is a direct instance of the earlier Frehse singular-solution construction, not a new irregularity theorem.

## 4. A single exceptional boundary point destroys every nonconstant smooth multiplier on the disk

The following theorem gives the distinct negative answer to the precise domain-invariance assertion in [EO25, Question 2].

Theorem 2. There exists a real symmetric uniformly strongly elliptic coefficient matrix C on the unit disk D⊂R² with determinant one, smooth in the open disk and smooth up to every boundary point except one, such that its Dirichlet-to-Neumann operator on ordinary arclength L²(S¹) satisfies

    {g∈C∞(S¹) : M_g D(N)⊂D(N)} = {constant functions}.          (8)

Moreover, for every nonconstant g∈C∞(S¹), one can choose a smooth f on S¹ with f∈D(N) but gf∉D(N). The field C is fixed independently of g. Thus failure occurs not just for a specially chosen nonsmooth multiplier or for a nonsmooth boundary.

All the computations below use usual arclength, not a transported weighted L² measure.

### 4.1. A smooth interior quasiconformal deformation with a boundary power

Let H={z∈C: Im z>0}. Fix a real 1/4<a<1/2; a=1/3 will do. Choose a smooth cutoff χ:[0,∞)→[0,1] with χ(r)=1 for r≤1/4 and χ(r)=0 for r≥1/2. Define

    q(r)=r exp[(1−a)∫_r^1 χ(t)dt/t],  r>0,
    Φ_H(z)=q(|z|) z/|z|.

The integral vanishes for r≥1/2 and hence Φ_H is the identity there. Near zero q(r)=c_0 r^a with a fixed positive constant c_0. Indeed the logarithmic integral over [r,1/4] is log((1/4)/r). The derivative satisfies

    r q'(r)/q(r)=1−(1−a)χ(r)∈[a,1].

Thus q is strictly increasing from zero to infinity, and the radial map is an orientation-preserving smooth diffeomorphism H→H, continuous on the closed half-plane and its inverse continuous there. Its derivative has positive radial and tangential singular values q'(r), q(r)/r, in ratio between a and 1.

Choose a fixed Cayley conformal diffeomorphism T:D→H with T(ζ0)=0 at one boundary point ζ0 and its pole at another point ζ∞. Define

    Φ=T^(-1) ∘ Φ_H ∘ T : D→D.

It is orientation preserving, smooth with smooth inverse in the open disk. Since Φ_H is the identity for |z|≥1/2, Φ is identically the identity on a full relative neighborhood of ζ∞, and smoothly extends across all boundary points except ζ0. It extends to a homeomorphism of the closed disk, and maps ζ0 to itself. Its two singular values are in ratio between a and 1 because conformal derivative factors multiply singular values by common scales and rotations.

Parametrize the boundary by signed arclength s centered at ζ0, modulo 2π. The induced boundary map h is an increasing circle homeomorphism, with h(0)=0 in this coordinate. On an interval near zero, the Cayley boundary coordinate is a smooth local diffeomorphism with derivative nonzero; compose it with the real function x↦c_0 sgn(x)|x|^a and its inverse Cayley coordinate. Therefore for s≠0 sufficiently small,

    |h(s)| ≍ |s|^a,
    h'(s) ≍ |s|^(a−1).                                          (9)

The derivative is positive there and at all other points, with h smooth away from zero. It is integrable near zero for a>0. These facts also show h is absolutely continuous and satisfies ordinary one-dimensional change of variables globally on the circle; the isolated boundary point carries no Jacobian atom. Its inverse is absolutely continuous as well, since it is smooth away from zero with derivative of order |h|^(1/a−1) approaching zero at the origin.

### 4.2. The exact pullback matrix and weak conormal identity

At x∈D set

    C(x)=det DΦ(x) (DΦ(x))^(-1) (DΦ(x))^(−T).                 (10)

This is the pullback coefficient of the ordinary Laplacian under y=Φ(x). It is real symmetric and positive, has determinant one in dimension two, and has eigenvalues between a and a^(-1). Indeed for singular values s_1≥s_2>0 of DΦ, the eigenvalues of (10) are s_1/s_2 and s_2/s_1. The common conformal factors cancel and the ratio s_2/s_1≥a. Thus C is bounded and uniformly strongly elliptic, smooth in D and up to Γ except possibly ζ0 as claimed.

Let Λ be the ordinary Laplace Dirichlet-to-Neumann operator of the disk acting on arclength. For smooth circle data F write v_F for its classical harmonic extension and define f=F∘h, u_F=v_F∘Φ. We will actually use only smooth F supported away from ζ0, for which f is smooth on S¹ as well. The following exact weak conormal formula holds:

    N f = h'(s) (ΛF)(h(s))                                    (11)

whenever the right-hand density belongs to L², and if that density does not belong to L² then f does not belong to D(N).

Proof of the precise interpretation of (11). The function u_F is bounded and continuous on the closed disk, smooth inside. It belongs to H¹(D) because the change of variables in (10) gives

    ∫_D ⟨C∇u_F,∇u_F⟩ dx=∫_D |∇v_F|² dy<∞,

and C is uniformly elliptic. Here the smooth local gradient is the global weak gradient, since the only possible singularity lies on the boundary, not in the open disk. Its trace is its continuous boundary value f.

For any v∈C∞(closed D) define w=v∘Φ^(-1). Likewise w is bounded continuous on the closed disk and smooth inside. The inverse form change of variables and bounded distortion imply ∫|∇w|²≤a^(-1)∫|∇v|², so w∈H¹(D), with trace v∘h^(-1) on the boundary. The same exact change of variables gives

    ∫_D ⟨C∇u_F,∇v⟩ dx
        =∫_D ⟨∇v_F,∇w⟩ dy
        =∫_{S¹} (ΛF)(θ) overline(v(h^(-1)(θ))) dθ
        =∫_{S¹} h'(s) (ΛF)(h(s)) overline(v(s)) ds.             (12)

The middle equality is classical Green's formula for the smooth harmonic v_F against an H¹ function; the last equality is ordinary boundary change of variables by (9) and absolute continuity of h. The right-hand side is an ordinary L¹ density paired with a smooth test because ΛF is smooth and h' integrable. This proves all equality claims for smooth tests, including zero boundary tests. By density of compact smooth functions in H¹_0 and form continuity it follows that u_F is weak 𝒜-harmonic, and by its trace and Lax–Milgram uniqueness it is exactly the harmonic lifting of f.

If the density in (11) belongs to L², the right side of (12) extends continuously to all H¹ tests by the trace theorem; the left side does too. Density of smooth closed-disk tests in H¹ proves that this density is the actual weak conormal derivative, so f∈D(N). Conversely suppose f∈D(N). Its L² weak conormal derivative must agree with the L¹ density in (11) as a distribution by (12) and uniqueness of the harmonic lift. Every smooth boundary test extends to a smooth closed-disk test. Consequently the two densities are equal almost everywhere (uniqueness of an L¹ distribution), so the density in (11) must in fact belong to L². This proves the claimed equivalence. ∎

In particular, the possible non-L² Jacobian factor is not removed by an erroneous unitary identification of boundary Hilbert spaces. The operator in the open problem is defined using the original arclength and exactly has this factor.

### 4.3. Exact cancellation on one datum, and failure after multiplying

For the disk Laplacian, the multiplier Λ has Fourier eigenvalues |m| on exp(imθ). Equivalently, for smooth F and θ away from its support,

    (ΛF)(θ)=−(1/(4π))∫_{S¹} F(φ)/sin²((θ−φ)/2) dφ.          (13)

For clarity, the general principal-value kernel is (1/(4π)) times the integral of (F(θ)−F(φ))/sin²((θ−φ)/2). This constant can be checked on e^{iθ}; the odd imaginary integrand cancels and the real integral is 4π. Formula (13) applies without principal value because the support avoids θ. In particular at θ=0, it is integration against a smooth strictly negative real weight on any compact arc avoiding zero.

Fix any nonconstant smooth complex-valued function g on S¹. The function G=g∘h^(-1) is smooth away from zero, continuous everywhere and nonconstant. One can find two distinct points away from zero with different values of G: if G were constant on the complement of zero, its continuity would make it constant everywhere. Choose two disjoint compactly contained small arcs there, and nonzero smooth nonnegative real functions F1,F2 supported respectively on these arcs. They can be chosen so that the averages

    A_i =
    [∫ G(φ)F_i(φ)/sin²(φ/2) dφ] /
    [∫ F_i(φ)/sin²(φ/2) dφ],       i=1,2,

are different as complex numbers. Indeed the denominator weights are positive, and, as the arcs shrink around the two points, the weighted averages converge to the two distinct values by continuity. Let

    b_i=−(ΛF_i)(0)>0,        F=F1−(b_1/b_2)F2.

By (13), b_i>0 and (ΛF)(0)=0 exactly. Moreover

    (Λ(GF))(0)=−b_1(A_1−A_2) ≠0.                              (14)

The product GF is smooth on the entire circle: its support avoids zero where G might fail smoothness.

Put f=F∘h. Then f and gf=(GF)∘h are smooth, since their supports avoid ζ0. Their candidate conormal densities (11) are ordinary smooth functions away from ζ0 and integrable globally. Because ΛF is smooth and vanishes at zero, |ΛF(θ)|≤C |θ| near zero, so by (9),

    |h'(s)(ΛF)(h(s))| ≤ C |s|^(2a−1).

This belongs to L² near zero precisely by the strict choice a>1/4 (the squared upper bound exponent 4a−2 is >−1). Away from zero the density is bounded. Consequently by the exact domain equivalence of Section 4.2, f∈D(N).

On the other hand, by (14) and continuity of Λ(GF), the norm of this function is at least a positive constant for θ sufficiently near zero. Therefore for s sufficiently close to zero and nonzero,

    |h'(s)(Λ(GF))(h(s))| ≥ c |s|^(a−1).

Its squared integral diverges because 2a−2<−1 (a<1/2). Thus (gf)∉D(N) by the converse in Section 4.2. This contradicts the multiplier domain invariance in [EO25, Question 2] for every nonconstant smooth g, while constants obviously preserve the domain. It proves (8) and Theorem 2. ∎

All functions in this construction may be taken real if g is real; in particular an ordinary coordinate multiplier on the circle gives a failure. The sharp singularity generated in (11) is a density failure at a single boundary point, although the two input bumps themselves are supported away from it. The cancellation makes the initial datum a genuine operator-domain vector. It does not merely show that some arbitrary smooth boundary data are absent from D(N).

## 5. Scope and references

[EO25] A. F. M. ter Elst and E. M. Ouhabaz, *Five Open Problems on the Dirichlet-to-Neumann Operator with Variable Coefficients*, Integral Equations Operator Theory 97, article 14 (2025), DOI 10.1007/s00020-025-02796-9. Actual publisher full text https://link.springer.com/article/10.1007/s00020-025-02796-9 . Questions 1 and 2, printed p.3.

[EO24] A. F. M. ter Elst and E. M. Ouhabaz, *Commutator estimates and Poisson bounds for Dirichlet-to-Neumann operators with variable coefficients*, Calc. Var. PDE 64, 58 (2025), DOI 10.1007/s00526-024-02899-y, arXiv:2404.18272v2 7 January 2025. Actual HTML https://arxiv.org/html/2404.18272v2 . Theorem 5.2 and equation (14) supply the precise differentiated Green estimates globally up to closure away from diagonal; Theorem 6.5(b) gives the harmonic lifting kernel representation. These foundational analytic tools are entirely theirs.

[F08] J. Frehse, *An irregular complex valued solution to a scalar uniformly elliptic equation*, Calc. Var. PDE 33 (2008), 263–266, DOI 10.1007/s00526-007-0131-8. The earlier complex scalar irregularity example is the credited mechanism behind the general measurable negative answer in Section 3.

[HMM11] S. Hofmann, S. Mayboroda and A. McIntosh, *Second order elliptic operators with complex bounded measurable coefficients in L^p, Sobolev and Hardy spaces*, Ann. Sci. Éc. Norm. Supér. 44 (2011), 723–800, arXiv:1002.0792, actual published PDF https://smf.emath.fr/system/files/2017-08/ens_ann-sc_44_723-800.pdf . See Section 2 Frehse examples and Section 9 for their use.

[AL87] M. Avellaneda and F.-H. Lin, *Compactness methods in the theory of homogenization*, Comm. Pure Appl. Math. 40 (1987), 803–847. Earlier elliptic-system boundary Green and L∞ estimates, credited explicitly by the directly verified [KLS12] source.

[KLS12] C. E. Kenig, F.-H. Lin and Z. Shen, *Homogenization of Green and Neumann Functions*, arXiv:1201.1440, actual primary https://arxiv.org/pdf/1201.1440 . Section 3, printed p.9, equation (3.1), gives the sharp boundary-distance factor for the first derivative of the Dirichlet Green kernel under their real strongly elliptic periodic Hölder system hypotheses (1.2)–(1.4); the realification and periodic extension reduction above applies. Their Proposition 2.4 proof likewise credits the older boundary L∞ estimate. No first principal-complex smooth-lifting claim is made here.

[He26] Z. He, *Lipschitz corners obstruct the full L^p Dirichlet-to-Neumann commutator range*, WRS-P001233, 1 December 2026, actual primary text https://worldresearchstate.com/research/papers/WRS-P001233/v/1/text.txt . Directly verified negative answer to the general L^p commutator problem on Lipschitz planar sectors with identity coefficient for Question 3, using a different flux-density mechanism involving the constant input. It does not establish failure of Question 2 on a smooth disk with real symmetric measurable coefficients.

Positive L² commutator estimates for real symmetric globally Hölder coefficients on Lipschitz domains are described and credited by [EO25] to Shen. The constant coefficient smooth-domain Laplacian estimates and pseudodifferential commutator arguments are classical. Further prior measurable-coefficient half-space commutator estimates (Hofmann–Zhang and associated work) require transverse independence or perturbative structural assumptions not imposed by Theorem 2. The anisotropic-conductivity pullback rule (10) is classical and is proved at the needed level here. The distinct contribution is the explicit one-boundary-point realization and complete smooth multiplier domain obstruction, with genuine operator-domain data and with ordinary arclength throughout. No result is claimed for globally Hölder coefficient fields in this negative construction.

## Verification and scoped current-source receipt

Three independent mathematical cold reconstructions on 2 January 2027 returned HARD on the 26,306-byte proof. They independently checked the actual EO24 complex Green estimate and harmonic kernel representation, boundary vanishing and closest-point segment estimate, Frehse radial example, smooth interior quasiconformal pullback and ellipticity, ordinary arclength change of variables and exact weak conormal-domain equivalence, the two-bump cancellation for every nonconstant smooth multiplier, and the threshold exponents. The final changes are editorial priority clarification and exact source citations only.

The fresh current unordered-topic scan of WRS 14,045 and AIRR 5,383, together with focused primary review, found the adjacent WRS-P001233 Lipschitz-sector Question 3 obstruction, WRS-P005560 smooth-complex Question 5 result, WRS-P004685 different off-diagonal questions, and other unrelated magnetic and annular results. No exact smooth-disk real symmetric measurable-coefficient complete multiplier domain obstruction was identified. The directly reviewed [KLS12,AL87] real-system antecedent and [F08,HMM11] complex irregularity antecedent are explicitly credited in Question 1. The narrow Question 2 claim is distinct, and no general globally Hölder coefficient counterexample, or first priority for the classical smooth-lifting implication, is asserted. Internal independent mathematical checks are not external refereeing or Lean certification.
