# Molecular motor cargo: exact all-N linearized diffusion and exponential suppression in the actual reversible stall model
Candidate mathematical research note, December 27, 2026. AI-assisted; independent review required. No claim to physical measurement or device performance.

## 1. Primary source and precise distinction
Deepak Bhat and Manoj Gopalakrishnan, *Transport of organelles by elastically coupled motor proteins*, Eur. Phys. J. E 39 (2016), 71, DOI https://doi.org/10.1140/epje/i2016-16071-0, direct arXiv:1412.5343v2 https://arxiv.org/pdf/1412.5343, 17 June 2016. Their Eq(1),(2) define the actual continuous cargo/Langevin and motor lattice jump process. Eqs(16)–(18) impose local detailed balance and the specific exponential rates used here. In §2.3(ii), p.5 Eq(21), they explicitly conjecture their formula for the effective diffusion coefficient of N identical motors **starting from the linearized moment equation Eq(15)**, after computing N=1 and2 in Appendix B. The printed formula implies N^-1 in that approximation. They describe limitations of the linear expansion in Appendix A and simulation comparisons. We first verify the literal Eq(21) for every N, and in fact give the arbitrary heterogeneous star linearization. We then analyze the actual nonlinear jump-diffusion in a sharply specified separate equilibrium regime, thermodynamic stall. The exact many-motor diffusivity in that regime turns out exponentially small in N at each fixed positive stiffness. This is not a contradiction to the source's LFPE Eq(21) itself, and not a statement about actual nonlinear transport away from stall.

Mandatory distinct prior: same authors, *Stall force of a cargo driven by N interacting motor proteins*, EPL 117 (2017), 28004, DOI https://doi.org/10.1209/0295-5075/117/28004, direct https://arxiv.org/abs/1702.08682, establishes the additive stall force (Eq.17) and the thermodynamic-equilibrium relative Gibbs distribution with a linear chemical-potential tilt (Eq.15, both on physical p.3); we credit both prior statements fully. Here the normalized phase/lattice quotient and the new transport analysis give the exact diffusivity comparison and asymptotic rates, not a new Gibbs equilibrium formula. For the explicit source rates we directly verify the reversible state, not assume zero drift generally implies reversibility. Classical left-null-vector OU projection, scalar Poincaré tensorization, Jacobi theta identities, reversible martingale/corrector theory, and equilibrium periodic diffusive resistance are prior mathematical mechanisms. The new candidate is their exact source application and many-motor exponential law. Conventional exact title/author plus stall diffusivity, stiffness, and exponential asymptotic searches found original 2016 source, 2017 additive stall theorem, different models with attachment/detachment and switching, but no direct matching theorem. GitHub exact internal source-ID query 1412.5343 returned no file. Specialist registry coverage incomplete; no first priority guarantee. No claim for actual cells or active non-equilibrium experiments; this model assumes motors remain attached and have identical lattice spacing without exclusion.

## 2. Literal source linearized conjecture
Use the source dimensionless positions η_0 (cargo fluctuation) and η_i (motor fluctuations), step length ℓ in physical units. Linearized star equations at a common translating solution are
  dη_0=Σ_i β_i(η_i−η_0)dt+√(D_0) dB_0,
  dη_i=−α_i(η_i−η_0)dt+√(D_i) dB_i,  i=1,...,N,
with mutually independent standard Brownian B_i, β_i=κ_i/γ>0, α_i=−∂_Δ (W_i^+−W_i^-)>0 from the source Eq(18), and D_i=bar D_i the constant expansion noise intensities of Eq(10),(12),(15). Here D_0 is source noise *variance rate*, not the physical diffusivity (which is ℓ²D_0/2). Put
  p_0=(1+Σ_i β_i/α_i)^−1,   p_i=p_0 β_i/α_i.
