# Sharp strict explosion transition in the degenerate random line model

Candidate mathematical proof 2026-12-28. No public edits. Answers the source's explicit **strict supercritical explosion conjecture**, complements their proven strict subcritical conservativeness. Critical equality remains open here. No general fully degenerate scaling-limit claim or practical application claim.

## 1. Exact source and prior

Jean-Dominique Deuschel, Henri Elad Altman, *Scaling Limits of Line Models in Degenerate Environment*, arXiv:2512.01483v2 (24 Dec 2025), https://arxiv.org/abs/2512.01483, https://arxiv.org/pdf/2512.01483. Current unversioned abstract confirms v2. §1.1 physical p4, lines174–208, defines ε_i=((1/α_i−1)/2)∨0, proves conservativeness for ε_1 ε_2<1 by their Proposition 3.1, and explicitly expects explosion when ε_1 ε_2>1. §2 Assumption2.1 requires a common positive lower bound H(y),V(x)≥c>0, independent iid vertical and horizontal families, and polynomial tail exponents α_i. Both current PDF introduction (physical p3 lines 104–108) and HTML §1.1/§2 give c_i L^{−α_i(1+o(1))}. Our new direction holds under this full logarithmic-exponent assumption. **Source notation caution:** Eq3.1,3.3 print “∧0” whereas the introduction explicitly uses “∨0” and all subsequent positive ε definitions, moment exponents and intended condition require the latter. We use unambiguous positive part from introduction; no claim about literal erroneous minimum. Proposition3.1 prior credited in its intended positive-part convention.

Their auxiliary time change divides the rates by H(y)^{α_1^-} V(x)^{α_2^-} for α_i^-<α_i so that an integrability argument recovers nonexplosion. The present proof instead divides by the full product H(y)V(x), giving an **exact independent-coordinate slow-trap walk**. The original lifetime is then a product reciprocal-speed additive functional. This transforms the strict supercritical conjecture into an estimate on the mean jump rate of ordinary one-dimensional Bouchaud trap models.

Prior one-dimensional BTM clock scaling is classical: Fontes–Isopi–Newman, *Random walks with strongly inhomogeneous rates and singular diffusions: convergence, localization and aging in one dimension*, Ann. Probab.30 (2002), 579–604; Ben Arous–Černý, *Bouchaud's model exhibits two different aging regimes in dimension one*, Ann. Appl. Probab.15 (2005), 1161–1192 (already source ref6). Their trap clock scale n^{(1+1/α)/2}, reversible speed measure and local-time methods are not newly claimed. We give a direct elementary uniform mean jump-count bound (small exponent slack) to avoid inferring expectations from weak scaling or invoking extra asymptotic hypotheses. Standard stationary reversible environment semigroup, exponential clocks, Markov time change and one-dimensional simple-walk return estimates are credited as classical. Exact ID2512.01483 search in live blakestone-x/math returned zero. Current direct author/title, explosion, product-time-change and specialty indexed queries (WRS, Hexagon, AIProofWatch, LeftToSolve, certXiv, aiXiv) located source, author seminar and related trap literature, no matching strict explosion proof. Priority remains provisional; no external acceptance or complete registry coverage claimed. Independent review requested.

## 2. The theorem

For fixed environment ω=(H,V), define minimal nearest-neighbor continuous-time Markov chain X on Z² by generator
 L^ω φ(x,y)= H(y)[φ(x+1,y)+φ(x−1,y)−2φ(x,y)]
              + V(x)[φ(x,y+1)+φ(x,y−1)−2φ(x,y)].
Thus each direction individually has rates H or V, matching source Eq/Hypothesis2.1. Let ζ_X be its explosion/lifetime (sum of actual holding times along infinite embedded jump chain), ∞ if conservative. Let H(y), V(x) be independent iid-in-own-coordinate positive finite families satisfying common lower bound c>0 and tail log asymptotics 
 lim_{t→∞} log P(H(0)>t)/log t=−α_1,
 lim_{t→∞} log P(V(0)>t)/log t=−α_2,
for positive α_i. Put ε_i=(1/α_i−1)_+/2.

**Theorem.** If ε_1 ε_2>1, then E_annealed ζ_X<∞ and hence for almost every environment ω, P^ω_{(0,0)}(ζ_X<∞)=1. By translation invariance and a countable intersection the same holds from every lattice initial point, on a common full environment event. Together with source Proposition3.1 under its tail hypotheses, this proves the proposed threshold on both strict sides: almost sure conservativeness if ε_1 ε_2<1 (prior), almost sure finite-time explosion if ε_1 ε_2>1 (present proof). No claim at ε_1 ε_2=1, including source pure-power tails. Explosion is genuine finite-time infinitely many jumps, not just long-time superdiffusion.

## 3. Exact independent-coordinate time change

