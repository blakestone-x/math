# Universal square-root resolvent bound for arbitrary bounded transverse damping, and exact necessary gap quantization for saturation

2 January 2027 — proof manuscript.

## Abstract

For every nonzero bounded nonnegative measurable damping on the circle, we prove an upper bound of order the square root of the large damping/frequency parameter for the one-dimensional stationary operator, uniformly in its real spectral offset. The estimate is uniform over the entire damping class when only an upper bound on its essential supremum and a positive lower bound on its total mass are fixed: no boundary regularity, thickness, number of damping components, or lower pointwise bound is assumed. Consequently on an arbitrary transverse product of a circle with a compact manifold, bounded damping depending only on the circle coordinate yields a stationary damped-wave resolvent bound O(|λ|^{1/2}) and energy square-root decay O(t^{−2/3}) in the usual one-derivative smoother norm. This robustly excludes every such damping from producing the slower quasimodes sought in Kleinhenz's 2024 CIRM problem; the general two-dimensional bounded-damping endpoint was separately excluded by Deng (2026), which we credit. We also show that square-root-scale saturation for a fixed transverse profile requires an actual undamped open interval and a bounded longitudinal spectral offset asymptotic to a Dirichlet eigenvalue of such an interval. In particular for a profile with no undamped open interval the square-root bound improves to little-o. The elementary mechanism is propagation of a two-component free interaction vector until its first excursion, followed by a uniform bound on the measure of the small-modulus level set, even for arbitrarily rough damping.

## 1. Exact statements and connections with the CIRM problem

Use the circle T=R/(2πZ) with unnormalized Lebesgue measure dx, length L=2π. Let a∈L∞(T) be a real nonnegative measurable function, with

    M=||a||_∞>0,             m=∫_T a(x) dx>0.

For λ∈R\{0}, E∈R, define

    P_{λ,E}=−∂_x²+iλ a(x)−E,      D(P_{λ,E})=H²(T).             (1)

All estimates are on L²(T). By complex conjugation we may assume λ>0 throughout proofs at real E. Put K=max(1,√(E_+)), E_+=max(E,0).

Theorem 1. There is an absolute c>0 such that for every such damping profile, every λ≥1, every E≥−1 and every u∈H²(T) one has

    ||P_{λ,E}u||₂ ≥ c min { K, K^(3/2)/√(λ M),
                          λ m³/M² } ||u||₂.                   (2)

For E<−1 the elementary bound ||P_{λ,E}u||₂≥|E| ||u||₂ holds. In particular each operator is invertible and globally

    sup_{E∈R} ||P_{λ,E}^(-1)|| ≤ C max {1,√(λ M),
                                         M²/(λ m³)}.           (3)

Thus for a fixed profile, ||P_{λ,E}^(-1)||=O_a(√|λ|) uniformly in all real E as |λ|→∞. The constants and the threshold may also be chosen uniformly over any set of nonzero profiles with M bounded above and m bounded below by a positive number, regardless of how the profiles vary with λ.

Theorem 2. Let a be fixed. Suppose λ_j→+∞, E_j real and u_j∈H²(T) satisfy

    ||u_j||₂=1,        ||P_{λ_j,E_j}u_j||₂=O(λ_j^(−1/2)).        (4)

Then (E_j) is bounded. After passing to a subsequence, E_j→E_0 and u_j→u_0 uniformly on T, strongly in L² and weakly in H¹, where ||u_0||₂=1 and a |u_0|²=0 almost everywhere. Define the open undamped set

    U = union of all open intervals I⊂T with a=0 a.e. on I.

Then U is nonempty, u_0 vanishes on T\U, and on each component interval I of U, u_0 is a solution of

    −u_0''=E_0 u_0,       u_0|_{∂I}=0.

At least one such component has a nonzero solution. In particular there exists a component I with length L_I>0 and some integer n≥1 such that

    E_0=(nπ/L_I)².                                              (5)

Consequently if U is empty, then

    sup_{E∈R} ||P_{λ,E}^(-1)|| = o(√|λ|).                         (6)

More generally, on every compact real set of offsets disjoint from the set of all numbers (5), the bound is little-o on that compact set. No sufficiency of (5) for saturation is claimed; the rate may improve for gradual damping near gap endpoints. No universal power improvement beyond little-o is asserted in the no-gap case.

