# Actual N-BBM log mass fluctuations and stationary signed first-moment UI
Dec22 17:58 UTC. Complete candidate conditional on four explicitly separate modules: cold-passed startup transfer 1745, cold-passed exact stationary speed sandwich 1752 with discrete 4485 dependency, exact Maillard mean identity 1755, and newly proposed one-sided log-weight exponential tail 1756. Fresh audit needed for last two and present synthesis. It does not assert quantile increment moment convergence or higher negative-side moments.

## 1. Exact log-weight fluctuation finite-dimensional theorem
Critical coordinates X=√2 y−2t, W(t)=Σe^{X_i(t)}, L=ln N, ell=ln L, h(t)=ln W(t)−L−2ell, λ=−π²/L²+6π² ell/L³. Write qα(t) for α-fraction rightmost rank as earlier, Cα=xα−ln(2/π²). Let initial deterministic time s be in the postburn region (including s=0 for two-sided stationary relative shape). By the direct marginal theorem, at every deterministic time s+tL³ the shape is broad Good with probability 1−o(1), and J→π/4 in probability, uniformly in postburn time/law. 
Define Z_N(t)=h(s+tL³)−h(s)−λ tL³. Then for every fixed positive time vector t1,...,tm,
 (Z_N(t_i))_i ⇒ (ℒ_M(2 t_i))_i.
This is true for arbitrary initial distribution after uniform burn satisfying macro gates, not just stationary. More generally convergence of bounded-continuous tests after conditioning on the past at s holds in averaged L¹ in the sense that the error tends to0; conditional uniform startup and future marginal Good failure in expectation suffice. No path-space topology asserted.

Proof: fix δ>0 and a finite vector ti. At the initial s, conditional startup theorem 1745 for broad Good gives joint qα((ti+δ)L³+s) centered by c_A=h(s)+ln(4J(s)/π). As J(s)→π/4, c_A−h(s)→0. Thus the vector
 Q_N^(δ)(t_i)=qα(s+(ti+δ)L³)−h(s)−λ(ti+δ)L³−Cα
 converges to (ℒ_M(2(ti+δ)))_i.
At each deterministic intermediate time s+tiL³, invoke the same startup theorem for the **future lag δL³**, conditional on that actual state. Its own broad Good and J→π/4 yield
 E_N^(δ)(t_i)=qα(s+(ti+δ)L³)−h(s+tiL³)−λδL³−Cα ⇒ ℒ_M(2δ).
No independence across times is required. The algebra is exact:
 Z_N(t_i)=Q_N^(δ)(t_i)−E_N^(δ)(t_i).
For every ε>0, limsup_N P(max_i|E_N^(δ)(t_i)|>ε)≤m P(|ℒ_M(2δ)|≥ε). Let δ↓0: RHS→0 by stochastic continuity at0, and ℒ_M(2(t_i+δ)) vector→ℒ_M(2ti) in probability using the same Lévy process. A converging-together argument (bounded Lipschitz test estimate or Prokhorov metric) now proves claimed fdd. Limit N→∞ is taken first for each fixed δ, so no moving-time interpolation of the startup theorem. Conditional bounded test variant: multiply each comparison by any past bounded test |F_s|≤1; conditional startup error uniform in deterministic Good shapes, while bad Good/J and future E-event probabilities are bounded under unconditional law uniformly in F_s. Thus sup such F_s of error→0. 
This is the appropriate observable fluctuation theorem for h/log W itself, without needing a microscopic count offset estimate. 

As a simple consequence, terminal stationary/postburn qα(s+tL³)−h(s+tL³)→Cα in probability for each fixed t>0. Indeed choose 0<δ<t, use startup at t−δ so qα terminal−h(t−δ)−λδ−Cα⇒ℒ_M(2δ), and log-mass increment h(t)−h(t−δ)−λδ⇒same marginal law by preceding theorem starting at t−δ. Their difference has probability of exceeding ε bounded by sum of two probabilities, each vanishes in δ↓0 after N. In stationary shape this establishes qα−h→Cα at any deterministic time by translation-invariance stationarity (including time zero). No static shape-offset moment estimate follows.

## 2. Signed stationary first-moment UI and Wasserstein-1 convergence
Now assume actual relative shape is stationary. By known stationary speed identity (Berestycki–Tough Prop2.2), for any physical duration T,
 E[h(s+T)−h(s)]=T u_N.
Indeed h−max X lies between −L−2ell and −2ell deterministically, so equal expected endpoints by shape stationarity, and expected max increment equals expected min increment because stationary range is integrable. The stationary speed is mean min increment /T by additivity, as used in 1752. In particular
 E Z_N(t)= t L³(u_N−λ)→2π² t(γ−ln(2π²))
by exact 1752 speed. By exact mean identity 1755, this is exactly E ℒ_M(2t), finite.

The positive tail theorem 1756 gives P(Z_N(t)>r)≤C_t e^(−c_t r), hence {Z_N(t)^+} UI. Weak convergence and this tail imply E Z_N(t)^+→E ℒ_M(2t)^+. Subtract the known convergent signed means to get E Z_N(t)^−→E ℒ_M(2t)^−. Since nonnegative Z_N(t)^−⇒ℒ_M(2t)^− and expectations converge, they are uniformly integrable: for R fixed, E[(Z_N^−−R)_+] = E Z_N^−−E min(Z_N^−,R)→ E[(ℒ_M^−−R)_+]; bound E[Z_N^−1_{>2R}] by 2 E[(Z_N^−−R)_+], then R→∞ (finite exceptional early N irrelevant). Thus full |Z_N(t)| UI. In particular the log-mass stationary centered fluctuation distribution converges in W1 distance, and every continuous test of at most linear growth has convergent expectation. For vectors, sum of finitely many |Z_N(t_i)| UI and joint fdd imply joint W1 convergence in l¹ norm. This is a genuine first-moment statement, with no assumed fluctuation UI used to derive speed. Positive tail moments of every fixed order from 1756 also converge; negative higher moments not shown.

## 3. Scope and remaining gates
Four modules:
- branching-N-BBM-universal-fluctuations-from-good-shape-1745.md and TeX, Move cold PASS, positive-time startup exact Maillard theorem.
- branching-N-BBM-exact-third-order-speed-skeleton-sandwich-1752.md and TeX, Move cold PASS, actual stationary speed conditional discrete 4485.
- branching-N-BBM-Maillard-exact-drift-consistency-1755.md, exact first lower stopping line W=D under upper-killed harmonic UI, γ=c3.8+1 and mean compensation integral, fresh check pending.
- branching-N-BBM-stationary-log-weight-positive-exponential-tail-1756.md, direct signed projection high-cap moment bound, deterministic-time inverse G, fresh check pending.
This bypasses negative-tail direct particle analysis by combining exact speed and weak log mass limit with positive-side UI. It does not settle higher absolute moments (negative tails), stationary quantile increment UI (static q−h offset tails unresolved), or any process topology. , external priority provisional.
