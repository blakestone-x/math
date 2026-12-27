# Global optimal Poisson restart for generalized gamma convolutions: sharp all-mass and overhead phases

Independently internally audited mathematical theorem. The result is a structural theorem for a precise completion-time law class, not an empirical claim, universal resetting criterion for arbitrary laws, or solution of Ahmad et al.'s specific power-potential diffusion. No claim of novelty for the renewal formula or local CV criteria.

**Primary and prior.** Pal–Prasad, Landau theory of restart transitions, arXiv:1904.07590 / Phys. Rev. Research 1,032001(R) (2019), DOI10.1103/PhysRevResearch.1.032001, gives local moment expansion and continuous/discontinuous transition framework. Ahmad–Nayak–Bansal–Nandi–Das, arXiv:1902.02955 / PRE99,022130 (2019), examines particular diffusions, local CV threshold and apparent critical exponent. Evans–Majumdar–Schehr, Stochastic resetting and applications, DOI10.1088/1751-8121/ab7cfe, §5 arbitrary renewal-completion problem, exact Poisson mean formula and local change criterion; general rather than GGC. Pal–Kostinski–Reuveni, The inspection paradox in stochastic resetting, DOI10.1088/1751-8121/ac3cdf, arXiv:2108.07018 Eqs17/21, local overhead threshold explicitly already known. Wolter, Stochastic Models for Restart and Rejuvenation (2010), §3.2 https://page.mi.fu-berlin.de/katinkaw/publications/wolter.pdf , DFR/IFR and hyperexponential/hypoexponential restart cases prior. Classical GGC/Thorin representation Bondesson book DOI10.1007/978-1-4612-2948-3; James–Roynette–Yor arXiv:0708.3932, §1, GGC and Dirichlet means. Targeted current searches for GGC/Thorin+resetting/restart optimal rate, tilted coefficient of variation, specialty archives and internal current repository returned no matching full global all-Thorin classification (index limitations remain). Distinct contribution: local criteria become necessary-and-sufficient **global**, at most one interior optimum, exact boundary rates covering every GGC with positive cost or zero cost and every Thorin mass and infinite mean. No claim every diffusion hitting time is GGC; many are not.

## 1. Model

Let T be a nonzero, almost surely finite, positive generalized gamma convolution (GGC), so its Laplace transform is
 φ(r)=E exp(−rT)=exp[−a(r)],
 a(r)=br+∫_{(0,∞)}log(1+r/s) U(ds), r≥0,
where b≥0 is finite deterministic delay and U≥0 is Thorin measure satisfying ∫_0^1 |log s|U(ds)<∞, ∫_1^∞s^−1 U(ds)<∞, and locally finite on (0,∞). Equivalently ∫log(1+1/s)U(ds)<∞. Exclude b=0,U=0. Put K=U((0,∞))∈[0,∞]. These conditions ensure a(r)<∞ all finite r, a(0)=0 continuously and a(r)→∞ as r→∞ for nonzero law, hence P(T=0)=0. Infinite mean allowed. All proof needs is this displayed Laplace representation, no density.

Completion attempts are iid copies of T, interrupted by independent exponential clocks of rate r. After each failed attempt an independent nonnegative overhead delay with finite mean c≥0 is spent, during which the clock is inactive and a new attempt has not yet begun. No overhead before the initial attempt. At success task terminates. This convention distinguishes c from b: c is post-failure overhead; b is part of each sampled completion and may itself be interrupted. No attempt-dependent correlation or simultaneous clocks during overhead.

The mean completion with restart is
 M_c(r)=(1+cr)(exp(a(r))−1)/r, r>0, M_c(0)=E T∈(0,∞].
Indeed success probability φ(r)>0; E min(T,Exp(r))=(1−φ(r))/r. Renewal equation M_c=E min(T,Exp(r))+(1−φ)(c+M_c) gives finite mean and formula. Limit at r↓0 follows a(r)/r→m=E T, e^a−1~a. The overhead contribution c(e^a−1)→0. For c>0, M_c(r)→∞ at infinity. The count of failed attempts is geometric, so only mean c matters; this is mean objective, not higher-risk optimization.

## 2. Exact classification

Write m=b+∫s^−1 U(ds) and v=∫s^−2 U(ds), allowing ∞, the mean and variance when m finite. For finite m, v can be infinite. Let Δ=v−m²; when m finite and variance infinite set Δ=∞. 