Then Σ_j p_j=1 and C=Σ_j p_j η_j has zero drift, exactly dC=Σ_j p_j√D_j dB_j. Relative vector R_i=η_i−η_0 has drift −(diag α+1 β^T)R. This matrix is similar to the symmetric positive definite diag α+√β√β^T by conjugation with diag √β; hence the relative process is a stable OU system with uniformly bounded second moments for finite-second-moment initial conditions. Since η_0−C=−Σ_i p_i R_i and η_i−η_0=R_i are bounded in L², each fluctuation coordinate has asymptotic variance rate Σ_j p_j² D_j (cross-covariance against C grows at most O(√t)). Thus physical LFPE diffusivity
  D_LFPE=ℓ²/2 [D_0+Σ_i (β_i/α_i)^2 D_i]/[1+Σ_i β_i/α_i]^2 .
For identical α_i=α, β_i=κ/γ and D_i=D_1 this equals exactly source Eq(21):
  ℓ² [α²D_0+N(κ/γ)^2 D_1]/[2(α+Nκ/γ)^2].
This proves the literal all-N conjecture in the actual stipulated approximation; the following nonlinear analysis does not replace the approximate LFPE by an exact description of original Eq(2).

## 3. Exact nonlinear jump-diffusion and reversible stall
Let dimensionless cargo position X∈R, motor positions M=(m_1,...,m_N)∈Z^N. Set step length ℓ>0, inverse thermal energy β>0, stiffness κ>0, cargo drag γ>0, and let a=βκℓ². In this section write d_0=1/(βγℓ²) for the dimensionless physical cargo diffusivity (thus d_0=D_0/2 in source Eq(8)). Motors have identical w,v>0, θ∈[0,1] and independent conditional jump clocks with ±1 jumps; source Eq(18) rates at extension Δ=m_i−X are
  W^+(Δ)=w exp[−aθ(Δ+1/2)],
  W^−(Δ)=v exp[a(1−θ)(Δ−1/2)].
Cargo equation in dimensionless units from source Eq(1) is
  dX=[d_0 a Σ_i(m_i−X)+F/(ℓγ)]dt+√(2d_0)dB.
At thermodynamic stall F=−N log(w/v)/(βℓ), set s=log(w/v)/a and replace X by X+s, which does not change increments. Then rates become exactly
  c exp[−aθ(Δ+1/2)], c exp[a(1−θ)(Δ−1/2)],   c=w^(1−θ)v^θ>0,
in the shifted coordinate Δ=m_i−X. Cargo drift becomes b(X,M)=d_0 a Σ_i(m_i−X). This is reversible under the periodic quotient identifying (X,M) with (X+1,M+1). Represent quotient Y by x=X mod1∈[0,1) and lattice labels n=M−floor(X)1. At a phase endpoint use the corresponding diagonal relabeling. Its invariant probability is
  π(dx,n)=Z_N^−1 exp[−a Σ_i(n_i−x)^2/2] dx,
  Z_N=∫_0^1 Θ_a(x)^N dx,   Θ_a(x)=Σ_{j∈Z} exp[−a(j−x)^2/2].
This is a probability on the quotient, not an assertion of a normalizable distribution on the lifted infinite line. Density and jump conductances match across the phase gluing. Local detailed balance follows from ratio of the forward edge rate to the opposite rate at n_i+1, e^(−a(n_i−x+1/2)), and derivative of log π in x is b/d_0. The zero average drift follows by integrating the derivative of this periodic density, including relabeling. No claim of reversibility for arbitrary load.

The process is nonexplosive. One can construct it by locally bounded diffusion and jumps up to exit from compact relative extension sets. For V=Σ_i(m_i−X)^2 the cargo part of generator gives −2d_0a(Σ_i Δ_i)^2+2Nd_0. Uphill motor jumps (those increasing V) have rate at most c because θ,1−θ≥0 and their energy change has correct sign; their contribution to generator V is at most C(1+√V). Downhill contributions are nonpositive. Thus LV≤C'(1+V), so the stopped Lyapunov estimate excludes escape from all compact quotient sets in finite time. While relative extensions are bounded, the cargo drift is bounded, so lifted X cannot escape to infinity in finite time either. All rates are strictly positive, and cargo diffusion is nondegenerate; finite specified jump sequences and cargo intervals give irreducibility. Alternatively, the symmetric Dirichlet form below has zero-energy functions only constants, since a zero derivative means constancy along each continuous branch and zero jump differences connect branches. This gives ergodicity under the invariant law. Stationarity follows by the symmetric generator, or its conservative symmetric process construction. Integrals of polynomial extension functions and all finite sums of jump rates are finite under π (Gaussian tail versus linear exponential rates).

