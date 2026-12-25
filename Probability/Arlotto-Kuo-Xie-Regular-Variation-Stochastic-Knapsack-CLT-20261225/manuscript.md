# A single reoptimization suffices for the Gaussian regime of the stochastic knapsack under arbitrary regularly varying small-weight laws

Research manuscript, 25 December 2026. Two independent internal mathematical audits passed; no external peer review or formal verification is claimed. This is a direct generalization of the precise fixed-capacity smooth-density CLT of Arlotto–Kuo–Xie (November 27, 2026 working-paper date), not a first claim of the variance ratio or the original smooth-case CLT. The new scope is an arbitrary locally regularly varying CDF with no convergence rate, including purely atomic positive weights, varying capacities, and explicit **one-update** policy whose count agrees with the realized offline fluid dual at the fluctuation scale in mean square. The optimal policy and every sufficiently mean-near-optimal policy consequently have the same CLT. We do not claim optimal-policy variance from mean closeness alone. Earlier Boshuizen–Kertz online/offline weak comparison and its static-threshold limit, and the recent general online resource allocation results, are credited in §7; full older and SSRN texts were not accessible, so absolute priority is not asserted.

## 1. Setup and theorem

Let W_i be iid nonnegative weights, allowing W_i=+infty for a missing item. Each accepted finite item is worth one and consumes its weight. It must be accepted or rejected at observation time. Let N_0=sum_(i<=n) 1{W_i=0}; p0=P(W_i=0). Write

    F(y)=P(0<W_i<=y), y>0.

Suppose F is regularly varying at zero with index θ>0:

    F(uy)/F(y) → u^θ as y↓0, every fixed u>0.                  (1)

Assume F(y)>0 for sufficiently small positive y. No positive density, no monotonicity of a density, no rate of convergence, no fixed pure-power prefactor. Jumps may accumulate at zero. Let capacity x_n>0 obey x_n/n→0. Define I(r)=E[W 1{0<W<=r}], choose the generalized inverse r_n=inf{r>0:I(r)>=x_n/n}, and put m_n=nF(r_n). In the sequel assume

    m_n→∞.                                                    (2)

For large n, r_n is finite positive, r_n→0, I(r_n-)<=x_n/n<=I(r_n). At an atom r_n choose acceptance probability so that a tentative (unconstrained) threshold accepts W<r_n and a suitable fraction of W=r_n, with positive weight mean exact x_n/n. We always accept zero-weight items in the constructed policy. Let A_n denote optimal expected total selected count and M_n the random offline maximal total selected count. For a feasible nonanticipating policy denote its selected count by L_n.

Define the random positive-item fluid dual

    Z_n = x_n/r_n + Σ_(i<=n) 1{W_i>0}(1−W_i/r_n)_+,
    Q_n=E Z_n,
    v_θ=2/[(θ+1)(θ+2)].                                      (3)

At W=+infty the positive part is zero. Then Q_n~m_n. On each realization, every valid total count is <=N_0+Z_n, and

    (Z_n−Q_n)/sqrt(m_n) ⇒ N(0,v_θ),
    Var(Z_n)/m_n → v_θ.                                      (4)

**Theorem.** Under (1)–(2),

    np0+Q_n−A_n=o(sqrt(m_n)).                                 (5)

Every sequence of feasible nonanticipating policies with

    A_n−E L_n=o(sqrt(m_n))                                    (6)

satisfies

    (L_n−N_0−Q_n)/sqrt(m_n) ⇒ N(0,v_θ).                        (7)

This includes the optimal policy. Moreover, there is a simple explicit one-reoptimization policy L_n^2step such that

    E[(N_0+Z_n−L_n^2step)^2]/m_n →0.                           (8)

Consequently the offline maximum obeys the same mean-square comparison and

    (M_n−N_0−Q_n)/sqrt(m_n) ⇒ N(0,v_θ),
    Var(M_n−N_0)/m_n →v_θ,
    Var(L_n^2step−N_0)/m_n →v_θ.                              (9)

