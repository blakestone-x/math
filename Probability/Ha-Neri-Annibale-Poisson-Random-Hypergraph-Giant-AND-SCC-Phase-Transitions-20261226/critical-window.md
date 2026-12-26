# Critical-window law for the Poisson k-tail giant AND-SCC
26 December 2026 UTC. Internally independently audited addendum to exact 18048B SHA 2ce62e0a42b772abff4747803f163aaa174829c973008b5cfddb3adeaac0c71a, frozen source Same independent Poisson(c_n) k-tail unary-head model k≥2, HNA incidence AND strong components, viable core C via exact virtual death process. Main source arXiv2504.03060 random component question; Penrose arXiv1409.4371 prior digraph strong giant theorem credited exactly as in predecessor. We now resolve the critical window and core size fluctuation in this particular model. No broader ensemble claim. Independent mathematical audits passed, no external verification.

## Statement
Let x_*=x_k be unique minimizer in (0,1) of h(x)=−ln(1−x)/x^k, c_*=c_k=h(x_*). Define f_c(x)=x−1+e^(−c x^k), a=x_*^k(1−x_*), σ²=x_*(1−x_*), and
   b=(1/2)f''_(c_*)(x_*)=(1/2)[1/(1−x_*)−(k−1)/x_*]>0.
The derivative identity ck x_*^(k−1)(1−x_*)=1 follows from tangency. Suppose c_n=c_*+λ n^(−1/2)+o(n^(−1/2)) for real λ. Let Z~N(0,σ²) and A=λ a+Z. Then
   ( |C|/n, L_n/n ) ⇒ ( x_* 1_{A>0}, x_*ρ(μ_*) 1_{A>0} ),
   μ_*=k c_* x_*^(k−1)=1/(1−x_*),   ρ=1−exp(−μ_*ρ).
Consequently sharp critical-window probability of a linear giant AND-SCC is Φ(λ a/σ) (for every fixed size threshold strictly between 0 and x_*ρ(μ_*)), and at c_n=c_* exactly the giant appears with limiting probability 1/2. Let G_n={|C|/n>x_*/2}. The additional normalized core-size fluctuation is
   (1_{G_n}, 1_{G_n} n^{1/4}(|C|/n−x_*)) ⇒ (1_{A>0}, sqrt(max(A,0)/b)).
Thus on a giant realization the core fraction lies above x_* by order n^(−1/4) with explicit square-root truncated-normal law (core cardinality fluctuation n^(3/4)). This is a statement about core size fluctuations, not n^(3/4)-scale AND-SCC size fluctuations (the latter would need more refined Penrose error). The result also transfers to simple independent Bernoulli directed hyperedge model by precursor equivalence.

## Virtual count process and pointwise central limit theorem
The precursor's exact virtual process has independent Poisson initial hyperedge counts per head, each individual hyperedge death clock independent, survival through t removals equal s_{n,t}=(n−t−1)_k/(n−1)_k when n−t−1≥k and zero otherwise. The indicator I_v(t) that v has ≥1 surviving edge is independent across heads at fixed or multiple times, nonincreasing in t for each head. Put P_t=Σ_v I_v(t), x_t=(n−t)/n, θ_t=E I_v(t)=1−e^(−c_n s_{n,t}), and D_t=n−t−P_t. As proved, |C| has distribution n−τ where τ is first t with D_t=0; D_t decreases by at most1 per step. The entire graph may be coupled to the virtual process up to this stopping time, so statements about τ determine core size. Uniformly in t,
   E D_t=n f_(c_n)(x_t)+O(1),
because s_{n,t}=x_t^k+O(1/n) uniformly and c_n bounded.

Choose t0 nearest integer to n(1−x_*) and x_0=x_{t0}=x_*+O(1/n). P_t0 is exact Bin(n,θ_t0) with θ_t0→x_*. Hence
   Z_n=(P_t0−E P_t0)/√n ⇒ Z~N(0,σ²).
Taylor at c_*,x_* where f=f_x=0 gives E D_t0/√n=−λ a+o(1) as derivative f_c=−x^k e^(−c x^k), x_0 rounding negligible. Define A_n=λ a+Z_n. Then
   D_t0/√n=−A_n+o(1),   A_n⇒A. (1)

## Uniform equicontinuity of virtual fluctuations in shrinking window
Let δ_n=n^(−1/8) and define T_n={t: |x_t−x_*|≤δ_n}. For every t in T_n with t≥t0, P_t0−P_t is sum of n independent Bernoulli flags {I_v(t0)=1,I_v(t)=0}, since per-head count process independent and monotone. For t<t0 the reversed difference is same type. Their individual probability equals |θ_t−θ_t0|=O(δ_n+1/n) uniformly, since θ(x)=1−e^(−c_n x^k) has uniformly bounded derivative on [0,1] and uniform survival approximation O(1/n). Thus each difference has variance at most C n δ_n. Bernstein's bound for centered difference magnitude>ε√n has probability ≤2 exp[−ε²n/(2(C n δ_n+ε√n/3))]. With δ_n=n^(−1/8) this is exponentially small in n^(1/8) for fixed ε. Union bound over at most n+1 times proves
   sup_(t∈T_n) |(P_t−E P_t)−(P_t0−E P_t0)|/√n=o_P(1). (2)
No independence between times assumed. Also Hoeffding plus union over all t gives sup_t|P_t−EP_t|=O_P(√(n log n)).

