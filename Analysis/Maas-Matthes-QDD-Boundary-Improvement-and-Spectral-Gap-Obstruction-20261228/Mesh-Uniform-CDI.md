# A mesh-uniform strictly improved nonlinear decay rate for the Maas–Matthes finite-volume QDD scheme

Two separate internal cold mathematical/source audits passed. Complements the 19364B Maas–Matthes main manuscript by strengthening its fixed-grid strict CDI result to a mesh-uniform positive additive constant, including fully discrete Euler rates. Does not assert the spectral gap is a permissible nonlinear rate (the parent proves the contrary), sharpness of our improvement, or physical device claims.

## 1. Actual source and conclusion

Jan Maas and Daniel Matthes, *Long-Time Behavior of a Finite Volume Discretization for a Fourth Order Diffusion Equation*, arXiv1505.03178v2, Nonlinearity 29 (2016), DOI10.1088/0951-7715/29/7/1992. Direct https://arxiv.org/html/1505.03178 §4.4.2 lines789–799 explicitly predicts improved rates independent of spatial resolution and transfer both to semidiscrete Eq17 and implicit-Euler Eq76. The source already establishes the CDI-to-QDD transfer and product tensorization; we improve the actual CDI quantitatively, not merely the modified log-Sobolev constant. Source §3.3 local curvature criterion alone can be zero on flat path interiors, even though classical MLSI is positive.

Consider any C² separable potential on unit cube, V(x)=Σ_i V_i(x_i), with each V_i''≥λ≥0, and the source cell-average rates on N≥2 equally sized cells per coordinate, h=1/N. Let O_i=osc_{[0,1]} V_i, O=max_i O_i. Write λ^h=2h^-2(1−e^(-λh²/2)). Uniformly over N≥2 and every positive normalized density f,
                  J_h(f) ≥ 2(λ^h+δ) I_h(f),
                  δ = exp(−3O/2−λ/2)/2916 >0.           (1)

Here H_h is relative entropy, I_h=−<Lf,log f>_π, J_h=−dI_h(e^{tL}f)/dt at t=0, using μ equilibrium probability weighting, and L is the actual backward finite-volume generator. Thus both FP H_h and I_h decay with all-time prefactor-one rate 2(λ^h+δ), QDD both decay at [2(λ^h+δ)]², and for every positive implicit Euler solution satisfying Eq75 and each time step τ>0,
 F(U_m)≤[1+4(λ^h+δ)² τ]^−(m−m') F(U_m'),       (2)
for F=H_h,I_h. This includes λ=0, strictly positive size-uniform physical-time decay even with no confinement curvature. The source's Euler statement is conditional on existence of positive solutions; we preserve that scope. In continuum the parent manuscript gives the stronger independent κ=λ+π_geom² exp(−O) for boxes with intended variational boundary conditions.

Rectangular grids: if coordinate i has length l_i and N_i≥2, h_i=l_i/N_i, and λ_i=inf V_i''≥0, the directional rate is λ_i^{h_i}+ exp(−3O_i/2−λ_i l_i²/2)/(2916 l_i²), with min over coordinates by tensorization. Same proof below by scaling. Fixed coordinate lengths permit uniformity even on independently refined meshes.

## 2. Source-compatible edge decomposition

For a coordinate line write V_j for the cell average, π_j=h w_j=e^-V_j/Σ e^-V_j (unit interval), w_min=min w_j, w_max=max w_j, w_min/w_max≥e^-O. Define right and left rates
 a_j=h^-2 exp(−(V_(j+1)−V_j)/2), j<N;
 b_(j+1)=h^-2 exp((V_(j+1)−V_j)/2), j<N;
 a_N=b_1=0.
Conductances c_j=π_j a_j=h^-1√(w_j w_(j+1)). Let γ_j=a_j−a_(j+1), η_j=b_(j+1)−b_j, t_h=1−e^(−λh²/2). Discrete convexity of cell averages implies γ_j≥t_h a_j, η_j≥t_h b_(j+1) for all edges, including endpoints. At right endpoint γ_(N−1)−t_h a_(N−1)=(1−t_h)a_(N−1); at left endpoint η_1−t_h b_2=(1−t_h)b_2. If N=2 these endpoint contributions both occur on the same edge and add.