For each of these three CLTs one may replace Q_n by E(L_n−N_0) for the relevant policy or offline count. If p0=0 these are statements about the actual counts, with exact leading variance for the proposed policy and offline count. If p0>0 then for any policy (6) and for offline, (7) is jointly asymptotically independent of the ordinary zero-count CLT

    (N_0−np0)/sqrt(n) ⇒ N(0,p0(1−p0)).

Here (7) isolates the positive-item scale, which is smaller than sqrt(n). Since p0<1 by (1), the zero-count variance is nondegenerate when p0>0.

The new policy uses initial threshold r_n for the first n−k_n observations, with k_n=ceil(n m_n^(-1/8)). At the update, recompute one threshold for residual capacity and k_n observations. Each of the two stages uses the static feasible rule that stops accepting positive items after the first tentative positive acceptance that would overflow that stage's remaining capacity; it still accepts zeros. We give exact details in §4. Thus the rule is computationally a pair of one-dimensional deterministic fluid inverse solves and independent tie randomness, not a Bellman recursion or repeated reoptimization. No uniform convergence rate over the entire class (1) is claimed.

## 2. Fractional fluid dual and the rare-item scale

Fix a budget per period μ>0 small. Let r be its inverse I threshold. With a tie lottery at r, define tentative positive acceptance A(W,U) (independent U uniform on [0,1]) by:

* W<r and W>0: accept;
* W=r: accept with probability a=(μ−I(r-))/(I(r)−I(r-)) if denominator positive;
* W>r or W=0: do not count as tentative positive acceptance.

At a continuity point the atom rule has no effect and I(r)=μ. The dual value function per period at budget μ is

    H(μ)=inf_(λ>=0){λμ+E[1{W>0}(1−λ W)_+]}.

For λ=0 the term for finite weights means 1 and for infinite weights 0; equivalently restrict to positive λ and take infimum. For our small μ the minimizer is λ=1/r. Indeed the fractional acceptance just defined has exact expected weight μ and initially accepts precisely the strictly positive hinge (with arbitrary tie), so its count probability p satisfies

    p = μ/r+E[1{W>0}(1−W/r)_+] = H(μ).

The second equality follows from the dual upper bound for any fractional acceptance, simultaneously all λ>0. This also proves concavity and the supporting-line bound

    H(ν)<=H(μ)+(ν−μ)/r.                                      (10)

For arbitrary feasible realized subset of positive weights the same termwise dual upper bound gives count<=x/r+Σ hinge. Intersect with the random zero count to get (3) and the pathwise upper bound.

Here we derive needed regular-variation consequences, avoiding a density. From Stieltjes integration by parts,

    I(r)=rF(r)−∫_0^r F(y)dy
        ~ [θ/(θ+1)] r F(r).                                 (11)

For the integral substitute y=ru; F(ru)/F(r)≤1, converges to u^θ, dominated convergence. Thus I is regularly varying at zero with index θ+1. Its jumps are negligible relative to I or F: F(r-)/F(r)≥F(ur)/F(r) for any fixed u<1, and let u↑1; analogously I(r-)/I(r)→1. Therefore generalized inverse cutoff at μ satisfies I(r)~μ as μ→0, and its threshold acceptance probability p obeys F(r-)<=p<=F(r), so p~F(r). In particular

    x_n/r_n ∼ [θ/(θ+1)] m_n,
    Q_n=n p_n∼m_n,
    m_n/n→0.                                                (12)

Every fixed ratio range 0<c≤ν/μ≤C<∞ has inverse cutoffs r(ν)/r(μ) bounded above and below uniformly for sufficiently small μ, by (11) and comparison at fixed scalar multiples of r. The ratios approach one when ν/μ→1, using comparisons at (1±η)r for arbitrary fixed η>0 and I(r)~μ. These facts hold for the generalized inverse, even when I has intervals of constancy or jumps. Similarly if r'/r→1 then F(r')/F(r)→1, by monotonic sandwich at fixed multiples; uniform bounded ratios of thresholds give uniform bounded ratios of their F values via (1).

