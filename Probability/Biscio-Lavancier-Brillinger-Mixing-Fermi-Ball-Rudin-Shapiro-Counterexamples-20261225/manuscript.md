# Third-order failure of Brillinger mixing for stationary Fourier determinantal processes: the three-dimensional Fermi ball and a one-dimensional example

Release note: only audit/provenance status updated from exact original SHA-256 f7ff56745e74954084ff07b08ac227d30a452eb6926dfb7d9014be9a2b74af7c; mathematical argument unchanged. Audit receipts accompany the proof.

Reviewed mathematical manuscript, December 25, 2026. Three independent internal mathematical audits passed. Theorem 3.2 of C.A.N. Biscio and F. Lavancier, *Brillinger mixing of determinantal point processes and statistical applications*, Electron. J. Stat. 10 (2016), 582–607, DOI 10.1214/16-EJS1116, https://arxiv.org/pdf/1507.06506, asserts Brillinger mixing for kernels satisfying their Condition K(ρ): real symmetric continuous L² convolution kernel C with C(0)=ρ and Fourier transform between zero and one. Their Definition 2.10 requires finite total variation of each reduced factorial cumulant measure of order at least two. In fact a standard three-dimensional Fermi-ball projection DPP, belonging exactly to their described family, violates the assertion already at order three, and both positive and negative parts have infinite mass. We also construct a one-dimensional valid symmetric continuous occupation with the same failure of total variation. These examples are not assertions about every stationary DPP or about the validity of every theorem of that paper. The distinct new direct Fourier-frequency spanning-tree CLT candidate remains valid independently of Brillinger mixing.

## 1. Exact third reduced factorial cumulant

Use angular-frequency convention K(x)=(2π)^(-d) ∫exp(iξ·x)ν(ξ)dξ, with 0≤ν≤1 and ν∈L¹. This gives a stationary DPP via the positive contraction convolution operator (local trace class follows by restricting the Hilbert–Schmidt Fourier factor with sqrt(ν)). For even ν the kernel is real symmetric, continuous and in L² by dominated convergence and Plancherel. With the source convention Fourier transform ∫exp(2πi x·t)K(x)dx, occupation is ν(2π t) for even ν, so source Condition K(ρ) holds with ρ=K(0)>0.

For real symmetric K, expand the 3-by-3 determinant:
  ρ₃(0,u,v)=λ³−λ[K(u)²+K(v)²+K(u−v)²]+2K(u)K(v)K(u−v),
  ρ₂(x,y)=λ²−K(x−y)²; ρ₁=λ.
The third factorial cumulant density at (x₁,x₂,x₃) is ρ₃ minus the three products ρ₁ρ₂ plus 2ρ₁³. Hence the third reduced factorial cumulant is the locally finite signed density 
  c₃(u,v)=2K(u)K(v)K(u−v).
This also follows directly from source Definitions 2.6–2.7. The reduction anchors x₃ at zero in a translation-invariant density. It follows that Brillinger mixing requires ∫_{R^{2d}} |c₃(u,v)|du dv<∞. No parametric or asymptotic conditional limit is involved.

## 2. A projection example in d=3: the unit Fermi ball

Take ν(ξ)=1{|ξ|≤1} on R³. Radial integration of the angular-frequency inverse Fourier transform gives, for r=|x|>0,
  K(r)=(sin r−r cos r)/(2π²r³).
Indeed the angular integral is 4π sin(rt)/(rt) at radius t, and radial integration over t∈[0,1] gives the displayed formula; the limit at zero is 1/(6π²). This process is the ball-spectrum (Fermi ball) projection DPP, real symmetric and in the source K(ρ) class. Source §2.1, immediately after its condition, explicitly discusses the ball-spectrum family as the most repulsive example (Eq. 2.2). No kernel sign restriction is present there.

Let R=2^m for positive integer m, and use m sufficiently large that R/10≥12π and R≥4. Define 
  I_R=[R, (11/10)R],
  A_R^+={r∈I_R : cos r≤−1/2},
  A_R^-={r∈I_R : cos r≥1/2}.
