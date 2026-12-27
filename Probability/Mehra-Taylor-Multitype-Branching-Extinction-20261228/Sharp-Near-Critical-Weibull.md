# Sharp near-critical extinction exponent under a common-vector population drift

Internally independently audited same-program theorem; priority provisional. No separate named conjecture count or priority claim.

## 1. Statement and source
Mehra et al. *A multitype Markovian branching process with one-type population size dependence*, arXiv:2609.12567v1 https://arxiv.org/html/2609.12567, Thm3.1, Remark3.1. Parent probability-lane exact18047B proof repairs the literal source A/B by assuming strict limiting Hurwitz matrix and absorption accessibility. Parent also gives near-critical counterexample with infinite mean. This companion explains quantitatively how far strict limiting gap can be relaxed.

Use same model: state X∈Z_+^d, generator Lf(x)=Σ_i γ_i(x₁)x_i E_{i,x₁}[f(x+ℓ−e_i)−f(x)], death rates bounded above and bounded away0; uniformly bounded offspring vectors ℓ (source C); other types i≥2 have uniform probability ε>0 of producing ≥1 type1 child (source B prose). Literal B displayed formula is instead mean ≥ε; bounded offspring or source A second moments imply stated probability lower bound (Cauchy–Schwarz or ℓ₁≤Ξ). Origin accessible from every finite state. Let G(s)=diag(γ_i(s))(M(s)−I). For some fixed vector ξ>0, c>0, integer y, and fixed exponent b>0, assume
 G(s)ξ ≤ −c(1+s)^{−b} 1 for s≥y. (1)
No limiting Hurwitz condition required; limiting spectral abscissa could be zero. The common vector matters, not merely pointwise shrinking spectral gap. No assertion that all models with a given b have exactly same tail: these are optimal uniform guaranteed exponents across the class.

Then τ=inf{t:X(t)=0} is finite a.s. for every starting state. For 0<b<1, define
 δ(b)=min{1,(1−b)/b}.
There exist a>0, θ>0, C<∞ such that
 E_x exp(θ τ^{δ(b)}) ≤ C exp(a (1+||x||₁)^{b δ(b)}). (2)
The prefactor constant a can be adjusted from proof if needed. Thus exponential extinction for all b≤1/2 including equality. For b∈(1/2,1) the optimal guaranteed Weibull exponent is (1−b)/b, so all polynomial extinction moments are guaranteed but no stronger Weibull moment uniformly. At b=1 the expected extinction time is universally finite, with E_x τ≤C(1+||x||₁). For b≥1, no positive Weibull exponent is guaranteed; counterexamples below give polynomial survival lower bound. These statements include singular limiting matrix examples.

Sharpness for every b: there is an explicit d2 process satisfying literal source A/B/C, accessibility and (1), starting from one type1, whose survival is ≥exp(−C t^{δ(b)}) for all sufficiently large t if b<1 (with δ=1 trivial holding lower); for b≥1 it is ≥c t^{-C}. In particular for b<1 both upper and lower logarithmic Weibull orders agree in these examples; for b≥1 no stronger claim of all moments or universal polynomial upper. This is distinct quantitative refinement, not a complete classification for all source A/B without common-vector drift or bounded offspring.

Classical related prior: source cites Down–Meyn–Tweedie exponential Foster–Lyapunov, Jagers/Klebaner size dependent branching, Menshikov–Popov–Wade nonhomogeneous walk methods, and Hamza/Jagers/Klebaner *Populations in environments with a soft carrying capacity are eventually extinct*, J Math Biol 2020 DOI10.1007/s00285-020-01527-5 (a.s. extinction and bounded-step uniform drift, different physical extinction scaling). General subgeometric Lyapunov and one-dimensional Hardy/spectral methods classical; no novelty claim for those methods. Current exact source ID searches, near-critical drift/stretch exponential searches, current specialist indexed search found original source and related but not this exact multitype rate theorem; provisional only. Parent exact18047B manuscript already audited independently; bounded-penalty mechanism credited. Proof below self-contained time-dependent Lyapunov and finite-interval Rayleigh.

## 2. Scalar Lyapunov reduction
Write n=||x||₁ and W=x·ξ. Uniform drift LW≤c₁ n everywhere follows bounded rates/offspring. By (1), LW≤−c n/(1+x₁)^b for x₁≥y. Take
 V(x)=1+W(x)+A(y−x₁)_+,
with A ε γ_min≥c₁+1. As in parent proof, when x₁<y the noncontrolling deaths decrease penalty by at least A whenever they produce a controlling child (cannot increase it), hence extra drift ≤−A ε γ_min Σ_{i≥2} x_i. Controlling deaths can increase penalty by at most A, only if x₁≤y, so increase rate ≤Aγ_max y. On low strip LV≤−n+C. On high strip x₁≥y+1 penalty is identically zero before and after every event (type1 can decrease x₁ at most1), hence
 LV≤−c n/(1+x₁)^b ≤−c' V^{1−b}
