# Spectral heat content on every bounded Lipschitz domain under Sarkar's exact tail assumption

Independently internally audited direct stochastic transfer; see prior evidence below. Primary source Rohan Sarkar, *Small time asymptotics of spectral heat content of isotropic processes*, arXiv:2512.08595v4, November27, 2026, https://arxiv.org/pdf/2512.08595. Source Assumption1.1 and Theorem1.1 printed p2 prove first-order perimeter limit (Eq1.2) for bounded C^{1,1} domains. Printed p4 lines244–254 explicitly identifies lack of tubular parametrization for C^{1,κ}, 0<κ<1, gives only bounds in Theorem6.1 for general isotropic processes on domains specified by level sets of C^{1,κ} functions, and says validity of Eq1.2 remains open for C^{1,κ} domains even for Brownian motion. Here prove exact Eq1.2 under *unchanged* stochastic assumptions for all bounded Lipschitz domains, in particular every C^1 and C^{1,κ} domain, and quantitative C^{1,κ} error if path moments available. No reliance on global signed-distance differentiability, Markov property or Lévy structure. Source Proposition5.1 lower bound already covers every finite-perimeter open set; new proof gives matching upper through local graph threshold. Existing leading Brownian smooth, convex/polygon, Gaussian and stable-process smooth results credited through source references and discussion. Related Grzywny–Park–Song, arXiv:1705.09463, treated Lipschitz domains for bounded variation Lévy processes under different drift/scale hypotheses (linear Lévy-perimeter law); Park–Song and later isotropic Lévy heat-content perimeter results under C^{1,1} credited. Distinguish ordinary/free heat content (positions at endpoint only) and heat trace from spectral/killed heat content (whole trajectory survival); BV perimeter results for the former do not automatically imply the latter. Current exact repo search 2512.08595 hit only two prior-audit files in Acuna–Valverde–Park–Song killed stable third-term packet, not this Sarkar Lipschitz result. Conventional current exact searches and indexed specialty terms returned source and related earlier results, no exact broader theorem located; full archive priority not guaranteed. No public/external submission.

**Essential prior:** Kiderlen–Rataj arXiv:2504.03339v1 (4 April 2025), Theorem2(ii), Corollary3, and final DOI10.1515/acv-2025-0047 Theorem5(ii)/Corollary6 already establish compact-Q morphological first variation under the Minkowski criterion. The geometric mechanism predates Sarkar's first preprint. The direct stochastic transfer and quantitative C^{1,κ} remainder are the distinct scope here; no first geometric result is claimed. See [prior editorial](Prior-Art.md) and [universal criterion](Exact-Universal-Inner-Minkowski-Criterion.md).

## Theorem

Let X=(X_s)_{s≥0} be an Rd-valued càdlàg process under P_0, X_0=0, whose law is invariant under all orthogonal transformations of Rd. Set P_x as the translated path law x+X (exact source translation invariance). Let Ω be bounded open Lipschitz domain: boundary is compact and admits finitely many local Lipschitz graph charts with Ω lying on one side. Multiple components permitted whenever this boundary condition holds. For t>0 define
  Q^X_Ω(t)=∫Ω P_x(τ_Ω>t)dx,   τ_Ω=inf{s≥0:X_s∉Ω},
  µ(t)=E_0[ min(1, sup_{0≤s≤t} X_s^(1)) ].
Assume source Assumption1.1 exactly: for every η>0,
  P_0(sup_{s≤t} X_s^(1)>η) = o(µ(t)) as t↓0.
Interpret the limit along µ(t)>0 as necessary; a process identically zero on an initial interval has trivial zero heat loss and no defined ratio there. Then
     |Ω|−Q^X_Ω(t)=Per(Ω) µ(t)+o(µ(t)).
No independence of increments, temporal stationarity, path continuity beyond càdlàg, or integrable untruncated supremum is required. The perimeter is De Giorgi perimeter, equal to H^(d−1)(∂Ω) for bounded Lipschitz domain.

Moreover if Ω has C^{1,κ} boundary, 0<κ≤1, there are constants CΩ,η0>0 such that for all t,
 | |Ω|−Q^X_Ω(t)−Per(Ω)µ(t) |
 ≤ CΩ [ E(R_t^(1+κ) ; R_t≤η0) + P(R_t>η0) ],
where R_t=sup_{s≤t}|X_s|_2. This bound needs no tail assumption (it is useful under it). If X is additionally H-selfsimilar with E R_1^(1+κ)<∞, then µ(t)=t^H E sup_{s≤1} X_s^(1)+O(t^{H(1+κ)}), and
 Q^X_Ω(t)=|Ω|−Per(Ω)t^H E sup_{s≤1} X_s^(1)+O(t^{H(1+κ)}).
