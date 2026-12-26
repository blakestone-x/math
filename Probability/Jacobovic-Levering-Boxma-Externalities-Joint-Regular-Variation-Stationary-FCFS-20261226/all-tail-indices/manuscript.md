# All regular-variation phases of stationary FCFS externalities, including critical index 2
Mathematical companion to JLB 2023 §6.1.4. Independent internal mathematical audit passed; external review and priority remain provisional. This consolidates the first theorem's 1<α<2 exact resolution with a full regime classification; not an additional named conjecture count.

Use prior manuscript Jacobovic–Levering–Boxma Externalities Joint Regular Variation and Exact Stationary FCFS Heavy Tail (the independently submitted candidate theorem): service X has tail Gbar(t)=t^-α L(t), α>1, λ>0, m=EX>0, ρ=λm<1. W independent stationary workload, compound Poisson S=S2 of rate λ and busy-period total-customer marks N; EN=(1−ρ)^-1, c=λ/(1−ρ). N has tail RV index −α by (B,N) ray result, so every moment order p<α is finite. The source's precise representation (Theorem1 Eq10) gives stationary externality
 E=∫_0^X S(W+y)dy.
Classical workload tail R(t)=P(W>t)∼ρ/[m(1−ρ)(α−1)] · tGbar(t), RV index −β, β=α−1.

Define
 H_W(t)=c^β E[X^β] R(t),
 H_X(t)=Gbar(√(2t/c)).
Theorem: for every α>1,
 P(E>t) ∼ H_W(t)+H_X(t).                                         (1)
Specifically H_W dominates for 1<α<2, H_X dominates for α>2, while at α=2 both are of regular variation index −1 and add with their actual slowly varying factors. At α=2:
 H_W(t)∼ c EX·ρ/[m(1−ρ)] L(t)/t = λρ/(1−ρ)^2 · L(t)/t,
 H_X(t)∼ (c/2) L(√(2t/c))/t.
Do not replace L(√(2t/c)) by L(t) without additional assumptions; either may dominate, or they may have comparable contributions. For Pareto type L→constant positive, both contribute a sum with explicit constants. All results use only stable M/G/1 and given regular variation; no finite variance assumption at α=2.

## 1. Exact split
Let Y=S(W). Since W independent of S and X, stationary independent increments imply the shifted process S'(y)=S(W+y)−S(W) is independent of (W,Y,X) and has law S. Proof by conditioning on W=w: for deterministic w, future increments independent of pre-w path; for bounded cylinder functions of S', joint expectation against bounded function of W,Y,X factors into its law at any fixed w, independent of w. Monotone classes yield the claim for measurable paths. Thus
 E=XY+I(X),     I(x)=∫_0^x S'(y)dy.                              (2)
Y and S' independent of X, and Y independent of S'; nevertheless terms share X and may not be treated as independent.

## 2. The service-driven term for all α>1
For p≥1 with p<α, moments of S'(u) satisfy
 E S'(u)^p ≤ C_p(u+u^p).                                         (3)
Condition on Poisson count Q of mean λu; convexity yields (Σ_{j=1}^q N_j)^p≤q^{p−1}Σ N_j^p, and so expected conditional sum power≤q^p EN^p. For u≥1, integer moment order ceil(p) bounds E Q^{ceil(p)}≤C u^{ceil(p)}, hence Lyapunov gives E Q^p≤C u^p. For 0<u≤1 the Poisson series ∑_{q≥1}q^p(λu)^q/q!≤u∑q^p λ^q/q! finite, hence O(u); u=0 trivial.

The strong law S'(y)/y→c gives I(x)/x²→c/2 a.s. Indeed integration up to any fixed y0 finite a.s., and bound (c±ε)y thereafter, divide by x² then let ε→0. I is nondecreasing. Claim
 P(I(X)>t) ∼ Gbar(√(2t/c)) = H_X(t).                            (4)
Write a_t=√(2t/c). Choose p strictly between max(1,α/2) and α; possible α>1. For fixed δ∈(0,1), using I(x)≤x S'(x) and (3),
 P(I(X)>t, X≤δa_t)≤C t^-p E[(X^{p+1}+X^{2p})1{X≤δa_t}].
Since p>1, x^{p+1}≤1+x^{2p}; truncated moments by Karamata (2p>α) give
 limsup P(I(X)>t,X≤δa_t)/Gbar(a_t) ≤ C' δ^{2p−α}.                (5)
The constant term t^-p/Gbar(a_t)→0, and t^-p a_t^{2p} constant. If needed, detailed truncated bound E[X^{2p}1{X≤u}]≤2p∫_0^u y^{2p−1}Gbar(y)dy∼2p/(2p−α)u^{2p}Gbar(u), sufficient upper. For δa_t<X≤(1−ε)a_t, use independence of X,S' and monotonicity to bound by Gbar(δa_t)P(I((1−ε)a_t)>t); the latter probability→0 by a.s. law, so middle o(Gbar(a_t)) for fixed δ,ε. Remaining X>(1−ε)a_t ratio tends (1−ε)^−α. Lower use X>(1+ε)a_t and I((1+ε)a_t)>t, independent, latter tends1. Send δ→0 then ε→0. This proves (4), and (5) remains valid with threshold εt for any fixed ε>0, varying only the constant.