Quenched, take two independent continuous-time variable-speed trap walks U_s,W_s on Z, starting at0. At u, U jumps to each neighbor at rate 1/V(u); at w, W jumps to each neighbor at rate1/H(w). Their product Y_s=(U_s,W_s) is conservative for every fixed environment since all rates bounded by 1/c. Moreover each coordinate jumps infinitely often over infinite time almost surely: each fixed finite holding time is proper exponential because each τ value finite positive, recursive jump construction gives every finite-index jump almost surely, and conservativeness forces their times unbounded. Quenched independence comes from independent coordinate clocks and step signs; because the environments themselves are independent, they are also independent under the joint annealed law.

Define
 F(s)=∫_0^s [V(U_v)H(W_v)]^{−1} dv,
 ζ=F(∞).
F is continuous strictly increasing: on every finite time interval finitely many jumps, and integrand is finite positive on every sojourn. Thus inverse F^{-1}(t) is defined uniquely for 0≤t<ζ. Claim X_t=Y_{F^{-1}(t)} has exactly the source minimal law until ζ. This follows directly from each jump: at state (u,w) total Y holding rate 2/V(u)+2/H(w); multiplying its exponential holding time by [V(u)H(w)]^{-1} gives rate 2H(w)+2V(u). Its horizontal ± jump probabilities remain (1/V(u))/(2/V(u)+2/H(w))=H(w)/(2H(w)+2V(u)), and vertical analogous. This proves equality of embedded transition and exponential holding laws, hence source chain by recursive construction; no stochastic-completeness circularity. Since Y makes infinitely many jumps as s→∞ and finitely many on every bounded interval, F(∞) is exactly the minimal lifetime. In particular all that remains is bounding E F(∞).

## 4. Reversible decay of the annealed one-dimensional trap jump rate

Consider generic iid τ_x≥c, finite a.s., tail log exponent α∈(0,1), and trap walk U with per-neighbor rates1/τ_x. Let P denote environment probability law, θ_xτ the shifts indexed so (θ_xτ)_0=τ_x; define environment semigroup
 (P_t g)(τ)=E_0^τ[g(θ_{U_t}τ)].
The measure μ(dτ)=τ_0 P(dτ) is σ-finite (τ_0 finite), possibly infinite. It is invariant and reversible for P_t. To verify without finite mean: quenched transition probabilities p_t^τ(x,y) satisfy detailed balance τ_x p_t^τ(x,y)=τ_y p_t^τ(y,x). This follows from bounded rates uniformization with symmetric edge flows and reversible speed measure (matrix powers or finite jump expansion). For nonnegative measurable g,h, integrate Σ_x τ_0 g(τ) p_t^τ(0,x) h(θ_xτ) against P, use detailed balance, change environment variable by θ_xτ and translation covariance, giving Σ_x τ_0 h(τ) p_t^τ(0,−x) g(θ_{−x}τ) averaged over P. This is symmetry ⟨g,P_t h⟩_μ=⟨P_t g,h⟩_μ; Tonelli valid even for infinite integrals. Taking g=1 and using conservativeness P_t1=1 gives invariance. Hence P_t is selfadjoint contraction on L²(μ) by Jensen and invariance.

Set f(τ)=1/τ_0∈L²(μ), since ∫ f² dμ=E_P[1/τ_0]≤1/c. The actual mean reciprocal trap rate is
 q(t)=E_P E_0^τ[1/τ_{U_t}]=⟨f,P_t f⟩_μ = ||P_{t/2} f||²_{L²(μ)}.
The equality uses μ=τ_0P and semigroup/selfadjointness. Consequently q(t) nonnegative nonincreasing for all t. This is the critical use of the infinite stationary measure, not an unjustified assertion that the environment seen from trap walk starts stationary under P.

Let N(t) count actual jumps of U up to time t. It has bounded intensity 2/τ_{U_t}≤2/c, so compensation or conditioning on individual holding times gives
 E N(t)=2∫_0^t q(s) ds.
Monotonicity therefore yields q(t)≤E N(t)/(2t) for t>0. We need a bound on E N(t) not just its scale in probability.

## 5. Elementary jump-count moment bound with arbitrarily small exponent slack

