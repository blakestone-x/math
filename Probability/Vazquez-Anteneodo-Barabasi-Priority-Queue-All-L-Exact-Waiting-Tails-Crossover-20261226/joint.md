# Joint finite-size intermediate Barabási waiting laws: sharp power/random floor crossover

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `3b6572a4b6efd0fdac389f842f2b215fa2668cec9b245df01ea0b9b7e8b73fab`. 


Internally audited, 26 Dec 2026. Source Anteneodo PRE80 041131 (2009) arXiv0907.4687 §III, Fig6 and accompanying text, reports numerical −3/2 power for p fixed, large L and approximate hazard gives spurious −2 at t≲L; §IV analyzes avalanche times rather than exact tagged waiting. Prior two-task Vázquez PRL95 248701 (2005), known numerical/exponent observation credited. Exact source program companions: fixed-list tagged killed chain and near-greedy crossover SHA f60769ec94ae777228deb365c6d0f8bdd6f90b700fbe86ce25832efd540b3035; large-list ordered law SHA ffbbdba61dccfd209ad2f377126fbbc21e326af923002e6478f0d9e116f38cf4, exact ordered survivor coefficient. This theorem extends that ordered law to genuinely joint L,t with random-branch floor. Conventional exact-source prior gate as parent (no identical direct waiting-time joint law found, no settled historical priority). No new named solve count, no human review.

## 1. Statement

Fix p∈(0,1), ε=1−p, a=p ε, L fixed during each stationary experiment but now L→∞. Model each step selects highest priority with probability p, a uniform item with ε, deletes it, inserts fresh independent uniform [0,1] priority, T_L waiting time of newly inserted tag in stationary list, earliest1. Set r_L=1−ε/L and
    A=4√(pε)/(3√π).
Along every integer sequence t=t_L→∞, t=o(L),
    P(T_L>t) = ε r_L^t + A t^(-1/2) + o(t^(-1/2)),            (1)
    P(T_L=t) = ε²/L + (A/2)t^(-3/2)
                      + o(L^(-1)+t^(-3/2)).                   (2)
Thus t≪L^(2/3) yields exact power-law coefficient A/2; t/L^(2/3)→u∈(0,∞) gives L P(T_L=t)→ε²+(A/2)u^-3/2; L^(2/3)≪t≪L gives leading random floor ε²/L. In particular extending pure −3/2 throughout all t≪L is false. The known source observed exponent and finite-list approximation are not claimed new as observations. This result identifies actual finite-L crossover and exact coefficients. No t~L local mass law claimed, no p simultaneously tending0 or1, no growing list. Distinct from parent p→1 fixed L theorem.

## 2. Exact finite count kernel and PSD

Write m=L−1, c=ε/L, a_n=p+cn, b_n=c(m−n), n=0,...,m. For threshold x∈(0,1), stationary old-count n (after departure, before fresh tag insertion) Markov chain P_x with up u_n=b_n(1−x), down d_n=a_n x when n≥1, others hold; stationary weights R_n detailed balance R_{n+1}/R_n=b_n(1−x)/(a_{n+1}x). Parent derivation exact (Anteneodo prior rank counts). Marked survival K=P_x−c I−p E00 (nonnegative substochastic), survival S_t(x)=R K^t1, total S_L(t)=∫₀¹ S_t(x)dx. Stationary R initial conditional fresh x. Let ~K=K+pE00=P_x−cI, nonnegative row sum r_L. Both K≤~K≤P_x entrywise. Can realize as same P_x trajectory with additional killing only on self-hold transitions: subtract c of hold probability all states and p in state0 to get K; subtract c only to get ~K. At state0 hold P_{00}≥p+c, so disjoint kill choices feasible. Thus coupled survival differences obey
    0≤r_L^t−S_t(x)≤P_R^{P_x}(state0 visited by time t).     (3)
Unlike crude telescoping tR0, upper bound by union event rather than number of visits, needed for joint windows. We compare tagged trajectories to unmarked Markov paths only through this explicit realization.

