# No ordinary Poisson approximation at any fixed positive longitudinal bias: exact parity mechanism

AI-assisted manuscript dated 27 December 2026. Two independent mathematical/source audits passed. Priority provisional.

## Source and theorem

Agliari–Burioni–Uguzzoni, *The true reinforced random walk with bias*, New J. Phys.14 (2012)063027, arXiv:1206.1550 https://arxiv.org/pdf/1206.1550, Eq4 longitudinal field (before a finite target is reached or target at infinity). Printed p11 immediately after Eq26 suggests the long-time range distribution is Poissonian from its leading first and second moments; Fig3 lower panel gives a Poisson fit. This is a qualitative suggestion, not a formal conjecture; we address ordinary Poisson approximation in total variation and do not claim a contradiction to the leading moment equivalents. The parent exact all-bias editorial Agliari-Burioni-Uguzzoni-Longitudinal-True-Reinforced-Walk-All-Bias-Regimes-Exact-Variance-Poisson-Disproof-Perturbed-Brownian-Weak-Strong-Crossover-Editorial-20261227.md (23,002 bytes, independent cold PASS) proved the actual fixed-bias variance and thereby ruled out total-variation Poisson approximation at all but the unique variance-matching bias. We close that remaining case with a parity effect, obtaining the full fixed-positive-bias result. This is not another named conjecture count.

Current exact arXiv ID repo query and direct LeftToSolve GitHub issue/PR search 1206.1550 all zero before this freeze. Targeted current conventional searches for the exact model and range parity, Poisson approximation and TV returned source and no matching theorem. Indexed Hexagon/AIProofWatch exact ID queries yielded no matching record; no comprehensive archive guarantee. Standard positive drift birth–death stationary laws and first-passage ruin are prior tools, not claimed novel.

Fix reinforcement u≥0 and finite positive bias s>0. Set p=e^s/(2cosh s), q=1−p, δ=p−q>0, ρ=q/p∈(0,1), c=e^u−1. As in the parent let M_n=max_{j≤n}X_j, L_n=−min_{j≤n}X_j, D_n=M_n−X_n, S_n=1+M_n+L_n. Right-frontier probability to step right β=p/(1+cq), left-frontier rightward probability γ=e^u p/(1+cp), interior probability p, initial singleton step p. Define v=δ/(1+2cq)>0, the source-known linear speed.

**Theorem.** For every fixed finite positive longitudinal field and fixed u≥0,
liminf_{n→∞} inf_{λ≥0} d_TV(L(S_n),Poisson(λ)) >0.
In particular even the unique parameter value at which the actual range variance asymptotic equals its mean asymptotic admits no ordinary Poisson total-variation approximation. Moreover for every δ>1/2,
lim_{n→∞} (−1)^(n+1) E[(-1)^{S_n}] = v E[(-1)^{L∞}] > v/6,
so the liminf TV distance above is at least v/12 (indeed at least half the displayed positive limit). No explicit universal TV lower bound for δ≤1/2 is claimed. This is the homogeneous longitudinal whole-line law, not an asymptotic statement after a central finite target has been reached.

## 1. Stationary parity of artificial one-frontier drawdown

Define the artificial one-frontier chain whose left-side walk is always homogeneous biased with right probability p below the current record and right probability β at the current record. Its drawdown from that record, denoted D̃, is a Markov chain on the nonnegative integers with transitions:

from 0 to 0 with probability β (new record), to 1 with probability 1−β;
from j≥1 to j−1 with probability p, to j+1 with probability q.

It is irreducible and aperiodic (β>0 self-loop); a stationary probability is obtained from detailed balance:
π₁=π₀(1−β)/p,  π_j=π₁ ρ^(j−1), j≥1,
π₀=[1+(1−β)/(p(1−ρ))]^-1=[1+(1−β)/δ]^-1.

Their sum is one since ρ<1. Hence the positive recurrent chain converges from 0 to π in total variation by the standard countable Markov-chain convergence theorem. Direct algebra with β=p/(1+cq) gives π₀β=δ/(1+2cq)=v. Since 1+ρ=1/p,

