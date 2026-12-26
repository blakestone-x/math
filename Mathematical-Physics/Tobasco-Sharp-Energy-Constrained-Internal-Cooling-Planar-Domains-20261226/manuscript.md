# Sharp energy-constrained cooling of an internally heated disc

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [geometry-audit.md](geometry-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 790d83cc2e0c3da139c58f3135479edd97932a641d7c344347e693bebc8a4db4. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). Editorial source-class clarification and neutral upper-construction wording applied after audit. The full exact weak class is proved in its companion. Mandatory current prior: Braga–Fantuzzi arXiv:2608.14334v2 Thms.5.1–5.2 gives the stronger steady lower order log²Pe/Pe², as compared with the original source; see [related-prior credit](prior-credit.md).

Candidate for independent mathematical and priority audit. Ian Tobasco, *Optimal cooling of an internally heated disc*, arXiv:2110.13291v2, DOI 10.1098/rsta.2021.0040, §1 p4 and §5 p26 explicitly ask whether the Pe^-1 energy-constrained cooling upper scale is sharp for the constant unit source. The source's lower bound is Pe^-2 (Prop2.2). This note establishes the sharp two-sided order Pe^-1, even with unsteady velocities in the lower bound and steady no-slip velocities in the upper. It does not prove a limiting leading constant or that global optimizers are rolls. It concerns a dimensionless passive advection-diffusion PDE, not a Navier–Stokes velocity constraint or physical device validation. Enstrophy-constrained cooling is a different problem.

## 1. Model and theorem

D is the unit disk, |D|=π; spatial integrals may be normalized by |D|, denoted a bar. Let T solve
\[
T_t+u\cdot\nabla T=\Delta T+1,\qquad T|_{\partial D}=0,
\qquad \operatorname{div}u=0,\quad u\cdot\nu=0.
\]
Take any fixed L² initial temperature. Write time average over [0,t] as A_t and long-time upper average as limsup A_t. Let Pe²=limsup A_t \overline{|u|²}, finite. The precise source admissible class uses mean-square velocity and energy-class, no-slip or no-penetration; below the lower proof applies whenever the usual weak energy solution and renormalized identities hold, in particular u∈L²_loc(time;H¹(D)) with no penetration, or smooth velocities. The full source-admissible L² velocity class is covered by the independently audited [weak-solution addendum](weak-addendum.md). The upper uses smooth steady no-slip velocities. There exist numerical c,C>0 such that for Pe≥1
\[
\frac c{1+Pe}\le \limsup_{t\to\infty} A_t\overline{|\nabla T|²},
\qquad
\inf_{u:\overline{|u|²}=Pe²}\limsup_{t\to\infty} A_t\overline{|\nabla T|²}
\le \frac C{Pe}.
\]
The first bound even holds along any convergent subsequence of finite averages for which velocity energy stays bounded by Pe²+o(1), hence for liminf. Consequently the infimum over time-dependent or steady no-slip controls, as well as over no-penetration controls, is comparable to Pe^-1. No minimizer existence or exact limit is asserted.

## 2. Nonlinear truncation lower bound, no roll assumption

First take nonnegative initial condition T0=0. By the energy method, T≥0, and sup_{t≥0}||T(t)||₂≤C independently of the velocity: the advective term cancels, multiply by T and use Cauchy-Schwarz/Poincaré. In detail d||T||₂²/dt+||∇T||₂²≤C, and a uniform bound follows by Poincaré. The energy identity yields
\[
A_t\overline{|\nabla T|²}=A_t\overline T+O(t^{-1}).
\]
For arbitrary L² initial data the difference from the solution with zero initial data solves the homogeneous problem; its L² norm decays by Poincaré and its total ∫||∇difference||² is bounded by initial L² energy. Therefore both long-time gradient energy averages agree by Cauchy-Schwarz and the uniform average energy bound. It suffices to work with the zero-initial, nonnegative solution.

