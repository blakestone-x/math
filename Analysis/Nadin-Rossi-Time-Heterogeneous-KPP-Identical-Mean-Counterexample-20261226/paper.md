# Identical temporal growth-rate mean bounds, yet different propagation in time-heterogeneous KPP: exact response to Nadin–Rossi Open Problem 1

26 December 2026. Two independent cold mathematical and primary-source audits passed. Frozen audit input SHA256: 3920226bf450cc7dbf3ca699e22ef6791639d34eb8cbb5cce0eb99106a099b1f. No full Lean formalization or external peer review claimed. This is a rigorous negative result concerning determination of ray limits from time-growth mean bounds, with explicit logistic coefficients, not a general classification of arbitrary time-heterogeneous fronts. No claim about measured transport, empirical populations, external acceptance, or settled priority.

## 1. Primary source and exact statement

G. Nadin, L. Rossi, Propagation phenomena for time heterogeneous KPP reaction-diffusion equations, J. Math. Pures Appl. 98 (2012), 633–653, DOI10.1016/j.matpur.2012.05.005, arXiv:1104.3686, https://arxiv.org/pdf/1104.3686. Direct preprint physical p5 Hypothesis2.1 requires bounded measurable time dependence, uniform Lipschitz in u and C¹ near 0, nonlinearity positive uniformly in time for each u∈(0,1), zero at 0 and1, upper KPP f(t,u)≤μ(t)u and lower near 0 f(t,u)≥μ(t)u−Cu^{1+γ0}; μ=f_u(t,0). Their exemplar (2.6) is f=μ(t)u(1−u), μ bounded positive infimum. Section2.4 Proposition2.6 gives spreading lower speed 2sqrt(least forward mean μ) and an upper front envelope 2sqrt(t∫_0^t μ); Open Problem1 immediately afterwards (physical p9, printed p10) asks about lim u(γ t e,t) in an intermediate interval. The printed preprint inequality is least forward mean μ < γ < liminf_{t→∞} (1/t)∫_0^t μ(s)ds, without square roots/factor2; the natural intermediate-speed interval suggested by preceding proposition is 2sqrt(least forward mean) < γ < 2sqrt(liminf cumulative mean). Our explicit parameters satisfy BOTH inequalities simultaneously, so the result does not depend on guessing or correcting the printed statement. We do not claim an accepted erratum, or assert a different published formulation without checking it.

Fix any dimension d≥1, nontrivial u0∈C_c(R^d), 0≤u0≤1. For measurable bounded growth rates μ(t)∈[1,9], solve

    u_t=Δu+μ(t)u(1−u), u(0,x)=u0(x).

Let the least/greatest forward interval means denote lim_{L→∞} inf/sup_{s≥0} (1/L)∫_s^{s+L} μ, and cumulative liminf/limsup denote liminf/limsup_{t→∞} t^{-1}∫_0^t μ. We exhibit two deterministic coefficients μ_bad, μ_good with identical FOUR numbers:

    least forward interval mean=1, greatest forward interval mean=9;
    cumulative liminf=5, cumulative limsup=9.

For every such u0, every direction e, every speed γ∈(4,2√5) (e.g. 4.2), both the literal source inequality 1<γ<5 and the naturally suggested intermediate speed inequality 2<γ<2√5 hold, yet

    liminf_{t→∞} u_bad(γte,t)=0,   limsup_{t→∞} u_bad(γte,t)=1;
    lim_{t→∞} u_good(γte,t)=1.

In fact u_good has convergence to1 uniformly on |x|≤c t for every c<2√5. Thus the specified mean bounds do not determine even existence of a ray limit, let alone its value. This answers negatively any universal convergence interpretation of Open Problem1, but does not classify rays given full coefficient history. We do not assert a uniform propagation-speed formula for μ_bad or all measurable μ.

Each μ may be extended as 5 to negative times. Its logistic f satisfies literal Hypothesis2.1: f(·,u) bounded measurable, f_u bounded and uniformly smooth in u, f(t,0)=f(t,1)=0, inf f(t,u)≥u(1−u)>0 for interior u; f≤μu and f≥μu−9u². Also f/u is nonincreasing (stronger property). Standard comparison and solutions for L∞ time dependence apply, exactly the source's regularity class. No need smooth time transitions.