Put Ψ(x,y)=(x−y)(log x−log y)=y φ(x/y), φ(r)=(r−1)log r. It is convex by φ''=1/r+1/r². Let A_j=(f_j,f_(j+1)), and DΨ(A,B)=Ψ(A)−Ψ(B)−gradΨ(B)·(A−B)≥0. The exact identity in the parent, reproduced here to fix orientation, is
 J=Σ_(j=1)^(N−2) c_j a_(j+1) [DΨ(A_j,A_(j+1))+DΨ(A_(j+1),A_j)]
 + Σ_(j=1)^(N−1) c_j [(γ_j+η_j) Ψ(x,y)+(γ_j/x+η_j/y)(x−y)²]_{A_j}.      (3)
Indeed under FP, A_j has pairwise common shifts to A_(j−1) and A_(j+1) at rates b_j and a_(j+1), plus coalescence directions γ_j(y−x,0) and η_j(0,x−y). Differentiate I=Σ c_j Ψ(A_j), take negative and use c_j a_(j+1)=c_(j+1)b_(j+1). Differentiating Ψ in coalescence directions gives the second sum. All expressions valid at equal x,y by continuity.

For x≠y the latter term divided by c_j Ψ is γ+η+(γ/x+η/y) θ(x,y), θ logarithmic mean. Since θ≥√xy, this is at least γ+η+2√γη. Writing γ=t_h a+γex, η=t_h b+ηex and using a b=h^-4, AM–GM yields
 γ+η+2√γη ≥ 4 t_h h^-2+γex+ηex = 2λ^h+γex+ηex.
This works also when λ=0. Therefore the *excess* J−2λ^h I retains the entire common-shift nonnegative sum and the two missing outward-rate endpoint contributions. Define unweighted remainder
 R=Σ_(j=1)^(N−2) [DΨ(A_j,A_(j+1))+DΨ(A_(j+1),A_j)] + Ψ(f_1,f_2)+Ψ(f_(N−1),f_N).
For N=2 the last two terms are equal and counted twice as justified above. Since every shared shift coefficient c_j a_(j+1)≥h^-3 w_min e^-O/2, and endpoint excess coefficients are ≥h^-3 w_min e^(−O/2−λ/2), we obtain
 J−2λ^h I ≥ h^-3 w_min e^(−O/2−λ/2) R.       (4)
No strictness lost at λ=0. For the rectangle use exp(−λ_i l_i²/2) since h_i≤l_i. The ratio w_min/w_max remains e^-O_i independently of interval length normalization. Finally I≤h^-1 w_max I0, where
 I0 = Σ_(j=1)^(N−1) Ψ(f_j,f_(j+1)).
Thus the problem is reduced to an unweighted nonlinear finite interval inequality, not a local curvature improvement.

## 3. Uniform nonlinear boundary coercivity (the main new estimate)

For every N≥2, f_j>0, with R and I0 above, we prove
                         R ≥ I0/(1458 N²).       (5)
The key is the logarithmic slope. Let s_j=log(f_(j+1)/f_j) for j=1,...,N−1, s_0=s_N=0, and d_j=s_(j−1)−s_j for j=1,...,N. Let M0=Σ f_j. Exact summation by parts gives
 I0=Σ (f_(j+1)−f_j)s_j=Σ_(j=1)^N f_j d_j.
