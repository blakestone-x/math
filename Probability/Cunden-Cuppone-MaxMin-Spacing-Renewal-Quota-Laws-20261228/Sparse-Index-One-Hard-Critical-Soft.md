# Sparse optimal renewal spacing at tail index one: full Gaussian / clipped 1-stable / soft 1-stable phase diagram

Independently internally audited mathematical theorem. Same Cunden–Cuppone–Gramegna–Vivo source/program, not an additional named conjecture count. Dependencies independently audited parent 16268 B Cunden-Cuppone-Gramegna-Vivo-MaxMinSpacing-GeneralRenewal-AllQuotaEdgeWindows-Exact-InverseRenewalGaussianGamma-MittagLeffler-StableSubordinator-Companion-20261228.md and finite-mean strict 1<α<2 sparse phase 16858 B Cunden-Cuppone-Gramegna-Vivo-MaxMinSpacing-SparseFiniteMean-InfiniteVariance-AllThree-TruncationPhases-Gaussian-BoundedStableLevy-Exact-PhysicalCenter-Companion-20261228.md. This treats precisely their excluded α=1 boundary, for either finite or infinite mean, every slowly varying tail factor, all diverging sparse quotas. We also prove a stronger soft joint statement with the actual total length, using an independent geometric-lane overshoot truncation idea, credited explicitly below. No α=2 endpoint, fixed-quota second-order law, or multidimensional claim.

Primary source F. D. Cunden, N. Cuppone, G. Gramegna, P. Vivo, *Maximal Minimal Spacing for Random Points*, J Stat Phys 193 (2026), 118, DOI10.1007/s10955-026-03680-5, arXiv:2606.04837v2 https://arxiv.org/html/2606.04837v2 Lemma2.1, Thm3.1 give exact threshold-reset representation, and §7 concluding lines689–691 explicitly requests sublinear M and critical window beyond their proportional and exponential regimes. Classical Karamata Tauberian/renewal theory, index-one sum stable domains, martingale isometry/Doob inequality, triangular-array characteristic limits and regular variation uniform/Potter bounds are prior, not new. Exact source/title/author queries for alpha-one sparse reset spacing returned source and unrelated renewal/extreme results, no exact counterpart; parent current repo/source screening already done. Priority provisional. Distinct feature here is finite/infinite-mean index-one threshold phase with exact truncated centering and joint soft coupling. No claim of external acceptance.

## 1. Statement and normalization

Let X_j iid positive atomless gaps, tail barF(x)=P(X>x)=ℓ(x)/x with slowly varying positive ℓ at infinity. Mean may be finite or infinite. Define
m(s)=E min(X,s)=∫_0^s barF(x) dx,    c(s)=E[X 1_{X≤s}]=m(s)−s barF(s).
Let P_k=Σ_{j≤k} X_j, S*_{N,M}=maximum minimal block length among M consecutive nonempty blocks using all N gaps (fixed endpoints), T(s)=min{k≥1:P_k≥s}, U(s)=E T(s). Let M=M_N→∞, M=o(N). Choose any deterministic solution s_N of U(s_N)=N/M and any tail quantile a_N with N barF(a_N)→1. Then s_N→∞, U(s)∼s/m(s), m slowly varying, and ℓ(s)/m(s)→0, including the finite mean case m(s)→μ. All roots s_N asymptotically equivalent. Set
  γ_N=s_N/a_N,  W_N=m(s_N)(M U(S*)−N).
The following three regimes describe every convergent ratio γ_N→γ in the extended nonnegative half line.

(A) HARD TRUNCATION. If γ_N→0, equivalently N barF(s_N)→∞, put B_N=s_N sqrt(N barF(s_N)). Then
  W_N/B_N ⇒ N(0,1).
If in addition U differentiable on an eventual tail with U'(x)m(x)→1, then M(S*−s_N)/B_N has the same limit. Without such local derivative control shrinking physical threshold windows need not follow from U∼s/m(s).

