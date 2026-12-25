# Uniform starting-point and moderate-budget asymptotics for reflected Brownian boundary-local-time survival

**Independently internally reviewed mathematical companion, 25 December 2026.** This strengthens the separately frozen and internally reviewed smooth-domain fixed-budget result [1]. Its mathematics extends [1] and has passed two independent skeptical internal mathematical audits of the exact original 17,349-byte source, SHA-256 4b8d647f5ae07dc15b0638179c56127f916b4478b29a02bbfbe2d465fc38f09f. Research Director audit 2,314 bytes SHA-256 9052f7d55a2231e879d76304b180570d2956cf7c619fe1f1551c8374324fcec8; independent reviewer audit 8,303 bytes SHA-256 2ed840d51067a7a3646355c6ffbc01efdb8f67686385bb242fb4889067eca0ed. The mathematical proof is unchanged in this review-status version. He [2] already proves the original sharp interval fixed-budget laws including endpoint starts; no novelty is claimed on those. The present theorem gives an arbitrary smooth multi-component domain, uniform initial points (including boundary layers and boundary starts), and budgets simultaneously varying in a broad regime. No general pointwise first-crossing density or mixed-boundary junctions are asserted.

## 1. Setup and statement

Use exactly the notation and normalization of [1]. Let Ω be bounded, connected and C^∞, with finitely many boundary components. Γ_1,...,Γ_k are nonempty disjoint unions of entire boundary components; the remaining components are Γ_N. X_t is normally reflected Brownian motion with generator DΔ, D>0, and L_j(t) is length-valued local time on Γ_j (Robin parameter q_j corresponds to weighting exp(−q_j L_j)). For the mixed Dirichlet–Neumann operator −DΔ with zero Dirichlet trace on Γ=∪Γ_j and Neumann condition on Γ_N, write λ_0 for the first eigenvalue and φ>0 for the L²-normalized real first eigenfunction.

As in [1] define C_j=D∫_{Γ_j}(∂_νφ)²>0 and real B_ij=−D∫_{Γ_i}(∂_νv_j)(∂_νφ), where v_j is the unique smooth solution orthogonal to φ of

    (−DΔ−λ_0)v_j=−C_jφ,
    v_j|Γ_i=−1{i=j}∂_νφ, ∂_νv_j|Γ_N=0.

Fix smooth disjoint collar neighborhoods of the Γ_j. Let χ_j≥0 be smooth cutoffs supported in the j-th collar, equal to one in a smaller collar, and let π_j be the nearest boundary point map there. Extend χ_j(x)(−∂_νφ(π_j x)) by zero off that collar; denote this smooth nonnegative function by h_j(x). By Hopf, h_j is positive on Γ_j. The precise choice of collars/cutoffs is immaterial for the leading equivalent.

Let t→∞ and let ℓ_j=ℓ_j(t)>0 vary arbitrarily subject to

    min_j t ℓ_j → ∞,       max_j ℓ_j = o(t^(1/3)).             (1)

Set β_j=√(C_j tℓ_j), c_j=√(C_j/ℓ_j), q_j^0=c_j√t=β_j/ℓ_j, w_j^0=1/q_j^0. Define

    G_t(x)=φ(x)+∑_j w_j^0 h_j(x),
    Q(ℓ)=∑_{i,j} B_ij √(ℓ_i ℓ_j/(C_i C_j)).

For every fixed bounded nonnegative measurable f with ∫_Ω φ f>0, uniformly in all x∈Ω̄,

    E_x[f(X_t)1{L_j(t)≤ℓ_j, all j}]
       ~ G_t(x) [∫_Ω φ f] exp(−Q(ℓ))
          ∏_j [(2√π)^−1 β_j^−1/2]
          exp(−λ_0 t+2∑_j β_j).                            (2)

Uniformity means the supremum of the absolute difference of the ratio from one tends to zero over the initial point, for every budget sequence satisfying (1); the estimates below also show uniformity over any family with the two limits in (1) uniform.

In particular, at a fixed interior point or any point of Γ_N, G_t(x)~φ(x)>0. At a point x∈Γ_j,

    G_t(x)=w_j^0 (−∂_νφ(x)),