Corollary 3. Let Y be a compact Riemannian manifold (or compact transverse factor with self-adjoint nonnegative Laplacian and compact resolvent), and X=T×Y with the product metric. Let a(x) be as above, independent of y. Then

    ||(−Δ_X+iλa(x)−λ²)^(-1)||_{L²(X)→L²(X)}
                      ≤ C_a |λ|^(1/2),      |λ|≫1.              (7)

If U is empty, the right side improves to o(|λ|^{1/2}). In the standard damped-wave energy-space framework on a connected compact product, after removal of the static constant-displacement equilibrium, the usual stationary-resolvent/semigroup comparison implies

    E(u,t)^{1/2} ≤ C_a ⟨t⟩^(−2/3)
                    (||u(0)||_{H²}+||∂_t u(0)||_{H¹})          (8)

for wave solutions with transverse damping. The energy is E(u,t)=(1/2)∫(|∂_tu|²+|∇u|²). This is the universal upper rate across all profiles in this transverse class, and it is sharp as a class because the characteristic interval examples of Anantharaman–Léautaud/Nonnenmacher and Stahn achieve the square-root stationary-resolvent order. We import their sharp lower result rather than re-derive it.

Kleinhenz's [K24] 2024 CIRM open problem asks for a fixed nonzero bounded nonnegative damping W on the flat two-torus with quasimodes of residual O(1/|λ|), which would make the general Schrödinger-observability energy decay exponent 1/2 sharp. His hints expressly suggest invariant damping as an avenue. Theorem 1 excludes this entire invariant class with the stronger O(√|λ|) bound, and gives precise necessary conditions for saturation of the faster transverse exponent. Deng [D26] already precludes the proposed O(1/|λ|) quasimodes on the full standard flat two-torus through a little-o(|λ|) bound, so we do not claim the first negative resolution of the original general endpoint question. The new scope here is the stronger square-root bound uniform over arbitrary bounded transverse profiles, with spectral saturation necessity. We do not claim its extension to arbitrary two-coordinate-dependent damping, nor a solution of the distinct 2026 disk-shaped damping question of Kleinhenz [K26].

## 2. Preparatory identities and free interaction vectors

We prove the quantitative estimate using only one-dimensional ODEs, positivity of the damping and elementary level-set geometry.

By homogeneity it is enough to assume ||u||₂=1. Let

    f=P_{λ,E}u,        F=||f||₂,
    D=λ∫ a |u|².

Taking the imaginary and real parts of the periodic inner-product identity with u gives

    0≤D≤F,             ||u'||₂²=E+Re〈f,u〉.                    (9)