## 4. Exact cell variational formula
We consider diffusion from stationary quotient initial law π, with any lift (displacement is invariant under diagonal translation). Define D_N(a)=lim_{t→∞} E[(X_t−X_0)^2]/(2t) in dimensionless time and length; mean displacement is zero by stationarity and mean drift zero. Physical diffusivity is ℓ²D_N. We prove existence and exact variational expression, not assume an approximate homogenization formula.

On the quotient use real smooth test functions χ with finite relative-label support (smooth compact cutoffs compatible with the gluing). Let ∇ here denote ∂_x along a branch. Conditional on phase x the labels are independent with the same discrete Gaussian ν_x(j)=e^(−a(j−x)^2/2)/Θ_a(x). Write ρ(x)=Θ_a(x)^N/Z_N. For a function h(x,n), define conditional jump energy
   J_x(h)=Σ_i E_{ν_x^N}[r_i^+(n_i,x) (h(x,n+e_i)−h(x,n))²].
The positive generator energy form is
   E(h,h)=∫_0^1 ρ(x) [d_0 E_x|∂_x h|²+J_x(h)] dx.
Counting only forward edges is correct because the usual one-half sum over both directed transitions reduces to the forward sum by detailed balance. Let its closed Dirichlet form domain be the closure in form norm of the stated test core. This is the usual regular symmetric jump-diffusion form on the quotient (locally finite branches, smooth continuous coefficient, nearest-neighbor jumps). Cutoffs in relative-label norm and local smoothing are legitimate; local weights and rates bounded above and below on compact sets. Constant functions and any smooth periodic function of x belong to the domain, by cutting off in the relative extension and sending cutoff radius to infinity; the Gaussian tails dominate all jump-rate exponential factors. Nonexplosion established above ensures no loss of mass or boundary killing at infinity.

We show in §5 below that for each fixed N,a this form has a strictly positive Poincaré gap, without assuming its uniformity in N. Let L be the stationary symmetric generator, E(h,h)=〈h,−Lh〉 on its domain. The drift b is mean zero L², and integration by parts gives 〈b,h〉=−d_0 E_π∂_x h (no gluing boundary term). By the gap, there is a mean-zero χ_*∈D(L) solving −Lχ_*=b, e.g. by the bounded inverse of −L on the orthogonal complement of constants. In form notation E(χ_*,h)=〈b,h〉 for all h in form domain. Thus χ_* minimizes the affine functional
   Q(χ)=∫_0^1 ρ(x) [d_0 E_x|1+∂_x χ|²+J_x(χ)]dx
       =d_0−2〈b,χ〉+E(χ,χ).
The equality is integration by parts and jump invariance of the bare x coordinate. Its infimum over form domain is also the infimum over the smooth core by continuity of bounded derivative functional and form density.

For completeness the variance identity is exact: write X_t−X_0=M_t^0+∫_0^t b(Y_u)du, with M^0=√(2d_0)B. For χ_* the stationary Dynkin martingale is M_t^χ=χ_*(Y_t)−χ_*(Y_0)−∫_0^t Lχ_*(Y_u)du. Hence X increment equals M_t^0+M_t^χ−[χ_*(Y_t)−χ_*(Y_0)]. Standard square-integrable stationary Dirichlet-form martingale identities give E|M_t^χ|²=2tE(χ_*,χ_*), and cross expectation E[M_t^0 M_t^χ]=2d_0t E_π∂_x χ_*; for smooth core these are immediate from Ito and compensated jump formulas, and extend by energy-norm approximation of martingale additive functionals (the martingale isometry E|M_t^h−M_t^g|²=2tE(h−g,h−g); for generator domain the martingale additive functional is the Dynkin one). This is the standard symmetric Dirichlet-form/Fukushima energy martingale construction, or the elementary stationary reversible corrector method. Therefore E|M_t^0+M_t^χ|²=2t Q(χ_*). The endpoint term is bounded in L² by 2∥χ_*∥₂, and its cross contribution against the martingale is O(√t). Dividing by 2t gives
   D_N(a)=min_χ Q(χ).                                               (V)
