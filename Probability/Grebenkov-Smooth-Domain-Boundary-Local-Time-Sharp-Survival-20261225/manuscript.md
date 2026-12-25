# Sharp fixed-budget survival and residual local-time laws in smooth multi-component domains

**Internally reviewed mathematical candidate — 25 December 2026.** Standalone continuum reflected-Brownian-motion theorem. Two independent internal mathematical reviews passed the exact original manuscript (21,699 UTF-8 bytes; SHA256 `e52f4e8eb99651353238c1e09352b2d654571ac5a69116270abc9307d8407c79`). Their receipt hashes are `9ff0483833a54592789e0b3d3b26902c37c9c4ca7143deebe8238facf0b86c9b` and `691da461a9776a17a8001c942b071f142da782b1b2cbecbe356a02c8b8f233b1`. This status revision makes no mathematical changes. No claim to new interval formulas, which are already proved by He (2026) [2], and no external peer-review or formal verification claim.

## 1. Source question and new scope

D. S. Grebenkov, *Joint distribution of multiple boundary local times and related first-passage time problems with multiple targets*, arXiv:2008.12986v1 (29 August 2020), §IV and Appendix E [1], explicitly left the fixed-threshold long-time first-crossing asymptotics open, including the minimum and maximum of two endpoint crossing times in an interval and the total boundary local time. Zixuan He subsequently proved sharp full asymptotic equivalents for the interval (including endpoint starts) in WRS-P004161-v1 (7 December 2026) [2]. The interval results are not claimed as new here. We use an independent method to prove a sharp survival equivalent for arbitrary smooth domains and arbitrarily many disjoint reactive boundary components. The method also determines the joint residual budgets and conditional endpoint distribution. We state survival, fixed positive time-window crossing probabilities, and conditional laws, not a pointwise density equivalent for general domains.

Let Ω⊂R^d be a bounded connected C^∞ domain with finitely many boundary components; d≥1 is fixed. Let Γ_1,...,Γ_k be nonempty, pairwise disjoint unions of entire boundary components, with k≥1, and write Γ_N for the remaining components (possibly empty). There are no junctions between boundary conditions. Let X_t be normally reflected Brownian motion on Ω̄, with generator DΔ, D>0, starting at a fixed x∈Ω. Normalize each boundary local time L_j(t) on Γ_j so that weighting paths by exp(−∑q_j L_j(t)) implements the Robin condition ∂_ν u+q_j u=0 on Γ_j; the remaining boundary has Neumann condition. Equivalently, L_j is the component of the inward reflection regulator supported on Γ_j. This is the length-valued normalization used in [1].

Budgets ℓ_j>0 are fixed. Write τ=inf{t≥0: some L_j(t)>ℓ_j}, and F_t(ℓ;f)=E_x[f(X_t)1{L_j(t)≤ℓ_j for all j}], with f bounded nonnegative measurable. The primary statement is the budget-event asymptotic. It also applies to {τ>t} by sandwiching between slightly smaller and unchanged budgets, as explained in §5; no atomlessness assumption about deterministic crossing times is needed.

Let A_0=−DΔ with Dirichlet condition on Γ=∪Γ_j and Neumann condition on Γ_N. Its lowest eigenvalue λ_0>0 is simple, with real positive L²-normalized principal eigenfunction φ. It is C^∞ on the closure and ∂_νφ<0 on Γ by the Hopf boundary lemma. For each j let

    C_j = D ∫_{Γ_j}(∂_νφ)^2 dσ > 0.

There is a unique real smooth solution v_j orthogonal to φ satisfying

    (−DΔ−λ_0)v_j = −C_j φ in Ω,
    v_j = −1{m=j}∂_νφ on Γ_m,
    ∂_νv_j=0 on Γ_N.

Define real coefficients

    B_ij = −D ∫_{Γ_i}(∂_νv_j)(∂_νφ)dσ.

No explicit closed form for B is needed; it is computed from k linear elliptic boundary problems. Only its quadratic form matters. The compatibility conditions and all spectral estimates are proved below. The first-order coefficient C_j is the familiar Dirichlet-limit Robin coefficient; see Ognibene [3] and earlier smooth-domain work discussed there. We do not claim the first-order spectral coefficient as new.