(B) CRITICAL. If γ_N→κ∈(0,∞), define L_κ the centered spectrally positive infinitely divisible law with Lévy tail
  ν_κ((x,∞))=κ^{-1}(1−x)/x,   0<x<1,
  ν_κ((x,∞))=0,   x≥1.
Equivalently ν_κ(dx)=κ^{-1}x^{-2} 1_{0<x<1}dx (no atom at 1) and characteristic exponent ∫_0^1(e^{iux}−1−iux)ν_κ(dx). No Gaussian component. Then
  W_N/s_N ⇒ L_κ,
  M(S*−s_N)/s_N ⇒ L_κ,
  (M S*−N m(s_N))/s_N ⇒ L_κ−1/κ,
  (M S*−N c(a_N))/a_N ⇒ κ L_κ+log κ.
The two physical center shifts are exact, no local derivative assumption. In particular ordinary mean centering at Nμ when μ finite is not implicitly substituted for truncated centering.

(C) SOFT TRUNCATION. If γ_N→∞, equivalently N barF(s_N)→0, define Z_1 the spectrally positive index-one stable law with the cutoff-centered characteristic exponent
  log E e^{iu Z_1}=∫_0^∞ (e^{iux}−1−iux 1_{x≤1}) x^{-2} dx.
Then
  P_N−M S* = o_P(a_N), 
  ((M S*−N c(a_N))/a_N, (P_N−N c(a_N))/a_N) ⇒ (Z_1,Z_1).
Thus soft limit is coupled to the actual total length, not just the same marginal distribution. The drift convention at α=1 is essential: full compensation by iux over all x>0 is not integrable at infinity, so unlike α>1 one cannot use ordinary stable centering based on a finite mean. No claim for W_N with its exact mean-coordinate center in this soft case. The hard/critical mean-coordinate statements remain exact regardless of whether μ finite.

The previous two sparse-tail companions cover 0<α<1 and 1<α<2; together these give the full regularly varying tail index strictly between zero and two, including index one, in all sparse diverging-quota sequences, with the exact conventions and physical windows stated separately.

## 2. Renewal tools, truncated means, and occupation bounds

By exact source identity
  P(S*≥s)=P(T_1(s)+...+T_M(s)≤N),                     (1)
where cycles T_j(s) iid. Parent proof shows for atomless gaps U continuous nondecreasing, U(0+)=1, U diverges, all roots attained, and event U(S*)≥u agrees a.s. with S*≥s for any deterministic solution U(s)=u (plateaus of U have no block-sum or S* mass, including endpoints). This is the reason for atomlessness in transformed regimes. Soft physical proof does not otherwise need it.

Regular variation facts at index one: m(s)=∫_0^s barF is slowly varying with either positive finite limit or divergence. Also ℓ(s)/m(s)→0. For example m(s)≥∫_{s/K}^s barF(x)dx∼ℓ(s)log K for each fixed K>1, hence ratio liminf arbitrarily large by K→∞. Slow variation of m follows m(λs)−m(s)=O_λ(ℓ(s)) for fixed λ>0 by uniform RV, so m(λs)/m(s)→1. This applies in the finite mean case as well. The elementary Abelian Laplace relation
  1−E exp(−X/s)=(1/s)∫_0^∞ e^{-x/s} barF(x)dx ∼ m(s)/s
follows from Karamata for the monotone primitive m (Laplace–Stieltjes transform at zero of dm). Renewal measure V(dy)=Σ_{j≥0} Law(P_j)(dy), includes unit atom at0. Its Laplace transform is 1/(1−E e^{-λ X}); classical Karamata Tauberian theorem for monotone V([0,s]) gives U(s)=V([0,s))∼s/m(s). Difference at endpoint immaterial under atomlessness. Consequently U regularly varying index1, and probability measures V(s du)/U(s) restricted to 0≤u<1 converge weakly to Lebesgue probability on [0,1]. Indeed distribution functions at u∈(0,1) tend u; total normalized mass1.

For every p≥1, ||T(s)||_p≤C_p U(s) for large s. The exponential tail bound is
  P(T(s)>k)=P(P_k<s)≤e (E e^{-X/s})^k≤e exp(−c k m(s)/s),