which supplies the exact extra boundary-start factor. For starts approaching Γ_j with normal distance s_t→0, base point z_t=π_j x_t, the uniform leading amplitude is

    G_t(x_t) ~ (−∂_νφ(z_t))(s_t+w_j^0).                   (3)

Thus the crossover has scale 1/q_j^0=√(ℓ_j/(C_j t)), not a fixed geometric boundary layer.

For τ_ℓ=inf{u≥0: some L_j(u)>ℓ_j}, (2) also holds for E_x[f(X_t)1{τ_ℓ>t}] with exactly the same right side. Conditional on survival, uniformly in initial x,

    ( q_j^0(ℓ_j−L_j(t)) )_{j≤k}, X_t

converges jointly to independent rate-one exponentials and an independent endpoint whose density is φ/∫φ. For each fixed H≥0,

    P_x(τ_ℓ>t+H | τ_ℓ>t) → e^(−λ_0 H),                  (4)

again uniformly in x, where the budgets are held fixed during each comparison t versus t+H even when the sequence of budgets varies with t. In particular fixed positive time-window first-crossing probabilities have the corresponding exact equivalent with factor 1−e^(−λ_0 H).

For the last crossing of k budgets, use (2) for each singleton group with every other component Neumann, and sum their equivalents; every joint two-or-more survival term is exponentially negligible, since adding a nonempty Dirichlet component strictly increases the lowest mixed eigenvalue. This gives the full survival equivalent even when varying budgets switch the dominant singleton or create asymptotic ties. A total budget on multiple entire components is included by grouping them as one Γ_j.

## 2. Uniform eigenfunction expansion, including the boundary

We use the exact spectral constructions proved in [1], restated briefly to identify the dependency and the new estimate. For Re q_i>0 let A_q=−DΔ with ∂_νu+q_i u=0 on Γ_i and Neumann on Γ_N. Write w_i=1/q_i, ε=max_i|w_i|. As min Re q→∞ the norm-resolvent convergence of A_q to the mixed operator is uniform in Im q, by the H¹ energy and compactness proof in [1]. Its Riesz projection P_q at the lowest mixed eigenvalue is rank one, ||P_q−P_0||_{2→2}→0, and the remaining semigroup satisfies

    ||e^(−sA_q)(I−P_q)||_{2→2} ≤ C e^(−(λ_0+g)s)

for some fixed g>0, uniformly in all these q. This follows from the real-part quadratic form gap on ker P_q, using convergence of the real-q and complex-q first projections. Complex Feynman–Kac gives absolute domination by the Neumann heat semigroup.

The first and second correctors in [1] produce the smooth polynomial quasimode

    V=φ+∑ w_i v_i+∑ w_iw_j v_ij,
    Λ=λ_0−∑ C_i w_i+∑ B_ij w_iw_j,

where each v_ij solves the mixed elliptic Fredholm problem with trace −1{m=i}∂_νv_j on Γ_m and right side B_ijφ−C_i v_j, and is orthogonal to φ. All correctors are smooth in closure because there are no mixed-boundary interfaces.

The Robin residual of V on Γ_m is exactly w_m∑ w_iw_j∂_νv_ij. Extend its negative into the disjoint Γ_m collar with prescribed trace and zero normal derivative. Summing the collar extensions gives R, with every fixed C^r norm O(ε³), and W=V+R has the exact operator boundary conditions. In particular its trace on Γ_m equals

    W|Γ_m=−w_m∂_ν V,

since ∂_νR=0 there and the trace correction cancels the original residual exactly. The full residual r=(A_q−Λ)W is O(ε³) in every fixed smooth bulk norm, in particular L∞. Projection as in [1] yields λ(q)=Λ+O(ε³) uniformly.

Here is the strengthened pointwise estimate. Since P_q=e^(λ(q)) e^(−A_q)P_q, Neumann heat domination and the uniform L² projection norm imply a uniform L²→L∞ bound for P_q, hence L∞→L∞ on the bounded domain. Write Q_q=I−P_q. The operator A_q−Λ on ker P_q is inverted by

    Q_q W = ∫_0^∞ e^(sΛ) e^(−sA_q) Q_q r ds.              (5)

