# Simultaneously biased and thinned min-plus trees: exact conditional clocks, both signs, and all logarithmic moments

Internally audited companion, 2026-12-28; two independent cold mathematical/source reviews passed. No first solution of original Mendonça questions claimed: direct prior Morfe and He cover their principal separate regimes. New target is the combined triangular array and uniform logarithmic moment estimates.

## 1. Exact source and mandatory prior

José Ricardo G. Mendonça, “Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree,” arXiv:2608.12295v1, https://arxiv.org/pdf/2608.12295, J. Phys. A 59 (2026) 325202, DOI 10.1088/1751-8121/ae941d. Section 3.3 pp10–11 and §5 p16 ask about all-ones subcritical near-critical window p_N=1/2−c/N and mean deficit. Section 4 and §5 ask conditional behavior in fair tree with Bernoulli leaves as initial zero probability tends to one.

Mandatory exact prior Peter S. Morfe, arXiv:2511.11036v3 (April 1 2026), https://arxiv.org/html/2511.11036v3. Theorem1 proves CDF viscosity scaling for arbitrary fixed-sign p_N=1/2+θ/N and general varying initial laws; Corollary3 already gives the positive finite conditional Beta(2,1) limit at fair vertices with arbitrary fixed extended nonnegative leaf laws. His §5.1 Theorem3/Cor4 provides abstract CDF consistency theorem, §5.1 Prop11 regularizing property and App B Proposition17 sup-norm CDF contractivity. Auffinger–Cable arXiv:1709.07849v1 Theorem1/Cor1 proves all-ones fair limit and mean, Prop1 exponential upper-tail envelope. Chen–Derrida–Duquesne–Shi DOI 10.1017/apr.2025.10023 Eq2.8 supplies near-critical continuum profile heuristic.

Mandatory exact external priority: Zixuan He, “Critical windows for min-plus trees with biased vertices or sparse leaves,” WRS-P003880-v1, December 5, 2026, https://worldresearchstate.com/research/papers/WRS-P003880/v/1/. Direct full searchable paper and both result summaries inspected in live browser. Its Theorem1 rigorously derives the exact all-ones subcritical fixed-bias window quantile and mean, initial deficit π/(5√3)c and large-c mean π²/(4√6)c^{-1/2}; explicitly credits both Morfe and prior continuum heuristic. Its Theorem2 gives fair-vertex sparse Bernoulli joint limit, exact conditional lazy map, finite effective age TV nonlinear flow, and diverging effective age weak Beta limit. Both original separate questions thus prior resolved. We independently rediscovered the conditional lazy map and subcritical characteristics, but do not claim novelty for those. Distinct proposed extension: simultaneous bias of either sign and sparse leaves, varying effective clock from logistic survival; explicit conditional quantiles at all fixed positive mass and bias signs; uniform scaled log tails and all positive logarithmic moments for every regime including supercritical bias.

## 2. Model and theorem

In each depth-N binary tree, leaves are iid Bernoulli(r_N), r_N∈(0,1]. Each vertex independently uses sum with probability p_N=1/2+θ/N and minimum otherwise, with fixed real θ and N sufficiently large so p_N∈[0,1]. Every vertex in one tree uses the same p_N; this is a triangular array. Let X_N be root and Y_N its law conditioned on X_N>0. Natural logarithms; κ=π²/12, b=2θ, and J_b=(e^b−1)/b with J_0=1.

**Fixed positive mass regime.** If r_N→r∈(0,1], then X_N>0 has limiting probability
\[
r_*=\frac{r e^b}{1-r+r e^b}.
\]
Conditionally on positivity, N^{-1/2}\log Y_N converges to the law of Q_{b,r}(U), U uniform on [0,1], where
\[
Q_{b,r}(u)=
\begin{cases}
2\sqrt{\kappa/b}\operatorname{arsinh}\sqrt{u r(e^b-1)},&b>0,\\
2\sqrt{\kappa r u},&b=0,\\
2\sqrt{\kappa/|b|}\arcsin\sqrt{u r(1-e^b)},&b<0.
\end{cases}
\]
Convergence holds in every positive real moment of the normalized logarithm. In particular all-ones supercritical normalized mean has explicit arcsinh integral, and higher moments follow by integrating Q^s. This is a prior-derived explicit refinement of Morfe; He fixed mass r=1 and subcritical bias is prior.