using the Laplace relation, and summing tail or integrating proves bound. T fixed s always has finite moments as parent.

Uniform renewal interval bound V([z,z+h))≤U(h) for h>0, z≥0: condition on first renewal at or after z; if it lies within interval, subsequent fresh renewals strictly before remaining interval length≤h contribute at most expected count U(h), including first as fresh zero time. If z<0, intersection with nonnegative line only reduces interval length and same bound. Closed endpoints can use V([z,z+h])≤U(h+1). These bounds do not need density or finite mean.

We need a uniform expected occupation bound for function
  e_s(r)=m(s)−m(r)=∫_r^s barF(x)dx, 0<r≤s.
For arbitrary starting residual x≤s, follow renewal decrements until crossing level x. Let D^{(s)}(x)=Σ_{j<T(x)} e_s(x−P_j). Then
  sup_{0<x≤s} E D^{(s)}(x)≤C U(s) ℓ(s).                    (2)
Proof partition residuals in dyadic shells s2^{−j−1}<r≤s2^{−j}. For shells whose lower endpoint is above a sufficiently large fixed r0, Potter at index −1 yields e_s(r)≤C ℓ(s)2^{ε j} for any small ε>0 (integrate u^{-1−ε} over u=r/s to1, absorb fixed factor). Renewal times falling in a given residual strip lie in interval of length≤s2^{-j}, uniformly x≤s, hence expected #≤U(s2^{-j}+1)≤C U(s)2^{−(1−ε)j} by interval bound and Potter for U index1 when scale≥r0. Product geometric 2^{−(1−2ε)j}, summable ε<1/2. Remaining bounded residual strip r≤2r0 contributes ≤C m(s) by uniform interval bound; this is o(U(s)ℓ(s)) since m(s)^2/(sℓ(s))→0 (slow variation and power s). Thus (2).

For one full cycle x=s, set D_s=D^{(s)}(s). In fact
  E D_s∼U(s)ℓ(s),    E D_s²≤C [U(s)ℓ(s)]².              (3)
For expectation, on residual fraction v=r/s≥η>0, uniform RV gives e_s(sv)/ℓ(s)→∫_v^1 du/u=−log v uniformly. Renewal normalized measure gives macroscopic integral ∫_η^1 −log v dv. Near v<η, dyadic argument of (2) beginning at corresponding shell bounds limiting normalized error ≤C η^{1−2ε}, and bounded residual part negligible. Send η↓0; ∫_0^1 −log v dv=1. For second moment use occupation identity for nonnegative terms: (Σ q_i)²≤2Σ_i q_iΣ_{j≥i}q_j. Condition at each preincrement residual r_i on event i≤T(s), which is measurable before next gap. Future occupation including current has mean E D^{(s)}(r_i)≤C U(s)ℓ(s) by independent fresh gaps. Summing yields E D_s²≤2C U(s)ℓ(s) ED_s≤C'(U(s)ℓ(s))². This is rigorous despite random cycle lengths and does not invoke finite-mean Wald.

## 3. Exact capped martingale decomposition

Within one cycle, index i=1,...,T(s), residual r_i=s−P_{i−1}>0. Put Y_i=min(X_i,r_i) (only the terminal increment may be clipped), m(r_i)=E[Y_i | past], V_i=Y_i−m(r_i). Then ∑Y_i=s pathwise, because first T−1 untruncated and final clipped at remaining length. Consequently
  m(s)T(s)−s = −A_s+D_s,   A_s=Σ_{i≤T(s)}V_i, 
  D_s=Σ_{i≤T(s)}[m(s)−m(r_i)].                            (4)
The stopped martingale A_s is square-integrable for each s by bounded increments and ET(s)<∞. Hence E A_s=0, and
  d(s):=m(s)U(s)−s = E D_s ∼ U(s)ℓ(s).                   (5)
For M independent cycles at threshold s, use (3):
  Var(Σ_j(D_{s,j}−d(s)))≤C M U(s)^2 ℓ(s)^2.