## 2. Theorem and consequences

Put c_j=√(C_j/ℓ_j), z_j=1/c_j=√(ℓ_j/C_j), and

    Q(ℓ)=∑_{i,j}B_ij z_i z_j,
    W(ℓ)=∑_j √(C_j ℓ_j).

Then for every fixed bounded nonnegative measurable f with ∫_Ω φ f>0,

    F_t(ℓ;f) ~ [φ(x)∫_Ω φ(y) f(y)dy]
                 exp(−Q(ℓ))
                 (2√π)^(-k) ∏_j(C_jℓ_j)^(-1/4)
                 t^(-k/4) exp(−λ_0 t+2√t W(ℓ)).      (1)

The convergence is locally uniform in ℓ∈(0,∞)^k. If f≥0 and ∫φ f=0 then f=0 almost everywhere and F_t=0 for t>0 (the transition law of reflected Brownian motion has a density).

In particular P_x(τ>t) has (1) with f=1. Conditional on survival, the random element

    (√t(ℓ_j−L_j(t)))_{j≤k}, X_t

converges in distribution to independent exponential variables of rates c_j and an independent endpoint with density φ(y)/∫_Ω φ. For every fixed h>0,

    P_x(t<τ≤t+h) ~ (1−e^(−λ_0 h)) P_x(τ>t).        (2)

Equivalently the excess crossing time τ−t conditioned on τ>t converges to an exponential variable of rate λ_0. The theorem thus determines the exact leading survival prefactor, not merely the exponential rate or square-root correction.

For the last crossing τ_max=max_j inf{t:L_j(t)>ℓ_j}, apply (1) separately to any nonempty subset J of the boundary groups, leaving its complement Neumann. Let λ_J be the corresponding lowest D/N eigenvalue and W_J, Q_J and A_J(x) the quantities in (1) for that subset and f=1. Inclusion–exclusion gives the survival of τ_max. More explicitly, define λ_* = min_j λ_{ {j} }, W_* = max_{j:λ_{ {j} }=λ_*} W_{ {j} }, and I the set of singleton indices attaining both extrema. Then

    P_x(τ_max>t) ~ t^(-1/4) exp(−λ_*t+2√t W_*) ∑_{j∈I} A_{ {j} }(x).     (3)

Adding any nonempty additional Dirichlet component strictly increases λ_J: equality in the Rayleigh variational comparison would give a common principal eigenfunction, with both zero and zero normal derivative on the added component, contrary to Hopf for the larger-Dirichlet problem. Hence terms involving two or more groups are exponentially smaller than all the dominant singletons. Formula (2) and the conditional excess-time law also hold for τ_max with λ_* substituted. Total boundary local time (one budget on the whole boundary, or on a union of entire components) is the case k=1 with that union serving as Γ_1. No arbitrary touching partial boundary patches, nonsmooth domains, unbounded domains, varying k, or initial points on Dirichlet boundary groups are asserted.

## 3. Uniform spectral expansion for all complex inversion frequencies

For complex q with Re q_j>0 write A_q for the m-sectorial operator associated to the closed sesquilinear form on H¹(Ω)

    a_q(u,v) = D∫_Ω ∇u·overline(∇v)
                   +D∑_j q_j∫_{Γ_j}u overline(v).

It is −DΔ with the Robin and Neumann conditions in §1. For finite q the sector angle may depend on q; no uniform sector angle is assumed. The complex Feynman–Kac formula is

    (e^(−t A_q)f)(x)=E_x[e^(−∑q_j L_j(t)) f(X_t)].

For real q this is standard (and used by [1]); for complex q in the right half-planes it follows by analytic continuation in each parameter, or directly the boundary Itô formula. It implies absolute domination by the Neumann heat semigroup, uniformly in Im q. For fixed t=1 the latter maps L²→L∞ boundedly on a smooth bounded domain.

### 3.1 Uniform norm resolvent convergence