**Positive overhead c>0.**
- If m<∞ and v≤m²+2cm, M_c is strictly increasing on (0,∞); no restart is uniquely globally optimal including r=0.
- If m<∞ and v>m²+2cm, or if m=∞, M_c strictly decreases and then strictly increases with one unique finite positive minimizer r_c. Hence restart strictly helps (restores finite mean if m=∞). In particular local known CV²>1+2c/m criterion (finite m) is exact globally in this class and no discontinuous or multi-minimum transition occurs.
- On the active range of overheads, r_c strictly decreases in c; for finite m,v and Δ>0, optimal rate tends to zero as c↑c_crit=Δ/(2m). Inactive c≥c_crit are exactly zero. For v=∞ or m=∞ there is a unique finite positive rate for every finite c>0.

**Zero overhead c=0.**
- If m<∞, v≤m²: no restart uniquely optimal, with sole exception T exponential (b=0,U=δ_s for some s>0), where M_0(r) is exactly constant for every r≥0. Deterministic T>0 is strictly increasing.
- If m<∞ and v>m², or m=∞: if b>0 or K>1 there is one unique finite positive minimizer, with strict decrease then increase. If b=0 and K≤1 there is no finite optimizer: M_0 strictly decreases for every finite r and its infimum as r→∞ is
  0 if K<1,
  exp(−∫log s U(ds)) if K=1,
where latter is zero if ∫log s U(ds)=+∞. Near-zero negative log integral is finite, so no undefined ∞−∞. Exponential exception as above belongs at K=1.
- In the zero-cost finite-positive or infinite-rate phases, r_c→r_0 as c↓0, where r_0 denotes finite positive optimum or +∞ respectively. Do not interpret r=∞ as an actual finite-rate restart protocol.

## 3. Proof of global derivative and crossing

For r>0 put
 A1=b+∫(r+s)^−1 U(ds), A_j=∫(r+s)^−j U(ds) (j≥2).
All finite: on s bounded away from zero, local finiteness; near0 the measure finite; large s inverse-integrable. Differentiate dominated on compact r>0, so a'=A1>0, A1'=−A2, A_j'=−j A_{j+1}. Let g=e^a. Define V=A2/A1², exactly squared coefficient of variation under exponential tilt with density proportional e^{−rT} relative to original law. Cauchy–Schwarz A1 A3≥A2² (apply to U with weights (r+s)^−1 and additional drift b at variable 0). Then V'=2(A2²−A1 A3)/A1³≤0. If U>0, equality occurs only for b=0 and U concentrated at a single rate, equivalently a pure gamma variable; otherwise strict. If U=0, deterministic drift V=0. At positive r and at 0 where finite, moments follow derivatives of Laplace exponent, m=a'(0), v=−a''(0). Limits also permit m finite v∞.

For c=0, M_0'=h_0/r² with h_0=rg'−g+1. Then h_0'=rg(A1²−A2)=rg A1²(1−V). Moreover h_0(0+)=0 even if m=∞: concavity of a implies 0≤ra'(r)≤a(r)→0. Consequently if V≤1 throughout, h_0≥0, strictly positive unless V identically1, which forces pure gamma unit shape (exponential). If finite m and v≤m², V(0+)≤1 implies precisely this. If finite m and v>m², V>1 on sufficiently small r. When m=∞, V>1 somewhere: otherwise M_0 nondecreasing on (0,∞), contradicting limit M_0(0+)=∞ and finiteness at positive r. Monotonicity then yields V>1 near0 as well. In active case h_0<0 near0 then h_0 may increase after one crossing of V through 1; cannot return below zero after crossing h_0=0. Pure gamma shape<1 has V>1 constant. 
At b=0 and K≤1, Cauchy–Schwarz also gives V≥1/K≥1 (K>0), strictly unless K=1 pure gamma one rate. Thus M_0 strictly decreases in active case throughout. If K<1, for r≥1, a'(r)≤K/r, so g(r)/r=O(r^{K−1})→0. For K=1,
 a(r)−log r=∫log(1/r+1/s)U(ds).
For r≥1 the integrand is decreasing to −log s and bounded above by integrable log(1+1/s). Monotone convergence applied to the difference with this upper function gives limit −∫log s, extended to −∞. Hence stated high-rate infimum. 
If b>0, g/r→∞ immediately. If K>1, choose compact rate subinterval [δ,L] of finite mass k>1; then a(r)≥k log(1+r/L) so again g/r→∞. In either active case M_0 cannot remain nonincreasing: h_0 must strictly cross 0 once, giving unique minimum. No need to presume V∞ limit.