Compute the hinge's second moment by Stieltjes integration by parts:

    E[(1−W/r)_+² 1{W>0}]
      =2∫_0^1 (1−u) F(ru)du
      ~ [2/((θ+1)(θ+2))]F(r).

The same argument gives mean ∼F(r)/(θ+1). Its squared mean is o(F(r)), as F(r)→0. Thus (4) follows from variance addition and the independent triangular-array Lindeberg CLT: hinge variables are bounded by one, total variance ~v_θ m_n→∞. For joint convergence with zero counts, each summand's covariance with the zero indicator is −p0 times its hinge mean because hinge is restricted to positive weights. After normalizing the summed covariance by sqrt(nm_n), the absolute value is O(sqrt(m_n/n))→0. Any fixed linear combination of the two normalized scalar sums has vanishing maximal summand size and the limiting covariance matrix diagonal, so the joint CLT follows by Cramér–Wold. This also covers p0=0 trivially.

## 3. Static-stage overflow estimate

An elementary lemma quantifies the cost of using a single planned threshold on k observations with exact expected total weight x=kμ. Use independent threshold lotteries. Let J_i∈{0,1} be the tentative positive-selection indicators, Y_i=W_i J_i∈[0,r] (set zero if J_i=0), and p=E J_i, μ=E Y_i. The unconstrained sum S=ΣY_i has mean x and variance <= k r² p. Implement the feasible rule until the first tentative weight causing accumulated positive weight to exceed x; then reject that and all later tentative positive items. Zero weights always accepted regardless. Define τ as first such index in {1,...,k}, or ∞ if no overflow, in terms of the *planned* sequence. Let D be the number of tentative positive selections lost. Then

    E D² <= C(1+k p)                                         (13)

whenever μ≥c r p for a fixed c>0, with C depending only on c. This ratio condition is guaranteed for all small μ by (11)–(12).

Proof: on overflow, D=1+Σ_(i>τ) J_i. Given τ and data through it, the remaining indicators are independent Bernoulli(p), so their second moment equals p(1−p)(k−τ)+p²(k−τ)². If no overflow set remaining count length zero. Write U=(k−τ)_+, interpreted as zero for τ=∞. The nonnegative tail mass T=Σ_(i>τ)Y_i on overflow satisfies T<= (S−x)_+ since planned prefix through τ already exceeds x. Given the stopped history, E T=μ U; conditional Jensen yields

    μ² E U² <= E T² <= E(S−x)_+² <= k r² p.

The expectation of p U is bounded by 1+p² E U². Consequently E D²<=C'[1+(p/μ)² k r² p], proving (13). This argument explicitly stops after overflow rather than skips that item and continues; a skip policy could only improve its own count but is not needed for the exact construction. If k finite or μ outside local range, this lemma is only applied when ratio condition holds; the constructed policy handles other states by arbitrary feasible rejection.

For the same stage let random dual Z_r(x)=x/r+Σ_i hinge_r(W_i). With the lottery completion, hinge_r(W_i)=J_i(1−W_i/r) for positive finite weights even at ties, and zero weights are excluded. Thus

    Z_r(x)=Σ_i J_i+(x−S)/r.

If L is the positive count actually accepted by the static overflow-stop rule, Z_r(x)−L=D+(x−S)/r is nonnegative by the dual inequality, and hence

    E[Z_r(x)−L]^2 <= 2E D²+2 Var(S)/r² <= C''(1+kp).         (14)

Here square notation means E[(Z_r−L)^2]. No smoothness of F used.

## 4. The two-stage construction and the mean-square estimate

Suppress subscript n for r,x,m. Set k=ceil(n m^-1/8), δ=k/n, so δ→0 and δ sqrt(m)→∞, k→∞. Let n1=n−k, and x0=kx/n=δx. At the first stage use cutoff r and its original lottery, but enforce feasibility with total capacity x as in §3. Record the remaining capacity x' after this stage.

