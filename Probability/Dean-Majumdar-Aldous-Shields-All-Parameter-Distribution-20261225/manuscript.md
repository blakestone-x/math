# Exact limit distributions throughout the Aldous–Shields tree-growth transition

Research result, December 25, 2026. Independently mathematically reviewed by two separate skeptical audits (links below); direct catalog and internal screening completed provisionally. No external peer review or formal machine verification. Dean and Majumdar (2006), arXiv:cond-mat/0510429, §V p16, obtained the variance phase transition and explicitly left the distribution outside two exactly solved parameter values as a challenging problem. We determine it for every c>1 and integer branching m≥2, including the critical point. The older Aldous–Shields Gaussian diffusion for binary-tree profiles above the transition, and the Dean–Majumdar mean/variance exponents and special cases, are prior, not claimed here. Our result concerns the total number of occupied vertices at deterministic time; it is not an assertion for Euclidean finite-dimensional lattice growth or for size-stopped trees.

## 1. Model and conclusions

Rooted full m-ary tree, initially empty. Each available vertex at depth l has independent exponential waiting time with rate c^{-l}; children become available at the parent's occupation. Let E_v be iid Exp(1), T_v=Σ_{u ancestor of v, including v} c^{|u|} E_u, A_v=T_v−c^{|v|}E_v, and N(t)=Σ_v 1{T_v≤t}. Write M(t)=EN(t), α=log_c m, n=floor(log_c t), τ=t/c^n∈[1,c). Use h(x)=0 for x<0, h(x)=1+mM(x/c) for x≥0. Let B=Σ_{j≥1}c^{-j} E_j (independent Exp(1) terms), S=E_0+B, and f_S its continuous positive density on (0,∞). Define

    P(τ)=Σ_{r∈Z}(m/c)^r f_S(τ c^{-r}).

The series is positive continuous on [1,c] and P(c)=(m/c)P(1). Uniformly in τ∈[1,c],

    M'(c^nτ)/(m/c)^n = P(τ)+o(1).               (1)

The following limits use the exact mean, no approximate centering.

**Theorem.** 
(a) For 1<c<sqrt(m) (α>2), on the original iid clock space,

    (N(t)−M(t))/M'(t) → Z in L²,
    Z=−Σ_{l≥0}(c/m)^l Σ_{|v|=l}(E_v−1).       (2)

The series converges in L² and a.s., is nondegenerate strictly non-Gaussian, and has moment-generating function in a neighborhood of zero

    E exp(sZ)=Π_{l≥0} [exp(s (c/m)^l)/(1+s (c/m)^l)]^{m^l},  s>−1.

In particular for integer k≥2 its cumulants are

    κ_k(Z)=(-1)^k (k−1)!/[1−c^k/m^{k−1}],

and

    Var(N(t))∼ M'(t)^2/(1−c²/m).              (3)