Also exact finite-L PSD: K is reversible w.r.t. R by detailed balance, weighted ℓ² contraction as earlier: |K f|²≤K |f|² by sub-Markov Jensen, ∑R K f² ≤∑R f² from reversibility and row sum≤1. Conjugate by sqrt(R) to ordinary symmetric matrix, offdiag n,n+1 equals sqrt(b_n (1−x) a_{n+1} x). Its quadratic form on vector u is exactly
    ∑_{n=0}^{m−1} | √(b_n x) u_n + √(a_{n+1}(1−x)) u_{n+1} |².
Indeed diagonal n0 b0 x, n≥1 a_n(1−x)+b_n x with b_m=0, offdiag correct. Hence spectrum [0,1], conditional survival spectral nonnegative mixture of λ^t, conditional PMF S_{t−1}−S_t nonincreasing in t, and unconditional PMF also nonincreasing. This is an exact finite matrix statement, no assumption derivative of asymptotic.

## 3. Low-priority region all x<ε: uniformly small integrated error

For fixed p, let δ=ε−x>0 and
    n_* = L δ/ε − (1−x),
possibly negative very close to threshold. For n≥1, exact unmarked drift
    u_n−d_n = (ε/L)(n_*−n).
At n0 down suppressed; we stop at first hit0 when using this identity. Show uniformly over x<ε,
    P_R^{P_x}(hit state0 by time L) ≤ C exp(−c_0 L δ²)     (4)
with constants depending only on p. For δ≤C_1/L choose constants trivial bound1≤C exp(−c_0Lδ²). Otherwise take C_1 large, n_*≥Lδ/(2ε)≥8. First lower tail of stationary start:
    R(n≤n_*/2) ≤ exp(−c_2 L δ²).
Indeed compare each such n to n+ℓ with ℓ=floor(n_*/4)≥n_*/8. All involved ratios for intermediate indices j≤3 n_*/4 satisfy numerator difference
    b_j(1−x)−a_{j+1}x=δ−ε(j+1)/L≥δ/4−ε/L≥δ/8.
Denominator a_{j+1}x≤1, so ratio R_{j+1}/R_j≥1+δ/8; product over ℓ≥const Lδ gives ≥exp(c_2 Lδ²). Shift n→n+ℓ injective within state space (n_*≤m for x≥0); sum upper shifted probs≤1. This proves uniform stationary lower tail even as x↓0.

Given n_0>n_*/2, until hit0, write recursion
    n_{j+1}−n_*=(1−ε/L)(n_j−n_*)+ξ_{j+1},
where ξ martingale differences bounded by2. Use predictable stopping immediately after first hit0 (increments zero beyond). Transformed stopped martingale M_j=∑_{i=1}^j(1−ε/L)^(-i) ξ_i, with increments uniformly bounded (i≤L so weight≤exp(2ε) for large L). Before and at hit, untransformed recursion gives
    n_j=n_*+(1−ε/L)^j(n_0−n_*)+(1−ε/L)^j M_j.
Deterministic first terms≥n_*/2. If hit0 by L, at some stopped j, M_j≤−n_*/2. Maximal Azuma gives probability≤exp(−c_3 n_*²/L)≤exp(−c_4 Lδ²), uniformly this initial condition. Combine lower-tail and trivial small δ to prove (4). No assumption full chain affine at n0.

From (3),(4), for t≤L,
    0≤∫₀^ε [r_L^t−S_t(x)] dx
      ≤ C∫₀^ε exp(−c_0 L(ε−x)²)dx =O(L^-1/2).
Thus integrated low-priority survival equals ε r_L^t+O(L^-1/2) uniformly t≤L. For t=o(L) this error is o(t^-1/2); this bound is sharper than tR0 integration and handles t close to L up to vanishing ratio.

## 4. High-priority conditional process in joint critical window

Now x>ε, δ=x−ε. Let B=ε(1−x), D=p x (use D for down rate to avoid conflict with global A constant), q=B/D<1, D−B=δ. For joint t→∞, t=o(L), take x=ε+y/√t for fixed y>0, valid for large L, so D,B→a=pε and δ√t=y.

Initial old-count law:
    n_0/√t => Exp(rate y/a).