For standard isotropic Brownian motion H=1/2 and E sup B=√(2/π), this supplies exact coefficient and remainder O(t^{(1+κ)/2}) for C^{1,κ} domains. For d-dimensional fBM H∈(0,1), independent coordinates, the same holds with its one-dimensional expected maximum. Those corollaries are mathematical path survival laws; no PDE for non-Markovian fBM claimed.

## 1. Tail and truncated moment estimates

For every sample path R_t finite by càdlàg compact-time boundedness. By symmetry and union over coordinate positive and negative suprema,
 P(R_t>η)≤2d P(sup_{s≤t}X_s^(1)>η/√d)=o(µ(t))
for each fixed η>0. On R_t≤η≤1,
 R_t≤Σ_{i=1}^d [sup_{s≤t} X_s^(i)+sup_{s≤t}(−X_s^(i))].
All terms nonnegative since X_0=0, each ≤1 on this event, so
 E[R_t;R_t≤η]≤2d µ(t).                              (1)
This estimate is EXACTLY why no finite E R_t is needed. Also µ(t)→0 by right-continuity and bounded convergence. For any unit vector v, N_t(v)=sup_{s≤t} v·X_s has same law as source's coordinate supremum. On R_t≤η≤1, N_t(v)≤η. Thus
 E[N_t(v);R_t≤η]=µ(t)−E[min(1,N_t(v));R_t>η],
 so |E[N_t(v);R_t≤η]−µ(t)|≤P(R_t>η)                 (2)
uniformly in v. Even if the expectation of untruncated N_t(v) is infinite, the displayed truncated expectations are finite.

## 2. Local graph representation of exit volume

Choose a finite Lipschitz atlas of boundary cylinders U_j. In each orthonormal coordinate system write Ω∩U_j={ (p,z): z<g_j(p) }∩U_j with g_j Lipschitz (flip orientation if necessary). Here p∈R^(d−1). Shrink to open nested neighborhoods V_j with compact closure inside U_j still covering ∂Ω. Choose nonnegative smooth compactly supported functions χ_j inside U_j with sum 1 on some fixed neighborhood of ∂Ω, each support inside a smaller cylinder with positive distance to U_j's edges. This can be obtained by finite partition of unity on a neighborhood of compact ∂Ω. If convenient take a still smaller support so its projection lies compactly in the base of the graph chart; finite covering by such nested cylinders is always possible. Fix η0>0 small compared with all margins, chart Lipschitz constants and width of the neighborhood on which Σχ_j=1. More explicitly require that whenever χ_j(x)≠0, dist(x,∂Ω)≤η0, and |z|≤η0, the point x+z remains in U_j, its base coordinate stays in the graph domain, and its graph point of same base lies within the chart. Such a common η0 exists by positive margins and compactness; graph bases can be enlarged a fixed amount within each original cylinder. Also choose η0≤1. 

If R_t≤η≤η0, a point x∈Ω exiting by t must satisfy dist(x,∂Ω)≤η. Indeed some x+X_s lies in complement; the straight segment from x toward this point meets the boundary within length η. For càdlàg paths exit time defined as inf of closed-complement hits is attained whenever finite: sequence of complement times descending to inf and right continuity implies value at inf in closed complement. Thus the heat loss on the small-path event is the sum of χ_j-weighted exit volumes, with no interior contribution farther from boundary.

