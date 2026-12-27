# Lambiotte–Ausloos j-redirection degree distribution: exact stationary law, mean and subcritical log-tail exponent

Candidate companion, 27 December 2026. Depends on the all-j actual height manuscript frozen 17397B SHA838dc5d4edec6b35bc1f18a10a7c54bfcb888c608136a18dff090c76d0a85c5a. Two independent internal mathematical/source audits passed (degree-audit-a.md and degree-audit-b.md, original 16,815-byte SHA256 d4bfc991407622ba235b40a7bf8d066f71b89418a0558665c7c2930b24d12022); priority provisional. 

## 1. Source and claims

Lambiotte–Ausloos, Growing network with j-redirection, EPL77(2007)58002, DOI10.1209/0295-5075/77/58002, arXiv:physics/0612148v2 https://arxiv.org/pdf/physics/0612148, p.6 degree distribution section and Fig4 p.7: no closed joint-degree hierarchy calculation, numerical stationary distribution with advancing root peak and power-law tail, asks analytical predictions. We give an exact computable infinite-ODE characterization of the bulk degree law for all j≥2 and p∈[0,1], rigorous empirical convergence in probability and its exact first moment (thus no missing nonroot edge mass), and in subcritical/critical regime 0<p≤1/j the exact logarithmic power-tail exponent. Source graph and phase threshold as in companion; no claim of pure-power constant or pointwise PMF asymptotics, no supercritical tail exponent claimed. Classical Yule and multitype branching prior as standard, ordinary one-redirection preferential attachment already known. Current repo exact queries 0612148, j-redirection author title returned zero before investigation. Conventional title and follow-on searches found original and adjacent theory, not this exact stationary distribution construction; priority provisional.

Let D_i(n) be the in-degree (number of direct actual children) of nonroot vertex i, while usual undirected degree is 1+D_i(n). Define empirical law ν_n=(n−1)^-1 sum_{i=2}^n δ_{D_i(n)}.

**Theorem.** ν_n converges weakly in probability on nonnegative integers to the law of D(E), where E is an independent mean-one exponential age and D(t) is the following continuous-time process started with one founder at depth 0:
- Each existing particle has independent rate-one target clock and remains in population.
- Founder adds type1 particle with rate q=1−p; its redirected births are discarded.
- For every type r≥1, its direct birth has type r+1 at rate q. Its redirected birth has type r−j+1 at rate p if r≥j, otherwise discarded.
- D(t) is number of particles of type1.

The limiting law has mean exactly 1 for p≤1/j, and r for p>1/j where r∈[0,1) solves r=q+p r^j (r=0 at p=1). Empirical first moments converge in probability and L1 to that value and the empirical family has no escaping nonroot first-moment mass in the sense of expectation of its first-moment tails uniformly as n→infinity.

For 0<p≤1/j, beta=j[p q^(j−1)/(j−1)^(j−1)]^(1/j), the limiting tail satisfies

lim_{x→∞} log Pr(D(E)≥x)/log x = −1/beta.

In particular this is a rigorous cumulative-tail exponent, corresponding formally to density exponent 1+1/beta, not a proved pointwise PMF power or prefactor. For p=0 the law is geometric Pr(D(E)=k)=2^(−k−1); p=1 is identically zero. Supercritical case has the exact law and mean, but its tail exponent remains unclaimed.

## 2. Exact closed subtree process

Use the continuous-time embedding of prior companion: each existing vertex has independent rate-one clock and births a new vertex at each ring, selecting no further random target (it is the ringing vertex). Global N(t) Yule and jump labels reproduce discrete exact model. Let T_i be birth time of vertex i. Track its actual descendants; founder is NONROOT vertex i. A target outside actual subtree cannot give birth into it: its actual ancestors cannot be descendants of i unless the target itself was. A target at actual depth r relative to i gives a direct new descendant of depth r+1, or if redirected j steps, a descendant of depth r−j+1 exactly when r≥j (the new parent is inside subtree). In all other cases the child is outside. Thus this is the stated closed multitype purebirth process. It uses only clocks and marks of vertices in the actual subtree; these are contained in the auxiliary target genealogy subtree founded at i because actual parents are always target-tree ancestors. At T_i, all subsequent auxiliary target descendants of i can be generated from fresh independent clocks and marks. The initial local law is therefore independent of past, the same for every nonroot i. The process is dominated by a rate-one Yule family, so finite on bounded times and no explosion. In continuous time the exact nonroot degree at t≥T_i is a copy of D(t−T_i) on its target subfamily. 

