# Critical and arbitrary regularly varying line environments: exact finite-mean lifetime criterion via one-dimensional trap clock moments

Candidate independent companion, 2026-12-28. Parent requested extension of prior lane's frozen strict explosion result. No public edits, no a.s. nonexplosion claim from infinite expectation. Also independently subsumes the pure-power mean-rate estimates in prior lane's same-day separate companion (credit that independent derivation; this note treats arbitrary slowly varying tails and all α).

## 1. Exact source, theorem, and prior

Deuschel–Elad Altman, *Scaling Limits of Line Models in Degenerate Environment*, arXiv:2512.01483v2, https://arxiv.org/html/2512.01483v2 §1.1 lines122–145, define ε_i=((1/α_i−1)/2)∨0, prove strict ε_1ε_2<1 conservativeness (Prop3.1), explicitly expect explosion when ε_1ε_2>1. Printed Eq3.1 minimum with 0 is inconsistent with introductory definition. Original line rates per direction H(y) and V(x), two independent families iid in individual axes, finite positive values bounded below by common c>0 (Assump2.1). We use that exact model. The independent strict-case manuscript `Deuschel-EladAltman-Degenerate-Line-Model-Full-Strict-Explosion-Threshold-Conjecture-Independent-Product-Trap-TimeChange-Reversible-Rate-Estimate-Review-20261228.md` proves actual finite-mean explosion on strict supercritical side under mere log tail exponents. I cold audited it independently; receipt `Deuschel-EladAltman-StrictExplosion-Independent-Probability-Recovery3-Cold-Audit-20261228.md`. Here sharpen mean criterion at criticality for genuine regular variation. The exact independent inverse-rate product clock is credited to that parent proof.

Fontes–Isopi–Newman, Ann Probab30 (2002) 579–604, Ben Arous–Černý, Ann Appl Probab15 (2005)1161–1192 establish classical one-dimensional heavy trap clock scaling and process limits; no new claim those exponents, stable speed measures or inverse limits. Standard Laplace regular variation (Karamata/Potter; Bingham–Goldie–Teugels), reversible semigroups, return bounds and exponential clocks credited. Our distinct conclusion is full finite-mean explosion criterion, including arbitrary slowly varying corrections and actual log-critical explosion examples, based on elementary uniform annealed jump-clock moments. Direct source/title and line model critical lifetime queries surfaced source and seminar only; exact ID live blakestone-x/math query returned zero at freeze gate; indexed WRS/Hexagon exact source queries no matching result surfaced. Priority provisional; no external validity claim.

Let τ denote either H or V. Suppose its iid marginal satisfies P(τ>u)=u^{−α}ℓ(u) eventually, α>0 and ℓ positive slowly varying, τ≥c>0 finite a.s. Put
 φ(s)=−log E exp(−sτ), s>0.
 Define A(t)>0 uniquely by
                   √A(t) φ(√A(t)/t)=1.                                  (1)
 This scale may differ by constants from the clock inverse for jumps of rate2/τ; no normalization claim in ≍ statements. Then A regularly varying of index r=2a/(1+a), a=min(α,1). For independent coordinate trap walk with per-neighbor rates1/τ and annealed jump count N(t), all p>0,
 E N(t)^p ≍ A(t)^p,      q(t):=E[1/τ_{U_t}] ≍ A(t)/t,   t→∞.            (2)
 Constants depend on law and p. For source original 2D lifetime ζ,
                   E ζ<∞   iff  ∫_1^∞ A_H(t)A_V(t) t^{−2}dt<∞.          (3)
This is an exact necessary and sufficient criterion for *finite mean lifetime*, not for a.s. explosion in the infinite-mean branch. On finite side, explosion is a.s. annealed and almost every environment from every lattice root, by Fubini and shifts. On infinite side no implication toward conservativeness, unless separate theorem (e.g. source strict subcritical) applies.

In particular with α_i∈(0,1) and tails ≍u^{−α_i}(log u)^{b_i} with genuine slowly varying factor asymptotic to positive constant times (log u)^{b_i},
 q_i(t) ≍ t^{−(1−α_i)/(1+α_i)} (log t)^{−2b_i/(1+α_i)}.
