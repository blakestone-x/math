# Weakly varying bias in discrete extreme first passage: unified Brownian validity threshold and all lattice/capture regimes

27 December 2026. Two independent internal mathematical audits passed after the documented inherited derivative correction; priority provisional. A companion to the symmetric and fixed-bias Karamched program, not an additional named-conjecture count. Primary source B.R. Karamched, *Entropic collapse and extreme first-passage times in discrete ballistic transport*, NJP 28 (2026) 084603, DOI10.1088/1367-2630/ae949c, arXiv2601.03622v3 §5 physical p17 explicitly leaves continuum coincidence and biased or heterogeneous transitions open. This theorem treats homogeneous nearest-neighbor walks with drift varying with d and N, not spatially heterogeneous graphs. Classical ballot, Gaussian Mills, Poisson counts and hitting duality (Radice–Cristadoro arXiv2507.11196, J. Phys. A 58 475002) are credited. Parent fixed bias source:
 [fixed-bias paper](../Fixed-Bias/paper.md) .
 Parent symmetric source:
 [symmetric parent paper](../paper.md) .

## 1. Unified positive/zero weak drift theorem

Let d,N→∞, a nearest-neighbor walk on Z have right probability p=(1+μ)/2, μ=μ_{d,N}≥0 tending to zero, and variance σ²=1−μ². Write ℓ=log N, T_j for the j-th fastest of N iid walkers hitting one-sided d (fixed rank j≥1), or alternatively either ±d. All finite times on n=d+2k. Set
\[
m_d=1\quad\text{(one-sided)},\qquad
m_d=1+(q/p)^d\quad\text{(two-sided)},\quad q=1-p .
\]
The fixed-bias formulas with current p,μ and a multiplier m_d in each endpoint intensity remain valid sequentially: fixed k gives \(F(n)\sim m_d p^d (pqd)^k/k!\); for k→∞ and v=d/n>μ, n(v−μ)²→∞,
\[
F(n)\sim m_d\frac{v}{g}\sqrt{\frac{2}{\pi n(1-v^2)}}\,e^{-n I_p(v)},
\qquad g=\frac{v^2-\mu^2}{\sigma^2}.
\tag{1}
\]
Here \(I_p(v)=\frac{1+v}2\log\frac{1+v}{2p}+\frac{1-v}2\log\frac{1-v}{2q}\). If √n(v−μ) is bounded above, F(n) bounded away from zero; n<d has F=0. These cover all subsequences and imply the exact binomial/Poisson intensity criterion as in parent, with \(P_j(\lambda)=e^{-\lambda}\sum_{i=0}^{j-1}\lambda^i/i!\).

In the region ℓ/d→0 define the real center b by
\[
H(b)=\ell,\quad
H(t)=tI_p(v)+\tfrac12\log(\pi t(1-v^2)/2)+\log g-\log v-\log m_d,\quad v=d/t.
\]
Take t∈[d+2,d/μ) when μ>0 and t≥d+2 when μ=0; unique b eventually. Define \(a=1/\kappa(d/b)\), \(\kappa(v)=\frac12\log(\sigma^2/(1-v^2))\). Then v_b→0, \(b(v_b-\mu)^2\sim2\ell\), \(a\sim 2/(v_b^2-\mu^2)\to\infty\), and (T_j−b)/a tends to jth point of Poisson process intensity e^z dz. All positive absolute moments converge.