## 3. Exact generating functions and computability

For z∈[0,1], let F_r(t,z) be PGF of number of type1 particles at time t in the process started by one particle of positive type r (including it when r=1); F_0 for founder process excludes founder. Branching property, Poisson target births, and parent immortality give exactly

F_r(t,z)=z^{1_{r=1}} exp( integral_0^t [q(F_{r+1}(u,z)−1) + p 1_{r≥j}(F_{r−j+1}(u,z)−1)]du ), r≥1,
F_0(t,z)=exp(q integral_0^t (F_1(u,z)−1)du).

At z=0 take z^0=1. One proof conditions on birth times of the initial parent, whose children start independent families; the product expectation of their PGFs is the Poisson exponential formula. Equivalently bounded autonomous ODE system ∂_t F_r=F_r[q(F_{r+1}−1)+p1_{r≥j}(F_{r−j+1}−1)], with indicated initial values. The root formula is separate. On the Banach space of bounded real sequences, the vector field is uniformly Lipschitz on [0,1]^N, and global solution in this cube is the probabilistic one; uniqueness follows sup-norm Gronwall on every finite time. To compute, restrict to positive types r≤L and discard births beyond L; use F_{L+1}=1 in the ODE. Starting from founder, difference from full process by time T occurs only if some auxiliary target descendant has generation ≥L+1, since actual depth in tracked subtree increases at most one at each target edge. The expected number of individuals in auxiliary generation L+1 at time T is T^(L+1)/(L+1)! (iterated birth mean), hence probability any such by T is at most this bound. Conditional PGF difference bounded by it uniformly for z∈[0,1], t≤T.

The limiting PGF is
G(z)=integral_0^infty e^(−t) F_0(t,z) dt.
Truncating age at T incurs ≤e^(-T), finite type truncation incurs ≤T^(L+1)/(L+1)!. Finite ODEs and integration have elementary certified numerical approximation for computable p,z by Lipschitz bounds; likewise finite probabilities can be obtained by enumerating finite population states up to a count truncation (Yule domination gives exponential geometric count tail for bounded T) and finite matrix exponentiation. Thus this is a deterministic computational description of the full distribution, not merely an uncontrolled hierarchy closure.

## 4. Empirical convergence and ages

Global birth waiting times from n to n+1 independent exponential rate n and independent of target choices/marks. The centered time sum converges a.s. by square-summability of variances, and harmonic subtraction gives for every fixed ε>0,

sup_{εn<=i<=n} |(T_n−T_i)−log(n/i)|→0 almost surely.

For i in that range, its degree process from birth can therefore be evaluated at deterministic local age t_i=log(n/i) with probability of a discrepancy tending to zero uniformly in i. In detail, for δ>0, outside a common event of probability tending to zero, actual age lies between max(0,t_i−δ) and t_i+δ. The chance the local degree process changes anywhere in this interval is at most its expected total auxiliary family births there, ≤C_ε δ for δ≤1, by Yule mean e^t. This bound holds for the unconditional local process law at deterministic ages; no independence of the random horizon is used. Send n→∞ then δ→0. Labels i<εn have total proportion at most ε. Consequently expectations of empirical bounded tests converge to ∫_0^1 E f(D(log1/u))du = E f(D(E)). The Riemann integral on [ε,1] is justified by uniform probability of jump in a short deterministic age interval, hence continuous test expectation even for arbitrary bounded f on integers.

