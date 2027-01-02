# Sharp class-dependent resolvent powers for arbitrary integrable transverse damping, with fixed-profile endpoint exclusion

2 January 2027 — proof manuscript.

## Abstract

Let a be any nonzero nonnegative L^p function on the circle, 1≤p<∞, and put α=p/(2p−1). For p>1 we prove a uniform O(λ^α) stationary resolvent bound for the circle pencil −∂²+iλa−E, simultaneously for every real E and every damping profile with prescribed upper L^p norm and lower positive total mass. For every fixed profile, including p=1, the stronger o(λ^α) estimate holds. No assumptions on the number, location or regularity of damping singularities or gaps are made. On any compact transverse product this yields wave energy-square-root decay t^{−(2p−1)/(3p−1)} on the natural generator graph domain, with a full energy-space realization even for L¹ damping. Known polynomially singular strip examples show that the universal power for p>1 cannot be lowered (and likewise for p=1 in the fixed-profile exponents). The proof extends the first-excursion argument for bounded transverse damping: Hölder's inequality converts its uniform linear small-modulus level-set estimate to the claimed power, and absolute continuity of the L^p integral gives the strict fixed-profile endpoint. We credit the existing structured polynomial singular-damping estimates and do not claim a general non-transverse bound.

## 1. Statements

Let T be the circle with length L=2π and Lebesgue measure, let a∈L^p(T) be nonnegative and nonzero, and let

    m=∫_T a >0,       M_p=||a||_p,
    θ=1−1/p,          α=1/(1+θ)=p/(2p−1).

For λ≥1, E∈R let P_{λ,E} be the L² operator associated with the form on H¹(T)

    q(u,v)=∫(u' overline(v') − E u overline(v) + iλ a u overline(v)).

Equivalently its domain consists of u∈H¹(T) for which the distribution −u''−Eu+iλau belongs to L²(T). All the operators in this article refer to this realization.

Theorem 1. Write K=max(1,√E_+) and let C_1,a_0>0 be the absolute constants of Lemma 4 of the bounded companion [B27], recalled below. For 1<p<∞ define

    e_obs = min{a_0/2, (m/(2 M_p C_1^θ))^(1/θ)}.

There is c_p>0, independent of the damping, λ and E, such that whenever E≥−1,

    ||P_{λ,E}u||₂ ≥ c_p min{K, K^{1+α}/(λM_p)^α,
                                      λ m e_obs²} ||u||₂.       (1)

For E<−1 the lower bound |E| ||u||₂ holds. Each P_{λ,E} is invertible, and uniformly over real E,

    ||P_{λ,E}^{−1}|| ≤ C_p max{1,(λ M_p)^α,
                                            1/(λ m e_obs²)}.   (2)

Thus its upper power α is uniform for M_p bounded above and m bounded below. For p=1, the same statements hold with θ=0, α=1 and any e_obs∈(0,a_0/2] such that

    sup_{|S|≤C_1 e_obs} ∫_S a ≤ m/2.                            (3)

Such an e_obs exists for each fixed profile, but is not asserted uniform in terms of mass alone.

Theorem 2. For every fixed a∈L^p(T), 1≤p<∞,

    sup_{E∈R} ||P_{λ,E}^{−1}|| = o(λ^α)          (λ→∞).         (4)

Corollary 3. If X=T×Y is a connected compact smooth Riemannian product (possibly with standard selfadjoint transverse Neumann or Dirichlet boundary conditions, with minor modification of constant quotient in the Dirichlet case), the natural stationary operator P_X(λ)=−Δ_X−λ²+iλ a(x) is invertible for real λ≠0 and

    ||P_X(λ)^{−1}||_{L²→L²}=o(|λ|^α)             (|λ|→∞).      (5)

The wave equation u_tt−Δ_Xu+a(x)u_t=0 generates a contraction semigroup on the natural energy space, quotienting out static constant displacements. It has no imaginary-axis spectrum there. For graph-domain initial data its energy square root obeys

    E(u,t)^(1/2) ≤ C_a ⟨t⟩^{−1/(1+α)}
                                  ||([u(0)],u_t(0))||_{D(A)},  (6)

where D(A), including its natural graph norm, is defined in §4. In particular the power is (2p−1)/(3p−1). The regularity of graph data is not carelessly identified with H²×H¹ for unbounded damping.

The exponent α in (2) cannot uniformly be replaced by any strictly smaller exponent on all L^p profiles, even if constants are allowed to depend on the profile. This class sharpness is understood as a supremal power: by (4) no individual finite-p profile actually saturates the endpoint with a positive asymptotic constant. Its precise connection with known polynomially singular examples is in §5.