The identity follows first in L² from the uniform spectral gap and (A_q−Λ)Q_qW=Q_qr; equivalently differentiate e^(sΛ)e^(−sA_q)Q_qW and integrate from zero to infinity. For s∈[0,1], Neumann domination and the uniform L∞ norm of Q_q bound the integrand by C||r||∞. For s≥1, apply fixed-unit-time L²→L∞ heat smoothing after the L² gap estimate on ker P_q. Since Re Λ→λ_0, the integral is absolutely convergent in L∞ and has norm O(ε³). Thus the exact eigenfunction u_q=P_qW satisfies

    u_q=W+O(ε³) uniformly on Ω̄.                          (6)

The continuous representatives extend the essential supremum estimates to the closure; W is smooth, and for each finite complex q the Robin eigenfunctions are smooth in closure by ordinary elliptic regularity. No uniform high-order boundary estimate for u_q has been assumed.

A_q is symmetric for the complex bilinear pairing ∫uv (without conjugation), by Green's formula, so its resolvent and Riesz projection are bilinearly symmetric. As u_q→φ uniformly, ∫u_q²→1, and the rank-one projection is

    (P_q f)(x)=u_q(x) [∫_Ω u_q f]/[∫_Ω u_q²].           (7)

This also follows directly by taking the bilinear pairing of P_qf with u_q and using P_qu_q=u_q.

For x in a fixed small Γ_m collar, put d(x)=dist(x,Γ_m), z=π_m x, g_m(z)=−∂_νφ(z)>0. The trace of W gives W(z)=w_m g_m(z)+O(|w_m|ε). The first derivative of W−φ is O(ε) uniformly, since all correctors and R are smooth with the corresponding uniform bounds. Since φ(z)=0, (6) gives

    u_q(x)=φ(x)+w_m g_m(z)
            +O(ε d(x)+ε|w_m|+ε³).                       (8)

Near Γ_N and elsewhere away from Γ, simply u_q=φ+O(ε), with φ bounded below on any such compact region. At Γ_N positivity follows from the boundary strong maximum principle and Hopf, since zero value would contradict the Neumann condition. Near Γ_m, φ(x)~g_m(z)d(x) uniformly as d(x)→0 by smoothness and compactness (and g_m bounded below).

Restrict now to the contours q_j=q_j^0+i y_j, y_j real, with (1). Then

    |w_j|≤w_j^0, ε≤max w_j^0=O(√(maxℓ/t))=o(t^−1/3);
    min_j w_j^0 ≫ t^−1, so ε³=o(min_j w_j^0).             (9)

The last two facts are why (8) is sufficiently strong even if the budgets have vastly different magnitudes. One cannot merely use an undifferentiated O(ε²) boundary error. Equations (7)–(9) show

    |(P_qf)(x)| ≤ C_f G_t(x)                            (10)

uniformly all x and all contour frequencies, using the positivity lower bound G_t(x)≥c min_j w_j^0 across the closure. On bounded saddle-frequency sets y_j=q_j^0 u_j/√β_j, where u_j are the rescaled real variables, w_j/w_j^0→1 uniformly; (8) and (9) then give, uniformly in x and bounded u,

    (P_qf)(x)/G_t(x) → ∫_Ω φ f.                         (11)

Indeed near Γ_m the leading discrepancy is (w_m−w_m^0)g_m, and the error terms in (8) divided by d(x)+w_m^0 tend uniformly to zero. Away from Γ the conclusion follows by φ bounded below and u_q→φ. On collar cutoff transition regions dist is bounded below, so the cutoff choice affects only a vanishing relative term.

## 3. Exact saddle with unequal, varying budgets

We restate only the changed scale analysis; the smoothed multivariate CDF inversion and uniform time decomposition are those proved in [1]. Smooth each threshold by an independent triangular noise supported on [−δ_j,δ_j], choosing

    δ_j=ℓ_j/β_j²=1/(C_j t).

