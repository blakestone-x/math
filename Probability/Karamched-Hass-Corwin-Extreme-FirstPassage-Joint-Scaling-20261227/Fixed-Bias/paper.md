# Fixed-bias discrete extreme first passage: exact joint scaling, cubic Brownian threshold, and defective-search phase

27 December 2026. Two independent internal mathematical audits passed after the documented derivative correction; priority provisional. This is a fixed homogeneous bias extension of Bhargav R. Karamched, *Entropic Collapse and Extreme First-Passage Times in Discrete Ballistic Transport*, New J. Phys. 28 (2026) 084603, DOI 10.1088/1367-2630/ae949c, arXiv:2601.03622v3 (submitted 20 July; PDF date 21 July 2026). In §5 physical p.17 the source explicitly leaves regimes of discrete/continuum coincidence and extensions to biased or heterogeneous rates open. We handle every fixed nearest-neighbor bias on the full integer line, not general heterogeneous networks. The symmetric case and classical ingredients are in the audited companion [symmetric parent paper](../paper.md). First-passage duality for biased walks is classical and appears explicitly in M. Radice and G. Cristadoro, *First-passage statistics of random walks: a general approach via Riemann–Hilbert problems*, J. Phys. A 58 (2025) 475002, DOI10.1088/1751-8121/ae1eb9, arXiv2507.11196. No discovery of that duality, ballot formula or classical inverse-Gaussian law claimed. The continuous-time biased lattice cubic Gaussian rate correction is also prior: Guillet–Roldán–Jülicher, New J. Phys. 22 (2020) 123038, [DOI 10.1088/1367-2630/abcf69](https://doi.org/10.1088/1367-2630/abcf69), arXiv:1908.03499 Appendix A (A7). The discrete many-searcher joint scaling and sharp threshold are the distinct claims.

## 1. Statement for bias toward the target

Let a walk start at 0 and take increments +1 with fixed probability p∈(1/2,1), −1 with q=1−p. Define μ=2p−1, σ²=4pq=1−μ², and τ_d=first hit d for integer d→∞. For N independent walks with N→∞, write T_j for the jth fastest, fixed j≥1, and ℓ=log N. Times lie on grid n=d+2k, k≥0; define F_d(n)=P(τ_d≤n). Also put
\[
I_p(v)=\frac{1+v}{2}\log\frac{1+v}{2p}+
\frac{1-v}{2}\log\frac{1-v}{2q},\quad v\in[\mu,1],\qquad
\kappa(v)=\frac12\log\frac{\sigma^2}{1-v^2}.
\]
The exact sequential intensity classification comprises:
- n<d: F=0.
- k fixed: \(F_d(d+2k)\sim p^d(pqd)^k/k!\).
- k→∞, v=d/n>μ and \(d(v-\mu)^2\to\infty\):
\[
F_d(n)\sim
\frac{v}{1-(1-v^2)/\sigma^2}
\sqrt{\frac{2}{\pi n(1-v^2)}}e^{-nI_p(v)} .
\tag{1}
\]
- If (v−μ)√d is bounded above, then F_d(n) is bounded below away from zero.

Thus every subsequential intensity NF→λ∈[0,∞] determines P(T_j>n)→\(\mathcal P_j(\lambda)=e^{-\lambda}\sum_{i=0}^{j-1}\lambda^i/i!\), with endpoint interpretations. Joint counts in disjoint intervals with finite intensity limits are independent Poisson in the limit.

### Region A: ℓ/d→0

For real t∈(d,d/μ), v=d/t, set
\[
H(t)=tI_p(v)+\tfrac12\log(\pi t(1-v^2)/2)
+\log(1-(1-v^2)/\sigma^2)-\log v .
\tag{2}
\]
Let b be the unique solution H(b)=ℓ in [d+2,d/μ) eventually, and a=1/κ(d/b). Then
\[
b=\frac d\mu-\frac{\sigma\sqrt{2d\ell}}{\mu^{3/2}}(1+o(1)),\qquad
a\sim\frac{\sigma\sqrt d}{\sqrt 2\,\mu^{3/2}\sqrt\ell}\to\infty,
\tag{3}
\]
and (T_j−b)/a converges to the jth point of the Poisson process on R with intensity e^z dz, with all positive absolute moments.

Let W be Brownian motion of drift μ and variance σ² per time. Its first-hit CDF at d is
\[
B_d(t)=\Phi((\mu t-d)/(\sigma\sqrt t))
+e^{2\mu d/\sigma^2}\Phi((-\mu t-d)/(\sigma\sqrt t)).
\]
Let b_B solve N B_d(b_B)=1 (unique) and \(a_B=2\sigma^2/((d/b_B)^2-\mu^2)\), eventually well-defined and positive for every joint sequence d,N→∞. Then the unmodified Brownian-centered/scaled law is valid for the discrete process if and only if
\[
d/(\log N)^3\to\infty.
\tag{4}
\]
When \(\ell^3/d\to r\in(0,\infty)\), the discrete law centered at b_B and scaled by a_B converges to the same jth Poisson extreme shifted right by
\[
\frac{(2\mu)^{3/2}}{3\sigma}\sqrt r,
\tag{5}
\]
including all absolute moments. If \(\ell^3/d\to\infty\) with ℓ/d→0, then the Brownian-normalized variable tends to +∞ in probability, though its leading fastest-time advance from d/μ still agrees with (3). The threshold (4) differs from the symmetric walk's d≫ℓ^{3/2} because a nonzero fixed drift yields a nonzero cubic local rate coefficient.

### Region B: ℓ/d→c∈(0,−log p)

The center (2) exists uniquely eventually; b/d→1/v_c where I_p(v_c)/v_c=c, μ<v_c<1. Set b_grid=d+2 floor((b−d)/2), r_N=b−b_grid∈[0,2). Along each subsequence r_N→r∈[0,2],
\[
P((T_j-b_{\mathrm{grid}})/2>z)\to
\mathcal P_j\big(e^{\kappa(v_c)(2z-r)}\big),\quad z\in\mathbb Z .
\]
All positive absolute moments converge. The centered law is lattice-phase dependent, not literally a continuous Gumbel.

### Region C: ballistic threshold and entropic hierarchy

Put c_* = −log p. If N p^d→∞, T_j−d→0 in every positive moment. In particular this holds when ℓ/d→c>c_* including divergence. If for some fixed k≥0
\[
N p^d(pqd)^k/k!\to\lambda\in(0,\infty),
\]
then T_j is concentrated asymptotically on d+2k,d+2k+2, with upper mass \(\mathcal P_j(\lambda)\) and lower its complement, and all positive moments of T_j−d converge.

More generally in ℓ/d→c_*, put k_* = min{k≥0:NF_d(d+2k)≥1}. This exists, k_*=o(d). Along subsequences:
(A) if NF at k_*→λ∈[1,∞), then (T_j−d)/2−k_* has limiting support {0,1}, with upper mass \(\mathcal P_j(\lambda)\);
(B) if NF at k_*→∞ and at k_*−1→η∈[0,1] (zero if k_*=0), the support is {−1,0}, with upper mass \(\mathcal P_j(\eta)\).
All moments converge on centered scales. Every sequence with oscillatory ℓ/d or intensity admits the corresponding subsequential description. The two-sided target ±d at either fixed nonzero drift has exactly the same conclusions as this toward-target result after reflection to p>1/2.

## 2. Proof of the endpoint estimates

For n=d+2k the classical ballot count is
\[
f_k=P(\tau_d=d+2k)=\frac d{d+2k}\binom{d+2k}{k}p^{d+k}q^k.
\tag{6}
\]
The trigger event is at the exact integer; no continuous-time exponential waiting is introduced. For fixed k, (6) gives f_k∼p^d(pqd)^k/k!, and all preceding terms are negligible relative. For k→∞, Stirling uniformly in both step counts gives f_k∼v sqrt(2/[π n(1−v²)])e^{-nI_p(v)}. The reverse neighboring ratio is exactly
\[
\frac{f_{k-1}}{f_k}=
\frac{k(d+k)}{pq(d+2k-2)(d+2k-1)}
=\frac{1-v^2}{\sigma^2}\frac{n^2}{(n-2)(n-1)}
\quad(k\ge1).
\tag{7}
\]
We must sum this ratio backward, not use an endpoint-position reflection formula with the symmetric coefficients.

Write R=(1−v²)/σ². For all earlier indices k'≤k, one has v'≥v, n'≥d, so their reverse ratios are at most R(1+C/d). If v stays separated from μ, R≤1−δ and this provides uniform geometric domination eventually. For each fixed number of steps backward, if v stays separated also from 1, ratio products converge relatively to the corresponding powers of R; if v→1, all nonzero backward terms sum to O(R)→0. Consequently cumulative mass/f_k ∼1/(1−R) throughout this case. If v→μ+, then k∼const*d and 1−R≈(2μ/σ²)(v−μ). By the rare assumption d(1−R)²→∞. For j≤H/(1−R), fixed H, each backward ratio divided by R differs logarithmically by O((j+1)/d) by (7), hence products relative to R^j tend to 1 uniformly on this range with error O_H(1/[d(1−R)^2]). The geometric upper bound with ratio R(1+C/d) has gap asymptotic to 1−R; the remaining normalized tail is O(e^{-H/2}), since j~H/(1−R). Letting H grow proves cumulative multiplier 1/(1−R), and (1).

For the last bounded-rarity case, independent level hitting increments express τ_d as the sum of d iid copies of τ_1. Formula (6) for d=1 gives an exponentially decaying mass since 4pq<1. Its generating function is \((1-\sqrt{1-4pqz^2})/(2qz)\), also obtained from first-step equation \(G=pz+qzG^2\), selecting the solution continuous at z=0. Differentiation gives mean 1/μ and variance σ²/μ³. Hence CLT proves F bounded below whenever (v−μ)√d bounded above; equivalently n lies above d/μ−O(√d). The independent arrival-count conclusions follow by elementary binomial and multinomial convergence. For two-sided target at p>1/2, paths that hit −d by n have probability exactly (q/p)^d times the toward one-sided probability at the same n, by reflecting every path stopped at its first −d (likelihood ratio constant). Thus F_toward≤F_two≤(1+(q/p)^d)F_toward, uniformly for all n, yielding identical early intensities and no larger survival tail. At p<1/2 reflect.

## 3. Centers and Brownian comparison

\[
(tI_p(d/t))'=-\kappa(v),\qquad
H'(t)=-\kappa(v)+\frac1t\left(\frac32+\frac{v^2}{1-v^2}-\frac{2v^2}{v^2-\mu^2}\right).
\]
For sufficiently large d, uniformly on the centering domain d+2≤t<d/μ, this derivative is negative. Indeed near v=μ the bracket is strictly negative (the last term diverges); on compact subsets of μ<v<1, κ has a positive lower bound whereas the bracket divided by t is O(1/d). Near v=1 use \(v^2/[t(1-v^2)]=d^2/[t(t-d)(t+d)]\le1/[2(t-d)]\le1/4\); since κ diverges, the positive part of the correction is strictly smaller than κ. The derivative need not be negative arbitrarily close to t=d, outside the stated centering domain. At t=d+2, H=d c_*−log d+O(1), by direct boundary expansion; H→−∞ as t→d/μ from below (log of v²−μ²). Hence roots exist for Regions A,B. At v near μ, letting s=v−μ,
\[
I_p(v)=\frac{s^2}{2\sigma^2}+\frac{\mu s^3}{3\sigma^4}+O(s^4),\qquad
\kappa(v)\sim\mu s/\sigma^2 .
\tag{8}
\]
Comparing t=d/μ−C√(dℓ), with fixed C>0, gives t I_p(v)∼μ³ C²ℓ/(2σ²), while logarithmic prefactor in (2) is .5 logℓ+O(1), since √t(v−μ)∼const √ℓ. Monotonicity traps the root between such comparisons and proves (3). In a neighborhood t=b+O(a), variation of v−μ relative is O(1/ℓ); the bracket correction in H' has magnitude O(1/[d(v−μ)])=O(κ/ℓ). Hence H(b+az)=ℓ−z+o(1), rounding to grid costs o(1), and (1) gives NF→e^z. In finite-speed region compare real t/d fixed with v∈(μ,1), noting I_p(v)/v increases strictly by κ(v)/v²>0 and ranges from 0 to c_*. Then H'(b+O(1))→−κ(v_c), proving lattice phase.

For Brownian comparison in Region A, the standard first-passage inverse-Gaussian CDF in statement follows from drifted Brownian reflection or exponential tilt. At early times v−μ>0 with √t(v−μ)→∞, Gaussian Mills gives
\[
B_d(t)\sim \frac{\sigma}{(v-\mu)\sqrt{2\pi t}}\,
e^{-t(v-\mu)^2/(2\sigma^2)}
\]
whenever v→μ, because the second CDF summand has the same exponent but prefactor smaller by ratio (v−μ)/(v+μ)→0. On the discrete side, the prefactor of (1) is asymptotic to this same Gaussian prefactor, since \(1-R=(v^2-\mu^2)/\sigma^2\). The same comparison trapping as before gives b_B with expansion (3) and a_B∼a. At t=b_B+a_B z, log[N B_d(t)]=z+o(1), by smooth rate derivative \(-(v^2-\mu^2)/(2\sigma^2)\) and slowly varying log prefactor; lattice rounding negligible. The ratio of F to B at these times is the shared prefactor times rate correction
\[
\log(F/B)=-t\left(I_p(v)-\frac{(v-\mu)^2}{2\sigma^2}\right)+o(1),
\]
with t≈d/μ, s∼σ√(2μℓ/d). Formula (8) gives the correction
\[
t\frac{\mu s^3}{3\sigma^4}(1+o(1))
=\frac{(2\mu)^{3/2}}{3\sigma}\frac{\ell^{3/2}}{\sqrt d}(1+o(1)).
\]
This is a relative asymptotic even when the correction diverges. It yields exactly (4),(5) within ℓ/d→0; if finite correction, monotonicity of H shows (b−b_B)/a_B tends to that same shift, giving all-moment transfer; if divergent, all finite Brownian-centered thresholds have NF→0.

For necessity outside Region A, consider a subsequence ℓ/d≥ε>0. For b_B the Gaussian standardized early displacement u=(d−μ b_B)/(σ√b_B) tends to ∞, because NB=1 and first Gaussian summand tends to zero. For any t with v>μ and u→∞ the two summands have identical exponent −u²/2, with prefactors within factors 1 and 2 of σ/[(v−μ)√(2π t)], by Mills with second standardized magnitude ≥u. Therefore \(u^2/2=\ell+O(\log\ell)\). In particular v_B−μ is bounded below away from zero along ℓ/d≥ε: if s_B→0, then t∼d/μ, u²/d→0 giving ℓ/d→0. Also a_B/b_B=2/[u²(v_B+μ)/(v_B−μ)]=O(1/ℓ), so at t=b_B+a_B z the quadratic rate is ℓ+O(logℓ), v−μ still bounded below. A downward grid rounding can only increase the rate. If grid t<d then F=0. Otherwise v∈(μ+δ,1] and from \(I_p''(v)=1/(1-v^2)>1/\sigma^2\) for v>μ, compactness gives
\(I_p(v)\ge(1+\eta)(v-\mu)^2/(2\sigma^2)\)
uniformly on that interval including v=1. The path maximal Chernoff bound \(F_d(n)\le e^{-nI_p(d/n)}\) follows by Doob applied to the nonnegative submartingale \(e^{\lambda S_t}\) (\(\mathbb E e^{\lambda S_1}>1\) for λ>0), optimized over λ≥0; at v=1 take limit λ→∞. Thus NF→0 on this subsequence. Necessity of Region A and then vanishing cubic shift follows. Positivity of b_B scaling in all sequences also follows from u→∞.

## 4. Ballistic hierarchy

Forward ratio from (6) is \(f_{k+1}/f_k=pq(d+2k)(d+2k+1)/[(k+1)(d+k+1)]\). For any sufficiently small fixed η>0 depending on p, ratios up to k≤η d are bounded below by a constant L₀>1 for large d. For k=o(d) the minimum ratio up to k diverges. Cumulative F inherits these lower bounds by summing termwise, so fixed-k and moving-quantile arguments are exactly the nearest-neighbor grid arguments stated above: when ℓ/d→c_* and η>0 fixed sufficiently small, I_p(1/(1+2η))(1+2η)<c_*, and (1) ensures NF at η d diverges. Thus k_*=o(d), and by definition previous intensity<1 and current≥1, with ratio→∞. Every finite/infinite subsequential case now has exactly the claimed two adjacent support candidates. No probability mass is assigned below d. In superballistic region Np^d→∞, k_*=0 and intensity at d diverges.

## 5. Centered moments for positive drift, including enormous d

Fix j. Binomial high arrival event has probability ≤NF; low count probability ≤C_j exp(-NF/2) for NF≥1 (absorb fixed polynomial and take N≥2j). In finite-speed and ballistic regions d=O(ℓ); near center the rate derivative/endpoint comparisons of Sections 3–4 give exponentially decreasing early and doubly exponentially decreasing late centered tails over intervals of length proportional to d (or k≤ηd). At the ends the early probability ≤exp(-c d) and late survival ≤exp(-exp(c d)), respectively; beyond by monotonicity up to 2d/μ, with normalized interval O(d), negligible. For n≥2d/μ, individual survival P(τ_d>n)≤P(S_n<d)≤exp(-c n) by Hoeffding since μn−d≥μn/2. Then jth survival ≤C_j N^{j−1}exp[-c n(N−j+1)], yielding negligible all moment tails by integration. These arguments also apply when Np^d→∞; positivity of the fixed-k level intensity or quantile crossing supplies required local bounds.

For Region A special care is needed: d may be arbitrarily larger than N, hence one cannot bound very long centered intervals just by exp(-cN). Put t₀=d/μ and m=t₀-b∼const√(dℓ), so m/a≈2ℓ. On times n∈[b−m/2,b+m/2], all expansions apply uniformly, rate derivative ∼const multiples 1/a, and (1),(2) give exponential early and double-exponential late tails on the entire interval after centering. At its endpoints these bounds are exp(-cℓ) and exp(-N^c). For earlier n<b−m/2 down to d, use rate J(n)=nI_p(d/n) and Chernoff, J(b)=ℓ−.5logℓ+O(1), derivative -κ nondecreasing in n (κ decreases as n increases), so
\[
NF_d(n)\le C\sqrt\ell\,e^{-(b-n)/a}.
\]
Over (b−n)/a≥m/(2a)≈ℓ this is bounded by Ce^{-(b-n)/(2a)}, sufficient despite possibly enormous interval length. For late times from b+m/2 to t₀+√d, centered length O(ℓ) and survival ≤exp(-N^c). For times t₀+√d≤n≤2t₀, let u=(n−t₀)/√d≥1. Hoeffding individual survival ≤exp(-c u²) since n≤2t₀; hence jth survival ≤C_j N^{j−1}exp[-c(N−j+1)u²]. The centered scale z=(n−b)/a=O(ℓ+√ℓ u) and derivative dz/du=O(√ℓ), so all moment tail integrals over u≥1 vanish, with no factor d remaining. For n≥2t₀ use the previous far-tail Chernoff. Normalized z is ≤n/a, which here is O(√(dℓ) n/d); integrating exp(-c N n) above n≥2t₀ dominates every polynomial d,N,ℓ and thus yields negligible tails. This proves uniform integrability of all centered positive powers without an artificial restriction on joint growth. Fixed j higher moment bounds for standardized individual times also follow from the iid sum of τ₁ with an exponential moment: for integer s≥1, expansion of centered independent sums has O(d^s) in the 2s-th moment because each nonzero term has every distinct index at least twice; lower real moments follow by Hölder. These bounds will be used in the defective case.

## 6. Bias away from a one-sided target

For p<1/2 (q=1−p), define h_d=(p/q)^d, μ=q−p>0, σ²=4pq, and K_N=N h_d. Reflect the drift parameter by replacing p with q>1/2. Exact pathwise likelihood at any finite first-hit n is the constant (p/q)^d relative to the drift-swapped walk: every path ending at d has #up−#down=d. Since the swapped walk hits a.s., P(τ_d<∞)=h_d and the conditional stopped path law is that of the drift-swapped walk. This is the known first-passage duality, included to fix normalization. Therefore for the original N walkers, the number M_N that ever hit is Bin(N,h_d), and conditional on M_N the successful durations are iid copies of the drift-swapped first-hit time; unsuccessful durations are ∞.

If K_N→∞, every law of Regions A–C applies verbatim with effective ℓ=log K_N and toward parameter q, because mean arrival count at time n is exactly K_N F_{toward}(n). Also P(T_j<∞)→1. **All centered moment convergence here is conditional on T_j<∞**, since unconditional positive moments are infinite for every finite N. To check conditional moments beyond weak convergence, use direct count tails for early times and late times through t₀+√d as in Section5 with N replaced by K_N (binomial parameter original N and probability h_dF toward; low-count bound in mean remains unchanged). For tails after t₀+√d in Region A, or after 2t₀ in Regions B/C, condition on M_N. On event M_N≥K_N/2 the jth order duration is stochastically no larger than that of floor(K_N/2) iid toward walks, so the Section5 far-tail bounds apply. On the rare event j≤M_N<K_N/2, probability ≤exp(-c K_N) by binomial Chernoff. Uniformly in every m≥j, the positive upper tail of the jth fastest among m walks is dominated by the maximum of j iid toward walks. In Region A, its normalized positive moments are O((log K_N)^s) for every s>0: distance t₀−b of order aℓ and individual centered √d moments as just proved, with √d/a=O(√ℓ). In Regions B/C, centered scale is constant and individual moments O(d^s)=O(ℓ^s); for superballistic also d=O(ℓ). This polynomial times exp(-c K_N) vanishes. Divide all bounds by P(M_N≥j)→1. Thus the conditional all-moment claims are rigorous.

If K_N→λ∈(0,∞), M_N⇒Poisson(λ). Normalize any finite hitting time by \(t_0=d/\mu,\ s_d=\sigma\sqrt{d/\mu^3}\). The conditional-hit law tends to standard normal with all positive absolute moments by the iid sum CLT and moment bound. Hence the finite successful times form a Poisson point process on R in the limit with intensity λ φ(z)dz, and T_j normalized takes the jth point or +∞ if fewer than j points. Explicitly its survival tends to \(\mathcal P_j(\lambda\Phi(z))\) for finite z and its mass at +∞ is \(\mathcal P_j(\lambda)\). Given T_j finite, its limiting distribution is the corresponding Poisson process conditioned to contain ≥j points, with all positive absolute moments: conditional M_N is tight with bounded moments and \(|\text{normalized order}|\le\max_{i≤M_N}|Z_i|\); expectation of a higher max power is bounded by M_N times the uniformly bounded higher individual moment. If K_N→0, T_j=∞ w.h.p.; conditional on being finite, M_N=j w.h.p. (relative binomial tail at >j is O(K_N)), with uniformly bounded conditional count moments, so the standardized T_j converges to the maximum of j iid standard normals with all absolute moments by the same max bound. These cases complete the defective-search phase.

There is a separate fundamental limitation of replacing this away-drift walk by Brownian motion of the same mean and variance: Brownian eventual hit probability is \(e^{-2\mu d/\sigma^2}\), whereas discrete is \(e^{-2d\operatorname{atanh}\mu}\). For every fixed μ∈(0,1), \( \mu/(1-\mu^2)>\operatorname{atanh}\mu\) by integrating the increasing function 1/(1−x²) from 0 to μ. Thus Brownian underestimates eventual hits exponentially. In the exact discrete capture-critical K_N→λ∈(0,∞), the Brownian expected number of hits tends to zero, so it misses the defective Poisson/Gaussian regime entirely. Matching only the conditional-hit law (where the drift reverses) is different from matching the original success probability. No unconditional moment claim is made against an adverse drift.

## 7. Priority and scope

Direct source arXiv2601.03622v3 physical p17 explicitly leaves biased and heterogeneous transition extension open; we handle homogeneous one-dimensional fixed bias only. Classical level increment law, ballot count, inverse Gaussian, first-passage duality, and binomial Poisson law are prior. Conventional searches using biased discrete extreme first passage drift Brownian threshold, Karamched biased entropic collapse and all-joint first-passage asymptotics surfaced source and continuous-time analogues (Lawley, MacLaurin–Newby, negative-drift extrema literature), no matching fixed-bias complete phase theorem identified. Radice–Cristadoro 2025 specifically credits the ordinary conditional duality already. Repository broad searches at indexed main d52dce66b1849cd3bb4ef01244091d538686bca8 "biased extreme first passage Karamched", "Karamched biased discrete" returned zero; generic drift words returned unrelated continuous processes. Priority provisional, not a new named result count distinct from the symmetric program. No varying bias, quenched environment, general graph or physical-device claim.