## 2. Operator domain and quantitative first-excursion proof

For any λ,E the form is closed and sectorial up to a real shift, since its real part after the shift is the H¹ squared norm, and

    ∫ a|u v| ≤ m ||u||_∞ ||v||_∞ ≤ C m ||u||_{H¹}||v||_{H¹}.

Its associated operator has exactly the domain above by the weak characterization. We can also reason entirely via the bounded form map H¹→H⁻¹. Multiplication by a defines a compact map between these spaces, because H¹ embeds compactly into C(T) and multiplication satisfies the displayed bound. The weak P map is therefore Fredholm of index zero as a compact perturbation of −∂²+1. Its kernel lies in the L² operator domain, so its injectivity will prove its surjectivity H¹→H⁻¹ and in particular the L² inverse.

If u is in the L² operator domain and f=P u, then u∈C(T), and

    u''= iλau−Eu−f ∈ L^1(T).

The distribution condition implies that u′ admits an absolutely continuous representative: integrate this L¹ derivative over the circle in local coordinates, compare in distributions with u′, and the difference from the primitive has zero distributional derivative and is constant. Thus u and u′ have the continuity and equation required for the first-excursion argument. When p>1 this even gives u∈W^{2,min(p,2)}, but the L¹ conclusion suffices.

Normalize ||u||₂=1. Set F=||f||₂, D=λ∫ a |u|². The weak form identities are

    0≤D≤F,       ||u′||₂²= E + Re⟨f,u⟩.                       (7)

E<−1 is coercive by the real identity. For E≥−1 and F≤K, set Y=(u,u′/K). Its squared L² norm is between 1 and 3. Choose a base point where its squared pointwise norm equals its spatial mean, translate the circle, and let

    B_E = [0, K; −E/K,0],   S_E(x)=exp(x B_E),
    Z(x)=S_E(−x) Y(x).

The exact AC interaction equation and free bounds are

    Z′(x)=S_E(−x)(0,(iλa(x)u(x)−f(x))/K),
    ||S_E(±x)||≤C_0,   
    ||S_E(x)−S_E(y)||≤C_0 K |x−y|          (x,y∈[0,L]).         (8)

For E≥1 the free matrix is skew symmetric and these follow by rotations; otherwise K=1, ||B_E||≤1. Fix a small absolute δ>0. On any initial interval where |Z−Z(0)|≤δ the proof in [B27, §3] applies without any change of regularity. We reproduce its elementary conclusion. The state |Y| is at least a_0>0 and, in every cell of length η/K for a sufficiently small absolute η, its variation is at most a_0/4. If a cell contains a point p where |u(p)|≤ε≤a_0/2, then |u′(p)|/K≥a_0/2. Choose a unimodular ζ making ζu′(p) positive real. Throughout the cell Re(ζu′)≥Ka_0/4. The real part of ζu traverses [−ε,ε] with speed at least Ka_0/4. Its small-modulus set thus has length at most 8ε/(Ka_0). Summing O(K) cells proves

    |{x∈[0,T]: |u(x)|≤ε}| ≤ C_1 ε

on every interval [0,T] prior to or including the first excursion. All constants depend only on the fixed circle length.

For 1≤p<∞, with θ=1−1/p, Hölder and (7) now imply the new estimate

    ∫_0^T a |u| ≤ M_p C_1^θ ε^{1+θ} + D/(λε).                 (9)

For p=1 use the trivial bound M_1 on the small-set damping integral; interpret C_1^0=1. Define

    ε_s = η_0 min{1, (K/(λ M_p))^α},

with small η_0≤min(1,a_0/2). Since α(1+θ)=1,

    λ M_p ε_s^{1+θ}/K ≤ η_0^{1+θ}.

Suppose F≤γ K ε_s with small γ≤1; this implies F≤K. If the first time with |Z(T)−Z(0)|=δ exists, integrate (8) and apply (9):

    δ ≤ C_0 [C_1^θ η_0^{1+θ} + γ + √L γ η_0].                (10)

Choose η_0 and then γ so that the right side is less than δ/2. These constants can be chosen uniformly over θ∈[0,1] (though uniformity is not needed). Contradiction. Thus the small-level estimate holds on the full circle.

For p>1, the damping mass of its e_obs-small set is at most M_p(C_1 e_obs)^θ≤m/2. For p=1 the same is true by (3). Hence

    D ≥ λ (m/2) e_obs².                                       (11)