**Simultaneously sparse and biased regime.** If r_N→0, then P(X_N>0)/r_N→e^b. Write A_N=N r_N.
- If A_N→τ∈[0,∞), Y_N converges in total variation on the positive integers to ν(τ J_b), where ν(0)=δ_1 and dν/dt=Tν−ν, T the equal mixture of sum and minimum of iid samples, the same nonlinear probability flow in He. All positive logarithmic moments converge without normalization. Its mass at one is (1+τ J_b/2)^{-1}.
- If A_N→∞, then
\[
\frac{\log Y_N}{\sqrt{A_N}}\Rightarrow 2\sqrt{\kappa J_b}\operatorname{Beta}(2,1)
\]
with convergence of every positive real moment. For every sequence r_N→0, regardless of whether effective age converges, log Y_N/√N→0 in probability and every positive moment. More generally the normalized logarithms log Y_N/√(max(1,A_N)) have uniform exponential tails past a fixed constant depending only on θ (not r_N or N sufficiently large).

No theorem for θ growing with N, fixed noncritical p, unconditioned logarithms on zeros, or non-Bernoulli sparse positive leaf sizes.

## 3. Exact survival and conditional recursion

Write R_{N,n}=Pr(X_n>0) within the depth-N array, with R_{N,0}=r_N. In this section only, r_n abbreviates R_{N,n}, except the explicitly named initial parameter r_N. Condition on both children:
\[
r_{n+1}=p_N(2r_n-r_n^2)+(1-p_N)r_n^2
=r_n+\frac{b}{N}r_n(1-r_n).
\]
Thus for r_N→r>0 this is the uniform Euler approximation to logistic r(t)=r e^{bt}/(1-r+r e^{bt}), t∈[0,1]. The map stays positive for N sufficiently large.

If r_N→0, uniformly n≤N, r_n≤e^{|b|}r_N and log(r_{n+1}/r_n)=b/N+O(r_N/N+N^{-2}); summing gives r_n/r_N=e^{bn/N}(1+o(1)) uniformly. Therefore the final mass R_{N,N} divided by its initial parameter r_N tends e^b.

For the conditional positive law ν_n, the probability of exactly one positive child under sum is 2p_N r_n(1-r_n), unconditional. Its output is a single copy of ν_n. Both positive have probability r_n², with output T_{p_N}ν_n (sum with weight p_N, min otherwise). Divide by r_{n+1}:
\[
\nu_{n+1}=(1-w_n)\nu_n+w_n T_{p_N}\nu_n,\qquad
w_n=r_n^2/r_{n+1}=\frac{r_n}{1+(b/N)(1-r_n)},\quad \nu_0=\delta_1.
\]
Here w_n∈(0,1] because r_{n+1}=r_n²+2p_Nr_n(1-r_n)≥r_n². For sparse leaves w_n/r_N→e^{bn/N} uniformly, so W_N:=Σ_{n=0}^{N-1}w_n∼A_N J_b, and max w_n=O(r_N). For all r_N, W_N≤C_b A_N, by r_n≤e^{|b|}r_N and denominator bounded away from zero. No approximation of this conditional map by a random number of full synchronous generations is used.

## 4. Fixed positive mass: explicit solution of prior CDF PDE

Morfe Theorem1 applied to W=log underlying nonnegative X (−∞ at zero), logsum = max(y,z)+log(1+e^{-|y-z|}), logmin=min(y,z). The integral inverse deficit from his Prop10 or App C is ∫_0^∞ log(1+e^{-s})ds=κ. The PDE for limit of unconditioned CDF U(x,t) at scale √N is
\[
U_t+\kappa U_x^2+b U(1-U)=0.
\]
The initial CDF has left level q=1−r, right level 1, jump at zero. The actual lower endpoint q(t)=1−r(t) solves q'=-b q(1-q), by the logistic recurrence. Set U=q(t)+r(t)F. Since r'=b r(1-r), substitution gives
\[
F_t+r(t)(\kappa F_x^2+b F(1-F))=0.
\]
Equivalently use increasing clock s(t)=∫_0^t r(v)dv, so F(x,t)=V(x,s(t)), where V_s+κ V_x²+bV(1−V)=0 and its initial datum is unit step. This smooth affine transformation with time-dependent positive multiplier preserves viscosity inequalities by pulling back test functions; r(t)>0 on every compact interval.

