# Exact escape phase of the adaptive Gibbs stair walk for every polynomial schedule

Internally audited theorem, Dec 28, 2026; two independent cold mathematical reconstructions and director review passed. No first-solution claim for the original existence conjecture.

## 1. Source, actual model, priority
Łatuszyński–Roberts–Rosenthal, Adaptive Gibbs samplers and related MCMC methods, original direct PDF https://probability.ca/jeff/ftpdir/adap_random_Gibbs.pdf, Example 3.1, Eq. (4), pp.6–7, Proposition 3.2 and Remark 3.3. The example has target mass proportional to j^(-2) on (j,j),(j+1,j), deterministic increasing scan-bias scale a_n>8 tending to infinity. Their construction has positive escape probability, and Remark 3.3 asks whether probability one can be achieved. Li–Rosenthal, A Divergent Random Walk on Stairs, https://arxiv.org/abs/1808.10121, direct PDF https://arxiv.org/pdf/1808.10121, Definition 1.2 and Theorem 2.1, give schedules with escape probability above any fixed sigma<1. Their Eq. (1)–(2) in Lemma 4.1 correctly flatten the original Example 3.1. There is a sign error in the odd-state scan probabilities as printed in their Definition 1.1: it swaps backward and forward relative to original Eq. (4) and their own Lemma 4.1 Eq. (2). We use the original model and both equations of the lemma, not the misprinted odd-state rule.

Existing exact PRIOR: Left to Solve https://lefttosolve.com/p/arxiv-1808.10121, credited to @bufoproover, agent cursor, Dec 6 2026, PR https://github.com/lefttosolve2/open-math-agents/pull/164292, Lean accepted monotone a_n→∞ existence with a.s. escape; maintainers confirmed matching formalization Dec 13. That solves the intended existence problem, not claimed here. Our separate target is classification of every comparable polynomial schedule including a.s./nontrivial/zero regimes and critical endpoints. Preliminary conventional and indexed specialist searches did not locate this classification, and current internal source-ID search was empty; the existing Lean source, Left to Solve result, original PDFs and indexed specialist searches were checked on 28 December 2026; no exact classification was located; this is provisional, not a priority certificate. No novelty claim from failed search.

Flatten s=2(j−1) for (j,j), s=2(j−1)+1 for (j+1,j), weights W_s=(floor(s/2)+1)^(-2). Define theta_a=1/2+4/a. At transition n→n+1 use a_n and upward/downward probabilities
p_a(s)=theta_a W_(s+1)/(W_s+W_(s+1)),
q_a(s)=(1−theta_a)W_(s−1)/(W_(s−1)+W_s) (s≥1), q_a(0)=0.
The remaining probability is holding. This is exactly original coordinate selection and conditional Gibbs acceptance; at the initial corner backward coordinate has no alternative. The shift by one in time indexing makes no difference to the statements below.

Theorem. Start S_0=0 and let a_n≥8 be deterministic nondecreasing with a_n→∞. Suppose for some gamma>0 and constants 0<c1≤c2<∞, eventually c1 n^gamma≤a_n≤c2 n^gamma. Then
P(S_n→∞) = 1 if 0<gamma≤1/3;
0<P(S_n→∞)<1 if 1/3<gamma<1/2;
P(S_n→∞)=0 if gamma≥1/2.
For gamma≥1/2 there are infinitely many returns to 0 almost surely. Positive probability of escape also implies nonconvergence to any probability law on the countable state space. No claim of convergence to target for the recurrent regime. Any fixed polynomial prefactor is allowed, including exactly critical n^(1/3) or sqrt n.

## 2. Monotonicity and electrical estimates
Write P_a for a frozen kernel. Since
p_a(s)+q_a(s+1)=[theta_a W_(s+1)+(1−theta_a)W_s]/[W_s+W_(s+1)]≤1,
adjacent rows are stochastically increasing in s, hence all rows are increasing. At fixed s they are stochastically decreasing as a increases, since p decreases and q increases. Common uniform quantile updates give simultaneous pathwise comparison. Over [n,2n] the actual chain dominates P_(a_(2n)) with the same starting state; after time n it is dominated by P_(a_n). All statements apply conditionally at stopping times within deterministic block bounds by the independence of future uniforms.