## 2. Bad coefficient, exact block means

Let A_1=0. Choose positive H_k recursively with H_k/A_k→∞ (for A_k=0 use H_1=1), and A_{k+1}=A_k+2 H_k. For example take H_k=k²(A_k+1)+k, k≥1. On [A_k,A_k+H_k) set μ=9, and on [A_k+H_k,A_k+2H_k) set μ=1. Ends of complete blocks have cumulative mean exactly5, since each complete block length 2H_k contributes 10H_k. During any block, the running average never below5 (high phase increases from5, low phase drops back to5 only at its end), and at T_k=A_k+H_k it tends to9. Thus cumulative liminf5 and limsup9. Since both constant phases contain arbitrarily long intervals and 1≤μ≤9, least and greatest forward interval means exactly1,9 (indeed for each finite L the inf/sup equal these).

Let C≥1 be large enough that u0(x)≤C exp(−3 x·e) for every x (compact initial support). Since μ≤9, the function C exp[−3(x·e−6t)] solves w_t=Δw+9w and is a supersolution for u. Comparison can be justified by positive linear heat convolution or standard exponential supersolution; u≤1 also. Hence at time T_k,

    u_bad(x,T_k)≤min(1,C e^{−3(x·e−6T_k)})
                ≤ C e^{−(x·e−6T_k)}.

The second inequality holds on x·e≤6T_k because C≥1; on the other side it follows by exponent ordering. During the subsequent low block of length H_k the coefficient is μ=1. Propagate this exponential upper bound by linear heat equation with growth1 (or direct supersolution), obtaining

    u_bad(x,A_{k+1})≤C exp[−x·e+6T_k+2H_k].

At x=γ A_{k+1} e, exponent = (6−γ) A_k + (8−2γ) H_k, which tends to −∞ for γ>4 as A_k/H_k→0. This proves the zero subsequential limit. This simple clipped exponential comparison is exact and avoids unjustified propagation of a Gaussian tail through nonlinear saturation.

For the high-end subsequence, solution dominates the autonomous μ=1 logistic KPP solution from u0 at all times (comparison). The standard homogeneous KPP spreading theorem (Aronson–Weinberger; also invoked directly by the source p8 Eq2.15) implies local uniform convergence of that solution to1 as t→∞. Hence there is one fixed compactly supported nonzero continuous initial profile w0≥0 such that u_bad(A_k,x)≥w0(x) for all sufficiently large k and every x. On the high block it dominates the autonomous μ=9 solution W(s,x) from w0. At its end T_k, |γ T_k e|/H_k=γ(1+A_k/H_k)→γ<6. The homogeneous KPP spreading theorem at any fixed c strictly between γ and6 gives W(H_k,γT_k e)→1, hence u_bad→1 along T_k. This proves limsup1, since 0≤u_bad≤1. The same argument holds all d and any direction (compact u0 set, autonomous radial spreading uniform).

## 3. Good coefficient with exactly the same four means