This is negligible relative to squared hard/critical fluctuation scales whenever s/s_N→1. Indeed M U(s)∼N, N barF(s)=Nℓ(s)/s. For hard B_N²=N s_Nℓ(s_N), variance ratio O(U(s)ℓ(s)/s)=O(ℓ(s)/m(s))→0. For critical normalization s_N² the same ratio is that quantity times Nℓ(s)/s=O(1). Thus only A_s determines centered fluctuations:
  m(s) Σ_j(T_j(s)−U(s))=−Σ_j A_{s,j}+o_P(B_N or s_N).   (6)
Crucially m(s) depends on threshold and not on mean finiteness.

## 4. One-cycle characteristic expansion for hard and critical

Throughout this section deterministic s/s_N→1. Write b=B_N in hard, b=s_N in critical. Standard Karamata gives for r→∞
  E min(X,r)^2 = 2∫_0^r x barF(x)dx ∼ 2r ℓ(r),
monotone in r. Also m(r)^2=o(rℓ(r)) by slow variation. For all r≤s use E min(X,r)^2≤C sℓ(s). Thus conditional variance of V_i/b bounded C/N in both regimes (hard by definition B_N²∼N sℓ(s), critical by Nℓ(s)/s=O(1)). Define g_u(y)=e^{iuy}−1−iuy, and
  ψ_s(r)=E[e^{iu(Y−m(r))/b}−1], Y=min(X,r).
Then |ψ_s(r)|≤C_u E(Y−m(r))²/b²≤C_u/N uniformly. Telescoping exponential along the stopped martingale and conditioning on past gives
  E e^{iu A_s/b}−1 = E Σ_{i≤T(s)} e^{iu A_{i−1}/b} ψ_s(r_i),
where A_{i−1} is preceding centered increment sum. Fubini valid because T(s) integrable (or bounded summands and ψ). One can replace the exponential prefactor by1 with error o(1/M). Indeed by Doob L² maximal inequality and martingale isometry,
  ||sup_{i≤T}|e^{iu A_i/b}−1|||_2 ≤ C_u (E T(s)/N)^{1/2}=O(M^-1/2)
since total predictable variance bound C T(s)/N. And Σ|ψ_s(r_i)|≤C T(s)/N has L² norm O(1/M) by §2. Cauchy–Schwarz gives error O(M^-3/2). Therefore
  M(E e^{iu A_s/b}−1) = M E Σ_{i≤T} ψ_s(r_i)+o(1).       (7)

Centering within ψ can be replaced by compensated function of Y:
  ψ_s(r)=E g_u(Y/b)+O_u((m(s)/b) |E g_u(Y/b)|+(m(s)/b)^2).
This follows by multiplying E e^{iuY/b}=1+iu m(r)/b+E g_u(Y/b) by e^{-iu m(r)/b}, Taylor for deterministic factor. Uniform |E g_u(Y/b)|≤C E Y²/b²≤C/N. Total error after M cycles ≤C[m(s)/b+N m(s)^2/b²]→0: hard N m(s)^2/b²∼m(s)^2/[sℓ(s)]→0, critical same up to constant Nℓ(s)/s. In particular m(s)/b→0. Residual expectation integral by renewal occupation:
  M E Σ ψ_s(r_i)
    = M ∫_{[0,s)} E g_u(min(X,s−y)/b) V(dy)+o(1).        (8)
Since MU(s)∼N, write this as average of functions N E g_u(min(X,s v)/b) against normalized residual measure (v=1−y/s), weak→uniform v∈[0,1]. We compute the limit in each regime. The one-cycle LHS E e^{iu A_s/b}−1=O(1/M), so the characteristic function of sum of independent cycles converges to exponential of limiting right side by elementary logarithm expansion. This avoids any unproved triangular-array result for first-passage distributions.

### Hard

Hard b=B_N gives s/b→0 because N barF(s_N)→∞. Thus g_u(Y/b)=−u²Y²/(2b²)+o(Y²/b²) uniformly all Y≤s. Residual average of second moments is
  (1/U(s)) ∫_{[0,s)} E min(X,s−y)^2 V(dy) ∼ s ℓ(s).