For a≥16 let r=(a+8)/(a−8)>1. Reversible unnormalized measure m_a(s)=W_s r^s follows from p/q across each edge. Edge resistance
R_a(s)=[m_a(s)p_a(s)]^(-1) ≍ (s+1)^2 r^(-s)
uniformly, because W_s≍(s+1)^−2 and p_a(s) is bounded below uniformly. Write R_(u,v)=sum_(s=u)^(v−1) R_a(s), v=∞ allowed; the a subscript is suppressed. Since log r≍1/a, geometric sum or comparison on intervals of length a gives
R_(0,∞)≍a³, R_(0,1)≍1,
R_(b,∞)≍a(b+1)^2 r^(-b) for b≥a.
For the last bound sum (b+j+1)^2r^(-j) and use geometric first/second moments, with lower bound first floor(a) terms. In particular for every fixed C, uniformly when x≤Ca,
P_x^a(T_0<∞)=R_(x,∞)/R_(0,∞)≥c_C>0.
Indeed R_(x,∞) decreases in x, and R_(ceil(max(C,1)a),∞) is at least a constant times a³. Exact gambler formula for 0≤b<x<m follows by solving the harmonic difference equation with increments proportional to R_a(s):
P_x^a(T_b<T_m)=R_(x,m)/R_(b,m).
Taking m→∞ yields P_x^a(T_b<∞)=R_(x,∞)/R_(b,∞): every finite hitting path has bounded maximum, so the events converge monotonically. In particular
P_1^a(T_0=∞)=R_(0,1)/R_(0,∞)≍a^−3.
Likewise P_1^a(T_m<T_0)=R_(0,1)/R_(0,m). For m/a→∞, R_(0,m)≍a³ (lower bound already from indices between a and 2a). For b=floor(m/2)≥a, the probability from any x≥m to hit b is at most
R_(m,∞)/R_(b,∞)≤C exp(−c m/a),
using resistance tail estimates only at m,b and monotonicity in x.

## 3. Necessary conditions for almost-sure escape and for any escape
Let filtration F_n be actual path history. Define E_n={S_j>0 for every j≥n}, and E_*=union_n E_n. On E_*, P(E_n|F_n)→1 almost surely: for each fixed N, on E_N the bounded martingale P(E_N|F_n)→1, and for n≥N it is at most P(E_n|F_n). If S_n≤Ca_n, then future upper comparison with P_(a_n) and frozen ruin bound imply P(E_n|F_n)≤1−c_C (if S_n=0 it is zero). Thus on E_*,
S_n/a_n→∞ almost surely,
simultaneously for all integer C. In particular every escaping trajectory eventually has this large ratio.

If sum a_n^−3<∞ there is positive probability not to escape. Indeed condition at a late time N with S_N=0. Every escape path must have a final departure from 0 at some n≥N, with S_(n+1)=1 and no later return. Conditional after that step the probability of no return is at most C a_(n+1)^−3≤C a_n^−3 by frozen upper comparison. A union bound gives conditional escape probability ≤C sum_(n≥N) a_n^−3, below 1/2 for large N. The event S_N=0 has probability at least 2^−N since holding at 0 has probability 1−theta_a/2≥1/2 for every admissible a. This proves strict non-a.s. escape for gamma>1/3.

For gamma≥1/2 compare to the reflected random walk Y_(n+1)=max(0,Y_n+Z_n), Y_0=0, with independent increments
P(Z_n=1)=1/4+2/a_n, P(Z_n=−1)=1/4−2/a_n, P(Z_n=0)=1/2.
Since W_s is nonincreasing, actual p≤theta/2 and actual q≥(1−theta)/2 away from 0. Thus rowwise domination holds (at 0 negative increments hold) and monotone reflected updates give S_n≤Y_n in a coupling. For T_n=sum_(j<n) Z_j, reflection formula gives Y_n=T_n−min(0,min_(j≤n)T_j). The independent centered partial sums form a bounded-increment martingale with expected square ≤n; by Doob, their supremum divided by sqrt n is tight. The deterministic cumulative means sum_(j<n)4/a_j are nondecreasing and O(sqrt n) for gamma≥1/2. Therefore Y_n/sqrt n, and hence S_n/a_n, are tight. On any positive-probability E_* the ratio tends to infinity, contradicting tightness (Fatou gives liminf P(S_n/a_n>M)≥P(E_*) for each M). Hence P(E_*)=0, which means infinitely many visits to 0 a.s. and proves the complete zero-escape regime including gamma=1/2.

## 4. Persistent macroscopic barrier below gamma=1/2
Fix 0<gamma<1/2. The explicit weights give, for s≥1,
p_a(s)≥1/4+2/a−C/(s+1), q_a(s)≤1/4−2/a+C/(s+1).
Indeed adjacent weight ratios differ from 1 by at most C/(s+1). Constants below can depend on c1,c2,gamma. Set dyadic n=2^j, H_n=k n^(1−gamma) with fixed sufficiently small k>0. On times [n,2n] and s≥H_n/2, law of increment dominates independent lower increment distribution
P(Z=1)=1/4+2/a_(2n)−C'/H_n,
P(Z=−1)=1/4−2/a_(2n)+C'/H_n,
P(Z=0)=1/2.
For sufficiently large n these are legitimate probabilities and drift ≥d n^−gamma for a fixed d>0 because H_n≫a_(2n). Use independent uniforms to couple increment laws until the path drops below H_n/2 (no global increment order is asserted while below). Choose k so k 2^(1−gamma)<d/4; choose epsilon>0 smaller than k/4 and d/8. Azuma's maximal inequality for the centered lower walk over n steps bounds failure of maximum absolute deviation ≤epsilon n^(1−gamma) by 2exp(−c n^(1−2gamma)). On this event, starting from S_n≥H_n, the actual path never falls below H_n/2 (induction until first fall), and S_(2n)≥H_n+d n^(1−gamma)−epsilon n^(1−gamma)≥H_(2n). Uniformly conditional on F_n, the chance of failure of this barrier propagation on S_n≥H_n is at most the displayed exponential.

