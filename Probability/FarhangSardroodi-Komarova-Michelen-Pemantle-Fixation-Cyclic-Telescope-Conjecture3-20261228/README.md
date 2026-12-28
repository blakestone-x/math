# Exact cyclic log identity resolves the line-model fixation Conjecture 3
28 December 2026. Internally audited theorem: two independent cold mathematical/source reviews and director reconstruction passed. External acceptance and historical priority remain provisional.

## 1. Source, prior and exact scope

Suzan Farhang-Sardroodi, Natalia L. Komarova, Marcus Michelen and Robin Pemantle, *Success probability for selectively neutral invading species in the line model with a random fitness landscape*, Studies in Applied Mathematics 2021, DOI 10.1111/sapm.12373, arXiv:2005.13491v2 (2 April 2021), https://arxiv.org/html/2005.13491v2 ; published author's copy https://www2.math.upenn.edu/~pemantle/papers/mutants-published.pdf. Current unversioned abstract confirms v2. Source §2 Theorem 1 gives critical window δ√N→c∈(0,∞) and g(c), Theorem 2 gives δ√N→∞ with δ(log N)^ε→0 for some ε>0. Conjecture 3 (HTML lines115–123) asks exact limit P(G)/(δ/√N)→1/√π whenever δ√N→∞ and δ→0, and positive upper/lower constant multiples δ/√N retaining δ√N→∞ but without requiring δ→0. We prove both, in fact uniform bounds across all 0≤δ<1 including near-one and the small-variation regime. The original Thm4 is the exactly balanced total-fitness conditional law and uses cyclic shifts. This precursor is explicitly credited; our key extension uses a log-telescoping sum valid for any total, not only zero. Source typo in printed Thm4 proof final fraction numerator S_k should be exp(S_k); direct algebra below recovers their correct conclusion, for all N (source states even N). Source §7 Problem 1 interior/multiple starting mutants and Problem 2 circular habitat are NOT addressed. The cyclic indexing below is a proof device on environments for the endpoint-start line, not a change to the evolutionary graph.

Prior gate: GitHub blakestone-x/math exact 2005.13491 code search zero. Conventional exact source, Conjecture3, Farhang-Sardroodi fixation, random fitness landscape and reciprocal exponential functional queries retrieved source, its published author copy and general Kozlov/branching/exponential functional random walk literature. *Asymptotics for exponential functionals of random walks*, SPA 2023, is prior for fixed random walk step law inverse-functional asymptotics; our triangular near-zero variation and exact finite conditional estimate do not claim new general fixed-law exponent theory. Direct WRS full-text index (13,837 PDF versions, 100,595 pages) 2005.13491, Farhang Sardroodi, mutant fixation, random fitness landscape all zero. Direct Project Diderot (330 papers) 2005.13491, Farhang, fixation, fitness landscape all zero. Direct Luminary (807 entries) same four all zero. Indexed WRS/Diderot/Luminary and broader author searches no matching later solution. Source Theorem4's cyclic shift and classical gambler's ruin are essential prior; no first claim to them. The proof is direct, not a KMT approximation.

## 2. Exact source model and statement