Work in one chart, suppress j. Write x=(p,g(p)−r), vertical interior depth r>0. The coordinate transformation from (p,r) has exact Lebesgue Jacobian1 by Fubini translation in the last coordinate; no differentiability of g required. For a small path whose shifts remain in U, exit iff there is s≤t such that
 r≤X_s^d + g(p)−g(p+X_s').
Let
 M_t(p)=sup_{s≤t}[X_s^d+g(p)−g(p+X_s')].
It is nonnegative because s=0, and ≤C_g R_t with C_g=1+Lip(g). For r<M_t(p), there is a time with strict inequality so exit; r>M_t(p) none; the exact fate at r=M_t(p) can depend on whether supremum attained, immaterial for vertical Lebesgue integration (single value). Càdlàg plus continuity g ensures measurability of supremum via countable rational times and terminal t. Thus on R_t≤η the chart's weighted exit volume is exactly
   ∫ dp ∫_0^{M_t(p)} χ(p,g(p)−r) dr.                 (3)
Here p ranges over compactly contained base region containing projection of χ's support, with margin sufficient to evaluate g(p+X'_s); outside support all χ terms vanish. This formula includes artificial chart boundaries correctly: if χ at a point on the lower normal ray is nonzero and r≤M_t(p)≤C_gη0, the chosen small margins ensure it and its whole trajectory are in the chart; if χ vanishes, integrand zero. The reverse implication exit⇒r≤M similarly holds since all shifted points in chart. The chart orientation follows from orthogonal invariance of X under coordinate rotation/reflection, although argument is pathwise in each rotated coordinates.

Define χ_0(p)=χ(p,g(p)). Since χ smooth globally Lipschitz,
 | ∫_0^M χ(p,g(p)−r)dr −χ_0(p) M |
 ≤ (Lip χ) M²/2 ≤ C R_t².                            (4)
The p-base is bounded and fixed. After expectation on R_t≤η, its integrated error is ≤C η E[R_t;R_t≤η]≤C η µ(t) by (1). This proves chart overlap is handled by a fixed smooth partition, not by adding whole chart strips and double counting.

Heat loss on R_t>η is between 0 and |Ω| P(R_t>η), hence o(µ(t)) at fixed η by §1. Likewise we may ignore such paths in (3) with this uniform global bound.

## 3. Linearization at almost every base point and exact isotropic coefficient

Lipschitz g differentiable for Lebesgue-a.e. p by Rademacher. For those p define
 ω(p,η)=sup_{0<|h|≤η} |g(p+h)−g(p)−∇g(p)·h|/|h|,
where shifts stay inside enlarged graph base. It tends to zero as η↓0 and bounded by 2 Lip g. Arbitrary definition at null nondifferentiability set has no effect. It is measurable by countable dense h and continuity in h.

Compare M_t(p) to
 N'_t(p)=sup_{s≤t}[X_s^d−∇g(p)·X'_s]
        =√(1+|∇g(p)|²) N_t(v(p)),
where v(p)=(-∇g(p),1)/√(1+|∇g(p)|²) is outward unit normal. On R_t≤η,
 |M_t(p)−N'_t(p)|≤ω(p,η)R_t.                        (5)
This follows by taking the sup of the uniform-in-s Taylor difference; does not require uniform differentiability across all p. Taking expectations and (1), then multiplying χ_0 and integrating p, the normalized error is at most 2d∫χ_0(p) ω(p,η)dp, tends to zero by dominated convergence as η↓0.

By (2), for fixed η,
 E[N'_t(p);R_t≤η]/µ(t)→√(1+|∇g(p)|²),
uniformly at differentiable p because ∇g bounded and isotropy exact. Hence the leading weighted chart coefficient is
 ∫ χ_0(p)√(1+|∇g(p)|²) dp
 = ∫_{∂Ω∩U_j} χ_j(x) dH^(d−1)(x),
by the area formula for Lipschitz graphs. Summing charts yields Per(Ω) because Σχ_j=1 on ∂Ω, and Lipschitz perimeter equals surface measure. Combining (3)–(5), large-path bound, and then taking t↓0 at fixed η shows
 limsup_{t↓0} | (|Ω|−Q^X_Ω(t))/µ(t)−Per(Ω) |
 ≤ Cη + 2d Σ_j ∫χ_{j,0} ω_j(p,η)dp.
Take η↓0 to get zero. This proves full Theorem1.1 perimeter conclusion under identical stochastic hypotheses for every bounded Lipschitz domain, including source's open C^{1,κ} class. d=1 graph base is 0-dimensional discrete boundary points and the same proof with counting area measure (or direct interval thresholds) applies. No finite-perimeter-only extension asserted because cracked domains show exit heat can see boundaries not counted by BV, and chart property is essential.

## 4. Quantitative C^{1,κ} version

Take fixed η0 as in §2, η0≤1. For C^{1,κ} graph, Taylor's theorem with Hölder derivative gives
 |g(p+h)−g(p)−∇g(p)·h|≤C|h|^(1+κ),
so on R_t≤η0, error (5) bounded by C R_t^(1+κ). The smooth cutoff weighting error (4) is O(R_t²)≤C R_t^(1+κ) for R_t≤1, κ≤1. The error in expected normal supremum (2) bounded by P(R_t>η0) uniformly; global large-path error similarly. Summing all chart constants yields
 | |Ω|−Q(t)−Per(Ω)µ(t) |
 ≤ C [ E(R_t^(1+κ);R_t≤η0)+P(R_t>η0) ].
This is a deterministic bounded-domain error bound without asymptotic tail assumption. For H-selfsimilar process with E R_1^(1+κ)<∞, R_t has law t^H R_1, so first term ≤t^{H(1+κ)} E R_1^(1+κ), second ≤η0^-(1+κ)t^{H(1+κ)}E R_1^(1+κ). Likewise if M_1^*=sup X_s^(1), E M_1^* finite and
 0≤t^H E M_1^*−µ(t)=E[(t^H M_1^*−1)_+]
 ≤ E[(t^H M_1^*)^(1+κ)].
This gives stated direct expansion and all indicated corollaries. Brownian and fBM compact-time sup moments finite via standard Gaussian supremum concentration; no need for Markov in the proof.

## Conclusion

The source-described regularity extension is established directly (with geometric first variation already prior) by Lipschitz chart localization (vertical depth, pathwise supremum, Rademacher, and exact isotropy), not by global reach or normal tubular differentiability. Exact same process assumption as source, stronger class of domains and quantitative Hölder remainder. Separate second-order smooth-domain fBM geometry to be pursued as a distinct companion rather than claimed here. No priority certainty, no physical heat-device claim.