For the corresponding Brownian motion with drift μ and variance σ², put \(B_d(t)=\Phi(-(d-\mu t)/(\sigma\sqrt t))+ e^{2\mu d/\sigma^2}\Phi(-(d+\mu t)/(\sigma\sqrt t))\). For the two-sided case use \(m_{B,d}=1+e^{-2\mu d/\sigma^2}\) and the summed Brownian one-sided intensity \(m_{B,d} B_d(t)\); its actual two-sided CDF is asymptotically equal at the early times in question. One-sided uses \(m_{B,d}=1\). Let b_B solve \(N m_{B,d}B_d(b_B)=1\), \(v_B=d/b_B,\ s_B=v_B-\mu,\ a_B=2\sigma^2/(v_B^2-\mu^2)\). Then for all joint sequences over μ→0, unmodified Brownian normalized extreme laws hold **iff**
\[
d\gg\ell^{3/2}\quad\text{AND}\quad d\gg\mu^3\ell^3 .
\tag{2}
\]
Write
\[
D_N=b_B\left(\frac{\mu s_B^3}{3\sigma^4}+
\frac{(1+3\mu^2)s_B^4}{12\sigma^6}\right).
\tag{3}
\]
In ℓ/d→0 with D_N→D finite, the Brownian-normalized law tends to the jth Poisson extreme shifted right by D, including all positive absolute moments. If D_N→∞ there, it tends to +∞ in probability. Condition (2) is equivalent to D_N→0, and captures the exact crossover between the symmetric quartic and fixed positive-drift cubic corrections.

At finite speed ℓ/d→c∈(0,log2), the same H center exists, b/d→1/v_c where symmetric I_0(v_c)/v_c=c, and as in the parent the shifted lattice law along r_N=b−d−2 floor((b−d)/2)→r is \(P_j(e^{\kappa_0(v_c)(2z-r)})\) for survival of (T_j−b_grid)/2 at integers z. All absolute moments converge. For ℓ/d→log2, the exact moving quantile k_*=min{k:NF(d+2k)≥1} is o(d), and the two adjacent atoms described in parent (depending on intensity limits at k_* and k_*−1) give all subsequential centered laws, with all moments. Same fixed-k hierarchy with current m_d,p,q and shortest collapse if N m_d p^d→∞. If ℓ/d→c>log2, collapse occurs automatically. No forced convergence asserted for oscillatory grid phase or drift ratios; the sequential classification covers them.

## 2. Uniform ballot sum, including μ→0

The standard one-sided exact mass is \(f_k=(d/n)\binom nk p^{d+k}q^k\). Fixed-k formula and Stirling for k,d+k→∞ as in fixed-bias parent yield the endpoint mass \(f_k\sim v\sqrt{2/(\pi n(1-v^2))}\,e^{-nI_p(v)}\). Backward step ratio is exactly \( f_{k-1}/f_k=(n^2-d^2)/[\sigma^2(n-2)(n-1)]\).