Use precisely the source Eqs (1),(2),(6),(7),(8). At sites 1,...,N, independent β_k=(1+δ B_k)/[(1+δ B_k)+(1+δ B'_k)] with B,B' independent Rademachers, hence values (1−δ)/2, 1/2, (1+δ)/2 with probabilities 1/4,1/2,1/4. The source right-front chain starts at 1, absorbs at 0,N, and p_k=β_{k+1}/[β_{k+1}+1−β_k]. Its annealed fixation probability P_N(δ) is E f_N, where
f_N=(Σ_{k=0}^{N−1}exp(S_k))^{-1}, S_0=0, S_k=Σ_{j=1}^k X_j, X_j=log[(1−β_j)/β_{j+1}].
This follows from the usual birth–death harmonic increments ratio q_j/p_j: the harmonic function with values 0 and 1 at ends has first increment f_N. The source's biological names for β and attempted copying may be exchanged since both Rademacher fields have the same law; we retain its exact displayed transition formula throughout, and define total log bias by those formulas.

Theorem. Let h=log[(1+δ)/(1−δ)], 0<δ<1. Put X_N=log[(1−β_N)/β_1] as an auxiliary circular closure, and T_N=Σ_{j=1}^N X_j=h W_N where W_N is a lazy symmetric walk sum of N iid increments taking −1,0,+1 with probabilities 1/4,1/2,1/4. Define
F(t)=t/(exp(t)−1), t≠0, F(0)=1.
Uniformly over N,δ and every feasible terminal T_N=s, one has
e^(−h) F(s) ≤ N E[f_N | T_N=s] ≤ e^h F(s).              (A)
At s=0 the exact value is 1, as in source Thm4. In particular, for every prescribed δ_N→0,
N P_N(δ_N) = (1+O(h_N)) E F(h_N W_N),                    (B)
and for δ_N√N→c∈[0,∞), N P_N→E F(√2 c Z), Z standard normal, equal to the source g(c) for c>0 by their Proposition7/Lemma8 (or uniqueness of their proved limit). For every δ_N→0 and δ_N√N→∞,
P_N(δ_N) ~ δ_N/√(π N).                                    (C)
There exist absolute c0,C0>0 such that all N≥2 and 0≤δ<1 satisfy
c0(1/N+δ/√N) ≤ P_N(δ) ≤ C0(1/N+δ/√N).                   (D)
Thus the second part of Conjecture 3, read in its surrounding δ√N→∞ regime, holds with constants uniform even as δ↑1 (indeed whenever δ√N≥1). We do not assert an exact leading coefficient for fixed δ>0. At δ=1 the original process may have zero transition probabilities and is outside source domain.

Corollary: under the annealed law conditioned on successful fixation and δ_N→0, δ_N√N→∞, T_N/(h_N√(N/2)) converges in law to minus a standard Rayleigh variable (density r exp(−r²/2) for r>0). More generally if δ_N√N→c∈[0,∞), the normalized terminal W_N/√(N/2) conditioned on fixation converges to the standard normal tilted by F(√2 c z), normalized by its expectation. This is a precise genetic-landscape selection-bias result under the source model; no claim about time to fixation.

## 3. Deterministic cyclic logarithmic telescope

This is valid for any real vector (x_1,...,x_N) with |x_j|≤h, not necessarily independent. Periodically extend x and set S_{i+N}=S_i+s, s=Σx_j. For i=0,...,N−1 put
B_i=Σ_{k=0}^{N−1} exp(S_{i+k}),   A_i=B_i exp(−S_i).
Then B_{i+1}=B_i+(exp(s)−1)exp(S_i) and B_N=exp(s)B_0, hence
Σ_{i=0}^{N−1} log(1+(exp(s)−1)/A_i)=s.                  (1)
All logs well defined because B_i>0. If s=0, B_i=B_0 constant, so Σ_i 1/A_i=1 exactly.

For s<0, let y_i=(exp(s)−1)/A_i. Since each step≥−h, A_i≥Σ_{k=0}^{N−1} exp(−kh)=(1−exp(−Nh))/(1−exp(−h)), and s≥−Nh. Therefore −(1−exp(−h))≤y_i<0. For s>0, use the final point S_{i+N}=S_i+s and step upper bound to obtain A_i≥exp(s)Σ_{j=1}^N exp(−jh)=exp(s)(1−exp(−Nh))/(exp(h)−1), and s≤Nh; consequently 0<y_i≤exp(h)−1. Thus 1+y_i∈[exp(−h),exp(h)]. For such y_i,
exp(−h) ≤ log(1+y_i)/y_i ≤ exp(h)
by the integral representation ∫_0^1(1+v y_i)^{-1}dv. All y_i have the same sign. Divide (1) by exp(s)−1 to deduce
exp(−h) Σ_i 1/A_i ≤ F(s) ≤ exp(h) Σ_i 1/A_i.
Equivalently exp(−h)F(s) ≤ Σ_i 1/A_i ≤ exp(h)F(s); exact at s=0.

For the source X_j defined including auxiliary X_N, |X_j|≤h since numerator/denominator both between (1−δ)/2 and (1+δ)/2. Its vector is cyclically invariant because the underlying β sites are iid. T_N is unchanged by rotation, so conditional on each feasible s, each A_i^{-1} has same mean as A_0^{-1}=f_N. This proves (A) directly on the actual dependent source increments, not merely a coupling. Its total is
T_N=Σ_{j=1}^N log[(1−β_j)/β_j]=h Σ_{j=1}^N ξ_j
with ξ_j iid in {−1,0,1} as stated. No extra fitness variables beyond the N source sites, and closure X_N never enters actual gambler's ruin denominator except through conditioning. If h=0 then all A_i=N and fixation=1/N.

For comparison, source Eq(8) follows exactly for partial sums with W_k^{*}=Σ_{j=2}^{k+1}ξ_j:
S_k=h W_k^{*}+log[(1−β_1)/(1−β_{k+1})]; absolute difference≤h, uniformly all k. We use this only in the extreme-δ proof below. This also verifies the source approximation orientation.

## 4. Weak and intermediate variation, including arbitrary vanishing rate

Elementary bounds for F: for all real t, 0≤F(t)−t^-≤1, where t^-=max(−t,0). Indeed for t≥0, t/(e^t−1)∈[0,1], and for t<0 write t=-u, F(-u)=u/(1−e^-u)=u+u/(e^u−1). Also F(t)+F(−t)≥2 because (u/2)coth(u/2)≥1 (or tanh v≤v); hence E F(T_N)≥1 by symmetry.

The CLT for fixed iid ξ_j (variance1/2) gives V_N=W_N/√(N/2)⇒Z. Since E V_N²=1, |V_N| uniformly integrable and E V_N^-→1/√(2π). If δ_N√N→∞ and δ_N→0, then h_N√N→∞, and
E F(h_N W_N)= h_N √(N/2) E V_N^-+O(1) ~ h_N√N/(2√π).
Because h_N~2δ_N, (B) yields (C). No restriction on logarithmic rates. If δ_N√N→c<∞, then h_N√(N/2)→√2 c; F continuous at zero and bounded by 1+|t|, so convergence with UI gives (B)'s finite window stated, including c=0. The source Matsumoto–Yor conditional Brownian integral is equal since for t=c²/2 Brownian scaling gives g(c)=E[x e^-x/sinh x] for x∼N(0,t), and x e^-x/sinh x=F(2x), with 2x∼N(0,2c²). Thus their g is recovered by elementary finite cyclic identity, not assuming novel Brownian formula.

The same conditional estimate yields the tilted terminal law. For any bounded continuous φ, annealed E[φ(V_N)|G]=E[φ(V_N)E(f_N|T_N)]/E f_N. By (A), replacing E(f_N|T_N) by F(T_N)/N changes this weighted expectation by o(1) uniformly (h→0). Finite c follows the preceding UI. In the divergent regime, divide numerator/denominator by h√(N/2) and use |F(t)−t^-|≤1 and V_N negative-part UI. Limit is E[φ(Z)Z^-]/E Z^−. This is minus Rayleigh since normal density multiplied by −z on z<0 and normalized is (−z)exp(−z²/2). The conditioning includes both site randomness and dynamical outcome through the true quenched f_N.

## 5. Uniform two-sided bounds, including δ↑1

First for h≤1, (A), E F≥1 and E F≥h E W_N^- imply E F≥max(1,ch√N), whilst E F≤1+h E|W_N|≤1+h√(N/2). A positive uniform c with E W_N^-≥c√N exists by CLT and UI for all large N and minimum over finite smaller N. Since h comparable δ when h≤1, this gives (D) there.

For h≥1, δ≥tanh(1/2)>0, so it remains to prove P_N≈N^-1/2 with constants independent of h. Let n=N−1, W_k^{*}=Σ_{j=2}^{k+1}ξ_j for k=0,...,n and M_n=max_{k≤n}W_k^{*}≥0. By exact partial sum relation in §3, f_N≤min(1,exp(−h(M_n−1))). For the lazy nearest-neighbor symmetric walk, reflection at first hit m gives for integer m≥0,
P(M_n=m)=P(W_n^{*}=m)+P(W_n^{*}=m+1).
For m≥1, reflection maps paths hitting m and ending below m to paths ending above m; holds including holding steps. For m=0 use P(M≥0)=P(W≥0)+P(W>0)=1 by symmetry. Each point probability p_n(j)=4^(−n) binom(2n,n+j) is ≤C/√(n+1), because W_n has distribution half of a length-2n ordinary Rademacher sum, and central binomial coefficient has this bound by Stirling. Therefore
P_N ≤ Σ_{m≥0} min(1,exp(−h(m−1))) 2C/√(n+1) ≤ C'/√N
using h≥1.

Lower: β_1=(1+δ)/2 has probability1/4 and is independent of W^{*}. On this event (1−β_1)/(1−β_{k+1})≤1, so f_N≥[Σ_{k=0}^n exp(h W_k^{*})]^{-1}. On E_n={M_n=0}, all W_k^{*}≤0, so for h≥1 this is at least [Σ exp(W_k^{*})]^{-1}. We prove
E[Σ_{k=0}^n exp(W_k^{*}); E_n]≤ C/√(n+1),    P(E_n)≥c/√(n+1).     (2)
The second is P(E_n)=p_n(0)+p_n(1)≥c/√(n+1) by Stirling. For the first, killed transition via reflection at +1 is
P(M_k=0,W_k^{*}=-j)=p_k(j)−p_k(j+2)≤C(j+1)/(k+1)^(3/2), j≥0.
For 0≤j≤k, the binomial ratio p_k(j+1)/p_k(j)=(k−j)/(k+j+1), and subtraction of the next two ratios gives 1−p_k(j+2)/p_k(j)≤C(j+1)/(k+1), interpreting p out of range as zero; multiply by p_k≤C/√(k+1). For j>k both zero. At k=0 bound valid with C≥1. Markov property from −j gives future survival P(M_{n−k}≤j)≤C(j+1)/√(n−k+1) by summing the same point maximum bound (valid also for length zero). Hence
E[exp(W_k^{*}); E_n]≤ C[(k+1)^(3/2)√(n−k+1)]^-1 Σ_{j≥0} exp(−j)(j+1)²
≤ C'[(k+1)^(3/2)√(n−k+1)]^-1.
Sum k≤n/2 using summable (k+1)^-3/2 and √(n−k+1)≥c√(n+1); k>n/2 gives O((n+1)^-3/2 Σ_{l≤n/2}(l+1)^-1/2)=O((n+1)^-1). This proves (2). Cauchy–Schwarz on positive A=Σ exp(W_k^{*}) yields E[A^-1;E_n]≥P(E_n)²/E[A;E_n]≥c/√N. Multiply independent probability1/4 to get the uniform lower. Finally 1/N+δ/√N comparable N^-1/2 for h≥1, concluding (D) and both portions of source conjecture.

## 6. Limits of inference and a reusable deterministic theorem

Identity (1) and bound (A) hold for any cyclically invariant vector of bounded real increments, irrespective of independence, and are strictly stronger than the zero-total source Theorem4. Thus any triangular family with max increment h_N→0 admits a uniform conditional reciprocal partition estimate depending only on the law of total T_N. For instance if T_N/a_N⇒Y, a_N→∞ and negative parts UI after scaling, then N E f_N/a_N→E Y^−, and size bias by Y^- under the successful event, provided E Y^- >0. If a_N bounded and T_N⇒Y with absolute UI, then N E f_N→E F(Y). These follow immediately by the same inequalities; no assertion that all such dependent laws are actual biological environments. The all-δ uniform result (D) uses the given source's specific three-point site distribution. No circle habitat, spatially interior mutant, non-small fixed-δ constant, or broader model claimed.


## Follow-up

   [Exact nonvanishing-variation coefficient](Probability/FarhangSardroodi-Komarova-Michelen-Pemantle-Fixation-Cyclic-Telescope-Conjecture3-20261228/Nonvanishing-Fitness.md), including continuous extension to the strong-variation endpoint C(1)≈0.592080027; two cold reviews. This is a limit from δ<1, not the reducible δ=1 dynamics.
