# Origin-arithmetic derivative-tail phase averaging in a fixed cubic seam

Dec22 15:16. Candidate extension of branching-general-fixed-cubic-seam-large-intensity-1452.md from origin-nonarithmetic to origin arithmetic p supported on dZ of maximal d>0, all joint moments as before. Stationary relative shape pure dZ by prior affirmative phase/reset proof. Use physical exponent1 derivative D (not dimensionless derivative). Fixed exact-speed moving frame Y=X−λ n, fixed seam H=lnW0+l−A over T=floor δL³. Important: this is time-averaged fixed cubic seam intensity, NOT assertion of conditional reanchored short-block phase-neutral intensity, which may fail without further mixing. New analytic part uses existing lattice periodic Laplace remainder (joint exact speed precursor) plus bounded variation and Wiener theorem, no pointwise periodic derivative tail assumption. Fresh independent audit requested.

## 1. Periodic Laplace remainder implies averaged tail and periodic shift in L1

Let h(t)=e^t P(D>e^t), bounded uniformly t by derivative upper tail. Prior origin-lattice microscopic branching-all-exp-origin-lattice-microscopic-heat-1152.md and joint all-moment extension prove
 U(t):=e^t(1−E exp(−e^-t D))= t+r_∞(t mod d)+o(1),
with uniform continuous periodic remainder. Unit conversion: if β=e^d and dimensionless derivative D_dim=Σ(−x_dim)β^x, physical D=d D_dim. Then β^{n+u} p_Ddim(β^-n-u)−(n+u)→r_dim(u); for t=d(n+u)+ln d, U(t)=t−ln d+d r_dim(u)+o(1), hence slope1 and period d. Thus U(t+d)−U(t)→d uniformly t→∞.

By integration of tail with u=e^s,
 U(t)=∫_{ℝ} K(v−t) h(v) dv, K(s)=exp(−exp(s)).
Finite since h(v)≤e^v for v→−∞, bounded for +∞. Difference
 U(t+d)−U(t)=∫ G_d(v−t)h(v)dv,
 G_d(s)=K(s−d)−K(s)=∫_0^d k(s−u)du, k(s)=e^s exp(−e^s).
k probability density, Fourier transform Γ(1+iξ) up to sign, never zero for real ξ.

Translations h(t_n+·) uniformly bounded and BV on every compact interval: h(s)=e^s tail(e^s) product of increasing exponential and decreasing nonnegative tail, so total variation on length M bounded by C_M sup h after translating (explicit bound variation of product via individual monotone factors with normalized tail). Helly compactness gives subseq L1_loc limit h_* bounded. Integrability of G_d and uniform boundedness imply for every real t,
 ∫ G_d(v−t)h_*(v)dv=d.
Write F_*(t)=∫_0^d h_*(t+u)du (bounded continuous Lipschitz). The equation is convolution of F_* with reflected k (depending sign) identically d. By Wiener Tauberian (Fourier no zeros), convolution of F_*−d with every L1 function vanishes; approximate identity gives F_*≡d. Thus h_*(t+d)=h_*(t) a.e. and mean over period1. No unique periodic limit required. Consequently along all t→∞, by contradiction/subsequence compactness,
 ∫_0^d h(t+s)ds→d,
 ∫_0^d |h(t+s+j d)−h(t+s)|ds→0
for every fixed integer j, uniformly finite sets of j. This is exactly the phase-averaged regularity needed. h may oscillate pointwise; we do not assert tP(D>t)→1 in origin arithmetic.

## 2. Physical mark phase and overshoot integer cancellation

Old common-phase shape top0⇒old relative coordinates in dZ. Critical positions at every integer time n remain in dZ (origin arithmetic displacements), regardless time period D of support differences; moving Y_n=X_n−λn hence at time n Y_hit≡−λn mod d. Seam H=lnW0+l−A. Overshoot o=Y_hit−H≥0, derivative amplitude z=e^{-A+o}D. For fixed exceedance threshold u>0,
 P(z>u|o)= (e^{-A+o}/u) h(A−o+ln u).
The log-tail argument modulo d is
 A−o+ln u = lnW0+l−Y_hit+ln u ≡ lnW0+l+λ n+ln u mod d.
Thus phase independent of overshoot **integer part** and even independent of A offset modulo d except translation choice. Define s_n∈[0,d) so A+ln u+s_n has this phase. Then s_n progresses by λ mod d across n. On o≤M fixed, A−o+lnu differs from reference A+lnu+s_n by j d for finitely many j (−ceil(M/d)−2≤j≤1). Define Δ_A(s)=max_j |h(A+lnu+s+j d)−h(A+lnu+s)|. §1 gives ∫_0^d Δ_A→0 for fixed M, and Δ_A is bounded BV on period (wrap endpoints allowed), uniformly finite shifts.