Indeed normalized moments E min(X,s v)^2/[2sℓ(s)]→v for each v>0 by RV index1, uniformly on [0,1] since the functions increase in v and limit v continuous (at v=0 exactly0; partition compact interval into fine grid, monotonic sandwich proves uniform). Hence integrate vs weak uniform measure, ∫v dv=1/2. Formula (8) tends −u²/2 because M U(s)sℓ(s)/b²→1. Therefore Σ A_s/b ⇒ standard normal, and sign reversal in (6) leaves same normal.

### Critical

Here b=s_N, s/b→1, N barF(b)→κ^-1. Regular variation gives vague convergence on (0,∞) of measures N Law(X/b) to κ^-1 y^-2 dy. Uniformly in residual fraction v∈[0,1],
  N E g_u(min(X,s v)/b) → κ^-1 ∫_0^∞ g_u(min(y,v)) y^-2 dy.
For proof, truncate y to [δ,L], where functions continuous and equicontinuous in cap parameter on bounded compact range, s/b→1; use vague convergence and finite ε-net in cap parameter. For y≤δ, |g_u(min(y,cap))|≤C y², and N E[(X/b)^2; X≤δb]≤N E min(X,δb)^2/b²=O(δ) in limiting upper bound by Karamata. For y>L and bounded cap, integrand uniformly bounded and tail mass N barF(Lb)→κ^-1/L; send L→∞. Limit function continuous v, bounded, including v=0 (dominated by y² near0, bounded large). Integrate against renewal residual weak limit in (8): exponent
  κ^-1 ∫_0^1∫_0^∞ (e^{iu min(y,v)}−1−iu min(y,v)) y^-2 dy dv.
Its positive Lévy measure is the pushforward of κ^-1 dv y^-2dy on v∈(0,1),y>0 under min(y,v). For x∈(0,1), survival intensity κ^-1 P_v(v>x)∫_{y>x}y^-2dy=κ^-1(1−x)/x, no atom at1. Derivative gives density κ^-1 x^-2 on (0,1). This is exactly L_κ; the compensated integral converges at0 (quadratic) and bounded at1. No Gaussian component. Its characteristic modulus ≤exp(−c|u|) for large |u| by integrating 1−cos ux on x∈[1/(2|u|),1/|u|], density x^-2. Thus L_κ has a continuous bounded density by Fourier integrability. Equation (6) gives centered cycle sum limit −L_κ. This agrees continuously with strict 1<α<2 clipped exponent when α↓1, and correct index-one support cap.

## 5. From cycle windows to optimal spacing, exact physical bias

For hard or critical and fixed real z choose threshold s solving
  U(s)=N/M+z b/[m(s_N) M],
with b as in §4. Relative change b/[N m(s_N)]→0: hard its square asymptotic ℓ(s_N)/(M m(s_N)), critical b/(N m(s_N))∼1/M. Then by U regularly varying index1 and U(s_N)=N/M, s/s_N→1. Consequently m(s)/m(s_N)→1. In exact source (1), the centered cycle sum threshold after multiplying by m(s)/b equals −z m(s)/m(s_N)→−z, and atomlessness/plateau equivalence gives tail of W_N/b at z. The previous continuous limits and sign reversal prove (A) and first critical formula. In particular W_N/b tight; because b/[N m(s_N)]→0, we obtain U(S*)/(N/M)→1 in probability and S*/s_N→1 by monotone RV inversion. In hard case given derivative condition U'(x)m(x)→1 eventual, the mean-value comparison between S* and s_N plus ratio consistency m(x)/m(s_N)→1 uniformly on relative windows proves claimed equivalent physical CLT. Without derivative condition no such claim.

In critical use deterministic expectation identity (5). Evaluate d(s)=m(s)U(s)−s at s=S* and s=s_N (d is deterministic function, not actual random overshoot):
  M(S*−s_N)
    = W_N+M U(S*)[m(S*)−m(s_N)]−M[d(S*)−d(s_N)].