At source critical curve ε_1ε_2=1, equivalently ∑ (1−α_i)/(1+α_i)=1, (3) reduces exactly to
 E ζ<∞  iff   2b_1/(1+α_1)+2b_2/(1+α_2)>1.                             (4)
Thus there are actual a.s. explosive critical-exponent examples among log-tail enhancements. For pure-power tails (b_1=b_2=0), and threshold equality in (4), Eζ=∞, with a.s. lifetime behavior unproved here. Critical log-enhanced tails satisfy the source's logarithmic-exponent assumption in both the introduction and Assumption 2.1; they are not pure-power-comparable tails for nonzero b. Do not call (4) full resolution of pure-power equality. This limitation is essential.

## 2. Regular variation scale

φ is increasing continuous from0 to∞ (τ≥c, finite), and φ(s)≥cs. It is regularly varying at zero with index a=min(α,1). For α<1, 1−Eexp(−sτ)=s∫_0∞ e^(−su)P(τ>u)du∼Γ(1−α)s^αℓ(1/s) by Karamata, and −log(1−x)∼x. For α>1 or finite mean generally, φ(s)∼s Eτ; for α=1 infinite mean, φ(s)∼s m(1/s), m(x)=∫_0^x P(τ>u)du slowly varying and divergent. To see last relation, split at 1/s; replacing e^(−su) on lower range by 1 costs ≤s∫_0^{1/s}uP(τ>u)du=O(ℓ(1/s))=o(m(1/s)); upper ∫_{1/s}∞ e^(−su)P(τ>u)du=O(ℓ(1/s)) by Potter, while ℓ/m→0 follows from Karamata at index−1 (or fixed multiplicative interval and arbitrarily many such intervals).

Equation (1) has unique positive solution since x↦√xφ(√x/t) continuous strictly increases from0 to∞. A≤t/c, tends∞, so √A/t→0. If g(n,t)=√n φ(√n/t), for any fixed x,y>0,
 g(xA(t),yt)→x^{(1+a)/2} y^{−a}.
By monotonicity and bracketing at x just above/below y^{2a/(1+a)}, A(yt)/A(t)→y^r. For α<1, A(t) equivalent within constants to inverse of classical trap time scale √n times upper quantile at √n. In log-power case evaluate g(t^{2α/(1+α)}(log t)^{−2b/(1+α)},t) between positive constants and bracket by fixed multiplicative factors; gives displayed q once (2) shown. For α=1 infinite mean, (1) reads A m(t/√A)/t→1; if ℓ(u)∼C(log u)^b with C>0 and b>−1 this implies A∼[2^{b+1}(b+1)/C]t/(log t)^{b+1}; b=−1 A∼t/[C loglog t], b<−1 finite mean. No mean lifetime boundary in source if α_i≥1 because its ε_i=0.

## 3. Weighted self-intersections and range: all-moment controls

For discrete simple symmetric walk S_j and independent unit exponential E_j, write
 L_x(n)=Σ_{j<n:S_j=x}E_j,   T_n=(1/2) Σ_x τ_x L_x(n).
T_n is actual n-th jump time of coordinate trap walk. Let R_n be visited-site count, S2_n=Σ_x L_x(n)^2, and D_n=1+R_n/√n+S2_n/n^{3/2}. For every fixed k≥1,
                       sup_n E D_n^k<∞.                                 (5)
R_n≤2 max_{j<n}|S_j|+1 has all moments O(n^{k/2}) by reflection or exponential martingale. For S2 use S2=Σ_{j<n} E_j L_{S_j}. Conditional on steps, d_j=#{i<n:S_i=S_j}; E[L_{S_j}^{2k}|S] ≤ C_k d_j^{2k} from gamma moments, and Cauchy gives E[(E_j L_{S_j})^k|S]≤C_k d_j^k. Forward and time-reversed past relative to S_j are simple walks started0, so d_j bounded by sum of two origin-occupation counts on length≤n. Return time σ has P(σ>n)≥c/√n, giving E exp(−σ/n)≤exp(−c/√n). Successive return intervals iid, so origin visit count K(n) obeys P(K(n)≥m)≤e exp[−c(m−1)/√n], all moments O(n^{k/2}). Thus E d_j^k≤C_k n^{k/2}. Deterministic power-mean inequality on the n summands of S2 gives E S2^k≤n^{k−1}Σ_j E(E_j L_{S_j})^k≤C_k n^{3k/2}. This proves (5) for integer k and hence all real fixed moments.