At c_*, f_(c_*)(x)≥0 for x∈[0,1] with zeros precisely x=0 and x=x_* (unique h minimizer shown in precursor). Tangency f_x(x_*)=0, curvature f''>0: compute f''=−(k−1)/x_*+1/(1−x_*), positive because x_*>(k−1)/k. For any fixed ε∈(0,x_*) there is C_ε>0 such that f_(c_*)(x)≥C_ε (x−x_*)² on [ε,1]; near root by Taylor, away by compactness positivity. Uniform |f_(c_n)(x)−f_(c_*)(x)|=O(n^(−1/2)). Therefore all times with x_t≥ε and t∉T_n have D_t>0 w.h.p.: deterministic lower bound n C_ε δ_n²−O(√n)=Ω(n^(3/4)) dominates O_P(√(n log n)).

Within T_n, compare deterministic means to t0. The perturbation function f_(c_n)(x)−f_(c_*)(x) has derivative uniformly O(|c_n−c_*|)=O(n^(−1/2)) by smoothness on compact [0,1] and c near c_*. Hence
   f_(c_n)(x_t)−f_(c_n)(x_0)
     ≥ f_(c_*)(x_t)−f_(c_*)(x_0)−O(n^(−1/2)δ_n)
     ≥ −O(n^(−2))−O(n^(−1/2)δ_n).
Multiply by √n and combine (2) to get
   inf_(t∈T_n) (D_t−D_t0)/√n ≥ −o_P(1). (3)
This handles the sign-positive case without assuming perfect synchrony of random fluctuations.

## First zero dichotomy and probabilistic law
Fix η>0. On event A_n≥η, by (1) D_t0<−η√n/2 with high probability. D_0≥0, downward step ≤1, so some zero by t0. No zero outside T_n while x≥ε by preceding bound; thus τ∈T_n and x_τ≥x_0. In particular |C|/n=x_*+o_P(1) on this margin event and G_n occurs w.h.p. there. On event A_n≤−η, D_t0>η√n/2; by (3) every D_t in T_n positive w.h.p., and outside window all times x≥ε positive. Thus no zero before remaining fraction ε; |C|/n≤ε on this margin event up to o(1). Since ε>0 arbitrary and P(|A_n|≤η)→P(|A|≤η), which tends zero as η↓0, the giant-core law follows jointly with A_n:
   |1_{G_n}−1_{A_n>0}|→0 in probability,
   |C|/n−x_*1_{G_n}→0 in probability.
This remains valid if A_n=0 on rare lattice events; their mass bounded by any small margin interval. No uniform-in-λ claim needed, λ fixed real.

Conditional on exact C=S of size m with m/n→x_*, precursor's proof of core-internal independence and ordinary bottom SCC applies unchanged: λ_{n,m}=c_n binom(m−1,k)/binom(n−1,k)→c_* x_*^k>0; Penrose gives ρ(μ_*), one-block no-small-closed-set check makes unique giant ordinary SCC a sink and hence an AND-SCC. This conclusion did not assume c>c_* except to establish core density, so it applies on G_n where size tends to x_* by current result. Uniformity along any deterministic m/n→x_* follows subsequence argument. On G_n^c, L_n≤max(1,|C|)=o_P(n) from previous law. Therefore L_n/n−x_*ρ(μ_*)1_{G_n}→0 in probability. This gives joint Bernoulli law and giant appearance probability Φ(λ a/σ); at λ=0 half. Second largest AND-component remains o_P(n) (on G_n from conditional second SCC, otherwise all sublinear), though not needed in statement.

## n^(1/4) core fraction fluctuations
For any fixed K>0, Taylor at x_* and c_* uniformly for |y_t|≤K where y_t=n^(1/4)(x_t−x_*), yields
   E D_t/√n = b y_t²−λ a+o(1).
Indeed f_(c_*)(x)=b(x−x_*)²+O(|x−x_*|³), and c perturb linear with coefficient −a+O(|x−x_*|), errors vanish after √n scaling. Together (2) gives
   sup_|y_t|≤K | D_t/√n − (b y_t²−A_n) | →0 in probability. (4)
For A_n≥η, τ≤t0 with x_τ∈T_n, and x_τ≥x_0=x_*+O(1/n) so y_τ≥−O(n^(−3/4)). Also y_τ tight on this event: on T_n f_(c_*)(x)≥(b/2)(x−x_*)² for n large, and perturbation relative to t0 is at least −O(n^(−1/2)δ_n) beyond that quadratic, so from (2) obtain
   D_t/√n ≥ (b/2)y_t²−A_n−o_P(1)
uniformly T_n. At τ, D_τ=0; tight A_n implies y_τ=O_P(1) on A_n≥η. Apply (4) at this tight random τ by restricting |y_τ|≤K then K→∞, to get b y_τ²−A_n=o_P(1). Its nonnegative sign up to o(1) yields y_τ−sqrt(A_n/b)=o_P(1) on A_n≥η. On A_n≤−η, G_n absent w.h.p. and marked fluctuation exactly zero. Small margin event probability→0 as η↓0 as before. Hence
   1_{G_n} n^(1/4)(|C|/n−x_*) − sqrt(max(A_n,0)/b) →0 in probability,
jointly with the marker converging to 1_{A>0}. This proves claimed square-root critical law, with no assertion that unmarked subcritical fluctuation finite.

## Scope
This is a critical scaling theorem for the fixed k unary-head Poisson model, relying on exact virtual process and conditional-core graph law already frozen in predecessor. It is not a generic random directed-hypergraph critical-window theorem. Transfer to simple Bernoulli via O(n^(1−k)) coupling as in predecessor; for n-dependent bounded c_n still valid. Classical analogous saddle-node peeling phase transitions in k-core literature should be credited; we claim explicit adaptation here, not first Gaussian/square-root critical mechanism. Two independent mathematical audits passed and direct source priority gates found no matching result; priority provisional, no Lean or external review.