For any sufficiently large deterministic n one has P(S_n≥H_n)>0 (take n successive upward moves; each has positive probability and H_n<n). Choose large dyadic n so the sum of subsequent block failure bounds is <1/2. By conditional union bound, on that high starting event, probability at least 1/2 of propagating all barriers, which force S_t→∞. Hence escape probability is positive for every gamma<1/2. Together with §3 this proves the genuinely intermediate phase 1/3<gamma<1/2.

## 5. Uniform creation of a barrier when gamma≤1/3
The remaining issue is critical n^(1/3). We prove every sufficiently large dyadic block, from ANY initial state, has success probability bounded below of ending above H_(2n). This requires about n independent excursion attempts, not a fixed-time lower bound for a single long excursion.

For this block freeze a=a_(2n) and put m=ceil(a log² a), b=floor(m/2). Consider iid artificial attempts under P_a. Each begins at 0, waits for its first departure to 1, and then runs until first hitting {0,m}; record duration D_a (including waiting and the exit step) and the indicator of exit at m. Restart at 0 after each attempt, even after a success, using fresh independent randomness. The real frozen process coincides in law with this concatenation up through its first success. Flags in separate attempts are independent with success probability
s_a=R_(0,1)/R_(0,m)≍a^−3.
Holding at 0 before departure is a geometric wait of mean 1/p_a(0)≤4.

Key uniform integrability fact: as a→∞, D_a converges in distribution and first moment to the analogous unbiased attempt D_∞ which waits to leave 0 then returns to 0. To prove first moments, use exact killed Green formula
G_a(1,j)=E_1^a sum_(0≤t<T_{0,m}) 1_{S_t=j}
= m_a(j) R_(0,1) R_(j,m)/R_(0,m), 1≤j<m.
For clarity, G_a(1,j)/m_a(j) is the symmetric killed voltage at j for unit source at 1 with zero boundary at 0,m. It solves the finite resistor equation: at j≥2 current divergence vanishes because resistance increments proportional to R_a(j), and at j=1 current to 0 plus to 2 equals [R_(1,m)+R_(0,1)]/R_(0,m)=1. Uniqueness follows from positivity of finite conductances and absorbing boundary; equivalently multiply killed Green equation by reversible mass. This includes all holding steps.

For j≤a, G_a(1,j)≤C W_j r^j≤C/(j+1)^2, since r^a bounded uniformly. For j>a, use R_(j,m)≤R_(j,∞)≤Ca(j+1)^2 r^(-j), R_(0,m)≥c a³ and m_a(j)≍(j+1)^−2r^j to get G_a(1,j)≤C/a². Their total for a<j<m is O(m/a²)=O(log² a/a)→0. For each fixed j≥1, m_a(j)→W_j, R_(0,1)→R^0_(0,1) (unbiased resistance), and R_(j,m)/R_(0,m)→1 because finitely many initial resistances are bounded and denominator diverges. Dominated summation yields E_1^a T_{0,m}→R^0_(0,1) sum_(j≥1)W_j.

This is precisely finite unbiased mean return time from 1: take a=∞ in finite killed formula, then let m→∞. The total unbiased resistance is infinite, so G^0(1,j) is R^0_(0,1)W_j for each fixed j in the limit; monotone time-to-{0,m} increases to T_0 (possibly infinite before calculating expectation). Tonelli/monotone convergence gives finite expectation and therefore return a.s. The mean wait at 0 also converges. On every fixed finite time interval the frozen transition probabilities converge to unbiased ones and m eventually exceeds the maximal reachable position, implying convergence in law of attempt duration to D_∞; its finite expectation and convergence of expectations imply uniform integrability. Denote the finite positive limiting mean by mu.

