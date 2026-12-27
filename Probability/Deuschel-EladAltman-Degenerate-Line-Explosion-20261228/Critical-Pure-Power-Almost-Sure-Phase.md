# Critical conservativeness of the degenerate line model: full pure-power lifetime phase diagram

Candidate mathematical proof 2026-12-28, no public edits. Complements strict explosion theorem (exact13250B) and sharp pure-power mean jump-count companion (exact8865B). Independent audits required. The boundary conclusion here is **almost sure**, not an inference from divergent expected lifetime; the proof uses a quantitative second moment and a quenched 0–1 argument.

## 1. Source and exact scope

Deuschel–Elad Altman, arXiv:2512.01483v2 https://arxiv.org/abs/2512.01483, https://arxiv.org/pdf/2512.01483, §1.1 physical p3–4, assume independent iid positive H(y),V(x) with tail P(H>t)=c_H t^{-α_1(1+o(1))}, P(V>t)=c_V t^{-α_2(1+o(1))}. Assumption2.1 H1 common positive lower bound. Set ε_i=((1/α_i−1)/2)_+ as introduction (Eq3.1/3.3 printed min sign typo). Their strict subcritical nonexplosion Proposition3.1 and strict supercritical explosion expectation already distinguished in parent. They do not assert critical almost-sure behavior; this advances the boundary. We assume here exact pure-power comparability (bounded upper/lower constants for large t; a stricter subclass of the source's log-exponent class), not mere logarithmic tail exponents or all RV tail factors. All heavy-tail indices at critical necessarily in (0,1).

**Theorem.** Under the pure-power-comparable subclass and positive lower bound, for every starting site and almost every environment, the minimal continuous-time random line chain explodes a.s. iff ε_1 ε_2>1. For ε_1 ε_2≤1, its lifetime is a.s. infinite. At ε_1 ε_2=1 the price of the proof is a sharp second-moment estimate for the operational-time physical clock.

The strict directions already in source and previous parent, current new content critical a.s. conservation. The independent product trap representation, standard reversible heat kernel energy estimate, first-hit path reversal, Paley–Zygmund, coalescent coupling and stationary ergodicity are classical tools, not newly claimed. Andres–Croydon–Kumagai arXiv2310.11115 *Heat kernel fluctuations and quantitative homogenization for the one-dimensional Bouchaud trap model* (SPA 2024 104336) studies sharp on-diagonal heat-kernel scales and moments in Theorem1.4 (they obtain some positive moment for α<1, not claiming their general higher moments; our elementary bound suffices). Croydon–Hambly–Kumagai arXiv1711.09506 FIN continuum heat kernels and classical Fontes–Isopi–Newman trap scaling are credited. Current direct source ID and specialist indexed searches as strict parent; exact critical phase source proof not found. No absolute novelty claim or external endorsement.

Dependencies:
- Exact product time change and reciprocal-rate monotonicity: Deuschel-EladAltman-Degenerate-Line-Model-Full-Strict-Explosion-Threshold-Conjecture-Independent-Product-Trap-TimeChange-Reversible-Rate-Estimate-Review-20261228.md (13250B).
- Pure-power all jump-count moments and q(t) bounds for α<1: Deuschel-EladAltman-Degenerate-Line-Model-PurePower-AllTailIndices-Exact-MeanJumpRate-MeanLifetime-Threshold-Critical-Divergence-Companion-20261228.md (8865B). In particular E N(t)^p≤C_p(1+t)^{2pα/(1+α)}, q(t)≍(1+t)^{−(1−α)/(1+α)} for t≥1. This prior-method estimate is proved directly there (no weak-limit-to-moment presumption). Only α<1 section used.
- Quenched 0–1 via per-coordinate meeting coupling was independently pointed out by probability lane; proof explicit below.

## 2. Reversible 1D heat kernel and diagonal all-moment upper bound

Fix α∈(0,1), generic iid τ≥c, tail power comparable, one-dimensional U with per-neighbor rates 1/τ_x and conservative bounded total rates. Define k_t^τ(x,y)=P_x^τ(U_t=y)/τ_y, symmetric in x,y by detailed balance. Its generator on ℓ²(τ) is bounded selfadjoint nonpositive (rate bounded, adjacency off-diagonal reversible), with nonnegative Dirichlet form E(g,g)=Σ_j (g(j+1)−g(j))², i.e. unit conductance on undirected nearest-neighbor edges. Spectral calculus gives diagonal monotonicity and the energy estimate (t>0)
 E(k_t(x,·),k_t(x,·))≤C t^{-1} k_t(x,x).                         (1)
Indeed with L the nonnegative minus-generator, e_x/τ_x the probability-density delta at x, k_t(x,·)=e^{-tL}(e_x/τ_x) by symmetry. Then E=∫λ e^{-2tλ}dμ_x(λ)≤(C/t)∫e^{-tλ}dμ_x(λ)=(C/t)k_t(x,x), and diagonal decreases by spectral integrand. Here μ_x is spectral measure of the density delta in ℓ²(τ); finite norm²1/τ_x. Exact constants of E not needed, no ambient stochastic incompleteness (this is slow trap).