If the first-excursion threshold premise fails, F>γ K ε_s instead. Equations (7), (10), (11) prove (1), including its stated p=1 variant, with absolute factors allowed to depend on p. Minimize the two increasing functions of K≥1 at K=1, and combine coercivity for E<−1. The bound proves kernel triviality and Fredholm surjectivity; then (2) follows by the definition of the inverse. Conjugate for negative λ.

## 3. Absolute continuity excludes all endpoint saturation at finite p

Fix a∈L^p(T), p finite. Define its uniform integral modulus

    ω_p(h)=sup{||a 1_S||_p : S measurable, |S|≤ h}.

Then ω_p(h)→0 as h↓0 by absolute continuity of the integral of a^p (for p=1 the integral of a). Suppose to the contrary that there are λ_j→∞, E_j∈R, normalized u_j in the corresponding domains, and residuals F_j≤C λ_j^{−α}. The negative energy case E_j<−1 is excluded eventually by coercivity. Bound (1) and fixed m,M_p,e_obs show K_j are bounded: if a subsequence tended to infinity, multiplication of that bound by λ_j^α would make all three terms in the minimum tend to infinity, whereas λ_j^α F_j≤C. 

We start the same interaction vector on each normalized u_j as before. Let A>0 be a fixed constant, to be chosen large, and take ε_j=A λ_j^{−α}. For large j this is at most a_0/2. Prior to the first exit the improved estimate is

    ∫ a |u_j| ≤ C_1^θ ω_p(C_1 ε_j) ε_j^{1+θ}
                           + D_j/(λ_j ε_j).

Integrating (8) now gives, at any first exit,

    δ ≤ C_0 [ C_1^θ A^{1+θ} ω_p(C_1 ε_j)/K_j
                    + C/(K_j A) + √L F_j/K_j ].

Choose A sufficiently large that the middle term times C_0 is ≤δ/4. For this fixed A the first and last terms tend to zero, since K_j≥1 and α(1+θ)=1. Eventually the displayed inequality contradicts δ. Thus the same full-circle level-set estimate holds for these u_j, with the same observation mass (11). But (11) and D_j≤F_j contradict F_j→0 and λ_j→∞, because e_obs,m are fixed positive. The original normalized sequence is impossible.

If the left side of (4) did not divided by λ^α tend to zero, a sequence of near-maximizing unit data for inverses P_{λ_j,E_j}^{−1}, normalized at their output, would produce precisely the sequence just excluded. This proves the uniform-in-E little-o result. The argument includes p=1 and does not assume an open interval on which a is bounded below, or even the existence of any gap or interior damping region.

## 4. Compact transverse factors and the full wave generator for L¹ damping

We give the form and generator details directly because the damping need not be a bounded operator on L². We credit the earlier normally L^p construction and stationary/generator comparison in [KW26, §2], including the same cancellation and Sobolev bound mechanism of their Lemma 2.13; our elementary form realization explicitly applies to arbitrary transverse L¹ profiles. It suffices to work on a connected compact product without boundary; for transverse Neumann boundary conditions the identical gradient form proof applies, and for transverse Dirichlet conditions Poincaré holds on the form subspace without removing constants.

Write H=L²(X), V=H¹(X), and let ℋ be the energy Hilbert space (V/constants)×H with norm squared ||∇u||²+||v||². The product Sobolev inequality

    sup_x ||u(x,·)||_{L²(Y)} ≤ C ||u||_V

follows from the Hilbert-valued H¹(T;L²(Y)) bound. Therefore

    ||√a u||²_H ≤ C m ||u||²_V.

Moreover √a:V→H is compact: truncate a at a large bound R, use Rellich for the bounded multiplication factor, and estimate the operator norm of √a−√(min(a,R)) by the integral of a on {a>R} using this inequality. Consequently the form damping B:V→V′, defined by ⟨Bu,v⟩=⟨√a u,√a v⟩_H, is bounded and compact. Here V′ is the dual with H pivot. Define P_X(λ):V→V′ by

    ⟨P_X(λ)u,v⟩=⟨∇u,∇v⟩−λ²⟨u,v⟩+iλ⟨Bu,v⟩.

It is Fredholm of index zero by the compactness above and compact embedding V→H. For each transverse Laplacian eigenfunction e_j with eigenvalue ν_j, its scalar coordinate u_j(x) belongs to H¹(T). The coordinate of P_X(λ)u for an L² right side f is the distribution P_{λ,λ²−ν_j}u_j=f_j. Thus each u_j lies in the scalar domain. The same statement applies in particular to homogeneous data. Scalar injectivity for λ≥1 from Theorem1, and for 0<|λ|<1 by (7) (then zero damping norm forces the free equation; its nonzero solutions cannot vanish on a positive-measure set), proves product injectivity for all λ≠0. Fredholm gives V′ surjectivity. Summing the scalar inequalities for data f∈H using Parseval proves (5) and the uniform analog of (2).

