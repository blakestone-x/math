# Exact quenched thermodynamic Green–Kubo limit for pinned disordered harmonic lattices

Candidate, 27 December 2026. Independent math/source and renewed priority review required. No public edits.

Source Cédric Bernardin, Thermal conductivity for a noisy disordered harmonic chain, J. Stat. Phys. 133 (2008), 417–433, DOI10.1007/s10955-008-9620-1, arXiv:0808.0660v1 https://arxiv.org/pdf/0808.0660. Section3 physical p6–7 presents a heuristic equality between the finite-periodic-volume quenched Green–Kubo iterated limit Eq7 and homogenized infinite-volume formula Eq9; Remark2 physical p15 explicitly says it is expected. Theorem1 already establishes existence of the latter λ↓0 limit. This companion establishes the exact intervening thermodynamic limit for every λ>0, a.s. over stationary ergodic disorder, hence the source's expected equality in the pinned model. Distinct from our separate strict homogeneous-comparator equality classification (same source/program, no extra count).

Material method prior: Bernardin, Homogenization results for a linear dynamics in random Glauber type environment, Ann. Inst. H. Poincaré Probab. Stat.48 (2012), 792–818 DOI10.1214/11-AIHP424, arXiv:1105.0495v2 https://arxiv.org/pdf/1105.0495, Theorem2 and Lemma12 printed pp23–25 prove the analogous quenched/homogenized Green–Kubo equality for a **different one-dimensional scalar conservative linear dynamics with random velocity-flip intensities**, using explicitly the degree-two polynomial closure and high-Laplace resolvent coefficient random-walk expansion. Thus neither the general strategy of quadratic closure nor a generic random-environment GK equality is new. Here the exact source is the earlier all-dimensional pinned harmonic lattice with random masses, correlated position Gibbs field, and momentum-coordinate rotation noise; the finite-time semigroup factorial locality proof below applies without large-λ restriction or analytic continuation. Related Dhar–Venkateshan–Lebowitz arXiv1009.3212v2 uses individual velocity flips and NESS, explicitly notes expected independence of boundary/quenched GK agreement; that is a distinct model and NESS not addressed here. Current repo gate exact 0808.0660 zero before the parent freeze, exact title zero. Conventional exact model and source searches found original and the cited related 2012 work, not exact theorem here; no exhaustive priority assertion.

## 1. Model and theorem

All dimensions d≥1, ν,ω,γ,β>0 fixed (strictly positive pinning). Let stationary ergodic law of masses m_x on Z^d satisfy 0<m_-≤m_x≤m_+<∞. For each N take the mass sample on F_N={0,...,N−1}^d, periodize it to the torus T_N^d. Write M=m^{-1}, normalized momentum π_x=p_x/√m_x, K=νI−ωΔ, B=S_{e_1}−S_{−e_1}. The source Hamiltonian drift A, neighbor-coordinate rotation noise S, L=A+γS and conditional Gibbs laws are exactly those in the parent strict comparison manuscript. For finite volume, K_N is the periodic lattice stiffness, and Gibbs q covariance β^{-1}K_N^{-1}; π independent product centered Gaussian variance β^{-1} independent of q. For infinite volume q covariance β^{-1}K^{-1}, same π. All components independent within q and π species. Use the same fixed nonzero common current normalization c_0 in both systems,
\[
 j_x=-c_0\sqrt{M_x}\,\pi_x\cdot(Bq)_x,\quad J_N=\sum_{x\in F_N}j_x .
\]
As in the parent, whether c_0=1 or ω is used in the printed source's competing displays makes no difference to equalities with consistent convention. We use source Eq7/9 Hamiltonian correlation normalization; any common temperature prefactor can be reinstated.

Let P_{N,t}^{m} and P_t^m be the conditional finite/infinite equilibrium dynamical semigroups, and ⟨·,·⟩_{N,m}, ⟨·,·⟩_m the corresponding conditional Gibbs inner products. Define
\[
 C_N(t;m)=N^{-d}\langle P_{N,t}^{m}J_N,J_N\rangle_{N,m},
\qquad
 F(t;m)=\sum_{z\in\mathbb Z^d}\langle P_t^{m}j_0,j_z\rangle_m .
\]
The finite-volume periodization is implicit on the left. Then on a single mass-law probability-one event, as N→∞,
\[
 C_N(t;m)\to \mathbb E^*F(t;m)\quad\text{for every real }t\ge0
\]
and the convergence is uniform on bounded time intervals. The infinite sum is absolutely convergent at each t and satisfies a uniform conditional polynomial bound on sum of absolute values (proved below). Consequently simultaneously for all λ>0,
\[
 \lim_{N\to\infty}\int_0^\infty e^{-\lambda t} C_N(t;m)dt
 =\mathbb E^*\int_0^\infty e^{-\lambda t}
     \sum_z \langle P_t^m j_0,j_z\rangle_m,dt .
\]
The right side is precisely source Eq9 before λ↓0, and by its prior Theorem1 the λ↓0 limit exists positive and finite. Adding identical source noise contribution γ/d gives κ^{11}(m)=κ_hom^{11} a.s. for the precise **iterated** limit N→∞ first, λ↓0 second, for periodized box samples of the fixed infinite mass realization. No interchange or simultaneous limit, no finite NESS, and no unpinned statement.