For the second moment, take deterministic ordered labels εn<=i<j<=n. At time T_j, probability j lies in i's AUXILIARY target descendants is exactly 1/i, by the descending ancestor-chain formula in the height companion (or its uniform bound). On complement their future target subfamilies are disjoint. We detail the coupling to independent local laws at deterministic ages, avoiding illicit independence from the global stop. The full history until T_j is F_j. By branching and independent memoryless clocks, the future auxiliary families from all vertices currently present are independent fresh copies conditional on F_j (the family of an existing vertex here consists ONLY of its future births and their future offspring, not existing offspring). In particular the new j family is independent of F_j and of all other such future families and has its unconditional standard law. The local i process at deterministic age t_i may already finish before T_j, in which case its value is F_j-measurable; otherwise it uses some future families of existing i target descendants. On event j not a target descendant this excludes the j family. On the exceptional event, construct an auxiliary version of i's local process by using an additional independent fresh family in place of j's future family (keep all history up to T_j unchanged). The substituted fresh family has exactly the correct conditional law and is independent of the actual j future family. This construction, performed after the history, preserves the marginal complete local i-process law because conditional future branching law unchanged. It also makes the value of i's deterministic-age local degree a measurable function of F_j, other fresh existing families, and the extra independent family, all independent of the actual j family. Thus a coupling of (D_i(T_i+t_i),D_j(T_j+t_j)) to independent marginals D(t_i),D(t_j) agrees except probability ≤1/i. This reasoning includes possibility T_i+t_i<T_j, with no dependence on unexplored clocks beyond its endpoint needed. 

Apply bounded tests and this coupling, replace actual ages by deterministic local ages using the previous uniform approximation (two labels union). Sum over all ordered pairs and discard early labels (fraction O(ε)) and diagonal (O(1/n)). Covariance tends to zero, after n→∞, δ→0, ε→0. Hence empirical averages converge in L² for all bounded tests, proving weak convergence in probability on the discrete state space. No a.s. empirical limit claimed.

## 5. Exact first moment by reversed killed-walk Green function

Let A be the matrix of birth transition intensities among positive types r≥1 (row forward shift +1 with q or −(j−1) with p as long as remains ≥1). It is a substochastic discrete transition matrix (with cemetery). Starting from one type1, the expected type1 population at time t equals (exp(tA))_{1,1}. This follows from linear first moment and nonnegative matrix series, alternatively count target generations: expected generation k type1 count is t^k/k! (A^k)_{1,1}. Founder births type1 immigrants at rate q, independently; therefore using Tonelli of nonnegative terms,

E D(E) = integral_0^infty e^(−t) q integral_0^t (exp(u A))_{1,1} du dt
       = q integral_0^infty e^(−u) (exp(u A))_{1,1} du
       = q sum_{k>=0} (A^k)_{1,1}.

This equals q times expected visit count to1 (including initial) of the killed walk with transition matrix A^T, because diagonal of powers unchanged. The transposed matrix is also substochastic: from type x it moves by −1 with q or +(j−1) with p, discarding when target ≤0. Its possible initial transition from1 is death with q or jump to j with p. Since downward skip-free, return probability from j to1 equals 1 when reversed drift jp−1≤0: by SLLN for strictly negative drift, or oscillation of the centered bounded nonconstant iid walk for zero drift. Then visit count expectation 1/(1−p)=1/q, giving E D(E)=1.

For reversed positive drift (p>1/j, p<1), return probability from j to1 is r^{j−1}, where r solves r=q+p r^j with r<1. Indeed r^{X_k−1} is a martingale up to first hit of1 in the unrestricted reversed walk, since E r^{increment}=q/r + p r^{j−1}=1. Stopped before first hit or deterministic time, it is bounded ≤1 (downward skip-free). On no hit, SLLN sends X_k→infinity, so dominated convergence gives hitting probability r^{start−1}. Thus Green count =1/(1−p r^{j−1}), and E D(E)=q/(1−p r^{j−1})=r by its equation. Endpoint p=1 is obvious from no founder births; p=0 also direct (one visit, q=1). No moment finiteness assumed in exchange of Tonelli; the resulting explicit formula proves finiteness.