Weighted seam exits at each integer n≥L² through fixed killed strip satisfy E Σ_{hits at n} e^o≤C Eδ e^A/L³ by long two-ended heat near upper gap and weighted final jump. More generally weighted overshoot >M tail integrated over T≤δL³ ≤C_q Eδ e^A(δ+L^-1)e^-qM. Early n≤L² total weighted hits O(e^A/L) negligible for fixed δ,A. Therefore using true weighted hit intensity, replacing h(A−o+lnu) by h(A+lnu+s_n) in sum e^-A EΣ e^o tail costs ≤
 C Eδ L^-3 Σ_{n≤T} Δ_A(s_n) + C_q Eδ δ e^-qM+o_N.
For fixed A,M, s_n deterministic phase progression step λ=−K/L²+O(l/L³), so mesh→0 and T|λ|≈δ K L→∞. Riemann sums over complete cycles converge (uniform initial phase) to average over [0,d); proof: unwrap arithmetic progression, each cycle has lengths d/|λ|+O(1), maximum step |λ|, BV function Riemann error ≤C |λ| TV plus incomplete cycle fraction O(1/(T|λ|)). Thus limsup_N normalized error ≤C δ/d ∫Δ_A +Cδ e^-qM. Let A→∞ fixed M then M→∞. No need overshoot distribution conditional on time phase; total weighted flux dominates.

## 3. Deterministic phase average against cubic seam flux

We still need weighted seam count measure against g_A(s_n)=h(A+lnu+s_n), rather than just its mean; g_A bounded BV fixed A. Previous fixed cubic seam §2: for any fixed window length b L² in the late part t≥T_sm, weighted exit expectation from expected killed cloud is
 (e^A/L)[σ²π J b + O(Eδ δ(1+A+B))×C_b + o_N(1)],
uniform start t and b in any fixed finite set. More precisely for intervals of scaled time length b_j from a fixed finite partition of [0,d/K], leading σ²π J b_j; Brownian time-integrated weighted flux constant when starting sine, and the error from expected macro S_t variation bounded by O(δ(1+A+B)) times bounded flux functional (can use per-window kernel Lipschitz, constants depend fixed subdivision). Expected weighted contact per-step bound Ce^A/L³ handles endpoint rounding and approximating g_A by finite step functions in L1 over phase.

Over each phase cycle of length d/|λ|∼(d/K)L², partition phase into r fixed equal subintervals; corresponding deterministic time windows length ~d/(rK)L², endpoints O(1) rounding. Since λ L²→−K, Brownian convergence uniform. Expected weighted count in each subinterval has principal (e^A/L) σ²π J × d/(rK) plus O_{r}(δ e^A(1+A+B)/L)+o_N(e^A/L). Sum over O(δ L) cycles, omit initial T_sm and last partial cycle (O(e^A b_L/L)=o_N). For a step approximation of g_A, after e^-A normalization obtain
 δ σ²π J (1/d)∫_0^d g_A(s)ds + O_r(δ²(1+A+B))+o_N(1)
plus approximation error Cδ times L1 step discrepancy. Since BV uniformly (even fixed A enough), refine r after taking δ↓0 (or choose r fixed large before δ). The per-step dominant bound ensures discrepancy control via phase Riemann. Consequently
 lim_{A→∞} lim_{δ↓0} limsup_N |δ^-1 EΣ_{fixed full marks} 1{z>u} − σ²π J/u|=0
in stationary old shape J→π/4 or deterministic subseq J, with cutoffs fixed during δ↓0 and then A,M,r as described. More precisely A fixed, δ→0, r→∞ yields phase-average h at that A plus Δ_A error and overshoot tail; then A→∞, M→∞ gives coefficient1. Vague intensity for amplitude intervals follows subtraction of exceedance tails u>0 (continuity of limiting 1/u), bounded continuous positive compact mark tests. No dependence on degree time-period D: phase progression uses actual n integer and pure relative dZ, weighted flux averaged over windows accounts compatible sites; pointwise endpoint kernel not used in phase error beyond uniform unit-bin upper.

The same first-order actual narrow/wide label discrepancy and multiple-large-mark estimates from general fixed seam note depend only tail upper ≤C/t, not exact nonarith tail, so transfer phase-averaged unselected intensity to actual fixed seam contacts on safe event. Need order of root Good stationary safe denominator cutoffs as prior. Conditional L1 averaged stationary shape possible because phase Riemann uniform initial phase and deterministic expected shape estimates. Fixed A cutoff amplitude tail may have atoms: use continuous tests and finite observable derivative D_g replacement, then limiting Pareto continuity. 

This removes the origin-arithmetic derivative tail coefficient barrier for time-averaged fixed cubic intensity if audited. It does not establish reanchored short-block PPP for arithmetic or conditional phase mixing at individual contact times. Posthit actual fraction and full B-S partition dynamics remain separately needed.