## 3. Workload-driven term when 1<α≤2
For β∈(0,1), previous proof gives tail of Y equal R(t/c)∼c^β R(t). Briefly W≤δ t term≤c E[W;W≤δt]/t=O(δ^{1−β}R(t)), middle δt<W≤(1−ε)t/c ≤R(δt)P(S((1−ε)t/c)>t)=o(R(t)), remainder upper R((1−ε)t/c), lower independent W>(1+ε)t/c and S((1+ε)t/c)>t. Send δ→0 then ε→0.

At critical α=2, β=1, the preceding small-W Markov argument no longer suffices (truncated mean may grow logarithmically or worse). Instead choose 1<p<2; N has finite p moment. For deterministic w≥0,
 E|S(w)−cw|^p ≤ C_p(1+w).                                       (6)
Indeed let Q~Poisson(λw), n0=EN. Decompose S(w)−cw=Σ_{j=1}^Q(N_j−n0)+n0(Q−λw). Conditional independent centered summands, von Bahr–Esseen inequality for 1<p≤2 bounds first pth moment by C_p E[Q] E|N−n0|^p=O(w). For second Lyapunov/Jensen yields E|Q−λw|^p≤(λw)^{p/2}≤C(1+w). Combine with |u+v|^p≤2^{p−1}(|u|^p+|v|^p).

For ε,M>0 fixed, independence W,S and conditional (6) imply
 P(|Y−cW|>εt, W≤Mt)≤C t^-p[1+E(W;W≤Mt)].
Because workload tail R RV index −1, for each ζ>0, R(u)≤C_ζ u^{-1+ζ} for u≥1 by slow variation. Integrating gives truncated E W≤C_M t^ζ. Also R(t)≥c_ζ t^{-1−ζ} for large t. Choose 0<ζ<(p−1)/2, so ratio of preceding deviation to R(t) tends0. For W>Mt ratio tends M^-1; send M→∞ to conclude P(|Y−cW|>εt)=o(R(t)). Consequently P(Y>t)∼R(t/c)∼cR(t): upper bound R((1−ε)t/c)+deviation, lower R((1+ε)t/c)−deviation then ε→0. No finite variance assumption even at this critical index.

For all 1<α≤2, Y tail RV index −β and independent X has E[X^(β+η)]<∞ for small η>0. Breiman product-tail lemma therefore gives
 P(XY>t)∼E[X^β]P(Y>t)∼H_W(t).                                 (7)

## 4. Workload-driven term above critical index
If α>2, choose p with α/2<p<α−1; then p>1 and W has finite p moment because its tail index −β=1−α. N and X also finite p moment as p<α. Formula (3) conditional W gives E[Y^p]≤C E[W+W^p]<∞, and independence of X yields E[(XY)^p]<∞. Therefore P(XY>εt)=O(t^-p)=o(H_X(t)), since H_X RV index −α/2. This suffices for above-critical phase; no separate tail asymptotic for XY asserted there.

## 5. Combining dependent terms
For 1<α<2, (7) and (4): index β=α−1<α/2 implies H_X=o(H_W), since ratios of slowly varying positive factors cannot overcome a nonzero power. Lower bound E≥XY and upper union bound P(E>t)≤P(XY>(1−ε)t)+P(I(X)>εt), send ε→0. Similarly α>2 by §4 and (4), H_W=o(H_X). Both give (1) in noncritical regimes.

For α=2 both tails have same power and possible slow-factor imbalance, so joint large terms must be controlled at the finer scale. Fix ε>0, δ>0, M>δ. With a_t=√(2t/c), split
 P(XY>εt,I(X)>εt)
 over X≤δa_t, δa_t<X≤M a_t, X>M a_t.
First by (5) with threshold εt, limsup ratio to H_X(t)=Gbar(a_t) ≤ C_ε δ^{2p−2}, for any chosen 1<p<2. Third bounded P(X>M a_t), ratio→M^-2. Middle implies Y>εt/(M a_t)=(εc/(2M))a_t and X>δa_t; by independence of X,Y, probability ≤Gbar(δa_t) P(Y>εc a_t/(2M))=o(H_X(t)). Thus send δ→0 and M→∞ to prove common exceedances o(H_X(t)), hence also o(H_W(t)+H_X(t)). This does not presume independence of XY and I(X).

Lower bound P(E>t)≥P(XY>t)+P(I(X)>t)−P(XY>t,I(X)>t)∼H_W+H_X. For ε∈(0,1/2), upper bound
 P(E>t)≤P(XY>(1−ε)t)+P(I(X)>(1−ε)t)+P(XY>εt,I(X)>εt),
since if neither exceeds (1−ε)t but sum exceeds t then both exceed εt. Relative to H_W+H_X, each first tail is multiplied asymptotically by (1−ε)^-1 (both RV index−1), so weighted sum has same factor even if slowly varying ratio oscillates. Last term negligible. Send ε→0. This establishes (1) and exact two-term critical balance for arbitrary positive slowly varying L.

## Source and scope
JLB 2023 §6.1.4 explicitly conjectured the below-critical 1<α<2 index β result only; our above-critical/critical statement is a new proposed general theorem, not an additional numbered source conjecture. §6.1.3 busy-period and exact joint externalities separately addressed in main manuscript. Source representation Eq10, classical workload tail, busy period univariate RV, von Bahr–Esseen inequality, Breiman, Karamata, Potter, all prior. The full regime sum requires actual competition of random service and initial workload; no light-tailed case or α=1 claim. Conventional author/title searches previously found no matching result, specialist priority remains provisional, no external acceptance/formalization. No public edits.