For b>0 define, for s>0 and x≥0 before reaching 1,
\[
V(x,s)=\frac{\sinh^2(x\sqrt{b/(4\kappa)})}{e^{b s}-1}.
\]
For b<0 replace numerator by sin²(x√{|b|/(4κ)}) and denominator by 1−e^{b s}; use only initial increasing branch (right boundary strictly before π/(2√{|b|/(4κ)})). For b=0 use x²/(4κs). In each case extend by 0 for x≤0 and by 1 after its first crossing of 1. Direct differentiation verifies PDE in the interior—for b>0, κV_x²=bV/(e^{bs}−1)+b V² and V_s=−b e^{bs}V/(e^{bs}−1), yielding cancellation. For b<0, putting a=|b|, h=1−e^{-as}, one gets κV_x²=aV/h−aV² and V_s=−a e^{-as} V/h, so V_s+κV_x²−aV(1−V)=0. The critical formula obvious. At x=0 first space/time derivatives vanish and the zero extension joins smoothly.

At the first level-one point x=B(s), interior slope P=V_x(B(s)−,s)>0. Since V(B(s),s)=1 and reaction vanishes there, B'(s)=κP. Any smooth test touching V from above at this front has spatial slope z∈[0,P] and time derivative −B' z, by tangency along front, yielding residual κz(z−P)≤0. No test touches from below because left slope positive and right slope zero. Thus both viscosity conditions hold. Outside front constants solve PDE. As s↓0, front tends to zero (explicit inverse formulas), so step initial trace holds away from zero and upper/lower envelopes at zero hold automatically. Morfe uniqueness identifies U reconstructed from V with actual CDF limit; conditioning on positivity removes q(t) and divides by r(t), which is known positive from logistic survival. At t=1, e^{b s(1)}=1−r+r e^b for b≠0 (integrate logistic), s(1)=r for b=0. Inversion gives the displayed conditional quantiles. This step explicitly credits heuristic Chen et al and He subcritical r=1 case; no first weak limit.

## 5. Sparse finite effective age: probability flow

In ℓ¹ on signed measures on positive integers, T_p satisfies Lipschitz ≤2 on probabilities (product law difference split into two terms), and ||T_p ν−T ν||₁≤2|p−1/2|. Thus V=T−I Lipschitz ≤3 and norm ≤2. Its mild equation ν(t)=e^{-t}δ_1+∫_0^t e^{-(t-s)}Tν(s)ds preserves the simplex; contraction on short intervals constructs unique global law, as in He. It is 2-Lipschitz in time. Each variable Euler step I+wV has Lipschitz ≤1+w by mixture, and local flow error ≤3w² by integrating the Lipschitz field along time. Add conditional bias cost ≤2w_n|p_N−1/2| each step. The propagated ℓ¹ error versus flow at W_N is bounded by
\[
e^{W_N}\left(3\sum_n w_n^2+2|p_N-1/2|W_N\right).
\]
If A_N→τ finite, W_N→τ J_b, max w_n→0, so error→0, and time continuity supplies TV limit. The mass at one a(t) satisfies a'=-a²/2 because sums of positive integers never equal1 and min equals1 with probability 2a−a². Its solution starting1 is (1+t/2)^{-1}. This uses He's fair finite-age prior and extends to varying logistic effective age in simultaneous bias.

## 6. Sparse diverging effective age: variable-step monotone CDF clock

Let S be critical T in log CDF coordinates, extended real CDFs permitted. If H_F is CDF of logsum of two iid log-values with CDF F, then
\[
SF-F=(H_F-F^2)/2\le0
\]
since logsum≥max. S is order preserving by coupling quantiles. The following standard consistency properties are those of Morfe and He; record them to justify use for varying clock. Write F=b_0+G where b_0 is mass at −∞ and G the finite-part CDF. On finite x, H_F=b_0²+2b_0G+H_{\rm fin}. Thus H_F−F²=H_fin−G² unaffected by any admissible constant shift of CDF. At the two infinities its limiting increment is zero because H_F endpoints are squares of the respective F endpoints. The maps preserve stochastic order and translations in x (logsum scales multiplicatively), and are continuous under weak convergence on the compact extended line (sum and min are continuous for the underlying extended nonnegative values). These properties imply Morfe Proposition17 sup-norm nonexpansivity when reaction term zero. Alternatively if F≤G+δ, shift followed by truncation to admissible CDF endpoints gives the same one-sided estimate via his comparison lemma. Each lazy operator L_w=(1−w)I+wS shares those properties for w∈[0,1].