(b) For c=sqrt(m) (α=2),

    (N(t)−M(t))/(M'(t) sqrt(log_c t)) ⇒ N(0,1),
    Var(N(t))∼ M'(t)^2 log_c t.                (4)

(c) For c>sqrt(m) (α<2), put g(x)=Var_E[h(x−E)], E Exp(1). Define

    V(τ)=Σ_{r∈Z} m^r E_B g(τ c^{-r}−B).       (5)

This is finite, strictly positive, continuous on [1,c], with V(c)=m V(1). Uniformly in τ,

    Var(N(c^nτ))/m^n = V(τ)+o(1),
    (N(t)−M(t))/sqrt(m^n V(τ)) ⇒ N(0,1).       (6)

Equivalently along any subsequence τ→τ_0, m^{-n/2}(N(t)−M(t)) has Gaussian limit variance V(τ_0). Thus standardization by true variance gives a unique Gaussian limit throughout α≤2, and by true variance at α>2 gives the standardized explicit non-Gaussian law in (2). Formulas (1), (3)–(6) retain logarithmic phase instead of suppressing potential periodic functions. No claim that these positive periodic profiles are nonconstant for every parameter.

For c=m the total rate is exactly one since each available vertex weight m^{-l} is replaced by m times m^{-(l+1)} upon occupation; N(t) is a rate-one Poisson process (prior). At c=1 the total rate after N jumps is 1+(m−1)N, giving classical linear pure-birth/negative binomial law (also prior). The theorem fills all remaining c>1, including critical. For c<1 a fixed infinite ray has finite occupation-time sum almost surely, so the untruncated process is explosive; no finite-count limit law asserted there.

## 2. Exact expectations and uniform estimates

Let S_l=Σ_{j=0}^l c^{-j} E_j with independent standard exponentials. Along a single path, T_v/c^l has law S_l, and A_v/c^l has law B_l=Σ_{j=1}^l c^{-j}E_j with B_0=0. These converge monotonically under a common coupling to S and B, both finite a.s. B has a continuous distribution since its first term has continuous law and is independent of remainder. For any positive x, P(B<x)>0: choose finite K so the remaining expected tail is below x/4, require tail≤x/2 using Markov and each of finitely many initial terms <x/(2K). Hence f_S(x)=e^{-x} E[e^B 1{B≤x}] is strictly positive and continuous for x>0, and continuous at zero with value zero.

The density f_l of S_l on x>0 is

    f_l(x)=e^{-x} E[e^{B_l}1{B_l≤x}].

For every l and x>0, f_l(x)≤C e^{-x/2} since E exp(B_l/2)≤Π_{j≥1}(1-c^{-j}/2)^{-1}<∞. For each fixed integer K≥1 and l+1≥K, f_l(x)≤C_K x^{K-1}: convolve bounded densities of first K exponential terms and remaining probability measure, bounded by product of rates times simplex volume x^{K-1}/(K−1)!. Likewise B_l for l≥K satisfies P(B_l≤x)≤C_K x^K. All bounds hold for the limits. Moreover f_l→f_S uniformly on compact subsets of (0,∞): using the displayed formula, distribution convergence B_l→B and continuity, uniform convergence of bounded truncated exponentially weighted distribution functions on compact intervals follows by the usual finite grid monotonicity argument. One may apply monotonicity to x↦E[e^{B_l}1{B_l≤x}], and check its pointwise convergence by bounded convergence under the common coupling.

For every fixed t, N(t) has finite second moment by Minkowski in L²:

    ||N(t)||_2 ≤ Σ_{l≥0} m^l P(S_l≤t c^{-l})^{1/2}<∞,

since for arbitrary fixed K and l+1≥K, integrating density bound gives P(S_l≤x)≤C_K x^K; choose c^{K/2}>m. In particular nonexplosion. Similar holds for every fixed finite moment with larger K. Termwise expectation and differentiation are justified on compact positive t intervals by the same polynomial bound with K large (tail uniform); thus

    M(t)=Σ_{l≥0} m^l P(S_l≤t c^{-l}),
    M'(t)=Σ_{l≥0}(m/c)^l f_l(t c^{-l}).

M extends continuously to zero, M(0)=0, and M' is bounded near zero by uniform derivative convergence. Substitute l=n+r at t=c^nτ and divide by (m/c)^n. For r≤0 the bound C(m/c)^r exp(-c^{-r}/2) is summable; for r>0 and n+r≥K−1 use C_K(m/c)^r c^{-r(K−1)}, summable with K large. Uniform convergence on τ∈[1,c] now proves (1); strict positivity from r=0 and compactness. Index shifting gives endpoint P(c). It follows there are positive constants bounding M'(t)/t^{α−1} above and below for all sufficiently large t, and

    M'(t) ≤ C(1+t^{max(α−1,0)})  for t≥0.

For any integer l≥0 with t/c^l→∞,

    M'(t/c^l)/[(c/m)^l M'(t)]→1,               (7)

