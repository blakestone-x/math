# Exponential extinction for one-type-controlled multitype branching: exact source repair and counterexamples

Internally independently audited theorem; external priority provisional.

## 1. Actual source and two distinctions

Mehra et al., *A multitype Markovian branching process with one-type population size dependence*, arXiv:2609.12567, https://arxiv.org/abs/2609.12567 and https://arxiv.org/pdf/2609.12567 (current PDF 52 pages checked). §2 Eq.(1) defines the continuous-time branching model. Assumptions A/B on PDF p.5 give pointwise spectral sign threshold K, bounded first and second offspring moments and bounded positive death rates with positive lower bound, convergence of mean/second moments/rates as x₁→∞, and the Assumption B prose requires a uniform probability of producing a type-1 offspring on death of each other type. Its displayed sum is instead the mean condition Σ_ℓ ℓ₁p_{i,ℓ}(s)≥ε. Under A these formulations differ only by constants for the present implication: Cauchy–Schwarz gives P(ℓ₁≥1)≥(Eℓ₁)²/Eℓ₁²≥ε²/K₂ where K₂ is the uniform bound on second type-1 offspring moments. Conversely the probability bound implies the mean bound for integer ℓ₁. Our first-moment-only extension below explicitly requires the probability version; the original A/B satisfy it even if one reads the displayed mean condition literally. Additional assumption C concerns bounded offspring support. §3 Theorem3.1 (PDF p.8) states almost sure extinction and all positive integer moments under A/B. Remark3.1 (PDF p.18) explicitly conjectures an exponential moment for the extinction time; conclusion reiterates it (PDF p.43). This is the present target.

However §2.1 Eq.(7)–(11) invokes negative limiting spectral abscissa as if implied by A: it states that the negative of H=lim_{x₁→∞} Γ(x₁)(M(x₁)−I) is a nonsingular M-matrix. Pointwise negativity above K and convergence do not imply strict negativity of the limit. §3 opening also asserts every finite nonzero state transient, whereas A/B need not give accessibility of 0. We distinguish the literal written assumptions from the intended strict limiting subcriticality and accessible absorbing state used in the argument. We prove the exponential-moment conjecture under these intended conditions in the full multitype model, with no bounded-support assumption and indeed only first moment bounds. We give two exact counterexamples to the literal A/B theorem and conjecture, including one with almost sure accessible extinction but infinite mean. This does not claim the source conjecture false under the strict intended conditions.

General Foster–Lyapunov drift and geometric hitting-time theory are classical, including Down–Meyn–Tweedie (1995), *Exponential and uniform ergodicity of Markov processes*, Ann. Probab. 23(4), 1671–1691 (source ref.[18]). The source explicitly explains at PDF p.6 that an unbounded supercritical strip prevents an immediate application of standard whole-population linear drift methods. The new mechanism is an additive, bounded penalty for low controlling population, using Assumption B to produce an order-population negative drift in that strip. We give a self-contained stopping and finite-trial argument rather than ascribe novelty to the general Foster criterion. QSD consequence uses the source's own cited Ferrari–Kesten–Martínez–Picco (1995) theorem; see below. Current exact-ID and relevant live repo search zero, direct literature and specialist index searches found exact open Remark3.1 and older broader near-critical branching theory but no exact correction/proof. Priority remains provisional.

## 2. Model and repaired theorem

Let d≥2 be fixed (same positive proof also allows d=1 with condition B vacuous). State X=(X₁,…,X_d)∈Z_+^d, with generator
  (Lf)(x)=Σ_i γ_i(x₁)x_i Σ_ℓ p_{i,ℓ}(x₁)[f(x+ℓ−e_i)−f(x)].
Here ℓ∈Z_+^d, p_{i,ℓ} are probabilities, death rates satisfy 0<γ_min≤γ_i(s)≤γ_max<∞, and all first offspring moments m_{ij}(s)=Σ_ℓ ℓ_j p_{i,ℓ}(s) are uniformly bounded. The origin is absorbing. Denote M(s)=(m_ij(s)), Γ(s)=diag γ_i(s), row convention G(s)=Γ(s)(M(s)−I). Spectral abscissa of transpose equals that of this matrix, as in source.

Assume:
(i) uniform first moment and death rate bounds as above; G(s)→H entrywise as s→∞ and H is Hurwitz (all eigenvalues have strictly negative real parts);
(ii) for each i≥2 and all s≥0, P_{i,s}(ℓ₁≥1)≥ε>0 (source B prose; displayed mean condition also suffices under source A via the Cauchy–Schwarz bound in §1);
(iii) every finite nonzero state has a finite positive-rate transition path to 0. Equivalently 0 is accessible from each state.