Fix a nonzero smooth nonnegative φ compactly supported in D. For a>0 take a smooth nondecreasing concave function ζ_a on [0,∞) satisfying ζ_a(0)=0, ζ_a'=1 on [0,a], ζ_a'=0 on [2a,∞), 0≤ζ_a'≤1 and 0≤ζ_a≤2a. Such functions result by integrating a smooth nonincreasing cutoff. Chain rule gives in distributions
\[
\partial_t\zeta_a(T)+u\cdot\nabla\zeta_a(T)-\Delta\zeta_a(T)
=\zeta_a'(T)-\zeta_a''(T)|\nabla T|²\ge 1_{\{T\le a\}}.
\]
For smooth solutions immediate. For the weak energy class u∈L²_loc H¹ in d=2, T∈L∞_loc L²∩L²_loc H¹, hence u,T∈appropriate local spaces and uT∈L^r_loc for some r>1. The renormalization can be obtained by spatial smoothing: divergence-free transport commutator [u·∇, convolution]T→0 in L¹_loc since u∈L²_t W^{1,2}_x and T∈L²_t L²_x, using standard translation continuity and the divergence cancellation (proof: commutator norm ≤C||∇u||_{L²}||T||_{L²}; approximate u,T by smooth functions in these norms). On compact interior cylinders, smoothed equation's time derivative is locally integrable, permitting scalar chain rule, and ζ_a'' bounded for fixed a. Strong convergence of smoothed gradients in L² and dominated convergence of ζ_a'', plus bounded ζ_a', passes the diffusion term. The test φ has compact support, avoiding boundary renormalization. Positivity and energy equality are standard for this class; if a broader velocity class is considered, require their validity and renormalization, not an unsupported lower claim for arbitrary distributional solutions.

Integrate the displayed inequality against φ in space and over time. Write E_t=A_t\overline T. The source side is at least \overline φ −||φ||∞ E_t/a, by the Markov inequality for T≥0. The diffusion side after integration by parts is bounded in absolute value by 2a\overline{|Δφ|}, the advective side by 2a (A_t\overline{|u|²})^1/2(\overline{|∇φ|²})^1/2, and time boundary by 4a||φ||∞/t. Thus for every a>0,
\[
\overline\phi-\|\phi\|_\infty E_t/a
\le 2a\left[\overline{|\Delta\phi|}
 +(A_t\overline{|u|²})^{1/2}(\overline{|\nabla\phi|²})^{1/2}
 +2\|\phi\|_\infty/t\right].
\]
This finite-time inequality is the key. If E_t>0 choose a=2||φ||∞E_t/\overline φ. Then left side ≥\overline φ/2, so
\[
E_t\ge \frac{(\overline\phi)^2}{8\|\phi\|_\infty
[\overline{|\Delta\phi|}+(A_t\overline{|u|²})^{1/2}(\overline{|\nabla\phi|²})^{1/2}+2\|\phi\|_\infty/t]}.
\]
The E_t=0 case is impossible for t>0 by sending a→0 in the prior inequality. This gives desired lower by energy equality. Notice the essential advantage of concave clipping: the positive source survives on the low-temperature set, diffusion produces a favorable nonnegative defect, and the test transport sees a scalar bounded by O(E_t), not its potentially larger L² norm. This overcomes the source's Pe^-2 linear variational lower bound.

## 3. Independent matching upper: radially branching flow with amplitude balancing

The source Prop5.1 asserts the Pe^-1 upper scale. We give an independent elementary construction using the source's azimuthal branching idea (§4) with different paired amplitudes, and obtain a matching rigorous bound; no claim of a published error or accepted erratum is made.