Each sign subset has Lebesgue measure at least R/60: for an interval of length R/10≥12π discard at most two incomplete periods, leaving at least half its length in full periods, where each cosine condition has fraction 1/3. For r∈A_R^+, sin r−r cos r≥r/2−1≥r/4. For r∈A_R^-, sin r−r cos r≤1−r/2≤−r/4. Therefore K has the superscript's sign on A_R^±, with magnitude at least 1/(8π²r²) ≥ c R^-2 for c=1/(8π²(11/10)²)>0.

Set r=|u|, s=|v|, t=|u−v|. For every nonnegative Borel integrand depending only on these three lengths, polar coordinates in R³ yield
  ∫_{R³×R³} F(|u|,|v|,|u−v|)du dv
    = 8π² ∫_{r,s>0, |r−s|<t<r+s} F(r,s,t) r s t dr ds dt.
To verify, sphere orientation of u contributes 4π and rho²dr; for v its azimuth contributes 2π and s²ds, then the angular variable z=cos θ has measure dz on [−1,1]. The identity t²=r²+s²−2rs z gives |dz|=t/(rs)dt. Degeneracies at r=0 or s=0 are null. When r,s,t∈I_R, strict triangle inequalities hold since max(r,s,t)≤1.1R<2R and each min≥R.

Consider three positive-sign radii (r,s,t)∈(A_R^+)³; then c₃≥2c³ R^-6. The negative-sign choice (r,s,t)∈A_R^-×A_R^+×A_R^+ gives c₃≤−2c³ R^-6. On either region, r s t≥R³, and the volume of the radii product is at least (R/60)³. Each shell contributes at least
  8π²·2c³ R^-6·R³·(R/60)³ = 16π² c³/60³ > 0
to the corresponding Jordan mass, uniformly in m. Regions for different dyadic R are disjoint, as they restrict |u| to distinct disjoint intervals I_R. Thus
  ∫ c₃^+(u,v)du dv=∞ and ∫ c₃^-(u,v)du dv=∞.
In particular third reduced factorial cumulant total variation on R⁶ is infinite. This disproves Brillinger mixing for this valid K(ρ) example, directly under source Definition 2.10.

## 3. One-dimensional example (nonprojection), no additional analytic machinery

The d=3 example is already sufficient to refute Theorem 3.2. We give a separate d=1 construction to show that general symmetric occupations can fail even without dimension three.

Let B(x)=(1−4|x|)_+. It equals 4 times the convolution of the indicator of [−1/8,1/8] with itself. Write g(ξ)=∫ exp(−iξx)B(x)dx. Then 
  g(ξ)=4 |∫_{−1/8}^{1/8} exp(−iξx)dx|²,
so g is nonnegative even continuous, bounded by 1/4, integrable by Plancherel (or elementary sine tail). The angular-frequency inverse of g is exactly B by integrability and continuity.

Recall explicit Rudin–Shapiro recursion: P_0=Q_0=1 and 
  P_{h+1}(z)=P_h(z)+z^{2^h}Q_h(z),
  Q_{h+1}(z)=P_h(z)−z^{2^h}Q_h(z).
By induction both polynomials have all monomial positions 0,…,2^h−1 with coefficients ±1, and on |z|=1,
  |P_h(z)|²+|Q_h(z)|²=2·2^h.
The latter follows from |a+b|²+|a−b|²=2|a|²+2|b|². Thus |P_h|≤sqrt(2·2^h) there. No probability or unproved polynomial estimates are needed.

For m=1,2,… put N_m=2^{8m}, ε_m=2^{−m−2}, h_m=8m+2 so 2^{h_m}=4N_m. Define
  f(ξ)=1+Σ_{m≥1} ε_m Re[ exp(iN_m ξ) P_{h_m}(exp(iξ)) ] / sqrt(8N_m),
  ν(ξ)=g(ξ) f(ξ).
The polynomial bound gives uniform convergence of this series, since Σ ε_m=1/4. Real coefficients make every real part even. In particular 3/4≤f≤5/4, so 0≤ν≤5/16<1 and ν∈L¹ is nonzero. The associated kernel K is real symmetric continuous L² and K(0)>0, hence in source K(ρ). It is nonprojection, unlike the d3 example.

Write a_{m,n}∈{−1,+1} for the coefficient at position n−N_m of P_{h_m}, with N_m≤n≤5N_m−1. Since the f series is uniformly convergent and g integrable, apply inverse Fourier transform termwise (or dominated convergence of partial sums). The real part expansion gives
  K(x)=B(x)+Σ_{m≥1} [ε_m/(2 sqrt(8N_m))] Σ_{n=N_m}^{5N_m−1} a_{m,n}[B(x−n)+B(x+n)].