E_π[(-1)^{D̃}]=π₀−π₁/(1+ρ)=π₀−π₀(1−β)=π₀β=v.   (1)

This parity expectation is positive, despite continuous Gaussian-scale fluctuations of the range.

## 2. Exact asymptotic factorization of drawdown parity and final minimum

The parent Section4 provides the complete coupling of actual record cycles with independent artificial cycles. T_m=inf{n:X_n=m} is finite a.s. Fresh independent arrays at successive records couple each actual coordinate above the current artificial homogeneous-below-record coordinate; the artificial maximal downward depth E_m has tail

P(E_m≥ell)≤e^u(1−ρ)ρ^ell/(1−ρ^ell), ell≥1.

Actual maximal depth in that record cycle is at most E_m. In particular the parent bounds imply L∞<∞ almost surely. We need a slightly different consequence: for fixed integer m≥1, the probability that the actual process ever visits coordinate ≤0 after T_m is at most

P(∃ n≥T_m:X_n≤0)
 ≤Σ_{k≥m}P(E_k≥k)
 ≤e^u ρ^m/(1−ρ^m)=:ε_m→0 as m→∞.        (2)

Indeed every such time belongs to a cycle starting at right record k≥m, and reaching coordinate≤0 requires depth≥k. Sum geometric tail after replacing every denominator 1−ρ^k by its lower bound 1−ρ^m. The bound is unconditional; no independence of L∞ and the actual future process is presumed.

Start an artificial drawdown chain D̃^(m) at 0 at time T_m, using the same fresh future driving uniforms as the actual walk. Such a fresh independent sequence after T_m exists by independent uniforms/strong Markov of the driving randomness; one may equivalently concatenate the unused independent per-cycle arrays as the successive steps are taken. The artificial transition at the right frontier is the actual one. Below the right frontier, transitions agree until the actual walk reaches its left frontier, which has coordinate≤0. Thus on the complementary event in (2), actual and artificial drawdowns agree for all future times, and L_n remains L_{T_m}. E_m can be constructed from the same future arrays, but no conditional tail claim is needed; (2) is a bound for the event of visiting coordinate≤0 in the actual law.

Let d_k=E_0[(-1)^{D̃_k}] for the artificial chain; d_k→v by (1) and Markov convergence. For fixed m and n, on T_m≤n we can compare the actual sign with (-1)^{L_{T_m}+D̃^(m)_{n−T_m}}. The error in expectation is bounded by 2ε_m+P(T_m>n). Conditional on the pre-T_m sigma-field and T_m, the artificial chain is a fresh chain from0, so the comparison expectation is

E[1_{T_m≤n} (-1)^{L_{T_m}} d_{n−T_m}].

For fixed m, T_m finite a.s., hence this tends to v E[(-1)^{L_{T_m}}] by dominated convergence. Now m→∞: T_m≥m and T_m→∞, so L_{T_m}→L∞ a.s. and ε_m→0. Thus we have established the exact parity limit for every fixed δ∈(0,1):

lim_{n→∞} E[(-1)^{L_n+D_n}] = v E[(-1)^{L∞}].       (3)

Since X_n≡n mod2 and S_n=1+X_n+D_n+L_n, it follows identically that

(-1)^{S_n}=(-1)^{n+1}(-1)^{D_n+L_n}.

Equation (3) gives the theorem's signed range expectation limit, without needing to assume the finite random minimum independent of the current drawdown at finite times. We next show its coefficient is nonzero exactly where needed for the variance-matching case.

## 3. Sharp elementary probability bound on ever expanding left

Suppose the actual first step is right (probability p), and no left expansion has yet occurred by a right record m≥1. Until reaching either m+1 or −1, the visited interval remains [0,m]. Thus the next expansion side is decided by an inhomogeneous gambler's ruin problem on {-1,0,...,m,m+1}, starting at m. Conditional on this past, its transition probabilities depend only on [0,m]. Denote the left/right probability ratio at site j by r_j. Then

r₀=e^(-u)ρ,
r_j=ρ for 1≤j≤m−1,
r_m=e^u ρ.