We have d regularly varying index1 from d∼Uℓ. Hence d(S*)/d(s_N)→1 in probability. Also m(S*)−m(s_N)=o_P(ℓ(s_N)): on S*/s_N→1, uniform RV integral of ℓ(s_N v)/v over v between 1 and S*/s_N bounded by Cℓ(s_N) times length tending0. Then M U(S*)∼_P N and Nℓ(s_N)/s_N→1/κ, so the second term divided by s_N vanishes; M d(s_N)/s_N∼(N/M)M ℓ(s_N)/s_N→1/κ, so third difference vanishes. This proves physical centered root limit. Exactly M s_N−N m(s_N)=−M d(s_N), giving offset −1/κ when centered at N m(s_N).

Finally m(s_N)−c(a_N)=m(s_N)−m(a_N)+a_N barF(a_N). Since s_N/a_N→κ, uniform RV gives (m(s_N)−m(a_N))/ℓ(a_N)→log κ, and second term equals ℓ(a_N). Nℓ(a_N)/s_N→1/κ. Thus replacing center N m(s_N) by N c(a_N) adds (1+log κ)/κ in s_N units; net L_κ+(log κ)/κ. Multiplication by s_N/a_N→κ yields κ L_κ+log κ. This exact logarithmic shift is the index-one centering convention, not optional.

## 6. Soft regime: strong coupling to actual total length

We give an independently proposed geometry-lane overshoot truncation route, credited to that lane, which is simpler than a pseudo-martingale compensated at a_N and stronger because joint coupling follows. This is not a duplicate independent source claim.

First show the deterministic scale relation Mℓ(a_N)/m(a_N)→0 if γ_N→∞. Write a=a_N and s=s_N. Since U(s)∼s/m(s)=N/M asymptotically and Nℓ(a)/a→1, we have s/a∼m(s)/(Mℓ(a))→∞. For s≥a, Potter gives for any fixed 0<ε<1,
  0≤m(s)−m(a)=∫_a^s ℓ(x)/x dx
             ≤C ℓ(a)(s/a)^ε ≤C'ℓ(a)(m(s)/ℓ(a))^ε.
Divide by m(s): RHS C'(ℓ(a)/m(s))^(1−ε)→0 because m(s)≥m(a), ℓ(a)/m(a)→0. Hence m(s)/m(a)→1. Substituting scale relation yields Mℓ(a)/m(a)→0. This conclusion holds in finite/infinite mean, no assumption on growth of slowly varying factor.

Fix K>1 large, truncate all iid gaps on an infinite coupled sequence by Y_i=min(X_i,K a). For the first N, probability of any modification ≤N barF(K a)→1/K. On its complement, both P_N and S* exactly equal their truncated-model values. For deterministic threshold h>0 consider single truncated cycle length T_Y(h), overshoot R_Y(h)=Σ_{i≤T_Y(h)} Y_i−h. Uniform expected overshoot bound over all h:
  E R_Y(h)=∫_{[0,h)} E[(Y−(h−y))_+] V_Y(dy)
           ≤ E[Y V_Y((h−Y,h))]
           ≤ E[Y U_Y(Y)]
           = E[Y U(Y)].
First identity unique crossing, finite mean truncated; even if Y atom at K a, strict pre-crossing interval and zero excess at tie maintain identity. Second inequality by uniform renewal interval bound with width Y, allowing negative left endpoint. Last equality exact U_Y(x)=U_X(x) for every 0<x≤K a: before first crossing level x in original sequence all increments <x≤K a (otherwise earlier crossing), and final increment clipped at K a still crosses remaining distance≤x, so stopping times unchanged.