Proof product ratios exact:
    R_n/R_0 = q^n ∏_{i=1}^n [(1−i/L)/(1+ε i/(pL))].
For n≤K√t fixed K, log product=O(n²/L)=o(1) uniformly. q^n≈exp(−y n/(a√t)) on this range since q=1−δ/D. Normalize using Riemann sums; tail n>K√t bounded by q^n unnormalized and denominator ≥c√t (sum n≤√t), giving uniform-in-L tails Ce^(-c_y K) for each fixed y. Hence scaled initial law as claimed. No independence of tag and priority history beyond exact R.

Let σ be first time old-count unmarked chain P_x hits0. While n≥1, transition increments ±1/0 with up b_n(1−x), down a_n x, differ in total variation from iid increments with up B, down D, hold1−B−D by at most C(n+1)/L. Couple with such independent-in-time increments using maximal coupling at each step while unmarked n remains in [1,K√t] (and until fixed horizon H t for H>1). Initial position shared. Expected number mismatches before stop≤C_H K t^(3/2)/L; each mismatch affects cumulative displacement by at most2, so maximum deviation divided by √t tends0 in probability by Markov because t/L→0. Reference random walk initial law above, independent fresh increments, after scaling space √t and time t converges by triangular iid Donsker to
    X_s=E_y + √(2a) B_s − y s,
where E_y independent exponential mean a/y and B standard Brownian. Increments have mean−δ, variance D+B−δ²→2a, bounded; Lindeberg automatic. Since reference path sup on fixed horizon tight, letting K→∞ removes upper-level stopping with arbitrarily small probability: if old process exits high before time horizon without hit0, reference is close to K√t unless coupling discrepancy large, bounded by expected mismatches. Reference extends after crossing0 unconstrained. Uniform approximation up to first lower hit implies σ/t⇒τ_y first hitting0 of X, by elementary sandwich: on any interval before limit first hit Brownian path has strictly positive minimum, and immediately after hit crosses negative values almost surely by strong Markov and Brownian oscillations; a coupled nonnegative old path cannot continue unhit through such a crossing. One may use Skorokhod representation for reference continuous limit and discrepancy→0; exact initial positive exponential, no atom at zero. Hitting law continuous at each fixed positive time (Gaussian hitting formula or conditional initial continuous density; first hitting time has no atoms because X_s=0 necessary and X_s continuous density). Thus distributional first-hitting convergence. No reflection analysis after hit needed.

Transfer to tagged lifetime T. Before first n0 only extra killing c, probability any such random killing within t steps ≤ct=ε t/L→0 in the coupled path implementation. Once n0 reached, ignore random-extra c killing, keep greedy p only to upper-bound remaining time before tag kill. This auxiliary killed chain with K+cI=P_x−pE00 has from n0 each next step kill probability p, if jumps away up must go to1. At any n≥1 old drift u_n−d_n≤−δ (exact δ negative from §3 formula with sign reversed), so expected time to reach0 starting1 ≤1/δ by stopped supermartingale n_{j∧σ}+δ(j∧σ), nonnegative n. Hence greedy-only expected remaining time starting0 ≤(1+1/δ)/p by geometric renewal at 0 (uniform bound if an unsuccessful step makes an excursion; use finite stopped-time or renewal inequality, finite since p>0 and excursions integrable). This is O_y(√t), negligible compared to t. Actual tagged process can only kill earlier. Therefore conditional survival at t converges to
    S_t(ε+y/√t) → P(τ_y>1).                            (5)
For rigor compare old σ>t lower minus ct, and upper P(σ>(1−h)t)+P(remaining delay>h t) for h>0, use Markov delay bound and continuity, h↓0. No assumption independence of delay from hitting path.

## 5. Domination all high priorities and identify integrated constant

Need uniform bound to integrate (5) over y unbounded, not just local convergence. For every x∈(ε,1) take θ=κ δ with small positive κ (depending only on p), test h(n)=exp(θ n). For n≥1,
    (K h)_n/h_n = r_L+d_n(e^-θ−1)+u_n(e^θ−1)
        ≤1−δ θ+C θ² ≤1−c_5 δ²,