uniformly over l with t/c^l≥R as R→∞, since both have same τ and (1) is positive uniform. Also h'(x)= (m/c)M'(x/c) for x>0, so h'(x)/M'(x)→1. More generally h'(x-b)/M'(x)→1 uniformly for b in any fixed bounded interval as x→∞. To see the latter even near a phase boundary, extend P to positive phase by scaling (or define the continuous 1-periodic function M' asymptotically divided by t^{α−1} using P(c)=c^{α−1}P(1)); bounded physical shifts change log phase by o(1), and continuity on compact phase circle suffices. The proof includes α<1.

## 3. Independent-clock Doob decomposition

Let F_l be sigma-field of all E_v at depths ≤l, F_{-1} trivial. All ancestor clocks of a vertex at level l are known given F_{l−1}. Conditional on arrival A_v, its local tree has time x=(t−A_v)/c^l. If its own clock E_v is now revealed, its expected contribution is h(x−E_v). Therefore the level-l increment is exactly

    D_l(t)=E[N(t)|F_l]−E[N(t)|F_{l−1}]
          =Σ_{|v|=l} d_v(t),
    d_v(t)=h(t/c^l−A_v/c^l−E_v)
           − E_E h(t/c^l−A_v/c^l−E).         (8)

This follows by partitioning descendants according to their unique depth-l ancestor; vertices at smaller depth are already determined and cancel. Even if arrival is after t, h vanishes. Conditional on F_{l−1}, the d_v at level l are independent, centered. The full sigma field determines N, L² integrability proved, so

    N(t)−M(t)=Σ_{l≥0}D_l(t) in L²,
    Var N(t)=Σ_{l≥0} m^l E g(t/c^l−B_l).     (9)

No unproved independence between levels is used; increments are orthogonal.

Uniform bounds: for x≤0, g(x)=0. On 0≤x≤1, g(x)≤C since h on [0,1] bounded. For x≥1, compare h(x−E) with deterministic h(x); h has jump 1 at zero, and right derivative bounded by C(1+x^{max(α−1,0)}) over [0,x]. Thus

    |h(x−E)−h(x)| ≤ 1+C(1+x^{max(α−1,0)})E,
    g(x)≤C(1+x^{2 max(α−1,0)}).              (10)

This also holds for all positive x with adjusted C. In particular for l≤n, t/c^l≥1, E g(t/c^l−B_l)≤C(t/c^l)^{2 max(α−1,0)}. For l>n, t/c^l≤1 (if τ=c endpoint equality), E g≤C P(B_l≤t/c^l)≤C_K(t/c^l)^K for l≥K. Consequently

    Σ_{l>n} E D_l² ≤ C m^n                       (11)

for all large n; choose c^K>m. The last expression follows substituting l=n+r and summing geometric m^r c^{-Kr}.

## 4. Large remaining time: reduction to linear independent clock noise

For α≥2 we strengthen (8). Put u=t/c^l≥R. Under the common coupling B_l≤B, all B_l are uniformly tight. The own E_v independent Exp(1). Define

    e_v=[h(u−B_l−E_v)−h(u−B_l)]/M'(u)+E_v.

For bounded B_l,E_v, the derivative ratio above gives e_v→0 uniformly as u→∞. For arbitrary B_l≥0 and E_v≥0, use (10) and the derivative bound on [0,u] (plus jump at zero), yielding |e_v|≤C(1+E_v) uniformly in l,u≥R0; if u−B_l<0 both h terms vanish. Truncating B_l and E_v, with B_l independent of own E_v, proves E e_v²=o(1) uniformly in l as u≥R→∞. Conditional centering and Jensen yield

    E{d_v(t)+M'(u)(E_v−1)}² = o(M'(u)^2)       (12)

uniformly in l. By (7), replacing M'(u) by (c/m)^l M'(t) preserves uniform relative error. Both the residual and leading term are conditionally centered on previous levels, and residuals within same level are independent given previous levels. Hence for any depth cutoff L≤n with c^{n−L} large,

    E | [Σ_{l=0}^L D_l(t)]/M'(t)
         + Σ_{l=0}^L(c/m)^l Σ_{|v|=l}(E_v−1) |²
       ≤ ε(c^{n−L}) Σ_{l=0}^L (c²/m)^l,       (13)

where ε(R)→0. This is the crucial actual L² comparison; no heuristic central limit recursion.

When α>2, c²/m<1. For l≤n, (10) yields

    E D_l² / M'(t)^2 ≤ C(c²/m)^l.

By (11), l>n contributions divided by M'(t)^2 are O(t^{2−α})→0. Choose fixed L, use (13) and then send L→∞, with both omitted tails bounded by geometric (c²/m)^L. This proves (2) on same clock space. Series a.s. convergence by independent centered summands with summable variance (e.g. martingale convergence). Its mgf formula: for each finite depth product use Exp mgf; logarithm Σ_l m^l[s a_l−log(1+s a_l)] with a_l=(c/m)^l is absolutely summable for fixed s>−1 because summand O(m^l a_l²). For equality to limit mgf choose p>1 close enough that ps>−1; then finite-depth mgfs at ps uniformly bounded, giving uniform integrability of exp(s Z_L). Positive s arbitrary no restriction. Taylor expansion near zero absolutely summable gives stated cumulants, third negative nonzero. L² convergence yields variance (3), as claimed. No all-moment convergence of normalized N claimed, only limit law all cumulants.

At α=2, c²=m and M'(t) comparable to t. Choose L=n−floor(sqrt n), n large. Comparison (13) gives o(n) squared residual. Remaining l≤n contribute O(n−L)=O(sqrt n) squared residual after dividing by M'(t)^2, using level orthogonality, and l>n contribution O(1) by (11). Independent linear approximation through L has variance L+1, and after dividing by sqrt n converges to N(0,1). For example Lyapunov third absolute sum normalized by n^{3/2} is bounded by C n^{-3/2} Σ_l m^l(c/m)^{3l} = O(n^{-3/2}), since c²=m and c>1. (The variance normalized by n tends one.) L² error divided by n tends zero, so Gaussian limit and normalized variance one. Since n∼log_c t, (4).

## 5. Gaussian small exponent regime with exact phase variance

Now α<2. From (10), for l=n+r≤n,

    E D_l²/m^n ≤ C m^r c^{-2r max(α−1,0)}.   (14)

This decays geometrically as r→−∞ because m>c^{2max(α−1,0)}: if α≤1 obvious, if 1<α<2 equivalent to c²>m. For r>0, (11) proof gives uniformly E D_{n+r}²/m^n≤C_K(m/c^K)^r, decays. Thus omitting levels outside n−J,...,n+J costs squared L² norm at most δ_J m^n with δ_J→0 uniformly in phase.

The function g is continuous on R, bounded on compact sets. Indeed for x≥0, its first and second moment are integrals ∫_0^x h(x−y)^j e^{-y}dy, j=1,2, equal to e^{-x}∫_0^x h(z)^j e^z dz, continuous and vanish at x=0. Thus g=0 on negative extends continuously there. For any fixed r, phase τ_j→τ, and l=n+r→∞, B_l→B in law gives

    E g(τ_j c^{-r}−B_l)→ E g(τ c^{-r}−B).

Combined with tail bounds (14) and late analog proves (5)–(6) variance convergence along every phase subsequence, hence uniform on compact phase interval. Uniform domination also gives continuity V. Since for x>0 the event E>x has positive probability giving h=0 and E<x gives h≥1, g(x)>0, and B has support arbitrarily near zero, r=0 term strictly positive. Hence V bounded away from zero on compact [1,c]. Reindex series gives V(c)=mV(1).

For distribution, fix phase subsequence τ_n→τ and finite J, and at a level l=n+r, r fixed, let

    Q_l=m^{-l}Σ_{|v|=l}g(τ_n c^{-r}−A_v/c^l).

We prove Q_l→E g(τ c^{-r}−B) in probability. Truncate ancestor clock sum to last K terms (l≥K), B_{v,K}=Σ_{j=1}^K c^{-j} E_{ancestor depth l−j}. For fixed K, grouping vertices by ancestor at depth l−K, the block averages over its m^K descendants are iid across the m^{l−K} groups, since their truncated clocks use disjoint subtrees. All bounded uniformly (g arguments at most fixed upper phase, negative g zero). Variance of average O(m^{−(l−K)}). Its expectation is E g(τ_n c^{-r}−B_K), hence converges at fixed K by continuity. Difference due to discarded terms has L¹ uniformly small as K→∞: expectation ≤ uniform modulus of continuity of g on (−∞,c^{1−r}] at shift δ, plus 2 sup g times P(A_v/c^l−B_{v,K}>δ), bounded by δ^{-1} Σ_{j>K} c^{-j} via Markov. g is uniformly continuous on this halfline because continuous and zero below zero. Take K large then δ appropriately small. B_K→B, giving claim.

At level l=n+r the conditional variance of m^{-n/2}D_l is m^r Q_l, converging in probability to deterministic v_r=m^r E g(τ c^{-r}−B). Each d_v uniformly bounded for fixed r and τ, since h is bounded on compact x≥0 and zero for x<0. Given F_{l−1}, sum independent centered variables with normalized largest absolute value O(m^{-n/2}); Taylor expansion of conditional CF at fixed real θ yields

    E[ exp(iθ m^{-n/2}D_l)|F_{l−1}]
       = exp(−θ² m^r Q_l/2)+o(1),

uniformly (third remainder ≤ C m^l m^{-3n/2}→0; log error of product uniformly negligible). The right side converges in probability and L¹ to exp(−θ² v_r/2). Iterating conditional expectations from maximum level downwards proves the fixed-band sum is asymptotically normal with variance Σ_{r=−J}^J v_r; prior levels in that band are F_{l−1}-measurable when conditioning, and conditional CF residual L¹ tends zero. No assertion of actual independence of all level sums. Finally omitted levels vanish uniformly in L² as J→∞ by (14) and late bound. Characteristic continuity (or convergence together) gives total m^{-n/2} centered normal variance V(τ). Any time sequence has phase convergent subsubsequence; V continuous positive, so full standardized CLT in (6). This argument applies to all α<2 and all integer m≥2 without assuming earlier binary diffusion theorem.

## 6. Exact source and prior limitations

D. S. Dean and S. N. Majumdar, Phase Transition in a Generalized Eden Growth Model on a Tree, J. Stat. Phys. 124 (2006), 1351–1376, DOI 10.1007/s10955-006-9193-9; arXiv preprint title Phase Transition in the Aldous-Shields Model of Growing Trees, cond-mat/0510429, https://arxiv.org/pdf/cond-mat/0510429 . Primary §V p16 directly inspected: model starts empty, rate c^{-l} at available depth l, variance phase α=log(m)/log(c)=2, exact distribution reported only c=m and c=1, remaining cases explicitly described as challenging. Their Gaussian α<2 and anomalous α>2 regimes and mean/variance powers including critical logarithm are prior. We give explicit lower-c limit variable and exact phase-aware variance, critical CLT and full proof across m. No new claim for phase transition discovery.

D. Aldous and P. Shields, A diffusion limit for a class of randomly-growing binary trees, PTRF 79 (1988) 509–542, https://www.stat.berkeley.edu/~aldous/Papers/me34.pdf . Primary Theorem2 directly checked: c>sqrt2 infinite-dimensional Gaussian profile diffusion. Prior normality for binary model in this regime and earlier growth results; our elementary deterministic-total-count proof and explicit variance phase formula for every m are complementary, not first binary Gaussian theorem.

K. Best and P. Pfaffelhuber, The Aldous-Shields model revisited (with application to cellular ageing), Electron. Commun. Probab.15 (2010),475–488, arXiv:1004.1581. Explicit profile expectations/covariances and finite-generation senescence results are prior. We do not claim first exact finite profile formula.

Conventional indexed search for Aldous–Shields c<sqrt(m) non-Gaussian limit, weighted exponential series, tree growth limit distribution, Dean–Majumdar phase transition found these primary/adjacent works and no exact explicit law (2) or critical CLT. Direct WRS catalog of 12,447 works: exact cond-mat/0510429, targeted 'Aldous Shields weighted exponential series growth limit' and 'Dean Majumdar phase transition tree' all zero; independent internal GitHub exact source and 'Aldous Shields growth' both zero. These searches are provisional and do not prove priority; no external verification.

## 7. Internal review record

The exact mathematical source reviewed was 17,934 UTF-8 bytes, SHA256 `2c5e025b43f17bd4f411aa09b1f1ea1ad537afa9d405847ef7b2061075edd1e4`. Two independent mathematical checks passed; this version changes status and audit links only. The [Director audit](audit-director.md) (2510 bytes, SHA256 `242b212970b9cb8bb997c0fa784b9f3f64a9f81d330c074c8de6a67e7260dbcb`) and [independent skeptical audit](audit-predual3.md) (8953 bytes, SHA256 `3272c577401e18f72ae9d0f29d9d63da36db8bda9a60e39f0c604effc3ca5d49`) reconstruct the clock decomposition and all three limiting regimes. The older variance transition, Gaussian binary profile, and exact endpoint laws remain credited. Priority beyond the stated searches remains provisional. 