For finite n, total nonroot indegree is n−1−N_1(n). Therefore its empirical mean converges in probability/L1 to exactly the computed limiting mean by the height companion. For any fixed finite cutoff K, bounded empirical truncated first moment converges in L1 (it is bounded and converges in probability); subtract from total empirical mean, then K→infinity, to see lim_{K→∞}limsup_n E ∫(x−min(x,K)) ν_n(dx)=0. This implies uniform asymptotic first-moment tails, since x1_{x>2K}≤2(x−K)_+. In particular no additional first moment condensation among nonroot vertices can be missed by the stationary weak bulk law.

## 6. Subcritical and critical logarithmic tail

Assume 0<p≤1/j. With θ≤0 and beta>0 as in height companion, define weighted population W(t)=1+sum_{positive type r particle} exp(θ(r−1)). It dominates D(t), since each type1 weight1. The weight of a retained birth is at most1; its conditional expected contribution from any given positive-type parent is at most beta times parent weight, since discarded births can only decrease it. Founder contribution q≤1. Thus total instantaneous first-moment drift ≤beta W+1. As W≥1 and W≤global family size, localization via Yule domination permits moments of all orders at every finite t. One has E W(t)≤C e^{beta t}. For integer m≥2, binomial expansion for each birth of increment d∈[0,1] gives

(W+d)^m−W^m ≤ m W^(m−1)d + C_m W^(m−2)d,

where W≥1 and d^k≤d. Hence derivative of E W^m ≤m beta E W^m + C'_m E W^(m−1), absorbing the founder 1 term into the lower order. Inductively Gronwall variation of constants yields E W(t)^m≤C_m e^{m beta t}: integration of e^(−m beta s) e^((m−1)beta s) finite because beta>0. For arbitrary real s>0 choose integer m≥s, use Jensen/Lyapunov to obtain E D(t)^s≤C_s e^{s beta t}. Consequently E D(E)^s<∞ whenever s beta<1, integrating age density e^(−t). Markov gives limsup log-tail/log x≤−s, then let s→1/beta.

For lower bound, retain a finite confined positive-type process on {1,...,L} beginning with one direct immigrant from founder (birth rate q>0, exists almost surely). It is a subset of actual tracked descendants. Just as in height companion, for arbitrarily large L the PF birth-generator spectral radius ρ_L is at least beta−ε: choose balanced length-m closed shift loops wholly inside finite interval, use binomial coefficient and Stirling. Matrix irreducible for L≥2j, positive PF. Weighted population martingale of the finite confined process converges in L² to positive mean, and on its positive-limit event every fixed type has liminf log count/t≥ρ_L, by conditional independent births along finite paths and Chernoff as proved in height companion §6. Random immigrant birth time finite almost surely and doesn't change exponent. Thus for each δ>0 with ρ_L−δ>0 there is a constant c>0 such that liminf_{t→∞} Pr(D(t)≥e^{(ρ_L−δ)t})≥c. (The event of positive martingale limit implies this eventually, Fatou.) For a large x, at t_x=(log x)/(ρ_L−δ) the probability D(t_x)≥x is ≥c/2, and D is nondecreasing. Therefore

Pr(D(E)≥x) ≥ Pr(D(t_x)≥x) Pr(E≥t_x) ≥ (c/2)x^(-1/(ρ_L−δ)).

Let L grow to achieve β and δ decrease to zero. This yields matching log-tail lower. At critical beta=1, exact mean still finite by §5; this is compatible with log exponent one and a slowly varying correction. At p=0, founder's degree simply Poisson(t) independent of deeper generations; mixing with Exp gives geometric as stated. At p=1 no founder birth at all.

## 7. Further boundaries

Supercritical p>1/j stationary law and mean fully handled, but no corresponding log-tail exponent because θ>0 makes weights unbounded, invalidating the bounded-jump higher-moment estimate. Full root-degree, individual maxima and finite-size tail exponents not asserted here. Degree law is exact and computable even when no explicit elementary expression, unlike mean-field hierarchy. No external acceptance or first-priority claim.