Construct successive stages recursively. At beginning time B_k (B_1=0), take a high interval length H'_k=k²(B_k+1)+k with μ=9; then a baseline interval length L'_k=k²(B_k+H'_k+1)+k with μ=5; then a low interval of length k with μ=1. Let B_{k+1}=B_k+H'_k+L'_k+k. During all times except low intervals μ≥5. The total length of low intervals before any time t in kth stage is ≤k(k+1)/2=o(t) as k→∞, since B_k grows at least exponentially (for small k disregard constants). The high intervals have unbounded length (greatest forward mean9), the low intervals have unbounded length (least forward mean1). Global prefix integral is at least 5t−4 total low duration =5t−o(t); at end of baseline interval of kth stage, L'_k/(B_k+H'_k)→∞, giving cumulative average→5; at end high interval H'_k/B_k→∞ and mean→9. Thus exact same four numbers as bad. This strengthens comparison beyond merely equal least mean and liminf.

Let w be autonomous KPP solution with growth5 and initial u0. Define

    D(t)=∫_0^t (5−μ_good(s))_+ ds = 4(total low duration before t)=o(t),
    v(t,x)=e^{−D(t)} w(t,x).

This is a subsolution of good equation. Indeed a.e.
 v_t−Δv=(5−D')v−5e^D v².
If μ_good≤5, 5−D'=μ_good and 5e^D≥μ_good, hence ≤μ_good v(1−v). If μ_good≥5, D'=0, and since v≤1,
 5v−5e^D v²≤5v(1−v)≤μ_good v(1−v).
Initial equality and comparison yield u_good≥v. We have genuine lower bound e^{-o(t)} behind baseline front, not immediately convergence to one; next step amplifies it.

Fix speed c<2√5. Choose θ∈(0,1) small such that c/(1−θ)<2√5; t0=(1−θ)t. For any target point x with |x|≤ct, and any fixed R large, all y∈B(x,R) satisfy |y|/t0≤c/(1−θ)+o(1). Homogeneous spreading of w implies uniformly u_good(t0,y)≥(1/2)e^{-D(t0)} on these balls for large t. Let φ_R be positive first Dirichlet eigenfunction on B(0,R), normalized maximum1 at center (radial and strictly decreasing; classical first ball eigenfunction). Choose λ_R<1, achievable by large R. On B(x,R), solve scalar logistic ordinary equation
    α'=(1−λ_R) α−α²,
    α(0)=(1/2)e^{-D(t0)}.
If tiny R could λ_R close1 and initial α above carrying capacity, still α≤1 by ODE; choose R large anyway. Then Z(s,y)=α(s)φ_R(y−x) satisfies
 Z_s−ΔZ = (α'+λ_R α)φ_R = α φ_R−α² φ_R
       ≤ α φ_R−α² φ_R² = Z(1−Z) ≤ μ_good(t0+s) Z(1−Z).
It has zero lateral boundary and lies below u_good(t0,.) initially, so comparison on this fixed ball gives u_good(t,x)≥α(θ t). Exact logistic solution with b=1−λ_R is
    α(s)= b/[1+(b/α(0)−1)e^{-b s}].
Because log(1/α(0))=D(t0)+log2=o(t), the product (b/α(0)−1)e^{-bθt}→0. Thus liminf_{t→∞} inf_{|x|≤ct}u_good(t,x)≥1−λ_R. Let R→∞, λ_R→0 and bound u≤1 proves desired uniform convergence. In particular γ=4.2 or every γ∈(4,2√5) has limit one, despite identical four temporal mean summaries as bad.

## 4. Prior and scope

Homogeneous Fisher-KPP spreading, logistic comparison, exponential supersolutions and ball Dirichlet eigenmodes are classical, explicitly credited. This is not a new theorem on homogeneous velocity or transition waves. The concrete distinction is exact nonconvergence vs full invasion at same four temporal mean observables, in the literal intermediate source interval and its suggested speed interpretation. The proof gives no formula for γ≥2√5 in good model or all intermediate rays of bad, no transition-wave minimal-speed classification, no assumption of a limiting cumulative mean for either constructed model.

Direct publisher abstract/source 2012 DOI above and exact arXiv primary Hypothesis2.1, Proposition2.6, Open Problem1 inspected. Prior source Example1 itself shows least uniform mean different from convergent cumulative mean (rates1,2,3 on sparse windows); it does not establish nonconvergence in intermediate rays or compare identical four mean bounds. Related Nadin–Rossi uniform time mean spreading and later time-heterogeneous prey-predator papers prove mean-based rates under uniform mean; our constructed coefficients do not admit uniform mean. Hamel and coauthors' arXiv1111.3860 studies oscillating spreading speeds for spatial nonperiodic media, not pure temporal rate sequence; credited as a distinct analogous mechanism. Conventional exact title/problem/author searches and time-heterogeneous nonconvergence returned original source and distinct spatial/shifted/nonlocal propagation work, no matching direct result located. Exact repository ID 1104.3686 returned zero before work. Current specialty archive coverage incomplete, priority provisional. No external contact or priority claim.