Let

    D(A) = {([u],v): u∈V, v∈V, Δu−Bv∈H in distributions},
    A([u],v) = ([v], Δu−Bv).

This is unambiguous on classes modulo constants. Its real energy pairing with ([u],v) on its domain is −||√a v||², by the weak gradient identity, so it is dissipative. To solve (I−A)([u],v)=([f],g), choose representative f∈V with mean zero, take u=v+f, and solve

    (−Δ+I+B)v = g + Δf

in V′ by the coercive Lax-Milgram form. Then Δu−Bv=v−g belongs to H, so the solution is indeed in D(A). This proves range I−A is onto. The domain is dense: if y is orthogonal to D(A), solve (I−A)x=y with x in D(A); taking its energy pairing with x gives ||x||²≤Re⟨y,x⟩=0, so x=y=0. Dissipativity and surjectivity imply maximal dissipativity and hence a contraction semigroup by Lumer-Phillips.

At frequency λ≠0 solve (iλ−A)([u],v)=([f],g) using the representative f with mean zero and

    w=P_X(λ)^(-1)(g + Δf/(iλ)),   u=f/(iλ)+w,   v=iλ w.     (12)

The first component is immediate; substitution in the second uses exact cancellation of both damping and λ² contributions of the first component datum. The result belongs to D(A) because the second equation gives Δu−Bv=iλv−g∈H. Conversely every homogeneous solution allows its u representative adjusted by a constant so iλu−v=0, and then product injectivity yields v=0,[u]=0. Thus the solution is unique; at any fixed frequency the V′→V inverse is bounded and (12) gives the energy inverse.

At λ=0 the resolvent equation is −A([u],v)=([f],g). It forces v=−f+c, where the constant c is uniquely determined by ∫_X Bv = ∫_X g, since ∫_X a>0. The remaining equation −Δu=g−Bv has zero mean and has a unique mean-zero H¹ solution weakly by the Poincaré inequality. Thus −A is invertible with bounded inverse (all maps involved at this fixed profile are bounded). This proves the entire imaginary axis belongs to ρ(A), not only absence of eigenvalues.

For the rate, let R(λ)≥1 be a bound for both the L² inverse P_X(λ) and its adjoint counterpart P_X(−λ), with R(λ)=O_a(|λ|^α) as |λ|→∞. The real form identity for P_X(λ)w=h∈H gives

    ||∇w||²=λ²||w||²+Re⟨h,w⟩ ≤ (λ² R²+R)||h||².

Thus ||P_X(±λ)^{-1}:H→V||≤C|λ|R. By adjoint duality the bound for P_X(λ)^{-1}:V′→H is the same: ⟨w,g⟩=⟨h,P_X(−λ)^{-1}g⟩ for all g∈H. For h∈V′ the weak energy identity and the just obtained H bound give

    ||w||_V² ≤ (1+λ²)||w||_H² + ||h||_{V′} ||w||_V
              ≤ C λ⁴ R² ||h||_{V′}² + ||h||_{V′}||w||_V.

Hence ||P_X(λ)^{-1}:V′→V||≤Cλ²R. In (12), split w=w_g+w_f with data g∈H and Δf/(iλ)∈V′ of norm ≤||∇f||/|λ|. The three inverse bounds show

    ||w||_V + |λ| ||w||_H ≤ C|λ| R (||g||+||∇f||).

This energy estimate, plus ||∇f/(iλ)||, yields ||(iλ−A)^{-1}||_{ℋ→ℋ}≤C|λ|R=O_a(|λ|^{1+α}). Borichev–Tomilov's Hilbert-space contraction theorem then gives ||e^{tA}A^{-1}||=O(t^{-1/(1+α)}), using the entire-axis invertibility already established. For x∈D(A), x=A^{-1}Ax, proving (6). This argument does not require bounded damping or a prior identification of H²×H¹ with the graph domain. It does not claim a little-o improvement of the time-decay estimate solely from (4).

## 5. Exact scope against polynomial damping examples