For c>0,
 M_c'(r)=h_c(r)/r²,
 h_c=r(1+cr)g'−g+1,
 h_c'= r[(1+cr)g''+2c g']=r g'[2c−G_c(r)],
 G_c=(1+cr)F, F=A2/A1−A1.
Here h_c(0+)=0 by same concavity. Differentiating gives
 F'=A2+A2²/A1²−2A3/A1≤A2−A2²/A1²=−(A2/A1)F.
At every r where G_c≥2c>0, F>0 and
 G_c'≤[c−(1+cr)A2/A1]F≤−[c+(1+cr)A1]F<0,
because (1+cr)A2/A1=G_c+(1+cr)A1. Thus G_c can cross positive threshold 2c at most once, only strictly downward; it cannot later touch from below, since derivative at equality is negative. If finite m,v, G_c(0+)=(v−m²)/m. At equality to 2c, G_c(r)<2c for every r>0: otherwise continuity and strict descending derivative wherever G_c≥2c would force G_c(0+)>2c (if equality at some r>0, there is an interval to its left strictly above). Same if G_c(0+)<2c; and v=∞ gives G_c(0+)=∞. If m=∞, G_c>2c somewhere, otherwise h_c'≥0 and M_c nondecreasing contradicts M_c(0+)=∞. Downward-only crossing then implies G_c>2c near 0. 
Thus inactive rates yield h_c strictly positive for all r>0. Active yields h_c initially negative, at most one subsequent upward crossing of zero because h_c'≥0 after the unique G_c crossing and strictly positive there. Since M_c→∞ as r→∞, it cannot stay nonincreasing; unique crossing and optimum. This proves all c>0 including infinite mean/variance, no small-r Taylor assumptions.

## 4. Monotonicity and regular transition along overhead

For positive r, h_c(r)=h_0(r)+c r²g'(r), strictly increasing in c. Hence if both overheads active, increasing c strictly lowers unique root, by sign characterization. For finite m,v with c_crit>0, as c↑c_crit root decreases to some ℓ≥0. A positive ℓ by continuity would be a root at inactive c_crit, impossible; ℓ=0. Similarly c↓0, if zero overhead has a finite positive root, monotonicity bounds positive-overhead root above by r_0 and continuity implies convergence to it. If zero-overhead M_0 strictly decreasing, finite limit ℓ>0 would imply its derivative zero, impossible. Thus r_c→∞ in infinite-rate phase. 

If in addition A3(0)=∫s^−3 U(ds)<∞ and m²<v<∞, the active rate vanishes **linearly** at c_crit>0. Define G_{c_crit}(r) as above; its right derivative exists and is strictly negative at r=0 from the exact differential inequality and positive threshold. Set B=−m G'_{c_crit}(0)/3>0. Taylor of M_c'(r) jointly as c→c_crit,r↓0 gives
 M_c'(r)=−m(c_crit−c)+Br+o(|c_crit−c|+r).
Indeed at critical, h'_{c_crit}(r)= r g'(r)[−G'_{c_crit}(0)r+o(r)], integrate h from0, divide r². The exact identity M_c'=M_{c_crit}'+(c−c_crit)g' and g'→m gives joint remainder. Unique r_c→0, solve equation
 r_c∼(m/B)(c_crit−c)=3(c_crit−c)/[−G'_{c_crit}(0)].
This is an exact regular critical law only under finite third cumulant and positive critical overhead; generic Landau expansion is prior. No exponent asserted when third moment infinite. No unproved assumptions about diffusion-specific critical parameters.

## 5. Example and scope

Take independent gamma variables T_1~Gamma(shape1/2,rate1), T_2~Gamma(shape2,rate10), T=T_1+T_2. Thorin mass K=5/2>1, drift0, m=1/2+2/10=7/10, v=1/2+2/100=13/25. Then v−m²=13/25−49/100=3/100, critical c=3/140. For every 0≤c<3/140 unique finite beneficial Poisson optimum; c≥3/140 unique zero reset. In contrast Gamma(shape<1) alone has zero-cost infinite-rate infimum but unique finite optimum for any c>0; exponential alone zero-cost flat; sum of exponential times is hypoexponential with no benefit, classical. Thus classification includes both previously understood endpoint classes and nontrivial multi-scale finite beneficial regimes. It covers positive stable completion laws (their log derivative is Stieltjes), arbitrary infinite Thorin mass, and other actual GGCs, but not arbitrary phase-type, arbitrary mixtures, or correlated attempts; no claim for physical implementations.