Its transform M_j(q)=E exp(δ_j q Z) satisfies |M_j(q)|≤C e^(δ_j Re q) min(1,(δ_j |q|)^−2), and δ_j q_j^0=1/β_j→0. Fourier inversion gives the smoothed budget expectation

    (2π)^−k ∫_{R^k} (e^(−tA_q)f)(x)
       ∏_j [e^(q_jℓ_j) M_j(q_j)/q_j] dy.

Absolute integrability comes from the smoothing bound, with one-variable absolute integral ∫|M_j(q_j)/q_j|dy_j=O(1+log β_j). The time-semigroup remainder after subtracting e^(−tλ(q))P_q is O_f(e^(−(λ_0+g)t)) in sup norm including x∈Ω̄, by the fixed-time heat smoothing gap. Dividing by the target (2) is harmless uniformly in x: G_t(x)≥c min w_j^0≫1/t, β_j are at most polynomial in t, and Q(ℓ)=O(maxℓ)=o(t^(1/3)). Thus the exponential gap beats the prefactors and log factors.

On all contours, tε³=O((maxℓ)^(3/2)/√t)=o(1), so the uniform eigenvalue expansion has vanishing third-order exponent error. The leading real penalty from the complex frequencies is exactly

    Re[q_jℓ_j+C_j t/q_j]=2β_j−β_j d_j²,
    d_j=|w_j−w_j^0|/w_j^0=|y_j|/√((q_j^0)²+y_j²).

The second-order term can be large when the budgets increase, so it is essential to control its change from the real saddle, not just bound it by a constant. Using |w_i|≤w_i^0,

    |t∑ B_ij(w_iw_j−w_i^0 w_j^0)|
       ≤ C∑_j [√ℓ_j (∑_i√ℓ_i) d_j]
       ≤ ½∑_j β_j d_j² + C(maxℓ)^(3/2)/√t
       = ½∑ β_j d_j²+o(1),                           (12)

by Young's inequality for each term and fixed k. Since t∑B_ij w_i^0w_j^0=Q(ℓ), after extracting e^(−Q(ℓ)) the remaining exponential is dominated by C exp(−½∑ β_j d_j²).

Rescale y_j=q_j^0 u_j/√β_j. For |y_j|≤q_j^0, one has β_j d_j²=u_j²/(1+u_j²/β_j)≥u_j²/2. After extracting each Jacobian factor β_j^−1/2 the integrand is bounded by a product Gaussian, by (10) and bounded M_j. For |y_j|>q_j^0, its penalty is at least β_j/2. The one-variable absolute integral of the corresponding tail after (12) is bounded by C(1+log β_j)e^(−β_j/4)=o(β_j^−1/2). The complementary inner integrals are O(β_i^−1/2), so the entire multi-variable outer region is negligible; this coordinate-by-coordinate argument remains valid when min β_j diverges arbitrarily slowly.

For bounded u, the exact complex exponent difference satisfies

    q_jℓ_j+C_j t/q_j−2β_j
      = β_j[(1+i u_j/√β_j)+(1+i u_j/√β_j)^−1−2]
      →−u_j².

The quadratic error difference on bounded u actually tends to zero, since the first bound in (12) is O((maxℓ)^(3/4)t^−1/4) there, and the cubic error is o(1). Also M_j→1, q_j/q_j^0→1, and (11) holds uniformly in initial x. Dominated convergence therefore yields the exact Gaussian integral ∫ e^(−u²)du=√π in each coordinate, giving (2) for the smoothed thresholds. There is no omitted dependence on disparate budget sizes: (9), (12), and the coordinate-specific tail bound are uniform under (1).

Finally use monotonicity for nonnegative f to sandwich the original expectation between smoothed thresholds ℓ_j±δ_j. These shifts preserve (1), with relative change δ_j/ℓ_j=β_j^−2→0. The principal exponent change is O(∑q_j^0 δ_j)=O(∑β_j^−1)=o(1); the quadratic change is O(√(maxℓ)/(t√(minℓ)))=o(1), the β prefactors change by 1+o(1), and the crossover amplitude also has relative change o(1) uniformly x because each w_j^0 changes by a relative o(1) and all its coefficient h_j are nonnegative. This proves (2) without smoothing.

## 4. Conditional laws and prior boundaries