No assertion of convergence from every deterministic quotient state is needed.

## 5. Conditional discrete Gaussian Poincaré and derivative bound
We need constants independent of N, and for the separate strong-stiffness limit, uniform for a≥a_0>0. Let m be a nearest integer to x. For each j≥m+1, ratio ν_x(j+1)/ν_x(j)=e^(−a(j−x+1/2))≤e^(−a), since x≤m+1/2. On the left side the same bound holds away from the nearest integer. The first step towards the farther near-tie site may have ratio near 1, which is harmless. More explicitly for n≥m+1,
   (h(n)−h(m))² ≤ (1−e^(−a_0/2))^−1
       Σ_{j=m}^{n−1} e^[(a_0/2)(n−j−1)] |h(j+1)−h(j)|².
This is weighted Cauchy–Schwarz. Multiply by ν_x(n), sum n and interchange nonnegative sums. For each j+1≥m+1 the remaining n-sum is at most ν_x(j+1)/(1−e^(−a_0/2)), using the geometric tail ratio above. The same proof on the left gives
   Var_{ν_x}h ≤ E(h−h(m))²
       ≤ C(a_0) Σ_edges ν_x(farther endpoint) |Δh|².
The edge conductance is at least c times probability of its farther endpoint because the downhill jump from that endpoint has rate ≥c. Nearest ties have equal endpoint densities and both directions rate c there. Thus Var_{ν_x} h≤C_P J_single(h) with C_P=C(a_0)/c, uniform in x and a≥a_0. All functions follow by truncation if needed. Also Var_{ν_x} j≤C_V(a_0) uniformly, from the geometric tails: nearest m has |j−m| tails bounded by C exp(−a_0(|j−m|−1)), so its second moment is uniformly finite. These estimates include θ=0 and1.

Tensorization of independent coordinates, e.g. successive conditional expectation and one-site variance bound, gives Var_x h≤C_P J_x(h). Also Var_x(Σn_i)≤N C_V. For affine-periodic f(x,n)=x+χ(x,n), where χ is a quotient test function, define U(x)=E_x f. Because labels shift diagonally when x increases by one, U(x+1)=U(x)+1. Differentiating conditional Gaussian law,
   U'(x)=E_x∂_x f + a Cov_x(f,Σ_i n_i).
For smooth compact relative-label core χ this identity follows by differentiation under absolutely convergent Gaussian sums, the bare x term posing no problem. Cauchy–Schwarz, variance tensorization and weighted two-term Cauchy–Schwarz yield
   |U'|² ≤ (d_0^−1 + a² N C_P C_V)
                     [d_0 E_x |∂_x f|²+J_x(f)].                    (D)
Here J_x(f)=J_x(χ) because x does not change in a motor jump.

The same inequality holds for a periodic h in place of f, with U periodic. It proves the Poincaré gap needed in §4: by variance decomposition Var_π h=∫ρ Var_x h + Var_ρ(E_x h). First term is bounded by C_P E(h,h). The positive continuous periodic ρ is bounded above and below for fixed N,a, so the circle Poincaré inequality for Lebesgue measure gives Var_ρ(E_x h)≤C(ρ) ∫ρ|U'|² ≤C'(N,a)E(h,h) by (D). Extend by form closure. All constants here need only be finite for each fixed N,a. This also validates the mean-zero inverse and the exact corrector argument, without a uniform-in-N mixing hypothesis.

## 6. Two-sided exact diffusivity bounds
Let
   I_N(a)=∫_0^1 ρ(x)^−1 dx
         =(∫_0^1 Θ_a(x)^N dx)(∫_0^1 Θ_a(x)^−N dx).
For any core affine f=x+χ, 1=∫U'. Weighted Cauchy–Schwarz gives 1≤I_N ∫ρ|U'|². By (D), Q(χ)≥[(d_0^−1+a²NC_PC_V)I_N]^-1. Infimizing yields the lower bound. For the upper, use a corrector depending on x only, so J=0, and choose derivative f'(x)=ρ(x)^−1/I_N. Its integral is 1; subtract x to get a smooth periodic χ. This lies in form domain by the earlier Gaussian cutoff argument. Its energy is exactly d_0/I_N. Thus
   d_0 /[(1+d_0 a² N C_P C_V) I_N(a)] ≤ D_N(a) ≤ d_0/I_N(a).        (B)