As min_j Re q_j→∞, A_q converges to A_0 in norm resolvent at −1, uniformly in the imaginary parts. Here is the compactness proof. Let f_n be any bounded L² sequence and q^(n) such that min_j Re q_j^(n)→∞. Set u_n=(A_{q^(n)}+1)^−1 f_n. Taking real parts of the resolvent variational identity tested on u_n gives

    D||∇u_n||² + ||u_n||² + D∑ Re q_j^(n)||u_n||²_{L²(Γ_j)}
        ≤ ||f_n|| ||u_n||.

Thus u_n is bounded in H¹ and all reactive traces converge to zero in L². Along any subsequence extract f_n weakly convergent to f, u_n weakly H¹ and strongly L² to u. Its traces vanish on Γ (trace continuity and weak convergence). Testing only against v∈H¹ with trace zero on Γ removes the Robin term exactly, so u=(A_0+1)^−1 f. Compactness of (A_0+1)^−1 yields also (A_0+1)^−1 f_n→u strongly. If norm resolvent convergence failed, there would exist unit-norm f_n for which the difference stayed bounded from zero, contradicting this argument. This proves uniform convergence without any upper bound on |Im q|.

Norm resolvent convergence at −1 implies convergence of resolvents uniformly on any compact contour around just λ_0, because (A_q−ζ)^−1=(A_q+1)^−1[I−(1+ζ)(A_q+1)^−1]^−1 and the bounded inverse is continuous. Compact resolvent and the Riesz projections P_q therefore give ||P_q−P_0||→0 uniformly. For all sufficiently large min Re q, P_q has rank one (projections at distance less than one have the same rank). Its range is the simple eigenspace for a unique complex λ(q)→λ_0. P_0 f=φ∫φ f, using φ real. For any fixed bounded f, P_q f→P_0 f also pointwise at each fixed interior x, uniformly over those q: on compactly interior balls, the difference solves the constant-coefficient elliptic equation with right side involving the small L² difference and λ(q)−λ_0. Repeated interior elliptic estimates give convergence in H^m on a smaller ball for arbitrary fixed m, hence pointwise by Sobolev embedding. These estimates use uniformly bounded |λ(q)|, not bounds on q.

### 3.2 Expansion to second order with uniform remainder

Write w_j=1/q_j and ε=max_j |w_j|. All estimates below hold uniformly as ε→0 and min Re q→∞. The solvability of the equations defining v_j follows by Fredholm theory for the simple mixed D/N eigenspace. Indeed Green's formula for prescribed Dirichlet trace g on Γ and Neumann zero on Γ_N gives

    ∫_Ω φ(−DΔ−λ_0)v = D∫_Γ g ∂_νφ.

Thus the stated right side −C_j φ is the exact compatibility condition. The orthogonality fixes the additive multiple of φ. Smooth elliptic regularity applies separately near entire Dirichlet or Neumann components, since there are no mixed interfaces. Let v(w)=∑_j w_j v_j and λ_1(w)=−∑_j C_j w_j.

For ordered i,j choose smooth v_ij orthogonal to φ solving

    (−DΔ−λ_0)v_ij = B_ij φ − C_i v_j,
    v_ij = −1{m=i}∂_ν v_j on Γ_m,
    ∂_νv_ij=0 on Γ_N.

Compatibility holds by Green's formula and ∫φ v_j=0; B_ij is precisely the boundary contribution. Define

    V(w)=φ+∑_j w_j v_j+∑_{i,j}w_iw_j v_ij,
    Λ(w)=λ_0−∑_j C_j w_j+∑_{i,j}B_ij w_iw_j.

The PDE residual (−DΔ−Λ)V is O(ε³) in L² by matching powers: the degree-one term is λ_1 φ, and the degree-two equation is λ_2 φ+λ_1 v. The boundary residual on Γ_m is

    V+w_m ∂_ν V = w_m ∑_{i,j}w_i w_j ∂_ν v_ij,

because all terms of degrees zero, one and two cancel. This is O(ε³) in every fixed smooth trace norm. On Γ_N the normal derivative is zero. Use a fixed smooth collar of Γ_m to extend the negative residual as a smooth function with exactly that trace and zero normal derivative on Γ_m, supported away from all other boundary components. For example use a cut-off constant near normal coordinate zero. Summing the extensions gives R(w)=O(ε³) in H², and V+R satisfies all exact Robin/Neumann boundary conditions. Since Λ is bounded, its exact operator residual (A_q−Λ)(V+R) is O(ε³) in L².

