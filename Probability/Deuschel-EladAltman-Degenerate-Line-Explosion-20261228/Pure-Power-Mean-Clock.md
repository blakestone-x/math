# Sharp annealed reciprocal jump-rate decay and exact mean-lifetime threshold on the pure-power line model

Secondary mathematical candidate, 2026-12-28. Same program as strict explosion manuscript Deuschel-EladAltman-Degenerate-Line-Model-Full-Strict-Explosion-Threshold-Conjecture-Independent-Product-Trap-TimeChange-Reversible-Rate-Estimate-Review-20261228.md exact13250B. No public edits; independent audit required. This gives critical **mean lifetime** divergence, NOT critical almost-sure conservativeness. It upgrades one-dimensional bounds to sharp two-sided order under the pure-power-comparable subclass, no novel FIN scaling theorem.

## 1. Statement and source

Deuschel–Elad Altman arXiv2512.01483v2 https://arxiv.org/pdf/2512.01483, §1.1 physical p3–4 gives logarithmic tail exponents and predicts strict explosion when ε_1ε_2>1. Assumption2.1 H1 common lower-bound c>0. Parent strict proof uses only logarithmic tail exponent; here assume two-sided power comparability c_- t^-α≤P(τ>t)≤c_+ t^-α for t large (a stronger subclass of the source's logarithmic tail asymptotic, including c t^-α(1+o(1))). α>0. The known one-dimensional FIN trap-model scaling α∈(0,1), Fontes–Isopi–Newman Ann Probab30 (2002) and Ben Arous–Černý Ann Appl Probab15 (2005) are explicit prior. Mean jump counts and local-time estimates may have prior elsewhere; no general novelty claim. The present elementary uniform sharp moment proof is used for actual source line lifetime and particularly its critical expected divergence. Exact direct source-ID and prior indexed gates parent; no identical line lifetime mean threshold found.

For iid τ_x≥c, one-dimensional U trap walk with per-neighbor rate1/τ_x, jump count N(t), define q(t)=E_P E_0^τ[1/τ_{U_t}]. Then for α∈(0,1) and κ=2α/(1+α),
 E N(t)^p ≍_p t^{pκ} (every fixed p>0),     q(t)≍t^{κ−1}, as t→∞. (1)
For α=1,
 E N(t)^p ≍_p (t/log t)^p,        q(t)≍ 1/log t.                    (2)
For α>1,
 E N(t)^p ≍_p t^p,                q(t)≍1.                            (3)
All constants deterministic; exact equivalent or normalized law not claimed. For α=1 comparability tail means reciprocal moments lower near zero via common lower bound, and truncated tail expectation asymptotic order log. For source line model independent coordinates tail indices α_1,α_2, therefore
 E ζ_X<∞ iff ε_1 ε_2>1,
 including E ζ_X=∞ at equality ε_1 ε_2=1. Both indices must be <1 at equality. Under strict >1 parent a.s. explosion holds; under strict <1 source a.s. nonexplosion prior. At equality logarithmic divergence of truncated operational-time mean E F(T)=∫_0^T q_V(s) q_H(s)ds ≍log T. This leaves almost-sure lifetime boundary undetermined; divergent mean can coexist finite a.s.

## 2. Sharp clock estimates for α∈(0,1)

As in parent use jump skeleton S_j SSRW, iid Exp(1) E_j, L_x=Σ_{j<n:S_j=x} E_j, Γ=Σ_j E_j and T_n=(1/2)Σ_x τ_x L_x, independent of scenery family. Let J_n=Σ_{i,j<n}1_{S_i=S_j}, I_n=Σ_x L_x². For every p≥1,
 E J_n^p ≤ C_p n^{3p/2},       E I_n^p ≤ C_p n^{3p/2}.             (4)
Indeed J_n=Σ_i M_i with M_i=Σ_j 1_{S_j=S_i}. For fixed i backward relative steps S_i−S_{i−j} form SSRW and forward relative steps S_{i+j}−S_i another SSRW, so M_i bounded by sum of two origin local times up to n. Parent return-time argument yields P(L_n(0)≥v)≤e exp(−c(v−1)/√n) and hence all p moments ≤C_p n^{p/2}. Jensen (ΣM_i)^p≤n^{p−1}ΣM_i^p proves first. Conditional on S, I_n=Σ_{i,j:eq} E_i E_j; Jensen across J_n terms, each E[(E_i E_j)^p] bounded by ΓFunction(2p+1) even i=j, by Cauchy–Schwarz. Thus E[I_n^p|S]≤C_p J_n^p, proving second. Smaller positive moments follow Jensen.

Let α<1. Tail comparability gives for all λ>0 Laplace upper E e^{-λτ}≤exp(−cλ^α) (parent proof), and for all λ>0 bound 1−E e^{-λτ}≤C λ^α by integration of tail: λ∫_0∞ e^{-λs}P(τ>s)ds, split bounded s and power tail, small λ yields λ^α, large λ trivial. Interpolation via Hölder yields
 Σ_x L_x^α ≥ Γ^{2−α}/ I_n^{1−α}.
Indeed Γ=Σ (L_x^α)^{1/(2−α)}(L_x²)^{(1−α)/(2−α)}. With Γ≥n/2 except e^{-cn} and U_n=I_n/n^{3/2}, obtain
 Σ L_x^α ≥ c n^{(1+α)/2} U_n^{−(1−α)}.
Conditioning on S,E, Laplace factorization, Markov as parent gives
 P(T_n≤t) ≤ e E[e^{-c t^-α Σ L_x^α}] 
 ≤ C_K (t^α/n^{(1+α)/2})^K + C e^{-cn}                        (5)