For analyzing the rule, let Y_i denote planned first-stage weights even after a possible overflow; one may use independent lotteries for all observations irrespective of acceptance, which does not violate nonanticipation. Write S1=Σ_(i<=n1)Y_i, N1=Σ_(i<=n1)J_i. The planned mean E S1=n1 x/n=x−x0, variance O(r²m), and centered fourth moment O(r⁴(m²+m)) by expanding independent centered bounded variables (the sum of fourth moments is O(r⁴m) and sums of pairs of second moments O(r⁴m²)).

Define the good event

    E_n={|S1−(x−x0)|<=x0/2}.

By Bernstein for sums bounded by r, using x0/r=Θ(δm),

    P(E_n^c)<=2 exp(−c δ² m),                                 (15)

for a fixed c>0 and large n. Since δ≥m^-1/8, this is exponentially negligible in m^3/4. On this event S1≤x−x0/2<x, so no first-stage overflow at all; cumulative weights nonnegative ensure all planned first acceptances are made. Then x'=x−S1 lies in [x0/2,3x0/2], and

    x'/x0=1+o_P(1) on E_n,

because E(S1−ES1)²=O(r²m), x0=Θ(rδm). After the first stage, if x' belongs to this interval, compute local cutoff r'=r(x'/k) with fractional tie acceptance and use the static overflow-stop rule at budget x' for the last k periods. If not, reject all remaining positive items. Any finite exceptional n where inverse conditions fail can use a trivial feasible rule. On E_n, μ'=x'/k is between μ/2 and 3μ/2 and tends to zero uniformly, so all these inverse conditions hold for large n. By §2, on E_n the ratio r'/r is bounded above and below by fixed constants, converges in probability to one, and k p'<=Cδm where p' is its tentative acceptance probability. These assertions use only regular variation and Chebyshev; no rate of inversion or density.

Let L^+ denote actual positive count. On E_n,

    Z_n = N1 + Z_{2,r}(x'),
    L^+ = N1 + L_2,

where Z_{2,s}(x')=x'/s+Σ_(i>n1) hinge_s(W_i), and L_2 is the second-stage count. The first identity uses hinge_r=J(1−W/r), exact also at ties. Decompose

    Z_n−L^+
      = [Z_{2,r}(x')−Z_{2,r'}(x')]
        +[Z_{2,r'}(x')−L_2].                                (16)

Conditional on the first-stage history and E_n, the second-stage observations and lotteries are independent of past. By (14) and k p'<=Cδm, expectation of the square of the second bracket, restricted to E_n, is O(1+δm)=o(m). We show the first bracket has square o(m) as well.

Its conditional mean is the tangent deficit of the fluid function kH(x'/k) relative to initial slope 1/r. Indeed E Z_{2,r'}(x')=kH(x'/k), E Z_{2,r}(x')=kH(μ)+(x'−x0)/r. By (10) at μ and μ':

    0≤ E[Z_{2,r}−Z_{2,r'} | first stage]
      ≤ |x'−x0| |1/r−1/r'|.                                (17)

This follows by supporting at μ' to bound kH(μ)≤kH(μ')+(x0−x')/r', then subtract. On E_n its square is bounded by C |S1−E S1|²/r² times bounded factor |r'/r−1|². After dividing by m, expectation tends zero by uniform integrability of |S1−ES1|²/(r²m) from the fourth moment above, and factor→0 in probability. This proves mean-square negligibility of the conditional mean with no assumption of local smoothness of H.

For conditional variance, hinge difference vanishes for W>max(r,r'), and for finite positive W≤max(r,r') its magnitude is at most W|1/r−1/r'|<=C|r'/r−1| on E_n. Thus

    Var(Z_{2,r}−Z_{2,r'} | first stage)
      <= C k F(max(r,r')) |r'/r−1|²
      <= C δm,

using bounded ratio and (1). Since δ→0 this is o(m), uniformly on E_n. Conditional deterministic capacity terms have no variance. Equations (17) and this bound prove the desired first bracket estimate.

Finally on E_n^c, every feasible L^+ is nonnegative and Z_n−L^+ lies in [0,Z_n] by duality. Here Z_n<=x/r+Σ 1{0<W_i<=r}. The count on the right is Bin(n,F(r)); its fourth moment is O(m⁴) for m→∞ by factorial moment expansion, and x/r=O(m). Hence E Z_n⁴=O(m⁴). By Cauchy–Schwarz and (15),

    E[(Z_n−L^+)² 1_{E_n^c}]/m
       <= O(m) exp(−c' δ²m) →0.

Combining the good-event estimates from (16) and bad event yields E(Z_n−L^+)²=o(m). Since all zero weights are accepted independently of stage stopping, L_n^2step=N_0+L^+. This proves (8) for the explicit δ choice, not a law-dependent unquantified diagonal existence schedule.

## 5. Consequences by the realized dual sandwich

For every feasible policy even with randomization, and for offline maximum,

    L_n <= M_n <=N_0+Z_n.

The proposed online policy gives the lower bound L_n^2step<=M_n pathwise on the same sequence. Thus

    0<=N_0+Z_n−M_n<=N_0+Z_n−L_n^2step,

and (8) transfers to offline in mean square. Cauchy–Schwarz gives expected comparison o(sqrt(m_n)); the optimal expected online count is at least the constructed policy expectation and at most np0+Q_n, proving (5). For any (6),

    0<=E(N_0+Z_n−L_n)
      = np0+Q_n−A_n + A_n−E L_n
      = o(sqrt(m_n)).

By nonnegativity and Markov, (N_0+Z_n−L_n)/sqrt(m_n)→0 in L1, not necessarily L2. Combine with (4) and its joint zero limit to obtain (7) and its joint assertion. The mean of L_n−N_0 differs from Q_n by o(sqrt(m_n)), giving centering equivalence. For the specific policy and offline, L2 comparison ensures exact second-moment convergence about Q_n: expand square against Z_n−Q_n whose normalized variance is bounded and convergent; Cauchy–Schwarz kills the mixed term. Thus (9), also with mean centering. For arbitrary initial mean-near-optimal policies, rare intentionally forfeited runs can preserve CLT but inflate variance; no corresponding variance assertion is made here. In particular optimal-policy variance beyond known smooth settings is not established by this argument.

## 6. Concrete scope beyond local pure powers

This includes c fixed (any c>0), because x_n=c and r_n→0 imply m_n~[(θ+1)/θ]c/r_n→∞. It also includes growing capacities x_n=o(n) or shrinking ones for which m_n→∞. In particular no finite bound on the capacity sequence itself is required. If sparse shrinking budgets leave bounded m_n the Gaussian regime is not asserted. For F(y)=a y^θ L(1/y), a>0 and slowly varying L (possibly not tending to any constant), the result uses the exact inverse of I and exact Q_n, not necessarily the leading pure power as center at CLT precision. This distinction matters when slowly varying factors approach their asymptotic behavior very slowly.

Purely atomic examples: let r_j=1/j and P(W=r_j)=C[j^-θ−(j+1)^-θ], j>=1 with C in (0,1], putting excess probability at W=2 or +infty. Then F(y)∼C y^θ, even though no density exists in any interval near zero. More irregular slowly varying examples follow by taking masses F_ref(r_j)−F_ref(r_{j+1}) for a locally increasing reference F_ref(y)=a y^θ L(1/y) and a positive r_j↓0 with consecutive ratio→1. The induced CDF is equivalent to F_ref by monotone sandwich, so the entire result applies with atom lotteries. A p0 atom at zero can be added separately. The earlier local-power CDF logarithmic correction manuscript is not a dependency; here no O(log n) gap, no constant-gap source fully reoptimized policy theorem, and no exact second term in the mean is claimed.

## 7. Primary source and existing work

* A. Arlotto and X. Xie, Logarithmic regret in the dynamic and stochastic knapsack problem with equal rewards, Stochastic Systems (2020), DOI10.1287/stsy.2019.0055, arXiv1809.02016, derive logarithmic regret under typical continuous assumptions and conclude with two constant-gap questions. Those more precise questions are not answered here for general RV.
* A. Arlotto, Y.-T. Kuo and X. Xie, Reoptimization in the DSKP: from near-optimality to distributional equivalence, working paper dated November 27, 2026, https://people.duke.edu/~aa249/ArlottoKuoXie-KnapsackCLT.pdf, exact §4 Definition1, equations (9)–(10) physical p9, Theorem1 p11, is the central direct prior. Definition1 assumes positive differentiable density f near zero, w f'(w)≥−f(w), and |F(w)/(w f(w))−1/r|≤M_F w^(3/4), yielding F(w)=A w^r(1+O(w^(3/4))). Theorem1 at fixed capacity proves the CLT for both optimal and reoptimized heuristic with exact coefficient 2/[(r+1)(r+2)] when normalized by sqrt(TF(ε_T)). Their proof uses derivative approximation, martingale CLT and transfer via offline/logarithmic regret bound, as introduction and §4 explicitly state. Thus neither the smooth-case limit nor its coefficient nor the principle of transfer from a common upper bound is new. Our one-reoptimization policy with explicit mean-square dual comparison covers arbitrary RV CDF, varying capacity, no smoothness or rate, and arbitrary mean-near-optimal policies. We do not assert the exact continually reoptimized heuristic's CLT for the full RV class.
* Frans A. Boshuizen and Robert P. Kertz, Smallest-fit selection of random sizes under a sum constraint: weak convergence and moment comparisons, Adv Appl Probab31(1) (1999),178–198, DOI10.1239/aap/1029954272, direct publisher abstract https://www.cambridge.org/core/journals/advances-in-applied-probability/article/abs/smallestfit-selection-of-random-sizes-under-a-sum-constraint-weak-convergence-and-moment-comparisons/8ECA59703578ECBABD52645272C6D1B0 explicitly treats joint online/offline weak comparison for good policies and varying budgets, with appropriate distributional conditions. Their full paper was not accessible. AKX2026 pp3–4 directly identifies their uniform-case nonadaptive static threshold limit as non-Gaussian and documents larger variance; we credit their earlier offline/online comparison and static law. No claim first offline CLT or first varying-budget limit. The precise overlap with arbitrary positive atoms and the present one-update Gaussian mean-square comparison requires full prior text verification. 
* Coffman–Flatto–Weber, Adv Appl Probab19(2) (1987),454–473, prove leading pure-power optimal mean, and Bruss–Robertson, Adv Appl Probab23 (1991),612–623, give the classical prophet upper bound. Rhee–Talagrand, J Appl Probab28 (1991),919–923, study distributional threshold selection and near optimal mean. All fluid/threshold antecedents credited.
* Chen Chen, Yilun Chen, Wenjia Wang and Jiawei Zhang, Online Resource Allocation: Logarithmic Corrections and Constant Optimality Gaps, SSRN7515319, DOI10.2139/ssrn.7515319 (2026), prove common logarithmic correction and O(1) gap of dynamic fluid policies under nondegeneracy assumptions according to the abstract; precise overlap with vanishing per-period budget and nonsmooth RV not checked because full manuscript inaccessible. This result is not an original claim of all-scope logarithmic correction. 
* Karamata-type integration, generalized inverse regular variation comparisons, duality, Bernstein, Wald/Jensen at stopping and the independent CLT are all standard tools; the proof is supplied self-contained except these classical probability facts.

Internal repository exact source1809.02016 screened previously; the separate local pure-power logarithmic manuscript is known internal companion. Conventional primary exact author/title searches find the direct prior above and no matching single-update general RV L² theorem, subject to access limits. Independent direct WRS catalogue searches for Reoptimization in DSKP, stochastic knapsack near optimal policy central limit theorem regular variation, and smallest fit selection random sizes weak convergence all returned zero. This does not resolve the accessible older abstract’s precise scope, nor establish priority. No external review or Lean verification. Two independent internal mathematical audits passed.