Then there exist θ>0 and finite C, depending only on the process (not its starting state), such that
  E_x exp(θ τ₀) ≤ C (1+||x||₁),   τ₀=inf{t≥0:X(t)=0}.   (2.1)

In particular extinction is almost sure, all polynomial moments are finite, and the tail is bounded by C(1+||x||₁)e^{-θt}. This proves Remark3.1 under the strict limiting condition and accessibility intended in the source proof, and is stronger than pointwise finite exponential moments. Neither second offspring moments nor bounded support are needed for this result. The source pointwise sign condition for small s can also be dropped; only strict large-s drift is used. Conversely we do not claim Hurwitz H is necessary for each particular model.

Accessibility is necessary for extinction from all states. Under the other hypotheses it can be weakened to accessibility from the finite set C constructed below since all states hit C almost surely; we state the simpler form. It is guaranteed, for example, if every type at every population state has positive probability of zero offspring, or more generally if a decreasing path exists.

## 3. Global bounded-penalty Lyapunov function

H is Metzler, as limit of G(s) with nonnegative off-diagonal entries. Since it is Hurwitz, −H is a nonsingular M-matrix; directly, ξ=∫₀^∞ e^{Ht}1 dt is finite, strictly positive and H ξ=−1. Strict positivity follows from positivity of the semigroup e^{Ht} at least near t=0. Hence for some c₀>0 and integer y≥1 sufficiently large,
  G(s) ξ ≤ −c₀ 1 for all integers s≥y,                   (3.1)
by convergence. Define W(x)=x·ξ and z=Σ_{i≥2} x_i. Positivity gives W comparable to ||x||₁. Its generator is exact:
  L W(x)= x G(x₁) ξ.
By uniform bounds there is finite c₁≥0 with L W(x)≤c₁ ||x||₁ everywhere, and by (3.1) L W(x)≤−c₀ ||x||₁ for x₁≥y.

Take A>0 large enough that A ε γ_min≥c₁+1. Set
  V(x)=1+W(x)+A(y−x₁)_+.                                (3.2)
V≥1 and 1+ξ_min||x||₁≤V≤1+ξ_max||x||₁+Ay. Its extra term is bounded in x. The source difficulty is that W alone need not have negative drift when x₁<y but other populations huge. The penalty repairs precisely that strip.

For an i≥2 death event, x₁→x₁+ℓ₁, so penalty cannot increase. When x₁<y (integer states), each event with ℓ₁≥1 decreases penalty by at least A. Thus all i≥2 contribute at most −A ε γ_min z to L of penalty in this strip; outside they contribute nonpositively (in fact zero). For type 1 death, x₁→x₁−1+ℓ₁. Since ℓ₁≥0, its decrease in x₁ is at most one, whence penalty increases by at most A (it may decrease much more). And penalty can increase only if x₁≤y. Therefore all type 1 events contribute at most A γ_max y globally, and do not increase penalty if x₁>y. Combine:
- if x₁<y, LV≤c₁(x₁+z)−Aεγ_min z + Aγ_max y ≤ −z+(c₁+Aγ_max)y;
- if x₁≥y, LV≤−c₀ ||x||₁ + Aγ_max y.

In the first line x₁≤y, so LV≤−||x||₁ + constant. Thus for some λ>0, B<∞,
  LV≤−λ V+B on the entire state space.                   (3.3)
In particular there is finite set C containing 0, and c>0, such that
  LV≤−c V outside C.                                     (3.4)
For instance take c=λ/2 and C={V≤max(2B/λ,V(0))}, enlarge if necessary. This is an explicit geometric drift for the original process, not for a sampled chain or a conditioned ensemble. In the bounded penalty proof, a type-1 death creating arbitrarily many offspring cannot create a larger penalty than A; only a uniform first mean is needed to bound its W increment. This avoids the original excursion estimates' products of factorials.

The process has the usual nonexplosive construction under these uniform first moment bounds. For clarity, the expected total population after localization is bounded by Gronwall in finite time since generator drift of ||x||₁≤C'||x||₁; the expected total count of events before localization is bounded by γ_max∫ E||X_s||₁ ds on finite time. The latter bound is uniform in localizing size, so no explosion with infinitely many events before finite time, and the bound passes by Fatou. The source already establishes these points for its A. Since all V increments have integrable absolute value at finite state, stopped generator arguments below are legitimate by jump compensator calculus (or truncate and use Fatou). From the upper bound LV≤B or LV≤bV for some b≥0, obtain E_x V(X_t)≤e^{bt}V(x) by localized Dynkin/Gronwall and Fatou. This suffices for finite-trial estimates.