for large n, all b>0, using x₁≤n and V comparable to 1+n (take smaller c' if b>1). At x₁=y penalty increase constant may overwhelm a vanishing bound when b≥1, but crucially use (1) at this **fixed** s=y: LW≤−c(1+y)^{-b} n, so after bounded penalty positive contribution it is still ≤−c'' n outside finite domain. Thus there are finite C containing0 and k>0 with
 LV≤−k V^{1−b} on C^c. (3)
This treats the threshold boundary correctly even for b≥1. Also total event rate≤K V and all jumps |ΔV|≤J finite by bounded offspring and bounded penalty. Process nonexplosive by parent first-moment argument (stopped population expectation ≤e^{Ct} n, expected jump count finite). 

For all b>0, V stopped at τ_C is a nonnegative supermartingale by LV≤0 outside. Localize finite sets/time and Fatou (bounded jumps suffice). Probability to hit {V≥R} before C is ≤V(x)/R, so on never hitting C the process remains in some finite state set a.s. (exclude unbounded V by R→∞). For each fixed finite state set F outside C, accessibility gives uniform positive chance to hit0 or leave F within a fixed time, by finite positive-rate paths and exponential waiting times. Iterating at deterministic block times shows survival forever while staying in F impossible. Hence τ_C finite a.s. From C, choose fixed t₀ and uniform p>0 of hitting0 by t₀, then on failure wait till next entrance to C (a.s. finite), repeated conditional chances prove τ finite a.s. No bound on return expectation used in b≥1 a.s. extinction phase. At b=1, however, (3) gives LV≤−k outside C. Localized Dynkin then Fatou and monotone convergence yield E_x τ_C≤V(x)/k. Since LV≤B globally (finite exceptions), E_x V(X_t)≤V(x)+Bt by localized Dynkin and Fatou. The trial duration t₀+τ_C after t₀ thus has uniform finite mean Q₁ over C. If the kth trial is attempted, this event is measurable at its starting time, its conditional expected duration ≤Q₁, and probability of attempting is ≤(1−p)^{k−1} from uniform success. Tonelli and the strong Markov property give expected total trial duration ≤Q₁/p, plus initial entrance mean. Consequently E_x τ≤V(x)/k+Q₁/p≤C(1+||x||₁). This proof does not assume independence between trial duration and success.

## 3. Time-space supermartingale, 0<b<1
Set δ=δ(b)∈(0,1] and U(t,v)=(v^b+κt)^δ, f(t,v)=exp(a U(t,v)). Use t≥0, v≥1. Derivatives (A=v^b+κ t):
 U_t=δ κ A^{δ−1}, U_v=δ b A^{δ−1} v^{b−1}, U_vv≤0
because b,δ≤1. Consequently f_v=a U_v f>0 and f_vv≤a² U_v² f. Outside a larger finite C take v≥2J+2; for |w−v|≤J, w comparable to v, A(t,w) comparable to A(t,v), and f(t,w)/f(t,v)≤exp(Ca) uniformly t, since U_v≤C v^{bδ−1}≤C. Taylor with upper bound on second derivative thus implies
 f(t,v+Δ)−f(t,v) ≤ f_v(t,v) Δ + C a² A^{2δ−2} v^{2b−2} f(t,v) Δ².
For 0<a≤1 constant C uniform. Sum over transitions and use (3), jump rate≤K v and |Δ|≤J:
 (∂t+L) f(t,V(x))
 ≤ aδ A^{δ−1} f(t,v) [κ−k b + C a A^{δ−1}v^{2b−1}].
If b≤1/2, δ=1, v^{2b−1}≤1. If 1/2<b<1, δ=(1−b)/b<1, A≥v^b and δ−1<0 imply A^{δ−1}v^{2b−1}≤v^{b(δ−1)+2b−1}=1. Choose κ=kb/2 and small a to make bracket ≤0. Thus f(t∧τ_C,V(X_{t∧τ_C})) nonnegative supermartingale, rigor by finite-state/time stopping and Fatou as earlier. Since f(t,v)≥exp(a κ^δ t^δ), monotone time limit gives
 E_x exp(θ₀ τ_C^δ) ≤ exp(a V(x)^{bδ}), θ₀=a κ^δ. (4)
Here all t≥0 and no use of asymptotic equivalence, exact inequality.

At t=0, f_0(v)=exp(a v^{bδ}) has Lf_0≤0 outside finite C by preceding inequality and ∂t f≥0. On C, bounded jumps make b₀=max(0,sup Lf_0/f_0)<∞. Hence E_x f_0(V(X_t))≤e^{b₀t}f_0(V(x)) by standard localizations and Fatou. For one trial starting in C, duration D=t₀+τ_C after t₀, inequality (s+t)^δ≤s^δ+t^δ implies
 sup_C E exp(θ₀ D^δ) ≤ exp(θ₀ t₀^δ) e^{b₀t₀} max_C f_0(V)=Q<∞
via (4) and Markov at t₀. Failure event F={τ>t₀} has probability≤1−p; Hölder shows E[e^{θ D^δ};F]≤Q^{θ/θ₀}(1−p)^{1−θ/θ₀}<1 for small θ>0. Concatenation from finite C uses (sum durations)^δ≤sum durations^δ and strong Markov, yielding geometric series C₁≤exp(θ t₀^δ)/(1−rθ) (if already absorbed during return count next trial as immediate success). Actual extinction time ≤ concatenated durations until first success. Starting x stop first at τ_C and apply subadditivity again and (4), obtaining (2) by comparability V≤C(1+n). Markov inequality gives survival ≤C_x exp(−θ t^δ). All fixed initial x moments follow for b<1.

## 4. Explicit matching obstruction, all b>0
Take d=2, both death rates1, and every type2 death produces exactly one type1. Type1 death produces 2 type1 individuals with probability p_s, otherwise zero children, s=x₁. Set p₀=p₁=3/4, p₂=1/2 and p_s=(1−a₀ s^{−b})/2 for s≥3, with a₀∈(0,1) fixed. Then G(s)=[[2p_s−1,0],[1,−1]], literal source A sign K=2, limits and uniformly bounded moments, source B both readings ε=1, source C. Its H=[[0,0],[1,−1]] singular. Common ξ=(1,2) satisfies (1) since rows Gξ=(−a₀ s^{−b},−1) for s≥3. Every finite state can reach0 via type2 conversion and type1 zero-offspring deaths, with positive conditional path likelihood. Starting from (1,0), exact invariant axis continuous-time birth–death at size j, rates λ_j=j p_j, μ_j=j q_j where q_j=1−p_j. Holding mean1/j.

Define r₀=1,r_j=∏_{i=1}^j q_i/p_i, S_j=∑_{i=0}^{j−1}r_i. Exact elementary gambler ruin P_1(T_j<T_0)=1/S_j (embedded jump chain, also physical). For large i, log(q_i/p_i)=log((1+a₀ i^{-b})/(1−a₀ i^{-b})) between c i^{-b} and C i^{-b}. Therefore 
 log S_j≤C j^{1−b} for 0<b<1;
 S_j≤C j^C if b=1;
 S_j≤C j if b>1.
Here constants absorb initial p1,p2; log j dominated by j^{1−b}. All source examples extinguish a.s. by §2.

Reversible measure on positive axis (unnormalized, killed at0) is π_j=1/(j p_j r_j), because edge conductance λ_j π_j=1/r_j equals μ_{j+1}π_{j+1} by r_{j+1}/r_j=q_{j+1}/p_{j+1}. Edge to0 has conductance μ₁π₁=1/r₀=1. Fix large n, L=floor(n^{min(b,1)}/2), and kill the axis chain at first exit I={n,…,n+L}; denote its finite symmetric-in-π generator by L_I. On this interval r_j/r_n bounded above and below uniformly, since sum of i^{-b} over L≤C n^{min(b,1)} terms bounded, and j∼n, p_j bounded above/below. Use test vector h_j with triangular tent on I, zero on exterior and endpoints, slope ≤C/L, height1 on central fraction up to constant. Dirichlet numerator Σ_i c_i(h_{i+1}−h_i)²≤C/(L r_n), denominator Σ_i π_i h_i²≥c L/(n r_n). Rayleigh gives smallest eigenvalue of −L_I
 λ_I ≤ C n/L² ≤ C n^{1−2 min(b,1)}. (5)
Finite killed connected birth-death matrix has positive ground eigenvector by Perron–Frobenius shift, normalize max1 at some j_n∈I. Semigroup then
 P_{j_n}(τ_I>t) ≥ E_{j_n}[h_*(X_t);τ_I>t]=exp(−λ_I t).
Since hitting j_n before0 has probability1/S_{j_n}, strong Markov (no need hitting within t, because surviving t *after* reaching j_n implies total survival >t) yields
 P_1(τ₀>t) ≥ exp(−C n^{1−2min(b,1)}t)/S_{j_n}. (6)

For 1/2<b<1, choose n=max(large threshold,ceil(t^{1/b})). Then both log S and exponent in (6) bounded by C t^{(1−b)/b}, yielding claimed exact-order Weibull lower. For b≥1 choose n=ceil(t), giving exponent bounded and polynomial lower via S_{j_n}. For 0<b≤1/2, simply initial hold at size1 for t gives survival≥e^{−t}, hence no exponent>1 as universal guarantee. This proves sharpness of all guaranteed exponents; no exact leading rate constant or universal polynomial power for b≥1 claimed.

In particular for b>1/2 no positive exponential moment in this source-literal accessible example, though b<1 has all positive polynomial moments. If b=1 or b>1, explicit occupation sum analysis in parent gives some divergent moments depending coefficient, but no such refinement needed for theorem. Phenomenon does not refute positivity under strict Hurwitz: the entire family has singular H.

## 5. Scope
This answers a quantitative near-critical repair of the original Remark3.1, not a newly named conjecture. All counterexamples use bounded offspring and exact literal assumptions. Positive results require uniform common ξ and bounded jumps (not only finite second moments); no claim dropping either. Source B probability versus mean display bridge explicit. Classical one-dimensional spectral test and Lyapunov arguments credited; distinct contribution is matching exponents for controlling-type model including actual multitype sufficient theorem. No population dynamics application or empirical claim.