The earlier [KW26] establishes sharp rates for polynomially singular damping transverse to a strip; its parameter β>−1 gives a profile comparable near a positive-length undamped strip endpoint to distance^β, with sharp energy-square-root decay exponent (β+2)/(β+3) (Theorems 1 and 2). In particular their exact negative-β profile is zero for |x|≤π/2 and (|x|−π/2)^β+1 outside that interval. By the implication in §4, the sharpness rules out any stationary upper power strictly below 1/(β+2). This includes negative β (integrable singularities). For any p finite, choose β>−1/p and β<0, arbitrarily close to −1/p; the resulting strip profile belongs to L^p. Its stationary exponent 1/(2+β) tends to p/(2p−1)=α from below. Thus no strictly smaller universal stationary exponent works for all fixed profiles of that class. Its wave energy exponent similarly tends to (2p−1)/(3p−1) from above. For p=1 these examples likewise exclude a smaller universal power as β↓−1. This sharpness uses the established lower bound, not a new construction of strip resonances.

[KW26] also gives a weaker general upper estimate for normally L^p damping subject to geometric/profile hypotheses (Theorem 3 and Corollary 1.6: energy power 1/(2+1/p) for 1<p<∞, and any power strictly below 1/3 at p=1). Here the transverse assumption permits a better exponent with no normal chart, finite set of singular hypersurfaces or positivity on any open set; even an arbitrary integrable measurable transverse profile is covered. This is not an improved general non-transverse estimate.

References:

[B27] Bounded companion theorem, *Universal square-root resolvent bound for arbitrary bounded transverse damping, and exact necessary gap quantization for saturation* (2027-01-02), immutable source: https://github.com/blakestone-x/math/blob/e7da7b0e79a61a80b12fe4f4a5653bb3fdb00d25/Analysis/Kleinhenz-Deng-ArbitraryBoundedTransverseDamping-UniformSquareRootResolvent-UndampedGapSaturationQuantization-20270102/proof.md . Its Lemma 4 is reproduced in §2 for clarity.

[KW26] P. Kleinhenz and R. P. T. Wang, *Sharp Polynomial Decay for Polynomially Singular Damping on the Torus*, Ann. PDE 12(1), 6 (2026), DOI 10.1007/s40818-025-00230-2, arXiv:2210.15697, https://link.springer.com/article/10.1007/s40818-025-00230-2 . The exact sharp polynomial profile result (Theorems 1, 2), general normally L^p bound (Theorem 3, Corollary 1.6), and Sobolev stationary-generator comparison (Lemma 2.13, around equations 2.12–2.13) were directly checked at the cited publisher's full text. These antecedents are fully credited.

[K24] P. Kleinhenz, *Quasimodes for the Stationary Damped Wave Operator: Sharp Decay from Schrödinger Observability*, CIRM 2024, https://nsa.fjfi.cvut.cz/problems/06_CIRM_2024/2024-01/2024-01_CIRM_Kleinhenz.pdf . The original bounded general endpoint question and invariant suggestion motivate the companion.

[D26] Z. Deng, *Endpoint Exclusion for Bounded Damping on the Standard Flat Two-Torus*, arXiv:2611.26631, https://arxiv.org/abs/2611.26631 . The general bounded endpoint result is prior, and is not claimed here.

[Sh26] H. Shin, *Critical local mass for rough damped waves: endpoint gaps, resolvent gauges, and pseudospectral transients*, arXiv:2606.15218v1; revised title *From rough local mass to logarithmic spectral ladders for damped waves*, v2 July 2026. Bounded transverse local-mass characterization, not this arbitrary finite-p class.

[AL14] N. Anantharaman and M. Léautaud (with appendix by S. Nonnenmacher), *Sharp polynomial decay rates for the damped wave equation on the torus*, Anal. PDE 7, 159–214 (2014), https://arxiv.org/html/1210.6879 . Standard stationary-generator comparison; our unbounded-damping form proof is given above.

[BT10] A. Borichev and Y. Tomilov, *Optimal polynomial decay of functions and operator semigroups*, Math. Ann. 347, 455–478 (2010). Standard Hilbert-space contraction polynomial stability characterization.

Three independent cold mathematical reconstructions (research director, prior-art and discovery reviewers) accepted the complete proof, including the natural L¹ form domain, fixed-profile little-o and stationary-generator comparison. Fresh WRS (14,045) and AIRR (5,391) unordered title/abstract searches and current focused direct source searches found no exact arbitrary finite-p transverse uniform sharp-power or fixed-profile little-o result. The actual KW26 publisher source was independently reopened, confirming Thm 2 sharp lower strip examples, Thm 3 normally L^p bound and §2 earlier normally L^1 semigroup construction; these are credited above. This is a class-sharp transverse statement, not a claim about arbitrary multidimensional damping.