## 4. Exponential entrance times and repeated finite absorption trials

Let τ_C=inf{t≥0:X(t)∈C}. Applying the generator to e^{ct}V(X_t), using (3.4) up to τ_C, gives a nonnegative local supermartingale stopped at τ_C. To justify this rigorously, localize at exits from finite state sets and bounded time. At a jump exit the beyond-boundary value is integrable for each finite inside state by the first moment bound. The compensator drift inequality applies before exit; use Fatou as localization tends to infinity by nonexplosion. Consequently
  E_x[e^{c(t∧τ_C)} V(X_{t∧τ_C})]≤V(x).
Since V≥1, monotone convergence yields
  E_x e^{cτ_C}≤V(x),                                    (4.1)
including τ_C=0 when x∈C. In particular τ_C finite almost surely.

By accessibility, for each x∈C choose a finite sequence of actual positive-rate transitions ending at zero. Independent exponential holding times at the finitely many path states give positive probability of traversing that finite path within any fixed positive t₀ (the origin case is immediate). Since C finite,
  p:=min_{x∈C}P_x(τ₀≤t₀)>0.                           (4.2)
On a trial starting in x∈C, run for t₀, then wait until the next entrance to C if necessary. Define D=t₀+τ_C∘θ_{t₀} (zero extra wait if already in C). Strong Markov at deterministic t₀, (4.1) and the global V moment bound show
  sup_{x∈C} E_x e^{cD}
     ≤ e^{ct₀} sup_{x∈C} E_x V(X_{t₀})
     ≤ e^{(b+c)t₀} max_{x∈C}V(x)=:Q<∞.                 (4.3)

No independence between the trial's success and its duration is needed. If a trial has not absorbed within t₀, its probability≤1−p. For 0<θ<c, Hölder gives
  sup_{x∈C} E_x[e^{θD};τ₀>t₀]
      ≤ Q^{θ/c} (1−p)^{1−θ/c}=:r_θ.
As θ↓0, r_θ→1−p<1, so choose θ small with r_θ<1 (if p=1 all trials succeed). On success within t₀, actual remaining absorption time is at most t₀, contributing e^{θt₀}. After failure, at time D the process is in C; it may even have absorbed during the return, in which case one may set the remaining time to zero. By strong Markov at these trial stopping times and iteration, the θ-weighted contribution of the k-th attempted trial's success, treating even already absorbed states as success at the next t₀, is at most e^{θt₀} r_θ^{k−1}. Almost sure eventual success follows already from conditional probability ≥p per trial, and all returns finite by (4.1). Summing nonnegative contributions proves
  sup_{x∈C} E_x e^{θτ₀}≤ e^{θt₀}/(1−r_θ).              (4.4)
Starting from any x, first stop at τ_C; since 0∈C, τ₀≥τ_C, and by (4.1), (4.4), and strong Markov,
  E_x e^{θτ₀}≤ V(x)e^{θt₀}/(1−r_θ).
The stated (2.1) follows from V(x)=O(1+||x||₁). This proves the conjectured finite exponential moment under the intended assumptions without second-moment restrictions.

Under the additional source irreducibility of the killed process on nonzero states, the QSD existence corollary follows from the already cited Ferrari–Kesten–Martínez–Picco, *Existence of quasi-stationary distributions. A renewal dynamical approach*, Ann. Probab. 23 (1995), 501–521, Theorem1.1, original author abstract https://www.ime.usp.br/~pablo/abstracts/fkmp.html. The applicable asymptotic remoteness condition follows by assigning independent rate-γ_max dominating Poisson death clocks to each initial individual; actual deaths are obtained by thinning state-dependent rates. All starting individuals must have died before extinction, so τ₀ stochastically dominates the maximum of ||x||₁ independent Exp(rate γ_max), and hence P_x(τ₀≤t)≤(1−e^{−γ_max t})^{||x||₁}→0 for fixed t. The countable state space can be enumerated by size. Together with nonexplosion and (2.1) the prior theorem gives existence. No claim of QSD uniqueness or Yaglom convergence.

## 5. Literal counterexample I: accessible almost sure extinction but infinite mean

Use d=2, γ₁=γ₂=1. On a type-1 death choose 2 type-1 offspring and no type-2 with probability p_s, or zero offspring otherwise, where s=x₁ and
  p_0=p_1=3/4, p_2=1/2, p_s=(1−s^{-2})/2 for s≥3.
Every type-2 death deterministically gives exactly one type-1 offspring and no type-2 offspring. Thus
  M(s)=[[2p_s,0],[1,0]],   G(s)=[[2p_s−1,0],[1,−1]].