Apply P_q to this residual. The projection commutes with A_q on its domain, and ||P_q(V+R)||→1 because V+R→φ and P_q→P_0. Thus

    λ(q) = λ_0−∑ C_j/q_j+∑ B_ij/(q_i q_j)+O(ε³).       (4)

This proof avoids presuming analyticity at the singular parameter w=0. It is a uniform asymptotic for the entire right-half-plane frequency range used below, provided min Re q→∞.

### 3.3 Uniform spectral remainder in time

Let a=Re q. The real self-adjoint A_a has first and second eigenvalues tending uniformly to λ_0 and λ_2(A_0)>λ_0 as min a→∞, by the norm resolvent argument. Its first orthogonal projection P_a→P_0. For u in ker P_q, ||P_a u||≤ (||P_a−P_0||+||P_q−P_0||)||u||=o(1)||u||. Hence, for u in the form domain and ker P_q,

    Re a_q(u,u)=a_a(u,u)
       ≥ λ_2(A_a)||u||²−(λ_2(A_a)−λ_1(A_a))||P_a u||²
       ≥ (λ_0+g)||u||²

for some fixed g>0, uniformly for sufficiently large min Re q. The subspace ker P_q is invariant under the semigroup. The usual energy derivative on operator-domain vectors, followed by density, gives ||e^(−tA_q)(I−P_q)||_{2→2}≤C e^(−(λ_0+g)t); the factor C bounds ||I−P_q||. For t≥1 apply e^(−A_q) at the final unit time, using the Neumann L²→L∞ domination. For fixed interior x and bounded f this proves

    (e^(−tA_q)f)(x)
      = e^(−tλ(q)) (P_q f)(x) + O_f(e^(−(λ_0+g)t)),      (5)

uniformly as min Re q→∞. In particular the first amplitude tends uniformly to A_f=φ(x)∫φ f. No estimate of high complex eigenvalues separately is needed.

## 4. Smoothed multivariate CDF inversion and exact saddle

Fix ℓ in a compact subset of (0,∞)^k. For each t let δ=t^−2 and Z_j iid triangular variables supported on [−1,1], each equal to the sum of two independent uniforms on [−1/2,1/2]. Smooth F_t in its thresholds:

    F_t^δ(ℓ;f)=E_Z F_t(ℓ+δZ;f).

The scalar entire moment transform M_δ(q)=E exp(δq Z)=(sinh(δq/2)/(δq/2))² satisfies

    |M_δ(q)| ≤ C exp(δ Re q) min(1,(δ|q|)^−2)
       for Re q≥0,

by both the expectation bound and the explicit sinh expression. Set q_j^0=c_j√t, q_j=q_j^0+iy_j. Ordinary Fourier inversion of the smoothed Heaviside function (or the Laplace transform of a CDF) gives

    F_t^δ(ℓ;f)=(2π)^(-k) ∫_{R^k}
       (e^(−tA_q)f)(x)
       ∏_j [e^(q_jℓ_j) M_δ(q_j)/q_j] dy.               (6)

For clarity, first apply the one-variable inversion to P_Z{a≤ℓ+δZ} for each fixed a=L_j≥0. Its bilateral transform is M_δ(q)/q, and the exponential normalization e^(−q a) appears after translation. The distribution is continuous in ℓ and the transform is absolutely integrable on each positive vertical line. Multiplication and Fubini apply for bounded f; E exp(−∑q_j^0 L_j)≤1. This avoids needing densities or excluding atoms at zero local time. Along these contours,

    ∫_R |M_δ(q_j)/q_j|dy ≤ C(1+log(1/(δ q_j^0))) = O(log t).    (7)

Indeed integrate the bound by dividing |y|≤q_j^0, q_j^0<|y|≤δ^−1, and |y|>δ^−1. All constants can be chosen on the given compact budget set.

In (6) substitute (5). The remainder, using (7), is bounded by

    C_f e^(−(λ_0+g)t + ∑ q_j^0 ℓ_j) (log t)^k,