For integer R≥1, let V(x,R)=Σ_{|y−x|≤R}τ_y. Telescoping nearest-neighbor differences and Cauchy–Schwarz give
 |k_t(x,x)−k_t(x,y)|²≤|x−y| E(k_t(x,·),k_t(x,·))≤ C R k_t(x,x)/t.
If k_t(x,x)>4CR/t, then k_t(x,y)≥ k_t(x,x)/2 for all |y−x|≤R. Total probability1 gives 1≥(k_t(x,x)/2)V(x,R). Thus always
 k_t(x,x)≤4CR/t + 2/V(x,R).                                      (2)
This elementary resistance bound uses only **lower** volume, not both upper/lower.

Choose R(t)=max(1,floor t^{α/(1+α)}) for t≥1. Then R/t≍t^{-1/(1+α)}, and V(x,R)^{-1} has all positive moments at scale R^{-1/α}, uniformly in x. To see, for large R, V≥c(2R+1)≥u0 threshold for tail comparability. If u R^{1/α}<c(2R+1), event V≤u R^{1/α} impossible. Otherwise use iid lower tail bound and max≤volume:
 P(V≤u R^{1/α})≤(1−P(τ>uR^{1/α}))^{2R+1}
                  ≤exp(−c' u^{−α}),  0<u≤1.
This includes all small u where event possible. Integrating tail of inverse, E[(R^{1/α}/V)^p] uniformly finite for every p>0. Bounded R handled by τ≥c. Hence from (2),
 ||k_t^τ(x,x)||_{L^p(P)}≤C_p t^{-1/(1+α)}   (t≥1,p≥1),         (3)
uniform x. This explicit estimate is an elementary use of prior resistance-form methodology, no general heat-kernel novelty claim. At t≤1 trivial k≤1/c.

## 3. Off-diagonal summable L^p bounds

First we need annealed displacement tail at scale r(t)=t^{α/(1+α)}. For every K>0,
 P_P,P_x^τ(sup_{u≤t}|U_u−x|≥D r(t))≤C_K (1+D)^{-K},       (4)
uniform x,t≥1,D≥1. Use parent pure-power all moment upper for N(t): E N(t)^p≤C_p t^{2pα/(1+α)}. For example split on N(t)≤n=ceil(D r(t)^2). Complement by moment Markov ≤C_p D^{-p}. If N(t)≤n but displacement≥D r(t), then embedded ordinary SSRW S_j for some j≤n has absolute displacement≥D r(t). The discrete SSRW max moment of order 2p ≤C_p n^p by Doob and standard moments (bounded increments), so probability ≤C_p n^p/(D r(t))^{2p}≤C_p D^{-p}. No independence of N(t) from skeleton assumed; direct union. Choose p≥K arbitrarily. Translation invariance covers x, small D adjusted constants.

Let d=|x−y|≥2 and let z be an integer between x,y with both distances≥(d−1)/2. Every nearest-neighbor path from x to y at physical trap time t must hit z. A path either hits z by t/2 forward or, if its first such hit is later, hits z by t/2 in reversed direction from y. By quenched reversible detailed balance, the path measure starting x and ending y, divided by τ_y, is exactly reversed path measure starting y ending x divided by τ_x. This follows on any finite jump event by exponential holding factors and detailed balance of successive transitions; equivalently finite-dimensional kernel multiplication and path continuity. Consequently, using strong Markov at first hit T_z,
 k_t(x,y)
 ≤ E_x^τ[1_{T_z≤t/2} k_{t−T_z}(z,y)]
    + E_y^τ[1_{T_z≤t/2} k_{t−T_z}(z,x)]
 ≤ P_x^τ(T_z≤t/2) √(k_{t/2}(z,z)k_{t/2}(y,y))
    + P_y^τ(T_z≤t/2) √(k_{t/2}(z,z)k_{t/2}(x,x)).                (5)
Here heat-kernel Cauchy–Schwarz by symmetric semigroup and diagonal monotonicity for t−T_z≥t/2. The inequality may double count paths meeting both early directions, harmless. For d≤1 ordinary Cauchy–Schwarz suffices without hit decomposition.

Apply Hölder to each product in (5), for fixed p≥1, using exponents 2p for hit probability and 4p for each square-root factor. Since hit probability in [0,1], its L^{2p} norm ≤(annealed hit probability)^{1/(2p)}, and (4) can have arbitrary exponent. Diagonal moments (3) at t/2 give same scale t^{-1/(1+α)} (1≤t≤2 use bounded kernel and adjust constants). Thus for every p≥1,K>0, uniform t≥1,x,y,
 ||k_t^τ(x,y)||_{L^p(P)}≤C_{p,K} t^{-1/(1+α)}
                        (1+|x−y|/r(t))^{-K}.                  (6)
Summing over y using K>1 gives
 Σ_y ||k_t(x,y)||_2 ≤ C t^{−β},  β=(1−α)/(1+α), t≥1.          (7)
For t≤1, k≤(1/c)P_x(U_t=y) and displacement≤jump count stochastically dominated by Poi(2/c) because τ≥c, giving uniform summable L² norm similarly (use deterministic quenched tail bound). Thus (7) all t≥0 with (1+t)^−β. At t=0 delta kernel only. All moments above annealed over original iid P, not size-biased μ.

Define q_τ^x(t)=E_x^τ[1/τ_{U_t}]=Σ_y k_t^τ(x,y). Minkowski with (7) gives ||q_τ^x(t)||_2≤C(1+t)^−β. Uniform translation invariance also ensures every x same law. Hence two-time annealed correlation obeys for s,r≥0,
 C(s,r):=E_P E_0^τ[τ_{U_s}^{−1} τ_{U_{s+r}}^{−1}]
   =E_P Σ_x k_s^τ(0,x) q_τ^x(r)
   ≤ Σ_x ||k_s(0,x)||_2 ||q_τ^x(r)||_2
   ≤ C (1+s)^−β (1+r)^−β.                                    (8)
Exact equality is Markov at s and the τ_x cancels: P(U_s=x)/τ_x=k_s. Tonelli and sum nonnegative, no independence of environment at two times assumed.

## 4. Critical physical clock has positive probability divergent

At critical ε_1 ε_2=1, both α_i∈(0,1), β_1+β_2=1 as parent algebra. Let Y=(U,W) independent slow trap coordinates with speeds V,H; physical lifetime ζ=F(∞), F(T)=∫_0^T f_1(U_s)f_2(W_s)ds, f_i reciprocal trap. Because environments independent, the combined annealed law factorizes between the two full coordinate paths. Parent sharp q bounds yield E F(T)≥c log(1+T) for T≥2 (and matching upper). By (8) and independence,
 E F(T)^2
 =2∫_0^T ds∫_0^{T−s} dr C_1(s,r) C_2(s,r)
 ≤ C∫_0^T (1+s)^−1 ds ∫_0^T (1+r)^−1 dr
 ≤ C log²(1+T).                                                (9)
Diagonal measure zero; f_i bounded so F(T) finite. Paley–Zygmund gives P(F(T)≥(1/2)E F(T))≥c>0 uniformly T≥2. Hence for each large M choose T with E F(T)≥2M and conclude P(F(∞)≥M)≥c, since monotone. Let M→∞ to obtain P(F(∞)=∞)≥c>0. This is essential positive probability, not an inference from infinite mean. We now upgrade it.

## 5. Quenched 0–1 and ergodicity

For each fixed environment, define h_ω(x,y)=P_{(x,y)}^ω(F(∞)<∞) for the conservative independent slow-trap process. The property of finiteness is invariant under removing any bounded operational-time prefix because f1 f2 bounded by c^-2. We show h constant across starting points using coupling.

For a given τ, take two copies of U from arbitrary initial positions, independent until meeting, then synchronize them from that common site using the same future holding clocks and step signs. This is a legitimate coupling: prior to meeting independent chains; at meeting (joint stopping time) strong Markov, same quenched generator from same state. Meeting occurs a.s. in finite operational time because the difference of positions at consecutive jump times of their union is a simple symmetric nearest-neighbor random walk. Conditional on current history and which chain jumps next, direction is unbiased; simultaneous jumps probability zero (continuous independent exponential sojourns before meeting). Thus each difference increment ±1 with conditional probability1/2. Both copies are conservative and jump infinitely often, union has infinite jump times increasing to∞; embedded difference SSRW hits0 almost surely in finite number of steps. Stop at meeting and synchronize. Couple W copies independently in same fashion for second coordinate. The two product chains from any two sites then coincide after the max of finite meeting times a.s., maintaining each product's independent-coordinate marginal (coordinate couplings built independently for fixed environment).

Their physical-clock integrals differ only on a finite operational prefix, hence finiteness events coincide. This yields h_ω constant for all x,y for every environment satisfying common lower bound and finite positive rates. For one product chain, conditional probability of F(∞)<∞ given path up to integer operational time n is by Markov and prefix invariance h_ω(Y_n)=h_ω(0,0). As n→∞ the conditional expectations converge a.s. to indicator of event (full path σ-field); hence this constant is 0 or1. No recurrence of the product chain itself required.

By deterministic spatial shift covariance, a shift of both line families merely translates starting point, so h_{shift ω}(0,0)=h_ω(x,y)=h_ω(0,0). Joint iid line environment ergodic under Z² shifts (or diagonal simultaneous shift, product iid sequences). Thus quenched 0–1 value is deterministic P-a.s. Positive annealed probability of F(∞)=∞ from §4 rules out h=1, so h=0 almost surely: critical lifetime infinite quenched-a.s. from all starts. Combining prior strict subcritical and parent strict supercritical proves the full claimed pure-power phase diagram; the source's broader boundary for arbitrary non-regular log-exponent tails is not classified here.

## 6. Limits of theorem

Critical almost-sure conservativeness established for pure-power comparable tails; arbitrary slowly varying factors require separate scaling estimates and may change critical behavior (the strict threshold still holds under parent log-tail assumptions). No claim on fully degenerate functional limits, exact explosion-time law or continuation after explosion. Same mathematical program, no separate source conjecture count. Independent cold review requested.