Each finite partial expression follows from multiplication by cos(nξ). All B bumps occupy intervals of radius 1/4 around distinct integer centers, because N_{m+1}=256N_m>5N_m. Thus at any x at most one bump is nonzero and its coefficient is exactly as stated. No estimate on sum of absolute coefficients is required, only the uniform convergence in frequency already proved.

For a fixed m abbreviate N=N_m, b=ε_m/(2 sqrt(8N)). Take integers i∈{3N,…,4N−1}, j∈{N,…,2N−1}. Both lie in the mth positive block, as does i−j∈{N+1,…,3N−1}. Restrict u∈[i−1/16,i+1/16] and v∈[j−1/16,j+1/16]. Then |K(u)|,|K(v)|≥3b/4 and |K(u−v)|≥b/2, since |(u−v)−(i−j)|≤1/8. In each of the N² disjoint rectangles of area 1/64, |c₃|=2|K(u)K(v)K(u−v)|≥9b³/16. Their total integral is at least 
  (9/1024) N² [ε_m/(2 sqrt(8N_m))]³ = c' ε_m³ sqrt(N_m),
with c'>0 independent of m. But ε_m³ sqrt(N_m)=2^{m−6} tends to infinity. Consequently the total variation integral on R² is infinite. This confirms failure also for a valid d1 kernel; no claim about both sign masses is needed in d1.

## 4. Precise source and consequence

Direct primary source https://arxiv.org/pdf/1507.06506 (24-page PDF, printed pages cited): Definition 2.2 and Proposition 2.3 discuss real symmetric continuous L² kernels with Fourier occupation between zero and one (printed pp.3–4), Condition K(ρ) p.4, ball-spectrum example Eq.2.2 p.4. Definitions 2.6–2.7 (pp.5–6) introduce local factorial cumulant and reduced versions; Def.2.10 p.6 requires global finite total variation of all reduced factorial cumulants for Brillinger mixing. Theorem 3.2 printed p.9 asserts Brillinger mixing for K(ρ). In its proof, after bounding the *signed* cube integral by an operator trace (Eq.3.6), it invokes Theorem 2.8 to take one Jordan component globally finite (Eq.3.7, p.10). Hahn–Jordan decomposition for an extended-real signed measure defined on the whole sigma algebra does require at least one sign mass finite. But a locally finite reduced factorial cumulant density defines differences on bounded sets; globally both positive and negative total masses may be infinite, exactly as section 2 demonstrates. The cube trace estimate does not itself bound those sign masses. There is no contradiction to the bounded signed finite-region trace identity; only its suggested passage to globally finite total variation fails.

The same paper Prop.4.2 (p.11) gives a local functional CLT assuming Brillinger mixing and positive limiting variance; the application to all K(ρ) kernels via Theorem 3.2 is unsupported by that route on the above example. We are not asserting that Prop.4.2's conditional result or its false-premise application conclusion is itself false. In fact the separate Fourier DPP local U-statistic candidate SHA d5036d1600f854e4ada621ce8dca67fb5087dd8a79afd38a7bac46aa1c09e3a2 proves a CLT directly under ν∈L¹∩[0,1], including these examples, through connected cumulants integrated along a frequency-space spanning tree, no global total variation assumption. This distinction matters: local statistics may satisfy a volume-order CLT while absolute integrability of all reduced cumulants fails.

Related prior L. Heinrich, *On the strong Brillinger-mixing property of α-determinantal point processes and some applications*, Applications of Mathematics 61 (2016), 443–461, DOI 10.1007/s10492-016-0141-y, https://www.dml.cz/handle/10338.dmlcz/145795, establishes sufficient strong Brillinger mixing under absolute integrability of spatial kernel. Neither counterexample conflicts with that stricter assumption. The elementary shell arguments and Rudin–Shapiro recursions here stand self-contained. No definitive priority over existing corrections is claimed. Separate open indexed search for Biscio–Lavancier Brillinger mixing counterexample, errata/corrigenda, and Fermi ball failure located no explicit prior correction; independent direct WRS full-text screen returned no exact correction or matching result, priority provisional. Independent mathematical and source audits passed. This is not an accepted corrigendum or externally accepted proof.