Define H(d)=e^(−d)−1+d≥0. For interior j=2,..,N−1:
 DΨ(A_(j−1),A_j)=f_j [φ(r)−φ(R0)−φ'(R0)(r−R0)]
where r=f_(j−1)/f_j=e^(−s_(j−1)), R0=f_j/f_(j+1)=e^(−s_j). The perspective derivative gives precisely the common denominator f_j. Since φ(r)=r log r−log r is sum of convex functions, discarding the r log r Bregman term and retaining −log r gives
 DΨ(A_(j−1),A_j) ≥ f_j[(r/R0)−1−log(r/R0)] = f_j H(d_j).
At left Ψ(f_1,f_2)=f_1 d_1(1−e^(−d_1))≥f_1 H(d_1), since difference divided by f_1 is 1−(1+d_1)e^(−d_1)≥0 for all real d_1. At right exactly same with f_N and d_N. This uses both reflecting boundary penalties. Summing,
 R≥Σ f_j H(d_j)≥M0 H(I0/M0)             (6)
by weighted Jensen. This immediately handles large energies, independently of any pointwise density ratio.

If I0≥ M0/N², put z=I0/M0≥1/N². For 0≤z≤1, H(z)≥e^-1 z²/2 by H''=e^-z; for z≥1 convexity and H(0)=0 imply H(z)≥z H(1)=e^-1 z. Thus (6) gives R≥ (1/(2e)) I0/N²≥I0/(1458 N²).

If I0<M0/N², use the elementary inequality Ψ(x,y)≥4(√x−√y)²: after dividing by y and taking t=√(x/y), this reduces to (t+1)log t≥2(t−1) for t≥1, verified by derivative or integrating 1/t, and symmetry covers t≤1. Telescoping and Cauchy over N−1 edges imply that the range of √f_j is at most sqrt(N I0/4) <(1/2)√(M0/N). Since the root mean square √(M0/N) lies in this range interval, every f_j is in [M0/(4N),9M0/(4N)]. Hence |s_j|≤log9, |d_j|≤2log9, and H(d_j)≥ e^(−2 log9) d_j²/2=d_j²/162 by the second derivative lower bound on the interval between d_j and zero. Therefore
 R≥ M0/(648N) Σ d_j².
By the logarithmic mean identity, I0≤(9M0/(4N)) Σ s_j². Finally s_0=s_N=0, so the elementary discrete Dirichlet estimate Σ_(j=1)^(N−1)s_j²≤N² Σ_(j=1)^N d_j² follows from telescoping s_j=−Σ_(i≤j)d_i and Cauchy (indeed a better constant holds). Thus R≥ [4/(648·9)] I0/N²=I0/(1458 N²). Constant f gives I0=0 trivially. This proves (5) without excluding arbitrarily small or large data or imposing uniform positivity lower bounds across meshes.

Equations (4),(5), hN=1 and I≤h^-1w_max I0 imply
 J−2λ^h I ≥ (w_min/w_max) exp(−O/2−λ/2) I/1458
            ≥ exp(−3O/2−λ/2) I/1458,
which is exactly (1). By dimensional scaling the interval length factor is 1/l². Tensorization is source Theorem2 §3.4, or directly decompose I as sum of directional edge Ψ terms, differentiate in other coordinates and use convex Ψ plus reversible shift pairing to see their contribution to −I' nonnegative. Conditional slices need not have mass one: the inequality proved above is homogeneous. Min over coordinate rates gives (1).

## 4. Transfer to all source decay estimates including implicit Euler

For normalized positive densities H=<f,log f>, I=<DH,K_f DH>, FP f'=−K_f DH, QDD f'=−K_f DI. The log-mean Onsager operator is symmetric positive on mass-zero tangent. Define κ=λ^h+δ. Since J≥2κ I, integrating Fisher decay along FP to equilibrium gives H≤I/(2κ); then the FP inequalities follow. Along QDD, −H'=J≥(2κ)² H and −I'=<DI,K_f DI>≥J²/I≥(2κ)² I by Cauchy–Schwarz, as in source Prop2. All times in global positive discrete flow, whose positivity/existence is provided by source §4.1.

For implicit Euler Eq75, at U_m>0 convexity of H and I as scalar functions on the positive simplex (H convex by x log x; I sum convex Ψ) gives
 F(U_(m−1))≥F(U_m)+D F(U_m)[U_(m−1)−U_m]
 = F(U_m)+τ D F(U_m)[K_(U_m) DI(U_m)]
 ≥ [1+τ (2κ)²] F(U_m).
Iteration yields (2) for both quantities. This proof works for every positive sequence solving the implicit equation, no claim of all-step solvability or Newton convergence. It is precisely the source Lemma7/Proposition4 transfer with the new constant.

Moreover the parent spectral-gap counterexample disproves the stronger all-data Eq76 substitution in the actual fully-discrete scheme too: take its admissible f=1+εg with both J<4Λ²H and <DI,K DI><4Λ²I, and set f_prev=f+τ K_f DI. For sufficiently small τ>0 the previous state is positive and normalized, and (f_prev,f) satisfies the implicit step exactly. Taylor gives H(f_prev)=H(f)+τJ+O(τ²) and I(f_prev)=I(f)+τ<DI,K DI>+O(τ²), violating the required lower bound [1+4Λ²τ]F(f) for small τ. The actual local implicit map is unique near this state by the inverse function theorem, if desired. No claim about the source's specific numerical initial data.

As h→0, λ^h→λ and δ is fixed positive. The result therefore establishes the weaker mesh-independent boundary improvement conjecture in the entire source separable finite-volume framework, both semidiscrete and fully discrete. The stronger spectral-gap substitution is false, not a consequence of this improvement.

## 5. Priority and limits

The parent direct source-ID registry gates WRS fulltext 1505.03178 zero, Diderot and Luminary author pair zero were run shortly before this companion. Current conventional searches for birth-death convex entropy decay boundary, mesh-uniform Fisher dissipation and source Remark9 found source and classical frameworks, not the exact additive uniform improvement. Caputo–Dai Pra–Posta 2009 DOI10.1214/08-AIHP183 arXiv0712.2578 §3.3 already establishes MLSI order N^-2 for a reflecting flat path by comparison with a curved discrete Gaussian; their method compares entropy/Dirichlet form, not the nonlinear J/I quotient directly. They supply curvature CDI machinery used by Maas–Matthes and explicitly credited. Weber–Zacher 2021 DOI10.1016/j.jfa.2021.109061 arXiv2007.01264 provides discrete CD_Upsilon entropy methods and tensorization; Weber 2010.06309 provides entropy-information under finite dimension term. The scalar H(d) used here is their standard exponential remainder, not a new special function. The contribution is combining endpoint coalescence gaps with exact weighted log-slope telescoping, Jensen for large I0 and near-constant small-I0 Poincaré to obtain additive mesh-uniform CDI in source model. The separate recent Schlichting et al. confined discrete DLSS arXiv2611.34197 uses a different discrete gradient structure and MLSI for relative entropy, not this result. Historical novelty remains provisional; the two attached cold internal audits passed. No first claim of discrete entropy decay, Bochner formula, CDI tensorization or flat-path MLSI.

## Exact Lean proof of the central nonlinear estimate

   [36 Lean declarations prove the entire actual finite positive-path Bregman coercivity inequality I₀/(1458N²)≤R](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/MeshCoercivity-Lean/README.md), independently replayed; this is the load-bearing nonlinear step, not the weighted dynamics/transfer.


## Actual weighted one-dimensional finite-volume Lean theorem

   [38 additional Lean statements prove the actual normalized one-dimensional finite-volume weighted CDI and source rate](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/WeightedCDI-Lean/README.md), including cell-average curvature, exact Bregman shift/coalescence and differential Fisher identity for every mesh. 74 combined declarations independently replayed; arbitrary-dimensional product and flow transfer remain prose.


## Arbitrary-dimensional actual product-grid CDI in Lean

   [Complete arbitrary-dimensional finite rectangular-grid CDI kernel verification](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/ProductCDI-Lean/README.md): exact normalized product generator, physical cell averages and mesh-uniform coefficient, 34 new and 108 combined Lean declarations independently replayed. The positive Fokker–Planck/QDD trajectory and implicit Euler transfer remain prose in this packet.


## End-to-end finite-grid decay inequalities in Lean

   [Complete finite-grid improved FP/QDD and implicit Euler decay inequalities in Lean](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/DecayCDI-Lean/README.md): 47 new, 155 combined declarations independently replayed, all six source inequalities with the actual mesh-independent improved rate. Explicit known source FP convergence/access and positive trajectory or implicit solution hypotheses remain; continuum PDE and existence not formalized.