since u_n−d_n≤−δ, total rates ≤1, Taylor remainder ≤(e^κ/2)θ²; choose κ sufficiently small. Row0 ratio=b0[x+(1−x)e^θ]≤ε e^(κ p). Choose κ small enough to make this ≤1−p/2, which is ≤1−c_5δ² for the same or reduced c_5 (δ≤p). Thus K h≤(1−c_5δ²)h for all states.

Initial stationary R ratios ≤q=B/D≤e^(−δ) (D≤1). Hence tail P_R(n≥j+1)≤q P_R(n≥j) by summing termwise ratio, so P_R(n≥j)≤q^j. With κ≤1/2,
    R h ≤ (1−q)/(1−q e^θ) ≤ C_p
using numerator=δ/D≤δ/a and denominator≥1−e^-δ/2≥δ/4 for δ≤1. As h≥1, get
    S_t(x)=R K^t1≤C_p exp(−c_5 δ² t)               (6)
uniformly L, x>ε, t. This all-high-priority domination does not rely on asymptotic stationary approximation outside window.

Substitute δ=y/√t, extend integrand0 beyond p√t. DCT using (5),(6) gives
    √t ∫_ε^1 S_t(x) dx → I=∫₀∞ P(τ_y>1)dy.
To identify I exactly without unproved interchange, use independent ordered-law companion proof: for the limiting infinite-state higher-priority process from that theorem, for x>ε the unmarked prior geometric ratio is exactly q and increment probabilities exactly B,D for n≥1. The same initial scaling x=ε+y/√t, same Brownian hitting convergence (no finite-size coupling error), and same after-hit greedy delay bound (drift−δ, no random kill), plus exponential bound (6) valid with c=0, b0=ε, give √t S_ordered(t)→same I. Ordered theorem independently computed S_ordered(t)∼A t^-1/2 from exact PGF integrated singularity. Therefore I=A=4√a/(3√π). Alternatively compute Brownian integral by Laplace transform of hitting time with exponential initial height, but ordered result already exact and audited separately. This argument proves equality of constants via two deterministic DCT computations; no exchange of unproven L,t limits. Combine with §3 to establish (1) along every joint sequence in stated regime.

## 6. PMF joint crossover by monotone squeeze

From §2, actual m_L(t)=P(T_L=t)=S_L(t−1)−S_L(t) is nonincreasing in t for each L. Fix h=floor(θ t) with θ∈(0,1). Then
    [S_L(t)−S_L(t+h)]/h ≤ m_L(t)
          ≤ [S_L(t−h)−S_L(t)]/h.
Both (1) at t±h apply since those grow and remain o(L). Baseline contributions
    ε (r_L^t−r_L^(t+h))/h
and previous analogue each = ε²/L ·(1+o(1)) along sequence (because t/L→0, h/L→0). Power contributions after division by h are
    A t^-3/2 [1−(1+θ)^(-1/2)]/θ (lower),
    A t^-3/2 [(1−θ)^(-1/2)−1]/θ (upper),
up to o(t^-3/2) from floor h and (1) errors at t±h. Their coefficients both tend A/2 as θ↓0. For any prescribed tolerance choose θ small fixed, then sequence limit; baseline error o(L^-1), power errors arbitrarily small multiple t^-3/2. This yields (2) with joint little-o of sum. No unjustified formal differentiation of asymptotic. Three crossover consequences follow by comparing L^-1 with t^-3/2.

Particular case t/L^(2/3)→u>0 yields actual mixed floor plus power exactly:
    L P(T_L=t)→ε² + [2√(pε)/(3√π)]u^-3/2.
For t≫L^(2/3) but still o(L), power term subdominant and random selection floor survives. Source numerical −3/2 for τ≲L does not distinguish this asymptotic competition; we provide actual precise regimes, no allegation specific finite-size data erroneous. At t~L the survival macroscopic mixture is known from ordered companion but this proof does not provide pointwise local PMF there. Distinct p→1 fixed L power −1 (parent near-greedy) not conflated. Prior and source limitations retained, no external priority claim.