For each fixed a>0 the constants C_P,C_V can be chosen finite by taking a_0=a. For all a≥a_0>0 they can be chosen independent of a and N with fixed rates c,d_0 (e.g. varying κ at fixed β,γ,ℓ,w,v,θ). Both sides are strictly positive. This is the full exact nonlinear model at stall, no linear approximation. The result gives a polynomial-factor envelope for a scalar equilibrium resistance.

## 7. Exact exponential laws
**Fixed a, many motors.** By positivity and continuity of Θ_a, the N-th root of ∫Θ^N tends to max Θ, and of ∫Θ^-N tends to 1/min Θ. Inequality (B) has polynomial prefactor in N, so
   lim_{N→∞} N^-1 log D_N(a)=log[min_x Θ_a(x)/max_x Θ_a(x)]<0.      (M)
The same limit holds for physical ℓ²D_N. The theta function is nonconstant for every a>0; by Poisson summation its Fourier coefficient at frequency1 is √(2π/a)e^(−2π²/a)>0. More explicitly its known Jacobi triple-product representation has x-dependent factors (1+2q^(2j−1)cos(2πx)+q^(4j−2)) with q=e^(−2π²/a)∈(0,1), all strictly increasing in cos; thus max at integers, min at half-integers. Either this classical identity or the max/min form suffices. This exponential rate is compatible with a very long preasymptotic regime when a is small; no finite-N empirical discrepancy claimed. The source approximation predicts 1/N, but its actual unlinearized model at equilibrium does not have that asymptotic.

**Fixed N, strong stiffness.** Hold β,ℓ,γ,w,v,θ and N fixed and vary κ→∞ (so a→∞); d_0,c then fixed. The same constants C_P,C_V are uniform for a≥1. We have
   lim_{a→∞} a^-1 log ∫Θ_a^N =0,
   lim_{a→∞} a^-1 log ∫Θ_a^-N =N/8.
To justify, uniformly in x∈[0,1], let d(x)=dist(x,Z)∈[0,1/2]. The nearest term gives Θ_a(x)≥exp(−a d(x)^2/2). Conversely the two nearest and remaining lattice tails give Θ_a(x)≤C exp(−a d(x)^2/2) with absolute C for a≥1; for each farther integer, the squared-distance excess grows at least linearly away from the two nearest, giving summable tails. These inequalities and elementary compact-interval Laplace bounds imply the displayed limits (min d=0, max d=1/2). The factor 1+O(a²N) in (B) has subexponential logarithm. Hence exactly
   lim_{κ→∞} [βκℓ²]^-1 log D_N(βκℓ²)=−N/8.                     (S)
This is an activation exponent for the mathematical equilibrium jump-diffusion, not a prediction about arbitrary cargo biochemistry. No sharp prefactor is claimed.

One may compare the literal LFPE at symmetric θ=1/2, where the deterministic approximation's stall also corresponds to the above force and shift. At fixed a its α_i and D_i are positive constants independent of N at stall, yielding the source's 1/N from Eq(21). The exact nonlinear result (M) exposes a different eventual exponent due to the periodic lattice phase free energy, which the LFPE does not preserve. Source Eq(21) is *correct within its defined linearization*. The exact nonlinear theorem neither contradicts that conjecture nor asserts anything about source zero-load nonzero-drift simulations.

## 8. Audit priorities
Check actual source Eq18 and dimensional normalization; stall prior and gauge shift; quotient gluing and reversible conservative law; forward-only Dirichlet energy normalization; same-space Poincaré and stationary martingale correctness; uniform discrete Gaussian downhill conductance and tail Cauchy–Schwarz; derivative conditional covariance and tensorization; exact resistor comparison and both Laplace limits. Novelty search must distinguish recent multiple-motor diffusion models with attachment/detachment, switching, exclusion, or continuum motors. Scope restricted to source fixed permanently attached identical motors at thermodynamic stall for nonlinear result, and arbitrary stable heterogeneous star only for LFPE. No external publication pending independent review.