for every K>0, by e^-z≤C_K z^-K and uniform moments E U_n^{K(1−α)}≤C_K from (4). No independence of U_n and Γ needed; bad Γ bounded separately. Bound probability also by1. This proves upper E N(t)^p≤C_p t^{pκ} for t≥1: E N^p=Σ_{n≥1}(n^p−(n−1)^p)P(N≥n), where weights O_p(n^{p−1}) for n≥2 and first term1; choose K large, split at n=t^κ, integral tail of polynomial gives order. The exponential remainder summable for every p. 

For lower bound, conditional independence and 1−Π a_x≤Σ(1−a_x) give E[1−e^{-T_n/t}|S,E]≤C t^-α Σ L_x^α. By concavity Σ L_x^α≤R_n^{1−α} Γ^α, where R_n number visited distinct sites, and range bound E R_n^{1−α}≤C n^{(1−α)/2} by Doob L² and Jensen, since R_n≤2max_{j<n}|S_j|+1. Γ independent of path, E Γ^α≤n^α. Therefore E[1−e^{-T_n/t}]≤C t^-α n^{(1+α)/2}, so P(T_n>t)≤C' t^-α n^{(1+α)/2} by denominator1−e^-1. Choose n=floor(c_0 t^κ) with c_0 small, yields P(N(t)≥n)≥1/2, hence matching lower p moments. All fixed p>0 covered.

## 3. Infinite-mean boundary α=1 and finite mean α>1

Assume α=1. For small λ≤λ0, Laplace deficit both upper/lower order λ log(1/λ) by integration tail: integrate between a constant and 1/λ for lower e^-1 factor, and split above 1/λ for upper O(λ). Since τ≥c, for all λ>0 can state unified bounds
 1−E e^{-λτ} ≤ C min(1, λ [1+log_+(1/λ)]),
 E e^{-λτ} ≤ exp(−c′ λ [1+log_+(1/λ)]).                        (6)
Constants on compact intermediate interval, λ large lower from exp−cλ. Here log_+ max(log,0).
For t large we want (N(t)) upper of order t/log t). Rather than optimize conditional max, split n≤t² (event N≥n beyond t² exponentially bounded by Poisson(2t/c) domination). For n≤t² and n necessarily at least a large constant, use the good event Γ≥n/2 and Σ of L_x above n^{3/4} ≤Γ/2. This holds except probability C_K n^{-K} for any K: latter sum ≤I_n/n^{3/4}; require I_n≤n^{7/4}/4, then by (4) Markov error O(n^{-p/4}); Γ bad exponential. To ensure log factor, restrict n≤t^{5/4}, then n^{3/4}≤t^{15/16}. For L_x≤n^{3/4}, log_+(2t/L_x)≥(1/16)log t. Good event total among these sites ≥n/4; thus conditional clock Laplace from (6) ≤exp(−c n log t/t), with remainder C_K n^{-K}. For n>t^{5/4}, Poisson(2t/c) domination provides exponentially small tail including p-weight summation (Chernoff). Therefore splitting at n=t/log t, sum weighted as before yields E N(t)^p≤C_p (t/log t)^p. This uses n→∞, finite cases constants.

For lower when α=1, bound from (6)
 E[1−e^{-T_n/t}|S,E]≤C t^-1 Σ_x L_x[1+log_+(2t/L_x)].
The sum ≤Γ(1+log_+(2t))+Σ_{x:L_x≤1} L_x log(1/L_x); each latter term ≤1/e and there are ≤n sites. Thus unconditional ≤C (n/t)(1+log t). Choose n=floor(c_0 t/log t), probability T_n≤t≥1/2, lower all p moments. 

When α>1, E τ finite by tail comparability, E T_n=n E τ/2 by independence of skeleton and scenery even repeated sites. Markov P(T_n≤t)≥1/2 for n=floor(t/Eτ). Upper from uniform intensity 2/c Poisson domination. Thus (3) all p.

## 4. Sharp reciprocal rate and exact mean lifetime

By parent semigroup argument, q(t)=||P_{t/2} f||²_{τ_0P} nonincreasing, and E N(t)=2∫_0^t q(s)ds. Let a(t) be t^κ for α<1, t/log t for α=1, t for α>1. From (1)–(3) p=1, c a(t)≤E N(t)≤C a(t) for large t. q(t)≤Ca(t)/(2t). Choose fixed A>1 sufficiently large that c a(At)−C a(t)≥c' a(t) for all large t, since a(At)/a(t)→A^κ (κ>0, for α≥1 exponent1). Monotonicity q(t)≥[E N(At)−E N(t)]/[2(A−1)t]≥c'' a(t)/t. This yields sharp q estimates, not exact leading constants.

Parent exact product time change original lifetime ζ=∫_0∞ 1/[V(U_s)H(W_s)] ds, annealed independent factors, gives E ζ=∫_0∞ q_V(s)q_H(s)ds. For α_i<1, decay exponent β_1+β_2 with β_i=(1−α_i)/(1+α_i), each ∈(0,1). Integrable exactly when sum>1 iff ε1ε2>1, logarithmic divergence if equal. If one α≥1, its q constant or 1/log, other power with β<1, product nonintegrable, consistent ε1ε2=0. If both ≥1 similarly. Thus E ζ finite iff strict supercritical and at critical E F(T)≍log T. Near t=0 reciprocal rates bounded by common c, so no origin divergence. No assertion that E ζ infinite implies P(ζ=∞)=1; explicit warning, boundary a.s. remains open. This sharpening may aid future boundary work but is separate from solved strict explosion conjecture.