Let S_p be biased log CDF operator. For a fixed CDF, ||S_pF−SF||∞≤|p−1/2|, since the difference is this coefficient times sum-minus-min CDF difference bounded by one. Therefore replacing every T_{p_N} by T in exact conditional lazy iteration changes final conditional CDF sup norm by at most |p_N−1/2|W_N=O(r_N) when sparse, by telescoping nonexpansivity of critical lazy operators. This works also for negative bias and needs no total variation comparison for diverging age.

We use Morfe §5.1 Theorem3/Cor4 for constant lazy blocks, not an unproved time-inhomogeneous extension. For any smooth nondecreasing test G with bounded uniformly continuous derivative (in particular his bounded uniformly continuous first and second derivatives), let G_η(y)=G(η y). For fair S, lost logsum mass comes from both finite inputs ≤x/η with logsum>x/η. Split by larger coordinate, set s=absolute difference≥0 and v=x/η−max∈[0,f(s)] where f(s)=log(1+e^{-s}). The two orders cancel mixture factor 1/2, so
\[
\eta^{-2}(SG_\eta-G_\eta)(x/\eta)
=-\int_0^\infty\int_0^{f(s)}G'(x-\eta v)G'(x-\eta(v+s))\,dv\,ds
\to-\kappa G'(x)^2
\]
uniformly in x, by uniform continuity on bounded s and integrable f tail. The shift/order/endpoint properties above hold also for L_w, and reaction zero. Thus for a run of M_N→∞ constant laziness weight w^{(N)}, with η_N→0 and M_N w^{(N)}η_N²→d>0, Morfe Cor4 and Prop11 give convergence at time1 of the M_N-step scaled CDF to viscosity evolution with HJ coefficient κd, started at any vaguely convergent scaled initial CDF. Conditions: consistency (v) follows from exact formula, (vi) reaction zero, (vii) nonzero quadratic coefficient. This is He's fair lazy proof generalized to arbitrary convergent initial CDF as permitted by Cor4, not a claim of new PDE convergence theorem.

Set η_N=1/√A_N, A_N→∞. Fix integer J≥1, divide n=0,...,N−1 into J consecutive blocks with sizes M_{N,j}∼N/J. In each block replace actual w_n by its min or max within the block, defining upper/lower comparison CDF sequences. Since S F≤F, lazy map decreases pointwise as w increases, and all maps preserve CDF order; induction through blocks sandwiches true critical conditional CDF between two sequences using constant block extrema.

For block interval I_j=[(j−1)/J,j/J], uniform w_n/r_N→e^{bn/N} gives constants
\[
M_{N,j}w_{\min,j}\eta_N^2\to d_{\min,j}=J^{-1}\min_{t\in I_j}e^{bt}>0,
\qquad
M_{N,j}w_{\max,j}\eta_N^2\to d_{\max,j}=J^{-1}\max_{t\in I_j}e^{bt}>0 .
\]
Apply the constant-block theorem successively: first scaled initial CDF is the step at zero; after each block convergence at time1 is locally uniform to its continuous CDF and hence supplies vague initial convergence for the next. Solutions of F_t+κdF_x²=0 compose by Hopf–Lax (or repeatedly use the explicit clipped parabola): starting from step, after aggregate clock D, CDF equals min{(x_+)²/(4κD),1}. To check composition directly, Hopf–Lax inf convolution with quadratic costs composes via completing square; its step evaluation uses inf over y<0 and y≥0, giving exactly clipped parabola. Thus the two J-block comparison limits use clocks D_min=Σ d_min,j and D_max=Σ d_max,j. As J→∞ both Riemann sums tend J_b. The two limit CDFs squeeze to clipped parabola with D=J_b; add o(1) biased-vs-fair CDF error. This proves weak Beta limit in simultaneous sparse and biased case. It includes fair He result θ=0 as prior. No invalid replacement by one common random clock or error exponential in diverging age is invoked.

## 7. Rigorous uniform log tails and all moments (both signs, all thinning)