In the case E<−1, the real part gives F≥|E| immediately, so assume E≥−1. Write

    K=max(1,√(E_+)),      Y(x)=(u(x),u'(x)/K)∈C².

By the second identity in (9), if F≤K then

    1≤∫_T |Y(x)|² dx
      =1+||u'||₂²/K² ≤ 1+E_+/K²+F/K² ≤3.                       (10)

This temporary upper restriction on F will always follow from the assumed small-residual threshold in the stopping argument. The periodic functions u and u' are continuous by one-dimensional Sobolev embedding of H², with u' absolutely continuous on lifted intervals. We may therefore choose a point x0 where |Y(x0)|² equals its spatial average: the continuous function has a minimum no greater and a maximum no smaller than its average, and the circle is connected. In particular

    L^(−1/2) ≤ |Y(x0)| ≤ (3/L)^(1/2).                           (11)

Shift the coordinate origin to x0, lift the circle to the interval [0,L], and use a, f and u periodically there. The shifted profile has the same M and m as before.

Define the real free-system matrix

    B_E = [ 0       K ; −E/K  0 ],
    S_E(x)=exp(x B_E),      Z(x)=S_E(−x)Y(x).

The exact differential equation (1), interpreted almost everywhere using u∈H², is

    Y'(x)=B_E Y(x)+(0,(iλa(x)u(x)−f(x))/K),
    Z'(x)=S_E(−x)(0,(iλa(x)u(x)−f(x))/K).                      (12)

For E≥1, K=√E and B_E generates a real Euclidean rotation (unitary also on C²). For −1≤E≤1, K=1 and the matrix norm is at most one, so the free propagator and its inverse have norm at most exp(L) for x∈[0,L]. In both regimes there is an absolute C_0≥1 such that, for x,y∈[0,L],

    ||S_E(±x)||≤C_0,
    ||S_E(x)−S_E(y)||≤C_0 K |x−y|.                              (13)

The latter follows by integrating S_E'(x)=B_E S_E(x), since ||B_E||≤K on these regimes. Equation (12) holds for the absolutely continuous Z. Its initial value is Z(0)=Y(0)=Y(x0), denoted Z_0.

## 3. A uniform first-excursion level-set estimate

Fix positive absolute δ small enough and suppose on an initial interval [0,T]⊂[0,L] that

    |Z(x)−Z_0|≤δ          (0≤x≤T).                              (14)

We prove that, on this interval, the measure of a small-modulus sublevel of u is uniformly of order its level, not merely a bound deduced from a global Sobolev constant.

Choose δ≤(1/2)L^(−1/2). From (11),(13),(14),

    |Y(x)|=|S_E(x)Z(x)| ≥ C_0^(−1)(|Z_0|−δ)
                           ≥ a_0:=1/(2C_0√L)>0.               (15)

Also ||Y(x)|| is uniformly bounded above. On any two points x,y in [0,T],

    |Y(x)−Y(y)|
       ≤ |[S_E(x)−S_E(y)]Z_0|
           +|S_E(x)(Z(x)−Z_0)|+|S_E(y)(Z(y)−Z_0)|
       ≤ C_0 K |x−y| √(3/L)+2C_0 δ.                            (16)

Further decrease δ, and fix an absolute η>0 small, so that the right side of (16) is at most a_0/4 whenever |x−y|≤η/K. The choices depend only on C_0,L, not on λ,E or the damping.

Lemma 4. Under (14), for every 0<ε≤a_0/2,

    meas{x∈[0,T] : |u(x)|≤ε} ≤ C_1 ε                           (17)

with absolute C_1. This includes all complex-valued u.

Proof. Partition [0,T] into at most 1+LK/η intervals of length at most η/K. If a partition interval contains no sublevel point its contribution is zero. Otherwise choose one such point p. By (15) and |u(p)|≤ε≤a_0/2, the normalized derivative has modulus

    |u'(p)|/K ≥ a_0/2.

Select a unimodular complex number ζ such that ζ u'(p)/K is real positive. Equation (16) and the chosen interval length imply, throughout that interval,

    Re[ζ u'(x)/K] ≥ a_0/4.

Thus the real function x↦Re(ζ u(x)) is strictly increasing there with derivative at least K a_0/4. Whenever |u(x)|≤ε this real value belongs to [−ε,ε]. The set of such points therefore has length at most 8ε/(K a_0), by integrating the derivative inequality between any two level-set points. Summing over the at most 1+LK/η intervals, and using K≥1, proves (17). The projection argument is why the estimate applies unchanged to complex-valued quasimodes, which may have no real zeros. ∎

In particular for every measurable 0≤a≤M and any level 0<ε≤a_0/2, on this interval

    ∫_0^T a(x)|u(x)| dx
       ≤ M ε meas{|u|≤ε} + ε^(−1) ∫_0^T a(x)|u(x)|² dx
       ≤ C_1 M ε² + D/(λε).                                   (18)

No lower bound on the damping in any cell is required. The same estimate holds on a first-exit interval including its endpoint by continuity.

## 4. Closing the first-excursion argument and the uniform bound

Let η_0>0 be a small absolute number with η_0≤min(1,a_0/2), to be chosen below. Define the damping-dependent level

    ε_s=η_0 min(1,√(K/(λ M))).                                  (19)

Since M>0 this is positive. It satisfies

    λ M ε_s²/K ≤ η_0².                                         (20)

Choose a further small absolute γ>0, with γ≤1. We show that if

    F≤γ K ε_s,                                                  (21)

then the excursion bound (14) holds on the entire interval [0,L]. Note first that (21) implies F≤K, as used in (10), so all normalizations are justified.

Assume for contradiction that there is a first time T∈(0,L] at which |Z(T)−Z_0|=δ. Such a time exists by continuity if the desired estimate fails, and on its full preceding interval (14) holds. Integrate (12) and apply (13), (18), and Cauchy–Schwarz for f:

    δ ≤ (C_0/K) [λ ∫_0^T a|u| + ∫_0^T |f|]
      ≤ C_0 [C_1 λ M ε_s²/K + D/(K ε_s) + √L F/K]
      ≤ C_0 [C_1 η_0² + γ + √L γ η_0].                         (22)

Here the last inequality uses (9),(20),(21), and ε_s≤η_0. Choose η_0 sufficiently small that C_0 C_1 η_0²≤δ/4, and then γ sufficiently small that C_0 γ(1+√L η_0)≤δ/4. These are absolute constants and the right side is at most δ/2, a contradiction. Thus no excursion occurs, and (14) and Lemma 4 hold along the full circle.

We now use the total damping mass, rather than local thickness. Choose a fixed (profile-dependent) observation level

    ε_obs=min(a_0/2, m/(2 M C_1)).

It is positive and proportional to m/M up to absolute constants, because m/M≤L. On the full circle the small-modulus set has damping mass at most M C_1 ε_obs≤m/2 by (17). On its complement |u|>ε_obs. Hence

    ∫_T a|u|² ≥ (m/2) ε_obs² ≥ c_2 m³/M².                      (23)

The last inequality is uniform: ε_obs≥min(a_0/(2L),1/(2C_1)) m/M. Combining (23) with (9) gives

    F≥D≥c_2 λ m³/M²

whenever (21) holds. If (21) fails, then F>γ K ε_s. In both cases

    F≥ min(γ η_0, c_2) min{ K min(1,√(K/(λ M))),
                             λ m³/M² },

which is exactly (2). In deriving it we never assumed a fixed damping profile or local boundary structure. Only its essential supremum and its positive total mass enter the bound.

The first expression in the minimum is the lesser of K and K^(3/2)/√(λ M). For K≥1 both are minimized at K=1; the coercive E<−1 case is consistent with the resulting bound since 1 is one term of the minimum. Thus the a priori estimate (3) follows.

Finally P_{λ,E}:H²(T)→L²(T) is Fredholm of index zero: relative to the isomorphism −∂_x²+1 it is the identity plus bounded multiplication followed by a compact resolvent, since the circle Sobolev embedding H²→L² is compact. The strictly positive min-modulus bound just proved gives injectivity. Fredholm index zero yields surjectivity and the stated inverse norm. This proves Theorem 1 for λ≥1; conjugation gives the corresponding negative λ estimate.

## 5. Exact necessary geometry and quantization of square-root saturation

Suppose the normalized sequence (4) is given with fixed a,m,M. We first show the spectral offsets E_j stay bounded. If E_j<−1 along an infinite subsequence, the coercive real-part bound implies F_j≥1 there, contradicting (4). If K_j=max(1,√((E_j)_+))→∞ along any subsequence, (2) implies

    √λ_j F_j ≥ c min{ √λ_j K_j,
                     K_j^(3/2)/√M,
                     λ_j^(3/2) m³/M² } →∞,

again contradicting (4). Therefore E_j is bounded. Choose a convergent subsequence E_j→E_0. Equation (9) gives uniform H¹ bounds on u_j, because ||u_j||₂=1 and E_j,F_j bounded. In one dimension H¹(T) embeds compactly into C(T): representatives obey the uniform Hölder estimate |u(x)−u(y)|≤||u'||₂ |x−y|^(1/2) along a short arc, and the H¹ bound controls the uniform norm. Arzelà–Ascoli and weak compactness thus give, after extracting another subsequence,

    u_j→u_0 uniformly and strongly in L², weakly in H¹.

The limit has ||u_0||₂=1. The imaginary-part bound in (9) gives ∫ a |u_j|²≤F_j/λ_j=O(λ_j^−3/2)→0. Uniform convergence and bounded a yield ∫ a |u_0|²=0, and nonnegativity implies a |u_0|²=0 almost everywhere.

At any point where u_0 is nonzero, continuity yields a small open arc on which its magnitude is bounded below by a positive constant, so a vanishes almost everywhere on that arc. By definition this point belongs to U, or equivalently u_0 vanishes on T\U. Also U is not the whole circle: if it were, a countable subcover of zero-damping intervals would imply a=0 almost everywhere on T, contradicting m>0. Since u_0 nonzero, U is nonempty. Its connected components are proper open arcs with endpoints in T\U.

On any component I the restriction of the differential equation for u_j is exactly

    −u_j''−E_j u_j=f_j

in the sense of distributions on I, because a=0 almost everywhere there. Pass to the limit against compact smooth tests in I using strong L² convergence, E_j→E_0, and f_j→0 in L². The limit solves −u_0''−E_0 u_0=0 on I. Distributional solutions of this constant-coefficient equation are smooth on I (for example directly integrate u_0''=−E_0 u_0 and bootstrap continuity), and u_0 has zero values at the two endpoints by its continuous representative on T and vanishing on T\U. It follows that the restriction is either identically zero or a Dirichlet eigenfunction with E_0=(nπ/L_I)² for some n≥1. At least one interval has a nonzero restriction since ||u_0||₂=1. This proves (5) and all compactness/saturation claims.

To deduce (6), suppose instead that the stated supremum divided by √λ does not tend to zero. Then there are λ_j→∞ and E_j∈R with ||P_{λ_j,E_j}^(-1)||≥ε √λ_j for some ε>0, after decreasing ε if necessary to approximate the supremum. By the definition of operator norm, one can choose unit vectors in the operator domain with residual norms ≤2 ε^(-1) λ_j^(-1/2): take near-norm-maximizing unit data for the inverse and normalize the output. This is precisely a sequence (4), so U must be nonempty. Contradiction if U is empty. The same argument with offsets in a compact set disjoint from all (5) contradicts that set's closedness. Thus the stated uniform little-o conclusions follow. The proof does not assume a priori existence of exact eigenmodes at real λ or any semiclassical normal form.

Some remarks on the offset set: there can be countably many undamped components, but their lengths have finite sum L. Their positive Dirichlet levels have no accumulation in any bounded real interval, because a contributing interval for E≤R must have length at least π/√R and only finitely many such disjoint intervals fit in the circle; each has finitely many such levels. Thus the candidate offset set in (5) is locally finite. We do not assert that every gap actually attains the limiting rate of (3), only that no other spectral offset can attain it.

## 6. Transverse product damped waves

Let Y be as in Corollary 3, with eigenvalues ν_j≥0 and orthonormal eigenbasis e_j for its nonnegative Laplacian. On X=T×Y expand a function in these eigenvectors. Since multiplication by a(x) is independent of y, the stationary product operator

    −Δ_X+iλa(x)−λ²

is exactly the orthogonal direct sum of the circle pencil P_{λ,E_j}, with real offsets E_j=λ²−ν_j. For smooth functions this holds by spectral separation, and extends to the natural product H² domain by the spectral characterization of the selfadjoint product Laplacian. Equivalently, apply (3) to every scalar coefficient of a function in this domain and sum the squared inequalities. The uniform min-modulus bound follows for all such functions. The product stationary operator is Fredholm of index zero for λ fixed on a compact smooth transverse product (bounded potential relative to the compact Laplacian resolvent), as in the circle case. Hence injectivity yields invertibility and the same norm bound. The direct-sum formula then gives (7) and the little-o claim, since (6) is uniform in E. The argument applies also with standard self-adjoint transverse Dirichlet/Neumann boundary conditions for compact factors admitting this spectral separation.

The standard damped-wave transformation of high-frequency stationary resolvent to the energy-space first-order generator satisfies the criterion stated in [K24, Theorem 0.2], citing [AL14, Proposition 2.4] and [BT10]. In this convention a bound O(|λ|^γ) for the stationary L² inverse implies an energy square-root bound O(t^(-1/(1+γ))) with the stated smoother initial-data norm, provided the imaginary axis has no nontrivial spectral obstruction. For γ=1/2 it gives exponent 2/3. For completeness there are no nonzero imaginary generator eigenvalues here: a nonzero-real-frequency stationary homogeneous equation separates and its scalar modes have zero damping weighted norm, hence solve the free constant coefficient ODE everywhere and vanish on the positive-measure damping set. A nonzero analytic scalar ODE solution cannot vanish on a positive-measure set. Alternatively the first-order imaginary-axis condition follows by the usual energy dissipation and this separated stationary injectivity, together with compact resolvent. At zero the static constant displacement on a connected product is the standard equilibrium to be removed in the energy quotient, and nontrivial constant velocities are damped because m>0. Thus the usual semigroup result gives (8). On disconnected transverse factors one can take the corresponding finite componentwise constant equilibrium space. No claim about a different choice of constant-displacement norm is implicit.

For a characteristic transverse interval on the flat two-torus, [AL14, Appendix B] and Stahn [S17] give sharp energy square-root t^(-2/3) decay, equivalently resonant stationary growth of order √|λ|. This is precisely a member of the measurable class treated here. Thus the uniform exponent 1/2 in (7) (and consequently the rate 2/3 in (8)) cannot be improved for the full transverse class. Our proof provides the universal upper bound, and these classical exact strip examples supply a matching member of the class. We do not claim that the exact strip constant or its detailed resonance curve is new.

## 7. Prior scope, citations and verification

[K24] P. Kleinhenz, *Quasimodes for the Stationary Damped Wave Operator: Sharp Decay from Schrödinger Observability*, 2024 CIRM meeting, actual primary open problem and hints, https://nsa.fjfi.cvut.cz/problems/06_CIRM_2024/2024-01/2024-01_CIRM_Kleinhenz.pdf . Question 1 asks for nonzero bounded nonnegative damping with residual O(|λ|^−1) on the flat torus, and hints explicitly suggest y-invariant damping. Theorem 0.2 states the stationary-resolvent/energy-decay equivalence cited above; the characteristic-strip sharp rate is recalled there.

[K26] P. Kleinhenz, *Geometry of rough damping*, 2026 CIRM meeting, https://nsa.fjfi.cvut.cz/problems/07_CIRM_2026/2026-01/2026-01_CIRM_Kleinhenz.pdf . The separate disk damping open question anticipates exponent 2/5; we do not assert any resolution of that non-transverse problem.

[D26] Z. Deng, *Endpoint Exclusion for Bounded Damping on the Standard Flat Two-Torus*, arXiv:2611.26631, November 2026, https://arxiv.org/abs/2611.26631 . The actual preprint proves little-o(|λ|) stationary resolvent for every fixed nonzero bounded nonnegative profile on the standard flat two-torus, addressing the original endpoint question with an entirely different Fourier/nonconcentration/weak-limit method. We fully credit this stronger geometric scope in the original endpoint scale and do not claim first endpoint exclusion. Our quantitative result improves the exponent for the restricted but arbitrary rough transverse class, also uniform over profiles with prescribed total and essential-supremum bounds.

[AL14] N. Anantharaman and M. Léautaud, *Sharp polynomial decay rates for the damped wave equation on the torus*, Anal. PDE 7(1), 159–214 (2014), appendix by S. Nonnenmacher. Proposition 2.4 and Theorem 2.3 give stationary-generator comparison and observability decay, Appendix B gives the strip lower result.

[BT10] A. Borichev and Y. Tomilov, *Optimal polynomial decay of functions and operator semigroups*, Math. Ann. 347(2), 455–478 (2010). Semigroup characterization used in [AL14,K24].

[S17] R. Stahn, *Optimal decay rate for the wave equation on a square with constant damping on a strip*, Z. Angew. Math. Phys. 68, 36 (2017). Classical matching strip bound.

[DK20] K. Datchev and P. Kleinhenz, *Sharp polynomial decay rates for the damped wave equation with Hölder-like damping*, Proc. Amer. Math. Soc. 148(8), 3417–3425 (2020). Earlier structured transverse profiles.

[KW26] P. Kleinhenz and R. P. T. Wang, *Sharp Polynomial Decay for Polynomially Singular Damping on the Torus*, Ann. PDE 12(1), 6 (2026), DOI 10.1007/s40818-025-00230-2, arXiv:2210.15697. Includes polynomially controlled transverse profiles, with sharp rates depending on comparison to boundary vanishing/singular powers, and general normally L^p damping statements. The result here imposes no profile power comparability, local regularity or finite set of damping boundary points, and stays within bounded damping.

[CM26] H. Shin, *Critical local mass for rough damped waves: endpoint gaps, resolvent gauges, and pseudospectral transients*, arXiv:2606.15218, actual primary https://arxiv.org/html/2606.15218v1 . Exact prior transverse local-mass thickness characterization and critical slowly varying gauges, including high longitudinal spectral-offset bound s/μ (Proposition 4.7). These are distinct mechanisms and scales; our uniform profile bound does not require positive local-mass infima at any small radius and also applies with genuine gaps. The revised July 2026 v2 is titled *From rough local mass to logarithmic spectral ladders for damped waves*, https://arxiv.org/abs/2606.15218.

Three independent cold mathematical reconstructions accepted the complete proof (research director, prior-art reviewer, discovery reviewer). Fresh broad WRS (14,045) and AIRR (5,387) normalized title/abstract searches and focused current searches found no matching arbitrary measurable transverse square-root bound or necessary gap quantization claim. Exact AL14 Proposition 2.4 and its Theorem 4.1 stationary/generator comparison were verified directly at https://arxiv.org/html/1210.6879; the bounded-profile mean-zero energy formulation is equivalent to their quotient of the static kernel. We do not claim novelty for the exact strip model already solved or for general endpoint exclusion proved by [D26]. No two-dimensional non-transverse square-root bound is asserted.