For every η'>0, there is C=C(η',α,c,tail) with
 E N(t) ≤ C (1+t)^{2α/(1+α)+η'}                                      (1)
and thus
 q(t) ≤ C (1+t)^{−(1−α)/(1+α)+η'}.                                   (2)
Proof follows.

Let S_j discrete-time simple symmetric walk starting at0 and independent Exp(1) variables E_j. Its N-th jump time is
 T_n=(1/2)Σ_{j=0}^{n−1} τ_{S_j} E_j=(1/2)Σ_x τ_x L_x(n),
 L_x(n)=Σ_{j<n:S_j=x}E_j.
All step signs and exponentials independent of scenery. We use a tail exponent β∈(α,1) arbitrarily close to α. For all λ>0,
 E_P exp(−λτ_0) ≤ exp(−C_β λ^β),                                   (3)
because for 0<λ≤λ0, 1−E exp(−λτ)≥(1−e^-1)P(τ>1/λ)≥c′λ^β from tail log exponent; then 1−z≤e^-z. For λ≥1, τ≥c implies exp−cλ≤exp−cλ^β. Compact intermediate λ interval allows a smaller positive constant. No upper tail bound needed for this direction.

We also need a standard but explicit maximal occupation count bound, for each δ∈(0,1/2):
 P(max_x #{j<n:S_j=x} > n^{1/2+δ/2}) ≤ C exp(−c n^{δ'})
for some δ'>0. Derive from a return-time Laplace transform or elementary return tail. Discrete first return σ to 0 satisfies P(σ>n)≥c n^{-1/2}, n≥1 (reflection/central binomial formula; e.g. P(σ>2k)=binom(2k,k)4^{-k}). Thus 1−E e^{−σ/n}≥(1−e^-1)P(σ>n)≥c n^-1/2, so E e^{−σ/n}≤exp−c n^-1/2. After first hit of any site x, iid successive return intervals by strong Markov. Probability of ≥L visits by n is ≤e(E e^{−σ/n})^{L−1}≤e exp−c(L−1)/√n, since sum of L−1 intervals≤n required. Union bound over at most 2n+1 possible sites (walk speed ≤1) gives bound C exp−c n^{δ/2}, after absorbing polynomial n; adjust finite n constants. This suffices without stronger local-time estimates.

Independently, total E_j≥n/2 except exp−c n by exponential Chernoff, and max E_j≤n^{δ/2} except n exp−n^{δ/2}. Thus with probability at least1−C exp(−c n^{δ/2}), we simultaneously have 
 Σ_x L_x ≥ n/2, max_x L_x ≤ n^{1/2+δ}.
Call this good. Because β−1<0, on good
 Σ_x L_x^β ≥ (max_x L_x)^{β−1} Σ_x L_x ≥ (1/2)n^{(1+β)/2−δ(1−β)}.
Put b=(1+β)/2−δ(1−β)>0. Conditional on steps and E_j, independent scenery τ_x and (3) yield
 E[e^{−T_n/t} | S,E] = Π_x E[e^{−τ_x L_x/(2t)}] 
  ≤ exp[−C_β (2t)^−β Σ_x L_x^β].
On bad event bound1. Markov therefore gives, all n≥1,t>0,
 P(T_n≤t) ≤ e E e^{−T_n/t}
 ≤ C exp(−c n^b/t^β)+ C exp(−c n^{δ/2}).                           (4)
For small n adjust constants. Since N(t)=max{n:T_n≤t}, E N(t)=Σ_{n≥1} P(T_n≤t). The second summation finite. For first, monotone integral comparison yields Σ exp(−c n^b/t^β)≤∫_0∞ exp(−c x^b/t^β)dx = C_b t^{β/b}, finite. Consequently E N(t)≤C(1+t)^{β/b}. By choosing β↓α and δ↓0, β/b arbitrarily close above 2α/(1+α). This gives (1) for any prescribed η'>0, no hidden uniformity as η' varies. From monotonicity in §4, for t≥1, q(t)≤C t^{−(1−α)/(1+α)+η'}; for t≤1 bounded by1/c. This proves (2).

All constants deterministic annealed; no unproved uniform integrability of trap scaling limit. QED estimate.

## 6. Strict supercritical explosion

If ε_1 ε_2>1 then both α_i<1 and 
 (1−α_1)(1−α_2)>4α_1 α_2,
 equivalent to α_1+α_2+3α_1α_2<1.
Direct algebra also shows
 (1−α_1)/(1+α_1)+(1−α_2)/(1+α_2)>1:
 numerator after subtracting1 and multiplying denominator (1+α_1)(1+α_2) is 1−α_1−α_2−3α_1α_2. Choose η'>0 sufficiently small so the last sum minus2η'>1. Quenched product construction and independence of environments imply annealed independence, and Tonelli hence gives
 E ζ_X = E ∫_0∞ [V(U_s)H(W_s)]^{-1}ds
        = ∫_0∞ q_V(s) q_H(s) ds
 ≤ C ∫_0∞ (1+s)^{−[(1−α_1)/(1+α_1)+(1−α_2)/(1+α_2)]+2η'} ds <∞.
This proves finite annealed mean and therefore probability1 finite lifetime. By nonnegative conditional probabilities and Fubini, for P-a.e. environment quenched finite almost surely (indeed conditional mean finite a.e.). Shift stationarity and countable lattice union gives same every initial point on common environment event. Together with exact prior subcritical result, strict threshold as proposed.

No claim of deterministic uniform quenched moment bound across environments, critical equality, exact explosion-time distribution, or post-explosion continuation. No claim fully degenerate scaling-limit exponents/conjecture Eq1.4–1.5, although factorization offers a new route. This is a proof of actual source's strict explosion expectation, not merely upper growth. Independent audit needed.