If v stays bounded below, then μ→0 and R=(1−v²)/σ² is separated below 1. The same geometric argument as parent, including R→0, gives cumulative factor 1/(1−R). The key new difficulty is v→0, when n can be arbitrarily larger than d, so fixed-drift error bounds cannot be reused. Set s=v−μ>0, g=1−R. Under n s²→∞, n v²=d²/n→∞. The reverse ratio as a real function of n'∈[d+2,n] is increasing eventually: derivative numerator of (n'²−d²)/[(n'−2)(n'−1)] has sign
\[
d^2(2n'-3)-3n'^2+4n'>0
\]
since d²/n'≥d²/n→∞. Thus every backward ratio is ≤R(1+O(1/n)), whose gap from 1 is asymptotic to g because ng≥n s²→∞. For j≤H₀/g with H₀ fixed, n−2j∼n; each local log ratio relative to R differs by O(v²j/n+1/n), using v→0 and uniform σ² bounded below. Product error O(v²j²/n+j/n) is o(1), since \(v^2/(ng^2)\le C/(n s^2)\) and 1/(ng)→0. Such j fit within k∼n/2. Tail from larger j is bounded by geometric upper ratio with relative normalized mass O(e^{-H₀/2}). Let H₀→∞ and conclude factor 1/g. This proves (1) with weak bias for the entire rare range. If √n(v−μ) bounded above, triangular-array CLT for endpoint S_n (bounded independent increments, variance σ²≥c) gives a strictly positive lower bound on P(S_n≥d) and hence F.

For two-sided target, adverse one-sided hit distribution is exactly h times toward distribution, h=(q/p)^d, by likelihood on reflected paths. If h→0 then total intensity asymptotic to toward automatically. On any subsequence h bounded below, dμ bounded; overlap of the two hitting events is at most \((F_+(d,n)+F_-(d,n))\max(F_+(2d,n),F_-(2d,n))\) by strong Markov at the first boundary. The last maximum tends to zero in the rare regime: if n s²→∞ and dμ bounded then μ n/d=μ/v→0, since d v=n v²→∞ and dμ=O(1). Doob/Hoeffding Chernoff for toward 2d gives exponent at least c d²/n→∞ (when 2d>n the probability is zero). Fixed k overlap impossible for n<3d. Thus factor 1+h uniformly sequentially. Brownian has the same exact reflected-drift factor h_B. If h bounded below then dμ³→0 so h_B/h→1; if h→0 then h_B≤h→0. Thus m_B/m_d→1. Brownian overlap likewise negligible in its early window by Gaussian maximal Chernoff for distance 2d when dμ bounded; if h_B→0 negligible directly. This justifies using summed Brownian intensity and ensures actual two-sided centering agrees on fluctuation scale.

## 3. Centers, exact Brownian correction and necessity

H derivative is the fixed-bias formula
\[
H'(t)=-\kappa(v)+\frac1t\left(\frac32+\frac{v^2}{1-v^2}-\frac{2v^2}{v^2-\mu^2}\right).
\]
For all sufficiently large d, the derivative is negative uniformly on d+2≤t<d/μ (t<∞ when μ=0). Indeed for μ≤1/4 and μ<v≤1/2 the bracket is at most 3/2+1/3−2=−1/6. On each compact subinterval of 1/2≤v<1, κ is uniformly bounded below and the bracket divided by t is O(1/d). Near v=1, κ diverges uniformly and \(v^2/[t(1-v^2)]=d^2/[t(t-d)(t+d)]\le1/[2(t-d)]\le1/4\); hence the positive correction is smaller than κ. At d+2, H=d(−log p)−log d+O(1) uniformly, and H→−∞ at the far endpoint, also at t→∞ for μ=0 because log prefactor equals log d−.5log t+O(1). Hence desired roots. In ℓ/d→0 compare real t with t(v−μ)^2/(2σ²)=cℓ fixed c>0; the equation has unique early solution since rate strictly decreases on t<d/μ. It forces v→0, because t(v−μ)^2/d=(v−μ)^2/v→0 and μ→0. By integrating I_p'' between μ and v, uniformly \(I_p(v)\sim (v-\mu)^2/(2\sigma^2)\) there. Also prefactor denominator in H satisfies
\[
\frac{v}{g}\sqrt{\frac{2}{\pi t(1-v²)}}\asymp\frac1{(v-\mu)\sqrt t},
\]
because v/(v+μ)∈[1/2,1]. Thus H(t)=cℓ(1+o(1))+O(logℓ). Trapping with c above/below 1 proves b s_b²∼2ℓ. For t=b+O(a), s_t relative variation O(1/[b s_b²]), since v'=−v/t and a≈2/[s(v+μ)]. H'(t)∼−1/a as bracket correction is \(O(v/[t s])=o(vs)\); κ∼(v²−μ²)/2. So H(b+az)=ℓ−z+o(1), grid rounding negligible, and (1) gives arrival intensity e^z. Finite-speed and ballistic results use exactly the earlier center/ratio arguments: I_p→I_0 uniformly on [0,1], −log p→log2, and all forward small-k ratios \(\frac{pq n(n+1)}{(k+1)(d+k+1)}\) have the previous uniform lower bounds since pq→1/4. Thus k_*=o(d) and diverging cumulative neighboring ratios, with the two adjacent-grid laws. No new approximation is needed in these regions.

Brownian Mills at early v>μ with √t s→∞ yields uniformly even if μ/s→0:
\[
B_d(t)\sim
\frac{\sigma}{\sqrt{2\pi t}}\left(\frac1{v-\mu}+\frac1{v+\mu}\right)
 e^{-t(v-\mu)^2/(2\sigma^2)}
=\frac{2\sigma v}{(v^2-\mu^2)\sqrt{2\pi t}}
 e^{-t(v-\mu)^2/(2\sigma^2)}.
\tag{4}
\]
Both Gaussian terms have exactly the same exponential rate, and their relative Mills errors vanish because both standardized arguments ≥√t s/σ. Thus the ratio of the discrete prefactor in (1) to (4), apart from m factors asymptotically equal, is σ/√(1−v²)→1 in v→0. The Brownian quantile similarly satisfies \(b_B s_B²\sim2\ell\) in ℓ/d→0, and then a_B∼a for matching centers at finite rate defect. The local Brownian log intensity at b_B+a_B z is z+o(1) since rate derivative exactly −1/a_B and log prefactor variation negligible O(1/ℓ).

Taylor expansion uniformly for μ,v→0 gives:
\[
I_p(\mu+s)-\frac{s^2}{2\sigma^2}
=\frac{\mu s^3}{3\sigma^4}+
\frac{(1+3\mu^2)s^4}{12\sigma^6}+O(s^5).
\]
This follows by differentiating I_p''=1/(1−v²) twice. The remainder is o of the displayed nonnegative sum uniformly since quartic term ≥s⁴/12. At t=b_B+a_B z the relative s change is O(1/ℓ), so the total rate defect is D_N(1+o(1)), including divergent D_N. Hence log NF(t)=z−D_N(1+o(1))+o(1), proving finite shift and divergence. If D finite, H evaluated near b_B also has this expansion and (b−b_B)/a_B→D, giving all-moment transfer.

To reduce criterion, set A=ℓ/d. The equation \(d s_B²/(\mu+s_B)\sim2\ell\) implies \(s_B²\asymp A(\mu+s_B)\). If μ≤A, s_B∼order A, v_B∼order A, and \(D_N\asymp d A^3=\ell^3/d²\), with cubic term at most same order. If μ≥A, s_B∼order √(Aμ), v_B∼order μ, and \(D_N\asymp d(Aμ)^{3/2}=\sqrt{\mu^3\ell^3/d}\), with quartic at most same order. In each case the other expression is no larger up to constants; hence globally \(D_N\asymp\ell^3/d²+\sqrt{\mu^3\ell^3/d}\). Both must vanish precisely in (2).

Necessity outside ℓ/d→0 follows as in fixed bias: since Brownian B_d(b_B)→0 its early standardized argument tends to ∞; Mills (4) up to factor between1 and2 for second term gives quadratic rate ℓ+O(logℓ). On a subsequence ℓ/d bounded below, v_B bounded below away from0; at Brownian-centered finite scales (a_B/b_B=O(1/ℓ)) this remains true. If below lattice threshold no arrival; otherwise v≤1 and I_p(v) exceeds quadratic Brownian rate by a fixed relative factor uniformly for v separated from0 and μ→0, from strict inequality I_0(v)>v²/2. Doob maximal Chernoff gives NF→0; for two-sided multiply bound by ≤2. Thus all finite Brownian-centered times are missed, proving global necessity of (2).

## 4. Uniform absolute moments for weak toward drift

The fixed-speed and near-ballistic arguments carry through with constants uniform in μ→0. On any finite-speed interior centered interval H' bounded away from zero, endpoint formulas uniform; at near-ballistic the geometric ratio bound uniform, and d=O(ℓ) in these regions (also if shortest intensity diverges). For far individual survival use domination by symmetric walk (couple every increment using the same uniform variable so biased position≥unbiased at every step, hence first toward hitting no later), yielding ≤Cd/√n by reflection. Thus for n≥Kd² its bound is ≤1/2 and jth survival tail integration is ≤poly(N)2^{-N+j-1}(Kd²)^q, negligible on constant centered scales since d=O(ℓ). Up to Kd² early/late endpoint monotonic bounds outside centered regions absorb the polynomial interval lengths. Two-sided survival smaller still.

For ℓ/d→0 it suffices to establish UI on each subsequence where the ratio μ/s_b is bounded or tends to ∞ (every subsequence admits such further subsequence). The same binomial count bounds as parent apply. If μ/s_b bounded, then v_b∼order s_b, b∼order d²/ℓ, a∼order d²/ℓ². On [b/2,(1+δ)b] for a sufficiently small fixed δ>0 depending on bound, s_t comparable to s_b, H' comparable to −1/a and rare endpoint estimates uniform. This gives exponential early and double-exponential late tails locally in z, and at the endpoints bounds exp(-cℓ) and exp(-N^c). Outside interval use monotonicity up to Kd², whose normalized length O(ℓ²), and unbiased domination beyond Kd². All moments UI regardless of d.

If μ/s_b→∞, then t₀=d/μ, b∼t₀, m=t₀−b∼d s_b/μ², m/a∼2ℓ, and dμ/ℓ→∞. The interval [b−m/2,b+m/2] is in the same early moderate deviation regime with s_t comparable to s_b, H' comparable to −1/a. Local exponential early and double-exponential late bounds apply. For n<b−m/2, Chernoff convex rate J(n)=nI_p(d/n) has derivative −κ(d/n) nondecreasing in n, and J(b)=ℓ−.5logℓ+O(1). Hence NF(n)≤C√ℓ exp(-(b−n)/a), bounded by Ce^{-(b−n)/(2a)} when (b−n)/a≥m/(2a)≈ℓ; no need to multiply by the possibly enormous lower scale. For n between b+m/2 and t₀+√(d/μ³), late survival at most exp(-N^c), centered length O(ℓ). For t₀+√(d/μ³)≤n≤2t₀, use u=(n−t₀)μ^{3/2}/√d≥1, individual survival ≤P(S_n<d)≤exp(-c u²) by Hoeffding. Then jth survival ≤C_j N^{j−1}exp[-c(N−j+1)u²]. Centered scale z=O(ℓ+√ℓ u), dz/du=O(√ℓ); integrate with polynomial q weight to get negligible tails with no enormous d factor. For n≥2t₀, individual survival ≤exp(-c μ² n); use variable w=μ² n≥2μd→∞ and normalized z≤n/a=w/(μ²a), where μ² a∼μ/s_b→∞. The tail integrals polynomial in w times exp(-c Nw) are negligible. This completes UI uniformly in the weak drift range and transfers to finite Brownian shift via a_B/a→1 and finite center offset.

## 5. Vanishing adverse drift and exact eventual-search error

Now p=(1−μ)/2, q=(1+μ)/2 with μ>0 weak, μ→0, one-sided target d. Path likelihood gives exactly h_d=(p/q)^d eventual hit probability and conditional success duration equal to the toward-drift law. For N attempts M_N∼Bin(N,h_d) counts ever-hitting trajectories, their durations conditionally iid toward law. Set K_N=N h_d.

If K_N→∞, every result in §§1–4 for one-sided toward drift transfers with effective ℓ=log K_N, including joint Poisson intensity, actual lattice regimes and Brownian comparison for the conditional-hit problem. Because original T_j has mass at ∞, moment convergence is **only conditional on T_j<∞**. To justify UI conditional as K→∞, use direct count bounds as if mean searcher number K, dividing by P(M≥j)→1. In far late tails, split M≥K/2 from j≤M<K/2, the first stochastically bounded by order j of floor(K/2) toward paths with the same far-tail estimates. On the second use maximum of j iid toward durations as upper stochastic bound. Its positive centered moments times the small count probability are negligible, including tiny μd as follows.

For a single toward duration and any q>0, Hoeffding survival after 2d/μ gives
\[
E\tau^q\le C_q((d/\mu)^q+\mu^{-2q})
\le C_q d^{2q}(1+(\mu d)^{-2q}).
\tag{5}
\]
In bounded μ/s regime a≈d²/ℓ², so this bounds normalized upper q moment by C_qℓ^{2q}(1+(μd)^{-2q}); in finite or ballistic regimes use d=O(ℓ) and constant scale. If μd≥c>0 this polynomial times exp(-c'K) is negligible. If μd tiny, h_d≥1−C μd, K≥N/2; event M<K/2 implies ≥N/2 failures and probability at most \(2^N(C\mu d)^{N/2}\). Choose fixed small bound δ for μd so 4Cδ<1/2; for N≥8q the product with (μd)^{-2q} still tends to zero uniformly exponentially in N. This handles extremely tiny drift with no assumption linking d and N. In the μ/s→∞ regime instead use centered positive moments relative to t₀: Hoeffding on n between t₀ and 2t₀ and then e^{-c μ² n} farther gives \(E[(\tau-t₀)_+]^q\le C_q(d/\mu^3)^{q/2}\), since dμ≫ℓ→∞ and far exponential integration negligible. Then normalization and t₀−b=O(aℓ) yield C_qℓ^q moment bound; exp(-cK) suffices. These arguments provide the conditional UI required in every region. (The exact positive-moment bound is all that is needed for late tail on small-count event; early tails already controlled by direct count intensity.)

If K_N→λ∈(0,∞) or K_N→0, necessarily dμ→∞ because h_d→0. The conditional-hit typical scale is \(t_0=d/\mu,\ s_d=\sigma\sqrt{d/\mu^3}\). A triangular-array first-hit CLT gives \((\tau-t_0)/s_d\Rightarrow N(0,1)\) for toward walk. Here is direct proof avoiding any uncontrolled renewal triangular moments. For n=t₀+z s_d, s_d/t₀→0. Endpoint CLT gives P(S_n≥d)→Φ(z). Conversely F(n)≤P(S_n≥d-r_d)+P(hit d, then fall ≥r_d before n), where choose integer r_d with μ r_d→∞ and \(r_d/\sqrt{d/\mu}\to0\), possible because dμ→∞. Strong Markov bounds the second probability by eventual retreat probability (p_-/p_+)^{r_d}→0. Thus F(n)→Φ(z). For all absolute moments, early Doob/Hoeffding Chernoff at n∈[t₀/2,t₀] and late endpoint Hoeffding at n∈[t₀,2t₀] give exp(-c z²) centered tails; below t₀/2 use monotonicity exp(-c dμ) over normalized length O(√(dμ)), above 2t₀ apply exp(-c μ² n), normalized by s_d and dμ→∞. Hence all standardized moments bounded and converge.

For finite λ>0, finite successful trajectories converge on this standardized scale to a Poisson process intensity λ φ(z)dz, with T_j possibly ∞ and survival \(P_j(\lambda\Phi(z))\). Mass at∞ is P_j(λ). Given finite, normalized moments converge by tight count and uniform higher individual moments, as in parent. If K→0, T_j=∞ w.h.p.; conditional on finite M=j w.h.p. and normalized T_j→maximum of j standard normals including all moments. The conditional binomial count moments are uniformly bounded for bounded K including K→0: divide factorial/ordinary tail at m≥j by P(M≥j)≥P(M=j) of order K^j for small K, then use the exact mass-ratio bound P(M=m+1)/P(M=m)≤K/[(m+1)(1-h)] with h→0, yielding uniformly summable tails. Thus the preceding conditional maxima/moment argument is rigorous.

Finally Brownian eventual success probability under adverse drift is \(h_B=e^{-2\mu d/\sigma^2}\), and
\[
h_B/h_d=\exp[-2d(\mu/(1-\mu^2)-\operatorname{atanh}\mu)]
=\exp[-(4/3)d\mu^3(1+O(\mu^2))].
\]
At discrete critical K→λ∈(0,∞), the Brownian effective count limit is λ e^{-4r/3} if dμ³→r∈[0,∞], interpreted zero at∞. Thus capture-critical Brownian match holds iff dμ³→0; otherwise the missing-mass probability differs, even though conditional successful durations have the same Gaussian CLT scale. This is separate from Brownian validity for the fastest conditional-success laws when log K→∞. No claim that a Brownian model with mismatched hit count has the same conditional extremes in all regimes; apply its own effective count.

## 6. Source / priority

Karamched v3 §5 p17 explicitly leaves continuum coincidence and biased transitions open; the present homogeneous weak-bias case is a concrete extension, not the entire heterogeneous network question. Classical ballot formula, first-passage duality and drift Brownian CDF credited. Exact conventional searches for weak drift extreme first passage Brownian threshold yielded source, general single-walker and continuous examples, no matching joint threshold (2) identified. Repository broad search should be repeated by release lane; fixed-bias program checked current d52dce… before its freeze. No public claim of verified priority or physical apparatus. This derives a unified crossover and conditional/defective laws, rather than counting the same symmetric/fixed regimes twice. 