This independent probability envelope applies directly at finite N and handles even supercritical fixed window. Choose 0<λ≤1. Consider boundary law W_0=d+Exp(λ) on log-values with d≥0 and tail s(x)=min(1,e^{-λ(x-d)}). The logarithm from positive unit leaves is zero, dominated by that initial law at d=0. For x≥d, tail of max/min mixture with sum probability p is
\[
s(x)+(2p-1)s(x)(1-s(x)).
\]
Its difference from actual mixture logsum/min is the nonnegative event that both iid logs are below x yet logsum>x, multiplied by p. For the exponential comparison law, split by larger y, smaller z; coordinates v=x-y∈[0,f(y-z)], s'=y-z≥0. Larger density at y equals λs(x)e^{λv} and is at most λs(x)e^{λ\log 2}; smaller density is at most λ (zero if outside support). Thus extra probability at most
\[
2\lambda^2 e^{\lambda\log 2}s(x)\int_0^\infty f(s')\,ds'
\le 4\kappa\lambda^2 s(x).
\]
Consequently for δ=p−1/2, actual T_p log-output tail≤min{1,(1+2δ_++4κλ²)s(x)}. For x<d the right-hand side is one and bound trivial. Lazy update I+w(T_p−I) instead multiplies upper tail by at most 1+w(2δ_++4κλ²), clipped at one; thus it is dominated by shifted exponential of same rate with new boundary d+λ^{-1}log[1+w(2δ_++4κλ²)]. Both sum and min preserve order, so induction bounds actual conditional log after all N steps by log-exponential comparison law with
\[
d_N\le W_N(2\delta_+/\lambda+4\kappa\lambda).
\]
Here W_N≤C_b A_N, δ=θ/N. Put B_N=√max(1,A_N) and λ=1/B_N, so
\[
d_N/B_N\le C_b A_N(2\theta_+/N+4\kappa/B_N^2)\le C_\theta .
\]
The scaled exponential noise (Exp(λ))/B_N has exactly Exp(1) law. It follows that log Y_N/B_N is stochastically bounded by C_\theta+Exp(1) for all sufficiently large N and all r_N∈(0,1]. This provides all positive moments uniform, in fact uniform exponential moments of scaled logs at every parameter strictly below one; log Y_N is nonnegative.

Combining weak/TV limits above with higher uniform moments yields convergence of every fixed positive power by uniform integrability. In finite age B_N bounded; if A_N→∞, B_N=√A_N; in fixed positive r case B_N∼√r √N, equally gives all moments. If sparse r_N→0, B_N/√N→0, giving probability and positive moment decay on original scale irrespective of age convergence. This separately supplies all moment supercritical completion beyond He's subcritical mean argument without any exchange of limits between log and expectation.

## 8. Exact mean and bounds

For fixed r>0 and θ any real, the normalized conditional log moment s>0 is exactly ∫_0^1 Q_{b,r}(u)^s du. For b>0, write K=r(e^b−1):
\[
\int_0^1 Q_{b,r}(u)\,du
=2\sqrt{\kappa/b}\left[
\left(1+\frac1{2K}\right)\operatorname{arsinh}\sqrt K
-\frac{\sqrt{1+K}}{2\sqrt K}\right].
\]
This follows by substituting v=√(Ku) and integrating by parts. For all-ones r=1 gives the fixed supercritical mean. For b<0 and r=1, the arcsin expression and its initial deficit and large-c limits are prior He exactly. For b=0 the conditional mean is 4√(κr)/3. For sparse diverging age, normalized logarithmic s-moment is (2√(κ J_b))^s⋅2/(s+2) from Beta(2,1) density. At finite age the full ℓ¹ flow gives law rather than closed moment formulas; our uniform tail guarantees all log moments.

## 9. Priority boundary

He WRS-P003880-v1 exactly covers separate questions in original source, including fair sparsity. Morfe already supplies weak near-critical CDF convergence both bias signs and arbitrary initial distributions; Chen et al supplied explicit continuum heuristic. Do not present our explicit fixed-mass profiles as first discovery of that PDE or independent resolution of Mendonça's original two questions. The distinct additional combined sparse+biased clock result uses exact conditional map, variable block comparison, and independent log-tail envelope; the all-positive-moment uniform result also extends beyond previously checked prior. Direct conventional combined-bias-thinning queries and indexed WRS title search returned He's separate regimes, not this combined theorem. Subsequent live WRS source-name recheck returned seven works, with only He WRS-P003880-v1 related. Its page 2 explicitly distinguishes unit-leaf vertex bias from fair-vertex thinning. Indexed Hexagon/Luminary/Diderot/AIProofWatch source and alias searches gave no matching combined theorem. Two independent cold mathematical audits passed; external review and priority remain provisional.