The crossing-time survival is sandwiched by slightly smaller and original budget events, using the same δ_j shifts; this avoids equality issues at the deterministic threshold. For fixed z_j≥0 replace each budget by ℓ_j−z_j/q_j^0 (positive for all large t because q_j^0ℓ_j=β_j→∞). The relative budget change is O(1/β_j). The leading exponent difference converges to −∑ z_j. The quadratic difference is O(√(maxℓ/t))→0, since each derivative size is O((∑√ℓ_i)/√ℓ_j) and the corresponding shift is O(√(ℓ_j/t)). All remaining positive prefactors, including G_t(x), have ratios tending to one uniformly in x. The endpoint ratio with f in (2) is therefore [∫φ f/∫φ] exp(−∑z_j). Upper-orthant probabilities determine the joint exponential limit, with tightness from the marginal upper tails and compactness of Ω̄. Time shift H fixed changes β_j by O(√(ℓ_j/t))→0, Q not at all, and all prefactors and G ratios by 1+o(1), proving (4). The last-crossing assertion follows by finite inclusion–exclusion and the strict spectral gap between singleton and any larger Dirichlet set as in [1]; all sublinear budget correction exponents are o(t).

At fixed budgets in an interval, these boundary coefficients reduce exactly to He's prior [2] endpoint formulas, with an additional t^−1/2 factor. Our claims of distinction concern arbitrary smooth multi-component domains and the uniform initial-position/moderate-budget crossover. We do not claim the interval fixed-budget result, general domains with D/N interfaces, budget scales tℓ_j bounded, the near-linear-budget regime, pointwise density asymptotics, or a universal first Robin eigenvalue perturbation formula. The condition maxℓ=o(t^(1/3)) is a sufficient regime for the second-order expansion; it is not claimed optimal for retaining higher-order corrections.

[1] B. Stone, AI-assisted candidate, Sharp fixed-budget survival and residual local-time laws in smooth multi-component domains, 25 December 2026. Immutable public predecessor: https://github.com/blakestone-x/math/blob/a689d26eb0cf8ba879d177868f9712a415c979a4/Probability/Grebenkov-Smooth-Domain-Boundary-Local-Time-Sharp-Survival-20261225/manuscript.md . Exact reviewed preceding source 22,287 UTF-8 bytes SHA256 8e86abe918ce9a337cd9a7bdacb3a4651b6d389fc06c190092c5ee7e23ba8e7c (two independent internal mathematical reviews of its unchanged proof). This companion depends on its proven complex Robin expansion, uniform spectral remainder and smoothed inversion.

[2] Zixuan He, Sharp long-time laws for two boundary-local-time budgets on an interval, WRS-P004161-v1, 7 December 2026, https://worldresearchstate.com/research/papers/WRS-P004161/v/1/. Exact interval prior including endpoint starts.

[3] D. S. Grebenkov, Joint distribution of multiple boundary local times and related first-passage time problems with multiple targets, arXiv:2008.12986v1, 2020, https://arxiv.org/abs/2008.12986. Primary interval open question and Feynman–Kac transforms, already resolved for intervals by [2].

[4] R. Ognibene, On asymptotics of Robin eigenvalues in the Dirichlet limit, arXiv:2407.19505v2, https://arxiv.org/abs/2407.19505. Prior first-order Dirichlet-limit spectral expansion and smooth-domain references.

Direct WRS broad screening for the general smooth-domain fixed-budget theorem in [1] found no exact matching prior, and confirmed the interval prior [2]. Direct supplementary WRS screening for the present simultaneous moderate-budget and uniform initial-position extensions returned zero matches for 'boundary local time varying budgets asymptotic' and 'Robin local time boundary start crossover'; 'boundary local time moderate deviation fixed threshold' returned one unrelated Gaussian Hayashi–Yoshida result. Conventional exact indexed queries returned related original Grebenkov papers, interval LDP or simulation results, no matching theorem. A newly refreshed direct Hexagon/EvidencePress supplemental catalog check has not been completed; previous direct EvidencePress structured-index access timed out, and indexed site checks revealed no matching result. Priority remains provisional. No external referee acceptance or formal verification is asserted.