exponentially negligible compared with (1). For the principal term, ε≤max_j (q_j^0)^−1=O(t^−1/2), so (4) yields uniformly in all y

    −tλ(q)+∑ q_jℓ_j
      = −λ_0 t +∑ [q_jℓ_j + C_j t/q_j]
         −t∑ B_ij/(q_i q_j)+O(t^−1/2).

The quadratic term stays bounded uniformly. Moreover exactly

    Re[q_jℓ_j+C_j t/q_j]
       = 2√(C_jℓ_j t) − √(C_jℓ_j t) y_j²/((q_j^0)²+y_j²).     (8)

In particular outside the product region |y_j|≤q_j^0 for all j the integrand, after extracting exp(−λ_0t+2√t W), has an extra factor at most exp(−c√t) and is bounded in integral by (7) and the bounded amplitude. On the inner region rescale y_j=t^(1/4) u_j. The real penalty in (8) is bounded below by a fixed positive constant times u_j² for each j, uniformly over the compact budget set and all inner u. Also |1/q_j|≤1/(c_j√t), M_δ bounded, and P_q f uniformly bounded at x by §3.1. Thus dominated convergence after the rescaling is justified by a product Gaussian.

For fixed u,
    
    q_jℓ_j + C_j t/q_j − 2√(C_jℓ_j t)
       → −(ℓ_j^(3/2)/√C_j)u_j².

The imaginary linear term cancels exactly because (q_j^0)²=C_j t/ℓ_j. The third-order term in this expansion is O(t^−1/4) for bounded u. Simultaneously
    
    t/(q_i q_j)→1/(c_i c_j),  M_δ(q_j)→1,
    √t/q_j→1/c_j,  (P_q f)(x)→A_f.

Each one-variable Gaussian integral including its 1/(2π q_j) factor contributes

    t^(−1/4) (2√π)^−1 (C_jℓ_j)^−1/4.

Multiplying, (6) is therefore asymptotic to the right side of (1), for the smoothed thresholds. Uniformity on compact budget sets follows from the uniform estimates just proved and the Taylor expansions on bounded u, with the Gaussian tails chosen uniformly.

For nonnegative f, threshold monotonicity implies
    
    F_t^δ(ℓ−δ 1;f) ≤ F_t(ℓ;f) ≤ F_t^δ(ℓ+δ 1;f).

Both shifted smoothed asymptotics are equivalent to the same expression (1); the exponent perturbation due to shifting by δ is O(√tδ)=o(1), and the positive continuous prefactors change by 1+o(1). This proves the unsmoothed theorem without any unjustified conditional density approximation or inversion of a singular distribution.

## 5. Conditional endpoint, undershoots, and crossings

For z_j≥0, on the event of survival the inequalities √t(ℓ_j−L_j(t))≥z_j are exactly the shifted budget event ℓ−z/√t. For bounded nonnegative f, local uniformity of (1) gives

    F_t(ℓ−z/√t;f)/F_t(ℓ;1)
       → [∫φ f / ∫φ] exp(−∑ c_j z_j),

because 2√t [√(C_j(ℓ_j−z_j/√t))−√(C_jℓ_j)]→−c_j z_j. The other factors have ratios tending to one. Multivariate upper-orthant probabilities on the nonnegative residuals and bounded continuous endpoint tests determine the asserted joint weak limit; tightness follows from the marginal upper tails and compactness of Ω̄, and the limiting orthant laws are continuous. The independent endpoint has no mass on the boundary.

The time-crossing event needs only the survival ratio. For fixed h>0, (1) gives F_{t+h}(ℓ;1)/F_t(ℓ;1)→e^(−λ_0 h). This yields (2); if necessary one can sandwich the time survival {τ>t} between budget events at ℓ±η_t, with η_t=t^−2, to avoid any equality convention, since strict lower budget at t implies τ>t, and τ>t implies budget not exceeded. The same sandwich gives all shifted budget ratios and conditional endpoint statements. No pointwise density equivalent follows merely by differentiating an asymptotic formula; we assert only fixed positive time windows and conditional excess-time law in general domains.