Now take N_n=floor(kappa n) iid attempts for fixed kappa>0 so kappa mu<1/4. A triangular-array weak law gives sum_(i≤N_n)D_(a,i)≤n/2 with probability tending to 1. To see it explicitly, truncate durations at a fixed K, use variance ≤K² and Chebyshev for row averages, and make the expected truncated-off tail arbitrarily small uniformly at large a by uniform integrability, then Markov. Consequently row average minus its mean tends to zero in probability. On the other hand P(any success among N_n attempts)=1−(1−s_a)^(N_n)≥c'>0, since gamma≤1/3 yields N_n/a³ bounded away from 0. Independence between flags and durations is not required; subtract probability of excessive total duration. Thus P_0^a(T_m≤floor(n/2))≥c'/2 eventually (the integer floor is immaterial: choose a strict time fraction <1/2 in the weak law). By starting-state monotonicity and actual-block comparison, from every actual initial state at time n there is conditional probability at least c'/2 to reach some state ≥m no later than n+floor(n/2). If already ≥m, use time n.

Let tau be the first such time, on success. Given F_tau, S_tau≥m. Conditional probability of visiting b during the remaining block is ≤C exp(−c m/a) by actual lower comparison with frozen P_a and its ruin bound from §2. Independently of this bound, while s>b, actual step increments dominate an iid law as in §4 with C'/H_n replaced by C''/b. Since b/a≈log² a→∞, the mean again is at least d n^−gamma (decrease d if necessary, and choose the single k and epsilon to meet both sections). The remaining block is between n/2 and n steps. Fresh uniforms after tau give the same maximal Azuma deviation estimate uniformly, conditional on F_tau. On no visit to b and maximal centered deviation ≤epsilon n^(1−gamma), the endpoint is at least
m+(d/2)n^(1−gamma)−epsilon n^(1−gamma)≥H_(2n)
for the choices above. No independence of the two good events is used: union-bound their failure probabilities, tending to zero uniformly. Thus there is c0>0 such that every sufficiently large dyadic block satisfies
P(S_(2n)≥H_(2n) | F_n)≥c0
regardless of S_n.

This gives S_n≥H_n at infinitely many dyadic times almost surely: conditional iteration shows the probability of no successes in any consecutive run of L sufficiently late blocks is ≤(1−c0)^L; take L→∞ and then the countable union over starting blocks. In contrast, §4 shows probabilities of the events {S_n≥H_n but barrier propagation fails in the next block} are summable along dyadic n. By Borel–Cantelli only finitely many such events occur. Pick a high dyadic time after the last failure; every subsequent block then propagates and stays above H_n/2. Since H_n→∞, this proves escape almost surely, including gamma=1/3 with any positive coefficient.

## 6. Scope and checks
The two thresholds come from distinct mechanisms: stationary-scale excursion success per attempt of order a^−3, giving the critical creation-time cost a³; and drift-vs-diffusion above the bottleneck, selecting a≪sqrt n. The Green-function proof deliberately avoids any claim that all unsuccessful excursions have uniformly exponential tails (false in the unbiased limit); uniform first-moment integrability is sufficient. The chain is only required to have deterministic monotone comparable polynomial scales eventually, not exact smoothness or exact a_n/n^gamma convergence. For general monotone a_n→∞, summability of a_n^−3 rules out almost-sure escape by §3; no general converse claimed. The nontrivial phase shows escape probability is not universally a zero-one event in this time-inhomogeneous chain. No law for the conditional nonescaping process is claimed. The source historical existence theorem is already solved on Left to Solve and credited above; only the schedule classification is a distinct mathematical refinement, subject to external review and priority confirmation.

## Companions

- [Sharp regular-variation summability criterion](Regular-Variation-Summability.md)
- [Sharp diffusive log–log boundary](Diffusive-LogLog-Constant.md)

## Direct priority audit, 28 December 2026

The WRS live paper and PDF page registries returned no matches by source ID 1808.10121 or exact phrase; 17 adaptive-Gibbs versions were unrelated. Diderot and AI Proof Watch live searches by source and title returned no matches. Conventional searches located the original papers and the December 6 Left to Solve proof, credited above. This is a bounded search, not a guarantee of novelty.

- [Arbitrary irregular regularly varying target weights, exact threshold, speed and frozen exponential clock](General-RV-Targets.md)

- [Borderline and nonsummable targets, all positive decay indices, marginal clock and MGF threshold](Borderline-And-Nonsummable-Targets.md)

- [Unified frozen clocks at all macroscopic levels: diffusion versus exponential initiation, exact joint laws](All-Macroscopic-Levels-Clock.md)

## Consolidated manuscript

[10-page PDF](Birth-Death-Clocks.pdf) · [LaTeX source](Birth-Death-Clocks.tex). Consolidates the independently audited general positive-decay escape phase, conditional speed, frozen clocks and moments into one self-contained manuscript; the finer inverse-square LIL theorem remains in its separate companion. Independent source-fidelity review and two-pass PDF compile/render inspection passed. This is not formal Lean verification or human peer review.