## 2. Exact degree-two coefficient dynamics

Use coordinates X_{x,i,a}=q_x^i or π_x^i, where i=1,...,d component and a denotes species. On either torus or infinite lattice let p_I=X_{x,i,a}X_{y,j,b} range over the degree-two monomials, using a fixed ordering to combine duplicates (using redundant ordered pairs also works). Each generator L maps such a monomial to a finite linear combination of degree-two monomials. More precisely
\[
 Lp_I=\sum_{I'}G_{I,I'}p_{I'},\qquad
 \sup_I\sum_{I'}|G_{I,I'}|\le K_0<\infty
\]
uniformly in the volume and admissible mass configuration. Every site occurring in I' is within graph distance one of some site of I. For the Hamiltonian A, this is immediate from A q_x^i=√M_x π_x^i, A π_x^i=−√M_x(Kq)_x^i, the bounded nearest-neighbor K coefficients, and Leibniz's rule. For S, each source bond-rotation vector field Y acts linearly on only two endpoint momentum coordinates. Its square on a product of two coordinates acts by replacing one or both of them by their corresponding bond partners, with bounded coefficients. Only a fixed number (depending on d) of incident bond-coordinate pairs affects a given monomial, so summing their squares with source fixed noise normalization gives the same uniform row bound and site locality. There is no constant or higher-degree term. This uses no regularity of disorder except mass bounds.

Consequently G is a bounded row operator on ℓ∞ arrays indexed by monomials. For the local polynomial j_x with row coefficient vector of ℓ¹ norm ≤C_0, formal generator powers (j_x)G^r have ℓ¹ norm ≤C_0 K_0^r and support in sites at distance at most r+1 of x. This support includes all mass coefficients used, allowing a fixed extra lattice-unit margin if needed for the last application.

These are actual semigroup expansions, not formal series. Every monomial has uniform conditional Gibbs L² norm ≤C_1, by pinning covariance bounded above β^{-1}/ν and Gaussian moments. Finite and infinite Gibbs conditional stationarity is the source equilibrium construction (Appendix, physical pp15–17). In the pinned setting it also follows directly from the usual weighted ℓ² SDE for the infinite dynamics: exponential lattice weights give a.s. finite q,π norm, linear finite-range drift and edge rotations have globally Lipschitz coefficients with uniformly bounded adjacent weight ratios, and the sum of squared noise-vector norms is bounded by C times the weighted state norm squared. Thus standard Hilbert-space SDE existence holds; source Gibbs invariance or finite-volume approximants give stationary process. For each local polynomial, Dynkin identity in L²(μ_β) follows by localization and Gaussian stationary moments (its generator and martingale coefficients are local quadratic, hence square integrable on finite time intervals).

The array Q_I(t)=P_t p_I of L² functions therefore solves the integral equation Q(t)=p+∫_0^t G Q(s)ds, either finite or in ℓ∞-indexed L² arrays. Semigroup contraction gives sup_I ||Q_I(t)||_2≤C_1, so the equation is unique among locally bounded arrays by iterating the integral equation (remainder ≤C_1'(K_0t)^r/r!→0). The series e^{tG}p solves it, with absolute L² norm convergence of each row by the same bound. Thus for every x and t≥0,
\[
 P_t j_x=\sum_{r=0}^\infty\frac{t^r}{r!} L^r j_x
\]
in the respective conditional L², with total coefficient ℓ¹ ≤C_0 e^{K_0t}. Denote the truncation through degree r=R applications by P_t^{[R]}j_x (R is series order, not polynomial degree). The coefficient ℓ¹ error is at most
\[
 C_0 E_R(t),\quad E_R(t)=\sum_{r>R}(K_0t)^r/r!,
\]
uniform torus/infinite and disorder. At fixed t this tends to zero as R→∞, uniformly for t in bounded intervals.

## 3. Summed correlation control without any disorder mixing

For a single monomial p_I, its conditional equal-time inner product with j_z is zero unless it is mixed π_a^i q_b^j and the momentum site a equals z (and matching component); this is independent Gaussian momentum parity and independence of q and π. Pure ππ or qq terms give zero. For the possible nonzero term its magnitude is uniformly bounded by C via Cauchy–Schwarz. Hence
\[
 \sum_z |\langle p_I,j_z\rangle|\le C
\]
uniformly in I and all settings (torus summation over distinct sites). Termwise summation of the absolutely convergent coefficient expansion therefore yields, for each t, absolute convergence of the infinite correlation sum and the error estimate
\[
 \sum_z |\langle (P_t-P_t^{[R]})j_x,j_z\rangle|
 \le C E_R(t)
\]
for both finite and infinite systems. For the truncated expansion only j_z with z within distance R+1 of x can pair nontrivially.

For uniform all-time control choose R(t)=ceil[a(1+t)] with constant a≥max(1,2eK_0). Using r!≥(r/e)^r, E_{R(t)}(t)≤2^{-R(t)}. Thus the true sum outside the radius R(t)+1 is at most C even for arbitrarily large t. Inside, the distinct j_z are orthogonal in conditional equilibrium L² because each contains exactly one momentum at site z; their squared norms are uniformly bounded, regardless of mass correlations or position Gibbs correlations. Normalize the nonzero j_z to an orthonormal set (zero ones irrelevant). Bessel inequality and semigroup L² contraction give
\[
 \sum_{z:\operatorname{dist}(x,z)\le R(t)+1}
       |\langle P_tj_x,j_z\rangle|
 \le C\big(1+R(t)\big)^{d/2}||P_tj_x||_2
 \le C'(1+t)^{d/2}.
\]
This counts at most C(1+R)^d lattice sites, valid also when torus radius wraps or covers all sites. Combined bound:
\[
 \sum_z |\langle P_tj_x,j_z\rangle|
 \le C''(1+t)^{d/2}
\]
uniform in all admissible environments, sites, finite/infinite, and t≥0. This avoids a possible problematic e^{K_0t} factor when exchanging expectation, spatial sum and time integral at small λ. It holds conditional on the disorder and suffices for absolute Fubini at every λ>0.

## 4. Thermodynamic periodization and ergodic spatial average

For fixed R,t let F_R(t;m) be the sum of correlations with P_t^{[R]}j_0 in the infinite system. This is a bounded local measurable function of the environment: coefficient expansion uses only masses in the fixed radius R+O(1); Gibbs covariance is independent of masses, and only finitely many current terms pair nontrivially. It is polynomial in t of degree≤R, with bounded local measurable coefficients. In finite volume define the analog F_{N,R}(t;m;x) for current at x in periodized sample.

If x has distance at least R+3 from the boundary of F_N, expansion coefficients through R agree exactly with the infinite ones at translated environment τ_xm after identifying local sites (no wrap used in dynamics or current). The corresponding torus and infinite Gibbs moments converge uniformly for all the finitely many relative site offsets in these expansions as N→∞. Indeed K=k_* I−ω Q, k_*=ν+2dω, lattice adjacency Q with norm2d, and the same for K_N,Q_N. Inverse covariance as Neumann series in ωQ/k_* has exponentially bounded tail (ratio 2dω/k_*<1). At any fixed relative offset, torus and infinite adjacency powers count identical paths for all fixed lengths once N exceeds twice the length plus the offset. Thus the covariances converge (even exponentially at bounded offsets); π covariances identical, and Gaussian fourth moments reduce by Wick pairings. Uniform mass bounds and fixed finite series support give
\[
 \sup_{x:\operatorname{dist}(x,\partial F_N)\ge R+3}
 |F_{N,R}(t;m;x)-F_R(t;\tau_xm)|\to0
\]
uniform in environment for fixed R and uniformly in bounded t intervals. For fixed R the boundary fraction tends to zero and both functions are uniformly bounded there. Hence
\[
 N^{-d}\sum_{x\in F_N}F_{N,R}(t;m;x)
   -N^{-d}\sum_{x\in F_N}F_R(t;\tau_xm)\to0.
\]
The multiparameter pointwise ergodic theorem for rectangular cubes of a stationary ergodic Z^d action implies the latter spatial average tends to E^*F_R(t;m), a.s.; no iid, mixing or rate needed. To obtain one probability-one event, for every integer R apply it to the finitely many t-polynomial coefficient functions of F_R, then intersect over countably many R. This gives convergence for all t simultaneously, uniform on each bounded time interval for each fixed R.

Finally
\[
 C_N(t;m)=N^{-d}\sum_x\sum_z\langle P_{N,t}^m j_x,j_z\rangle_{N,m}.
\]
Replacing by its R-truncated version costs ≤C E_R(t) uniformly N,m. Likewise |F(t;m)−F_R(t;m)|≤C E_R(t). On the common probability-one event, take N→∞ then R→∞. Because E_R(t) is uniformly small for t in bounded intervals, this yields exactly the stated C_N→E^*F, uniformly on every such interval.

## 5. Laplace limits and source scope

The polynomial all-time envelope of Section3 gives |C_N(t;m)|≤C(1+t)^{d/2} and |F(t;m)|≤C(1+t)^{d/2}, and bounds sum of absolute terms even before averaging. Thus dominated convergence at each λ>0 and absolute Fubini give the iterated quenched formula for all λ simultaneously on the same event. In fact direct Cauchy–Schwarz in finite volume also yields |C_N(t;m)|≤N^{-d}||J_N||_2²≤C by orthogonality, but the stronger conditional summation envelope was needed to justify the infinite source expression without relying on cancellations before the expectation. Source Theorem1 now supplies the λ↓0 limit of the common homogenized expression. This establishes exact equality of Eq7 and Eq9 for periodized box samples, bounded stationary ergodic masses, all d and ν>0. Combining with the separate strict comparison gives the corresponding quenched iterated conductivity strictly below the homogeneous harmonic-mean-mass value for nonconstant environments. No actual equality with laboratory transport, finite-N nonequilibrium reservoirs, simultaneous λ_N↓0, exchange of λ and N, or unpinned extension asserted.