Fix κ∈(0,1/2). With probability ≥1−C exp(−c n^{κ/2}), the following good event holds:
 n/2≤Σ_x L_x≤2n,  max_x L_x≤n^{1/2+κ}.                                (6)
Indeed total E_j obeys usual exponential Chernoff bounds. For unweighted local counts, first hit to x and successive return bound above, union over 2n+1 possible sites, gives max≤n^{1/2+κ/2} except stretched-exponential; max E_j≤n^{κ/2} except n exp(−n^{κ/2}). Constants adjusted for finite small n. Crucially (5), not this crude stretched-polynomial local maximum, controls the scale in the argument; (6) only ensures all Laplace arguments near0.

## 4. Potter bounds and conditional clock Laplace lower

Fix 0<δ<min(a,1)/2 and κ<1/2. For any fixed C_0 and all n≤C_0 t, on (6), both √n/(2t) and each L_x/(2t)≤C t^{−1/2+κ} tend uniformly to0 for t→∞. Potter yields, for v=L_x/√n>0,
 c φ(√n/(2t)) min(v^{a−δ},v^{a+δ})
   ≤ φ(L_x/(2t)) ≤
 C φ(√n/(2t)) max(v^{a−δ},v^{a+δ}).                                   (7)
Zero terms contribute0.

Now Σ v≥√n/2, number of positive v is R_n≤D_n√n, and Σ v²=S2_n/n≤D_n√n. The sum of v over v<1/(8D_n) is ≤√n/8, and over v>8D_n is ≤Σv²/(8D_n)≤√n/8. Thus retained v∈[1/(8D_n),8D_n] have sum≥√n/4. On this interval min(v^{a−δ},v^{a+δ})≥v (8D_n)^{−(1−a+δ)} (since 0<a≤1). Summing (7), using regular variation for factor2,
             Σ_x φ(L_x/(2t)) ≥ c g(n,t) D_n^{−(1−a+δ)}.                (8)
Conditional on S,E, scenery independent across sites gives
 E[e^(−T_n/t)|S,E]=exp(−Σ φ(L_x/(2t))).
Therefore Markov on e^(−T_n/t) and (5),(6),(8) imply for any M>0,
 P(T_n≤t)≤ C_M g(n,t)^{−M}+C exp(−c n^{κ/2})                           (9)
uniformly 1≤n≤C_0t and large t. Indeed exp(−x)≤C_M x^{−M}, all required D moments finite, no conditional independence assumption on D and good event.

If n≥A(t), n≤C_0 t, Potter applied to φ(√n/t)/φ(√A/t) with both small gives g(n,t)≥c(n/A)^{(1+a−δ)/2}; arbitrarily large M in (9) yields
              P(N(t)≥n)≤ C_K(n/A(t))^{−K},   A≤n≤C_0t.               (10)