Choose integer K≥4. Define frequencies k_j=2^jK and wavelengths l_j=1/k_j, and distances x_j=(1/2)2^(-3j/2) from boundary, radii r_j=1−x_j. Let J be the largest integer j≥0 for which l_j≤x_j. Then 1≤x_J/l_J<√2 and x_J∼K^-3. Put δ_j=r_(j+1)−r_j∼x_j for j<J, δ_J=x_J. In each transition I_j=[r_j,r_(j+1)], choose two smooth functions χ_j and χ_(j+1) of r as cosine and sine of a smooth angle increasing from 0 to π/2 and flat at both ends. Hence χ_j²+χ_(j+1)²=1, |χ'_i|≤C/δ_j, with other χ zero on I_j. In bulk r≤r0=1/2 put χ0=1 and all other χ=0. On last layer I_J=[r_J,1] choose χ_J smoothly decreasing from 1 to 0, flat at ends, and others zero. These definitions patch smoothly for r>0. In every transition the active wavelengths are comparable; l_j≲δ_j throughout.

In polar coordinates (r,θ), define the streamfunction and test scalar
\[
\psi=\sqrt2\, r^{3/2}\sum_{j=0}^J \chi_j(r)\sqrt{l_j}\cos(k_j\theta),
\qquad
\eta=\frac{r^{1/2}}{\sqrt2}\sum_{j=0}^J \chi_j(r)\sqrt{l_j}\sin(k_j\theta).
\]
Set u=∇^⊥ψ with polar components u_r=−r^-1 ∂_θψ and u_θ=∂_rψ. The sign convention is fixed here. The scalar η has zero trace at outer boundary and u is no-slip there since χ_J=χ'_J=0. Near r=0, ψ=O(r^{3/2}), u=O(r^{1/2}), η=O(r^{1/2}), with fixed K; the H¹ derivatives of u and η are O(r^-1/2), square integrable against r dr. Thus u∈H¹ divergence-free, η∈H¹_0. Smooth center modification is discussed below. This construction balances velocity and test amplitudes: unlike the usual roughly unit radial velocity and unit-amplitude test, each shell has velocity amplitude l_j^-1/2 and test amplitude l_j^1/2.

### Norm estimates
Use at most two active modes and direct differentiation. Bulk:
\[
\|u\|_{L²(r\le1/2)}²+\|\nabla\eta\|_{L²(r\le1/2)}²\le C/l_0=CK.
\]
For example u_r=√2 r^{1/2} l_0^-1/2 sin(k0θ), u_θ=(3/√2)r^{1/2}l_0^1/2 cos, radial gradient of η scales r^-1/2 l_0^1/2 and angular gradient r^-1/2 l_0^-1/2. On I_j, r≥1/2, so each squared norm integrand is bounded by C(l_j^-1+l_j δ_j^-2); integrating yields C(δ_j/l_j+l_j/δ_j). Since l_j≲δ_j, latter ≤Cδ_j/l_j. The geometric sum ∑_{j=0}^J δ_j/l_j ≤CK∑2^-j/2≤CK. Including normalization by area, both norm squares are bounded by CK.

### Advection defect in H^-1
Let B=uη−(r/2)e_r, so div B=u·∇η−1. At every r, azimuthal mean of u_rη is r/2 ∑χ_j², by angular orthogonality. Thus mean radial residual b(r)=r/2(∑χ²−1) is zero outside last layer and has squared L² norm ≤Cδ_J.

Write B_r=b+B_r^osc. On any I_j, B_r^osc is a finite sum of nonconstant trigonometric frequencies 2k_i or k_i±k_h for the active indices i,h. Every nonzero frequency is at least k_j, coefficients are O(r), and their radial derivatives are O(1+δ_j^-1). Indeed products in u_rη have coefficient r χ_iχ_h √(l_h/l_i), with active ratio between 1/2 and 2. Thus the zero-mean angular antiderivative C(r,θ)=∂_θ^-1 B_r^osc satisfies
\[
|C|\le Cr l_j,\qquad |\partial_r C|\le C l_j(1+r/\delta_j).
\]
Here C in bounds denotes numerical constants rather than the antiderivative. In bulk the same statements hold without δ_j terms, since only χ0=1. The tangential residual is B_θ=u_θη, bounded by C l_j(r+r²/δ_j), by the radial derivative of ψ and the amplitude ratio. In bulk omit δ term.