For the probability h(j) of hitting m+1 before −1, harmonic recursion gives successive differences h(j+1)−h(j)=r_j[h(j)−h(j−1)] for j=0,...,m; h(−1)=0,h(m+1)=1. Consequently the probability of hitting −1 first from m is its last normalized difference:

1−h(m)= [∏_{j=0}^{m} r_j]/[1+Σ_{k=0}^m ∏_{j=0}^k r_j]
      = ρ^(m+1)/[1+e^(-u)Σ_{k=1}^m ρ^k+ρ^(m+1)]
      ≤ρ^(m+1).                         (4)

This cancellation of left and right reinforcement factors is exact, including m=1. A left expansion ever occurs either at initial first step (probability q), or for the first time during some record cycle m≥1 on which no left expansion previously occurred. Union bounding these disjoint possibilities with (4) yields

P(L∞>0)≤q+Σ_{m≥1}ρ^(m+1)=q+ρ²/(1−ρ).     (5)

For δ>1/2 one has q<1/4, ρ<1/3; hence the right side is strictly smaller than 1/4+(1/9)/(2/3)=5/12. Therefore

E[(-1)^{L∞}]=1−2P(L∞ odd)≥1−2P(L∞>0)>1/6.    (6)

Equations (3),(6) prove the claimed parity obstruction for every fixed δ>1/2. We do not need to determine the sign of E[(-1)^{L∞}] at weaker biases, and do not assert one.

## 4. Uniform TV impossibility over all Poisson means

At δ>1/2, let λ_n≥0 be arbitrary. A Poisson variable has E[(-1)^P]=exp(−2λ_n). On any subsequence with λ_n→∞ the absolute difference of parity expectations tends to v E[(-1)^{L∞}]>v/6 by (3),(6); since |f|≤1 implies difference ≤2 d_TV, the liminf TV is at least v E[(-1)^{L∞}]/2. On any subsequence with bounded λ_n, the law of Poisson(λ_n) is tight while S_n/n→v>0 in probability by the parent LLN, so TV tends to one (test S≥vn/2). Every sequence or subsequence of nonnegative λ_n has a further bounded or diverging subsequence. This proves the liminf over all λ≥0 is at least half the positive parity coefficient, and in particular greater than v/12.

For the remaining δ≤1/2 use parent fixed-bias CLT. In its notation μ=1/v and V=σ²/μ³ is the actual normal variance per unit time; the exact difference sign is

sign(V−v)=sign[e^u(1−δ)²(1+δ)/δ³−1].

The function inside minus1 strictly decreases from infinity to zero as δ increases to1. At δ=1/2 the first term is 3e^u≥3, so V≠v for every 0<δ≤1/2, and the unique variance-matching δ is strictly above 1/2.

Suppose for any δ with V≠v that the liminf over all Poisson means were zero. Then there exists a subsequence n→∞ and λ_n≥0 with d_TV→0. The LLN S_n/n→v forces λ_n/n→v: since the Poisson law is also concentrated near v n by TV, a bounded mean/n subsequence concentrates at its own mean/n by Chebyshev, and a diverging mean/n subsequence concentrates far above v n (relative variance 1/λ_n→0), both contradict unless λ_n/n→v. Now λ_n→∞, and Poisson fluctuation CLT gives (P_n−λ_n)/√n⇒N(0,v). TV convergence and the parent range CLT imply (P_n−vn)/√n is tight. Therefore (λ_n−vn)/√n must be bounded, by tightness of the centered Poisson fluctuation; pass to a further subsequence with limit a∈R. Along this subsequence (P_n−vn)/√n⇒N(a,v), whereas (S_n−vn)/√n⇒N(0,V). TV convergence would force the two weak limits equal, impossible since V≠v. This contradiction establishes strictly positive liminf irrespective of how the approximating Poisson mean depends on n.

Together the variance argument for δ≤1/2 and parity argument for δ>1/2 prove the theorem for all fixed positive finite bias. The unique variance-matching value is covered by the latter, closing the parent's expressly stated remaining case. The conclusion concerns total variation to ordinary Poisson laws, not equality of leading moments or finite-time fitting accuracy; no claim on translated lattice distributions or other approximation families. No public edits.