The stretched exponential term also satisfies any such polynomial since A→∞. For n>C_0t, choose C_0>4e/c: N(t) dominated by rate2/c Poisson process via uniformization, obtaining P(N≥n)≤e^(−c'n). This bound and (10), with trivial bound1 at smaller n, give E N(t)^p≤C_p A(t)^p for every fixed p>0 by tail integration/summation (or E N^p=Σ (n^p−(n−1)^p)P(N≥n)). Constants deterministic. No reliance on weak clock convergence or unjustified UI.

## 5. Lower clock count and matching reciprocal rate

On (6) upper (7) gives Σ φ(L/(2t))≤C φ(√n/t) Σ(v^{a−δ}+v^{a+δ}). For 0<b≤1, Σ v^b≤R_n^{1−b}(Σv)^b≤C √n D_n^{1−b} on (6). For 1<b≤2, Hölder Σ v^b≤(Σv)^{2−b}(Σv²)^{b−1}≤C√n D_n^{b−1}; both admissible b=a±δ∈(0,2). Expected conditional deficit thus
 E(1−e^(−T_n/t)) ≤ C g(n,t)+C exp(−c n^{κ/2}).                          (11)
Take n=floor(η A(t)) with η>0 fixed small, t→∞; g(n,t)→η^{(1+a)/2}. Since P(T_n>t)≤E(1−e^(−T_n/t))/(1−e^−1), choose η small to ensure P(T_n≤t)≥1/2 eventually. Then E N(t)^p≥.5 n^p≥c_p A^p for every p>0. (2) count complete.

For q(t), exactly as parent strict proof: environment seen from trap walk reversible in σ-finite τ0P, f=1/τ0∈L², q(t)=⟨f,P_t f⟩=||P_(t/2)f||² nonincreasing, EN(t)=2∫_0^t q(s)ds. Hence q(t)≤EN(t)/(2t)≤C A/t. For lower, choose fixed K>1 sufficiently large so c_1 K^r>2 C_1, where c_1 A≤EN≤C_1 A are established constants. Regular variation gives EN(Kt)−EN(t)≥c' A(t) for large t. By monotonicity difference=2∫_t^{Kt}q(s)ds≤2(K−1)t q(t). Thus q(t)≥c''A(t)/t. No pointwise normalization constant asserted; no quenched uniform bound. If Eτ finite, the exact limit q→1/Eτ also follows from ergodic reversible semigroup on finite normalized τ0P, whose invariant functions are shift invariant (zero Dirichlet form), iid ergodic; this known statement is not needed.

## 6. Lifetime, exact finite mean and remaining critical question

Two independent coordinate inverse-rate trap walks Y=(U,W) have conservative lifetime∞; define F(s)=∫_0^s [V(U_r)H(W_r)]^−1 dr. Time-changed original walk has actual lifetime ζ=F(∞). At each state dividing original H/V rates by VH produces exactly inverse-rate coordinates; multiplying holding time by (VH)^−1 restores original rates, embedded probabilities unchanged. Conditional independence of coordinates and independent environments yield Eζ=∫_0∞ q_V(s)q_H(s)ds, finite on bounded intervals and exact extended-valued. (2) proves (3), and explicit log form proves (4). Finite mean yields actual a.s. finite ζ; infinite mean alone makes no a.s. assertion. For strict exponents the prior parent theorem is stronger (assumes only log tail exponents, not regular variation); source Prop3.1 strict nonexplosion credited. 

One useful but insufficient observation: in each fixed environment, quenched explosion probability is 0 or1 and independent of starting site. Couple two independent inverse-rate 1D walks from different initial sites until their first meeting; their difference at union jump times before meeting is a simple symmetric walk (each next signed step equally ±1 conditional on past), with infinitely many jumps on no-meeting event and no simultaneous jump because continuous clocks. Difference hits0 almost surely. Synchronize afterwards, separately in each coordinate using independent pair randomness; then both 2D slow walks coincide after maximum of two finite meeting times, hence their lifetimes have identical finiteness status (finite initial interval adds finite F). Therefore h(x,y)=P^ω(ζ<∞) constant across initial states. By strong Markov at deterministic operational times, conditional probability of finite lifetime given past is h(Y_s) since finite prefix F(s), hence constant; martingale convergence to indicator forces h∈{0,1}. Ergodicity of iid axis environments under 2D shifts then gives common annealed value 0 or1. But this does NOT imply mean-divergent branch conservative: a finite random lifetime can have infinite mean. Pure-power equality still open here. Need a separate probability-level argument to close it.

No external priority guarantee or unproved critical a.s. classification. No fully-degenerate scaling-limit tightness claim. Candidate independent review requested.


Editorial correction after both independent audits: α=1 log-tail example explicitly retains the amplitude C in the denominator of both exact equivalents; main proof and ≍/integral criterion unchanged.