## 6. Interval check and exact prior credit

For Ω=(0,b), Γ_1={0}, Γ_2={b}, both Dirichlet in the limiting problem, φ=√(2/b)sin(πx/b), λ_0=Dπ²/b², C_i=2λ_0/b. The exact Robin characteristic equation is

    kb + arctan(k/q_1) + arctan(k/q_2)=π

for the principal branch near k=π/b. Thus λ=Dk²=λ_0−(2λ_0/b)(1/q_1+1/q_2)+(3λ_0/b²)(1/q_1+1/q_2)²+O(max|q|^−3), in agreement with (4). In (1) we obtain

    P_x(τ>t) ~ [(4/π)sin(πx/b)]
      exp[−3(√ℓ_1+√ℓ_2)^2/(2b)]
      exp[−λ_0t+2√(C_1 t)(√ℓ_1+√ℓ_2)]
      / [4π(C_1²ℓ_1ℓ_2)^1/4 √t].

This is exactly the interior survival equivalent in He [2], Theorem 1. For a single endpoint and the other reflecting, replace π by π/2 in the characteristic equation, use λ_M=Dπ²/(4b²), C=2λ_M/b, and the amplitude (4/π)sin(πd(x,Γ)/(2b)). The resulting survival equivalent of order t^−1/4 agrees with [2], Theorem 2; grouping both endpoints as one total-local-time budget gives C_total=4λ_0/b and quadratic coefficient 12λ_0/b². He also gives exact interval pointwise densities and endpoint-start cases, which are not included in the general theorem here. The demonstrated mathematical advance is the smooth-domain, arbitrary multi-component, mixed Dirichlet–Neumann survival equivalent and joint residual/endpoint limit, not priority for the interval open question.

## 7. References and priority

[1] D. S. Grebenkov, Joint distribution of multiple boundary local times and related first-passage time problems with multiple targets, arXiv:2008.12986v1, 2020, https://arxiv.org/abs/2008.12986; journal author copy https://pmc.polytechnique.fr/pagesperso/dg/publi/2020_12.pdf . Section IV and Appendix E give the interval open question; Feynman–Kac Robin normalization and multiple boundary local-time transforms are prior.

[2] Zixuan He, Sharp long-time laws for two boundary-local-time budgets on an interval, WRS-P004161-v1, December 7, 2026, https://worldresearchstate.com/research/papers/WRS-P004161/v/1/. Direct prior reviewer examined the full text, not just search snippets, confirming interval survival and density formulas, endpoint starts, and all terminal strata. We credit this result fully.

[3] R. Ognibene, On asymptotics of Robin eigenvalues in the Dirichlet limit, arXiv:2407.19505v2 (2025), https://arxiv.org/abs/2407.19505. First-order real Robin Dirichlet-limit eigenvalue asymptotics and prior smooth-domain literature; no priority claim on that coefficient. Our second-order complex, multi-parameter expansion is derived here to the particular uniformity required for the probability theorem, not claimed to be the first spectral perturbation expansion in the literature.

Conventional primary indexed searches found the original and 2019 Grebenkov boundary-local-time paper (arXiv1909.07677), the later 2026 unbounded wedge asymptotic (arXiv2609.02665v2), and Robin eigenvalue asymptotic literature, but no matching arbitrary smooth multi-component fixed-budget prefactor or joint conditional undershoot law. Direct WRS screening found the exact interval prior [2]. Direct WRS supplemental searches (the same 12,447-work archive) found zero hits for 'local time budgets smooth domains' and 'Robin ground state local time fixed threshold'; four unrelated/adjacent results for 'boundary local time smooth domain long time' (including P003415 time-dependent Robin amplitudes and P000158 bulk-plus-surface completion); and eight for 'boundary local time budgets' including the exact interval prior and P010063 shared/separate encounter budgets at small spherical targets (different asymptotic regime). No matching arbitrary-domain theorem was identified. The supplemental EvidencePress structured-index browser access timed out on this occasion; the indexed site search showed no matching result. A freshly completed direct Hexagon/EvidencePress catalog screen is therefore not claimed. Priority remains provisional. No external review or formal verification is claimed.