For L=K a, the expectation E[min(X,L) U(min(X,L))]≤C L U(L) barF(L) for large L. To verify, x U(x) nondecreasing and regularly varying index2; partition min(X,L) into dyadic shells L2^{-j-1}<Y≤L2^{-j} above fixed cutoff. Each shell contributes ≤(L2^{-j})U(L2^{-j}) barF(L2^{-j-1}) (boundary equality harmless or using ≥ probabilities, regular variation), bounded by C L U(L) barF(L) 2^{-j(1−2ε)} by Potter (indices 2 and −1, ε<1/2). Bounded remaining values contribute O(1), negligible as L U(L)barF(L)∼Lℓ(L)/m(L)→∞. Sum finite. For fixed K obtain uniform
  sup_h E R_Y(h)≤C_K a ℓ(a)/m(a).
Hence M independent reset overshoots at any deterministic threshold h have total mean o(a), because Mℓ(a)/m(a)→0. Markov total overshoot o_P(a) uniformly deterministic h (no claim simultaneous uncountably many thresholds).

The ordinary iid index-one stable domain theorem (classical prior) gives
  Z_N=(P_N−N c(a))/a ⇒ Z_1.
For clarity this follows by vague convergence N Law(X/a)→x^-2dx on (0,∞), vanishing small second moments as in §4, large tails controlled for bounded e^{iux}−1, and subtracting iu N E[X1_{X≤a}]/a. Log expansion harmless: N (E[e^{iu X/a}−1])² magnitude tends0 since |E[...]|≤C(m(a)/a+tail(a)), and N m(a)^2/a²∼m(a)^2/[a ℓ(a)]→0. Thus exact cutoff exponent given in statement. Center N c(a)>0 and divided by a tends∞ because c(a)∼m(a), N m(a)/a∼m(a)/ℓ(a)→∞. Tightness of Z_N follows.

We prove actual deficit P_N−MS*=o_P(a). For any η>0 choose B large with P(|Z_N|>B)≤η for all large N. Fix small ε>0 and finite deterministic grid of z values spacing ε covering [−B−3ε,B+ε]. For every grid z define h_z=(N c(a)+z a)/M>0 for large N. In truncated sequence the greedily consumed physical length after M successful cycles at threshold h_z is exactly Q_M^Y(h_z)=M h_z+Σ_{j≤M} R_{Y,j}(h_z). Each sum has expectation o(a), so by Markov and finite grid union, simultaneously all ≤ε a with probability→1 for fixed B,ε,K. This implication uses only deterministic thresholds, not an invalid random-threshold overshoot bound.

On no-modification event and |Z_N|≤B, choose grid z between Z_N−2ε and Z_N−ε (inclusive), so M h_z≤P_N−ε a and P_N−M h_z≤2ε a. By simultaneous event Q_M^Y(h_z)≤P_N=P_N^Y. As Y positive, this means the M-th reset occurred by the N-th index; source greedy equivalence gives S*_{N,M}(Y)≥h_z. No modification makes S*(Y)=S*(X). Therefore 0≤P_N−M S*≤2ε a (nonnegative always because min block ≤average). Probability of failure limsup ≤η+1/K; choose K→∞ then B/tightness with η→0. For every fixed ε this proves desired o_P(a). Together with sum stable limit gives full joint law (C) by Slutsky. This argument is valid even when mean infinite, and does not rely on derivative of U or an unjustified expansion of E overshoot for the original untruncated gaps (which may have infinite mean).

As a bonus same soft coupling proof applies to strict 1<α<2 finite-mean phase of prior companion: U(x)∼x/μ, E[Y U(Y)]≤C_K a_N² barF(a_N)=O_K(a_N²/N) by analogous dyadic bound (index2−α>0), and soft s_N/a_N∼μN/(M a_N)→∞ implies M a_N/N→0. Center total at μN, standard α-stable sum limit; obtain P_N−MS*=o_P(a_N) and joint same stable variable. This strengthens prior companion's soft marginal, no separate count.

## Conclusion

All regularly varying index-one sparse-quota regimes, including arbitrary finite/infinite mean slow variation, exact nonlinear mean center, critical physical logarithmic bias, and soft joint coupling have now been handled. Source exact reset representation and classical stable/renewal theory remain prior. No assertion of unrestricted α=2 normal-domain endpoint, shrinking physical hard window without local derivative control, or first external resolution. Two fully independent internal audits accompany this proof; the separate geometry review is complementary.