Subtract the divergence-free field ∇^⊥Φ with Φ=−r C; its radial component is B_r^osc and tangential component is −∂_r(r C). The potential is H¹ on D: near center C=O(r l0), so Φ=O(r²), first derivatives O(r) with fixed frequencies; the smooth matching away from center is inherited from χ. The difference W=B−∇^⊥Φ has radial component b and tangential component B_θ+∂_r(r C). Thus div W=div B in distributions. Integrating the squared bounds gives
\[
\|W\|₂²\le C\left[l_0²+\sum_{j=0}^J l_j²/\delta_j+\delta_J\right]\le C K^{-2}.
\]
The last inequality follows from l_j²/δ_j∼K^-2 2^-j/2 and δ_J∼K^-3. Therefore ||u·∇η−1||_{H^-1_0(D)}≤CK^-1, where norm is dual to ||∇v||₂. This does not require pointwise advection approximation or streamlines connecting to boundary, and includes all adjacent frequency cross terms.

## 4. Steady PDE comparison and optimization

For the constructed u and test η, put U=λu, where λ=Pe/(\overline{|u|²})^1/2, and test h=η/λ. Let T_* be the weak steady Dirichlet solution of −ΔT_*+U·∇T_*=1. Existence/uniqueness follows from Lax–Milgram and skewness of incompressible advection; the constructed U is bounded for fixed K and λ, even at center. Subtract the equation for h and test by T_*−h:
\[
\|\nabla(T_*-h)\|₂\le \|1-u\cdot\nabla\eta\|_{H^{-1}}+\|\nabla h\|₂.
\]
Then triangle and square give
\[
\overline{|\nabla T_*|²}\le C\left[K^{-2}+\frac{\overline{|u|²}\,\overline{|\nabla\eta|²}}{Pe²}\right]\le C(K^{-2}+K²/Pe²).
\]
Take K∼Pe^1/2 for Pe≥16; smaller Pe≥1 use any fixed smooth nontrivial flow rescaled to exact energy and the coercive uniform steady energy bound, adjusting constant. The comparison with transient solution for the same steady flow and any L² initial data follows from the homogeneous difference energy argument in §2.

If smooth velocities at center required, replace ψ,η by multiplying each by a smooth radial cutoff which vanishes r≤ρ and equals one r≥2ρ. In fixed K, u_ρ and η_ρ converge respectively in L² and H¹, and their product converges in L² (indeed all velocities locally O(r^1/2) including cutoff derivative O(ρ^1/2); η similarly). Thus the residual H^-1 bound, exact energy rescaling and comparison persist by choosing ρ sufficiently small depending on K. The resulting streamfunction is smooth on the closed disk, with no-slip outer boundary. No lack of regularity at the origin is used to achieve the scaling.

## 5. Scope and source/priority notes

Tobasco arXiv2110.13291v2 §1 explicitly gives upper Pe^-1 and lower Pe^-2, and asks whether the upper scale is sharp for all unsteady controls. The proof above matches the scaling in the actual kinetic-energy constraint Pe²=mean |u|², not enstrophy. The source attributes the roll scaling prediction to its reference [39] and proves the branching method for enstrophy. Both are credited; this theorem closes the scaling-order gap, not the claimed asymptotic constant or optimizer geometry. The independent upper uses the source's basic azimuthal branching idea, not a novelty claim for branching itself. The distinctive contributions are nonlinear concave temperature truncation for the lower and amplitude-balanced dyadic branching for an independent matching upper.

Conventional primary title/author/energy-constrained cooling searches retrieved the 2022 source, the earlier Doering–Tobasco wall-to-wall work and balanced source-sink analysis, not a matching sharp internally heated disk lower. The balanced source case has different scaling and does not overlap the positive-source argument. Live repo code exact 2110.13291 zero matches immediately before freeze. Direct specialized archive checks and independent audits remain required; no unconditional priority claim. No external writes.