The spectral abscissa is 2p_s−1, which is positive for s<2, zero at s=2, strictly negative for s>2. Hence source A sign condition holds with K=2. All moments uniformly bounded and convergent at infinity, rates constant, and source B holds with ε=1. Offspring support finite, satisfying C for sufficiently large Ξ. The limiting H=[[0,0],[1,−1]] has spectral abscissa 0, and −H is singular: the source's inference following Eq.(7) fails. Every state can reach zero by finitely many type-2 conversions then successive type-1 deaths with zero offspring, all such rates positive. No inaccessible absorbing-state loophole.

Starting from one type-1 individual and no type-2, the process stays on the type-1 axis. Its size N(t) is a birth-death process with transitions s→s+1 at rate s p_s, s→s−1 at rate s q_s, q_s=1−p_s; total holding rate s at positive size. Let its embedded jump chain be J_k. Define scale increments
  r_0=1, r_j=∏_{i=1}^j q_i/p_i, S_j=Σ_{i=0}^{j−1} r_i .
For j≥3 the factors are (1+i^-2)/(1−i^-2). Since Σ i^-2<∞, r_j converges to a finite strictly positive number, so r_j is bounded above and below and S_j∼c j. For s=1,…,N−1, the elementary harmonic solution of the gambler's ruin equation gives
  P_s(T_N<T_0)=S_s/S_N
for jump-chain hitting times T. In particular as N→∞ this tends to zero for each fixed s. On the event it never hits zero the chain must reach arbitrarily large levels, because every finite interval excluding zero has positive probability to hit zero in uniformly bounded many steps (or exit the interval), so the probability of survival while staying in a fixed finite interval is zero. Thus J is absorbed almost surely, and nonexplosion implies finite physical extinction time a.s. Starting with finite type-2 population it all converts in finite time a.s. because never reproduced, after which the same argument applies to the finite positive type-1 population. The process therefore satisfies almost sure extinction from every state, as the intended source assumption would demand.

Nevertheless E_{(1,0)} τ₀=∞. For each j≥1, P_1(T_j<T_0)=1/S_j. Once at state j, the probability to hit zero before a subsequent return to j equals q_j r_{j−1}/S_j: it must first step to j−1 (upward step necessarily returns to j before zero, and absorption a.s.), and gambler's ruin from j−1 gives probability 1−S_{j−1}/S_j=r_{j−1}/S_j. Number of visits to j conditional upon reaching j is therefore geometric with mean S_j/(q_j r_{j−1}), by strong Markov; j=1 also fits. Multiplying by reach probability gives expected visits to j from 1 equal to
  E_1 V_j = 1/(q_j r_{j−1}).
Every visit to j has exponential holding time of rate j and mean 1/j, independent of the next transition (the usual birth-death construction). Summing positive occupation times by Tonelli or conditioning separately at each visit,
  E_{(1,0)} τ₀ = Σ_{j≥1} [j q_j r_{j−1}]^{-1}=∞
because q_j≤1 and r_{j−1} bounded above. Thus even the first-moment assertion of literal Theorem3.1 fails, and no exponential moment exists. This counterexample satisfies bounded support, all source moment conditions, pointwise strict sign and extinction accessibility. The missing strict limiting spectral gap is material.

## 6. Literal counterexample II: strict H but inaccessible extinction

Keep the same two-type construction but choose p₀=p₁=1, p₂=1/2, p_s=1/4 for s≥3. Again K=2, A/B/C hold with rates1 and ε=1, H=[[−1/2,0],[1,−1]] Hurwitz strictly. However on the invariant type-1 axis a population of one always produces two offspring on its death, so cannot jump to zero. From (1,0) the origin is inaccessible and extinction probability is exactly zero; all states in the positive type-1 axis communicate through permitted nearest-neighbor moves except the forbidden edge 1→0. This demonstrates that extinction accessibility is not supplied by A/B even if one adds strict limiting subcriticality. It violates the source's asserted nonzero-state transience, not a separately stated hypothesis. The positive theorem explicitly requires accessibility, which is necessary for its all-starting-states conclusion.

## 7. Final boundaries

Together the corrected positive theorem and the explicit counterexamples address the exponential-moment question and its hidden assumptions. The strict H assumption is a sufficient uniform stabilization condition matching the source Eq.(11), not claimed necessary for each model; near-critical regimes may exhibit other tails. We make no assertion about full near-critical classification, convergence to a conditioned quasi-stationary law, or density-dependent K→∞ asymptotics. No experimental or biological claims. Two independent mathematical and source audits passed, including checks of original A/B wording, the two counterexamples, bounded penalty sign and type-1 one-step decrement, localized drift, expected trial duration and Hölder failure weight, and conditional QSD prior.