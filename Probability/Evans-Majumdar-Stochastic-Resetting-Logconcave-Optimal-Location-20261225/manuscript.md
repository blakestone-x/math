# Stochastic-order optimality of symmetric resetting and the reset-location phase diagram for asymmetric log-concave targets

Internally reviewed manuscript, 25 December 2026. Two independent internal mathematical reviews (Recovery4 and director) passed. These are AI reviews, not external expert review or formal verification; priority remains provisional. This is a follow-up to prior solutions, not a first resolution of either original question.

## 1. Two explicit questions

Martin R. Evans and Satya N. Majumdar, *Diffusion with Optimal Resetting*, J. Phys. A: Math. Theor. 44 (2011), 435001, DOI 10.1088/1751-8113/44/43/435001, arXiv:1107.4225v2, Section 3.2 (physical PDF pp. 9–10) asks for the optimal resetting rate which depends only on the distance to the initial/resetting position, in the situation where the target distance but not its side is known. Their equation (36) gives the unrestricted known-side optimum a²/(2D), and (37) gives the best constant-rate mean as about 3.0883 times that optimum. Their question does not impose a common finite upper bound on the rate. Their Sections 5.2 and 6 (physical PDF pp. 13–15), a distinct optimization problem, leave the computation of the optimal resetting-location probability measure open when their unconstrained square-root stationary density is not feasible. They suggest compactly supported candidates, without proving optimality. The latter problem keeps the Poisson reset rate fixed and allows a random resetting location, which is also drawn initially.

Both mean-optimization questions have subsequently been answered by Zixuan He in two works dated 1 December 2026: *Global spatial resetting optimization under target-information constraints*, WRS-P001345-v1, https://worldresearchstate.com/research/papers/WRS-P001345/v/1/, and *Optimal physical resetting distributions for arbitrary target laws*, WRS-P001344-v1, https://worldresearchstate.com/research/papers/WRS-P001344/v/1/, DOI 10.5281/zenodo.24701577. The former gives the unrestricted sharp mean and nonattainment and also the exact finite-cap optimization. Its Theorem 1 proof, equation (9), already uses exactly the approximating rate r_R and computes the same finite-rate return-delay/mean formula as Section 2.2 below. We reproduce that prior calculation for the stronger stochastic-order and limiting-law result; neither the explicit rate family nor its mean is claimed new. The latter's Theorem 1 establishes exactly the bin-square-root finiteness criterion, existence, uniqueness and support/KKT results, and Theorem 3 gives the explicit Gaussian scalar-cutoff and point-mass phase with boundary atoms. Its Appendix C also proves the exterior score inequality from a unimodal level-crossing argument, which is an essential prior ingredient of the present generalization; our contribution is extension to arbitrary smooth strictly log-concave full-support densities with explicitly determined asymmetric and possibly infinite endpoints. Its Section 5 unbounded-support counterexample does not have the strict log-concavity assumed here. We do not claim any of those original resolutions or Gaussian special cases as new. Our proposed distinct contributions are stochastic-order optimality and the complete limiting hitting-time law in the former setting, and the explicit unique optimizing measure for the full class of smooth strictly log-concave target densities, including asymmetric cases. The preceding known existence/KKT ingredients are reproduced for a self-contained argument. This last explicit formula is not asserted for arbitrary multimodal target laws.

## 2. Symmetric spatial resetting

Let a,D>0. A Brownian motion with generator D d²/dx² starts at 0, is reset to 0 at a nonnegative locally Lebesgue-integrable Borel radial rate r(|x|), and is absorbed at +a. Symmetry gives the same law for target -a. We use the usual Poisson-hazard construction between resets (integrated rate compared against a fresh independent exponential variable), and absorb on hitting the target. For a Brownian segment on a bounded time interval, its occupation-time formula represents the integrated hazard as the integral of r against continuous compactly supported local time (up to the constant diffusivity normalization); thus it is finite, and the hazard integral is continuous in time. Each reset interval started at 0 is independent of its predecessors, with the same strictly positive duration (possibly infinite), since the integrated hazard vanishes continuously at time zero and its independent exponential threshold is positive. The sum of these durations diverges almost surely, so resetting is locally finite and nonexplosive. The process is strong Markov by the Brownian strong Markov and exponential memorylessness properties, or by the independently marked Poisson construction and this local-finiteness argument.

Let H be the first exit of ordinary free Brownian motion of diffusivity D from (-a,a), starting from 0. Let H_1,H_2,... be IID copies and let G be independently geometric, P(G=k)=2^{-k} for k=1,2,... . Define T_* = sum_{j=1}^G H_j.

**Theorem 1.** The absorption time T_r for every locally integrable symmetric rate as above stochastically dominates T_*, allowing infinite values. In particular

    inf_r E T_r = a²/D,

and the infimum is not attained by any locally integrable rate. The entire optimal limiting law is given by

    E exp(-s T_*) = [2 cosh(a sqrt(s/D))-1]^{-1},   s≥0.

One explicit approximating family is r_R(x)=R 1{x≥a}, R>0. Its exact mean is

    E T_{r_R} = a²/D + [a/R + a²/(2D κ)]/(a+1/κ),    κ=sqrt(R/D).

Moreover T_{r_R} converges to T_* in distribution and in first moment, and an idealized instantaneous reset upon reaching either radial barrier ±a (target absorption before reset at the target boundary) has exactly law T_*. This idealized policy does not presuppose knowledge of the target's side. It is not an ordinary locally integrable Poisson rate. No result about the minimizing rate under a fixed finite cap R is asserted.

### 2.1. Stochastic lower bound

First consider one trip, from a visit to 0 until the next hitting of {−a,+a}, using the unabsorbed resetting process up to that time. Denote its duration H_r and endpoint sign B_r. The trip is finite almost surely for locally integrable rates. Indeed fix t>0. Uniformly over starting positions in (−a,a), the free Brownian probability to exit by t is at least p0=P(|sqrt(2D)B_t|>2a)>0. Before exiting, its expected rate integral up to t is at most C_t=∫_0^t(4πDs)^{-1/2} ds ⋅∫_{−a}^a r(|y|)dy<∞ by the heat-kernel bound. Choose L finite with C_t/L<p0/2. There is probability at least p0/2 of a free exit by t with accumulated rate at most L (Markov inequality). Conditional on this Brownian path, its chance of no reset before exit is at least e^{−L}, independently of its initial exponential hazard threshold. Strong Markov repetition at block times gives a geometric tail bound. Reflection of the driving Brownian and the sign-symmetric rates shows that for every Borel duration set E,

    P(H_r in E, B_r=−) = P(H_r in E, B_r=+) = P(H_r in E)/2.

Thus sign and duration are independent, and the sign is fair.

The radial process Y_t=|X_t| up to this first exit is reflected Brownian motion with downward jumps to zero at reset times. Indeed Tanaka's formula applied between jumps (or the semimartingale formula with jump correction) gives the driving continuous Brownian martingale sqrt(2D) times the stochastic integral of sign(X) against the original standard Brownian driver, with reflecting local-time regulator at zero and jumps -Y_{t-} at resets. Take sign(0)=1 in the stochastic integral; occupation of zero has zero Lebesgue duration, since between reset times the motion is Brownian, and reset times are locally finite. The martingale's quadratic variation is exactly 2Dt, so it is a Brownian motion of diffusivity D by Lévy's characterization. It can be extended by the same construction on the unrestricted unabsorbed process after the exit. Now drive free reflected Brownian motion Z from 0 with that same continuous Brownian driver and compare pathwise to Y. The one-dimensional Skorokhod reflection map over an interval with fixed increments is order preserving as a function of its initial height: given initial u and driver increment w with w(0)=0, the path is

    w(t) + max{u, -min_{0≤s≤t} w(s)}.

Between resets order therefore persists; at a reset only Y jumps downwards to zero. Induction over the locally finite reset times gives Y≤Z up to the exit. Consequently H_r≥H on this coupling, where the exit time of Z from [0,a) has the free two-sided Brownian exit law H. In particular H_r stochastically dominates H. For the mean bound alone an alternative elementary argument is that the stopped expectation of X² equals 2D times elapsed mean time minus the expected sum of reset-square losses, so E H_r≥a²/(2D).

If the endpoint of a trip is +a, we have hit the target. If it is −a, there is no way to hit +a before next reaching 0: ordinary Brownian segments are continuous, and all jumps go to 0. The delay to that next 0 can be infinite, in which case the target time is infinite. Each time we return to 0, the next trip has the same joint law (H_r,B_r) independently of past phases, by the strong Markov property. One rigorous coupling is to generate an infinite IID list of trips and, following each negative endpoint, an independent return-to-zero segment by the Markov property. Only the used initial segments enter the actual path; if one delay is infinite we never use the remaining list but define it on an enlarged independent probability space. Therefore the target time dominates the sum of durations of the trips up to the first positive sign. Signs are independent of durations and fair. With independent uniform quantiles one can couple all IID trip durations H_r to free exit durations H_j satisfying H_r,j≥H_j simultaneously, while retaining the same fair independent signs. Thus T_r≥_st T_*.

The identity E exp(−sH)=sech(a sqrt(s/D)) follows by solving D u''=s u on (−a,a) with u(±a)=1, evaluating u(0), including s=0 by continuity. Summing the geometric series over G yields the claimed transform. E H=a²/(2D), e.g. by the stopped quadratic martingale, and E G=2, giving E T_*=a²/D.

### 2.2. An exact finite-rate approximating family

For r_R(x)=R1{x≥a}, trips up to the first ±a are ordinary Brownian exits, since r_R vanishes inside. A wrong-side exit is followed by a return to zero, possibly via resets. Reflect the wrong side to [0,∞). Let w(x) be the expected time to reach 0 when started at x≥0, with resets at fixed rate R beyond a and none below. The generator equation, since a reset itself reaches 0, is

    D w''(x) - R 1{x≥a} w(x) = -1,    w(0)=0.

A bounded continuously differentiable piecewise solution is

    w(x)= -x²/(2D)+C x                  (0≤x≤a),
    w(x)= 1/R+B exp[-κ(x−a)]           (x≥a),
    κ=sqrt(R/D),
    C(a+1/κ)=a²/(2D)+1/R+a/(Dκ),
    B=(a/D−C)/κ.

It is nonnegative: the first formula equals x(C−x/(2D)) and C>a/(2D); the second interpolates monotonically from the positive value w(a) to the positive limit 1/R. To justify identification with the expectation, apply the stopped Dynkin formula to this bounded nonnegative function up to hitting 0, stopped at t. The derivative matches at a, so the piecewise C² generalized Itô formula has no local-time correction. The martingale is integrable since derivative and rates are bounded. This gives E min(τ,t)=w(x)−E[w(X_t)1{τ>t}]≤w(x), proving Eτ≤w(x)<∞; letting t→∞ and using boundedness gives equality. In particular

    w(a)= [a/R+a²/(2Dκ)]/(a+1/κ) →0.

The number of wrong exits preceding success has mean 1. Strong Markov regeneration, or the direct renewal equation T_mean=EH+(1/2)(w(a)+T_mean), gives E T_{r_R}=2 EH+w(a). One may couple its trip durations and signs with the ideal law T_* exactly, and its extra nonnegative sum of return delays has mean w(a)→0. Hence the asserted distribution and first-moment convergence. For an ordinary locally integrable rate the return from −a takes strictly positive time almost surely (continuity on the first Brownian interval, and positive first-reset waiting time by the integrated-hazard continuity). With probability 1/2 the first trip ends at −a. The stochastic trip lower bound then forces strict inequality E T_r>a²/D whenever E T_r is finite, and the conclusion is trivial if infinite. This rederives the prior mean nonattainment. At an instantaneous radial exit-reset boundary every wrong trip is reset immediately, so the geometric-sum law is exact.

## 3. Reset-location optimization: arbitrary target laws

This is the different protocol of the source Sections 4–6. Fix a constant reset rate ρ>0, D>0, put α=sqrt(ρ/D) and K(x)=(α/2)exp(−α|x|). Reset locations are sampled IID from a probability measure P on R, including the initial location. Independently a single target x is sampled from a fixed probability measure ν and kept fixed during search. Set

    p_P(x)=∫K(x−y)P(dy),
    F(P)=∫ν(dx)/p_P(x).

The density p_P is strictly positive continuous and integrates to 1. As in source (47)–(49),

    E target-averaged absorption time = (α/(2ρ)) F(P) − 1/ρ.

For completeness, conditional on a given target x, the probability to hit before the exponential reset time in one trial is Q=(2/α)p_P(x), by the Laplace transform of a one-sided Brownian hitting time. The expected length of the trial is (1−Q)/ρ, and renewal gives (1/Q−1)/ρ. This includes atoms of ν and P, with absorption at time zero if the initial location is the target. Integrating proves the formula even for infinite times. We can thus minimize F alone.

**Theorem 2.** Write ν_j=ν([j,j+1)), j in Z. There is a P of finite F if and only if

    sum_{j in Z} sqrt(ν_j)<∞.                                      (1)

If finite, the minimum is attained. For any P with finite F, define its score

    S_P(y)=∫ K(x−y) ν(dx)/p_P(x)².

Then P minimizes F if and only if S_P(y)≤F(P) for every real y. At an optimum, S_P is finite and continuous and equals F(P) on supp(P). If ν has full topological support the optimal P is unique. If ∫exp(2α|x|) ν(dx)<∞, every optimal P has compact support. If ν has compact support, every optimal P is supported in its closed convex hull regardless of the exponential-tail condition.

### 3.1. Finiteness and attainment

The elementary multiplicative comparison

    exp(−α|x−y|) ≤ p_P(x)/p_P(y) ≤ exp(α|x−y|)                   (2)

is inherited from the kernel and holds for all x,y. Thus p_P(x) is between e^{−α}p_P(j) and e^α p_P(j) on [j,j+1). Integration and normalization give sum_j p_P(j)≤e^α. If F(P)<∞, Cauchy–Schwarz on every finite set of indices gives

    sum_j sqrt(ν_j) ≤ (sum_j ν_j/p_P(j))^{1/2}(sum_j p_P(j))^{1/2}
                    ≤ e^α sqrt(F(P)),

by monotonic passage to the full sum. Conversely if Z=sum_j sqrt(ν_j)<∞, choose P({j})=sqrt(ν_j)/Z. On I_j for ν_j>0, p_P(x)≥(α/2)e^{−α} sqrt(ν_j)/Z, so F(P)≤(2e^α/α)Z². This establishes (1).

Now take a minimizing sequence of probability measures P_n with finite F(P_n)→F_*<∞. The weak-* compactness of subprobabilities as positive functionals on C_0(R), and its sequential version on this separable space, give a subsequence converging vaguely to a subprobability P of mass m∈[0,1]. For each fixed x, K(x−⋅) belongs to C_0(R), hence p_{P_n}(x)→p_P(x). Fatou gives F(P)≤F_* (using the same formula for subprobabilities and the infinity convention). Thus m>0, since ν is nonzero and m=0 would give identically zero denominator. Certainly F_*>0 because every density p_P≤α/2 and ν has total mass one. If m<1, normalization gives F(P/m)=m F(P)≤m F_*<F_*, contradiction. Hence m=1 and P is an admissible minimizer.

### 3.2. Global optimality criterion and uniqueness

For positive numbers u,v, convexity of reciprocal gives 1/v≥1/u−(v−u)/u². If S_P≤F(P), then for any competing probability measure Q, Tonelli gives

    ∫p_Q(x) ν(dx)/p_P(x)² = ∫S_P(y) Q(dy) ≤ F(P).

Integrate the scalar inequality (its right hand side has integrable negative part by this bound) to conclude F(Q)≥F(P). Conversely if P is optimal, vary toward δ_y with P_t=(1−t)P+tδ_y, t∈(0,1). Setting h(x)=K(x−y)/p_P(x), the difference quotient is

    (F(P_t)−F(P))/t = ∫ (1−h(x))/(1+t(h(x)−1)) ν(dx)/p_P(x).

The nonnegative contribution (h≤1) is bounded by (1−t)^{-1} times the finite F(P) measure density; on h>1 the magnitude increases monotonically to h−1 as t↓0. Dominated and monotone convergence on the two parts yield right derivative F(P)−S_P(y) in the extended sense. Optimality implies this is nonnegative. Hence S_P(y)≤F(P) for all y. Integration of S_P against P gives exactly F(P), proving equality P-almost surely. The kernel comparison analogous to (2) applies to S_P with its positive integrand, and since it is finite everywhere this proves continuity, hence equality on supp(P).

If ν has full support and two minimizers P,Q existed, strict convexity of reciprocal would force p_P=p_Q ν-almost surely and then everywhere by continuity/full support. Distributionally K−K''/α²=δ_0, so the mapping P↦p_P is injective. Thus P=Q.

For the exponential-moment condition, choose a compact interval carrying positive P-mass. The kernel lower bound on that interval gives p_P(x)≥c e^{−α|x|} for some c>0. Hence the measure ν(dx)/p_P(x)² is finite by the specified moment. Its convolution S_P with K∈C_0 is a continuous function tending to zero at infinity (dominated convergence). The positive maximum score F(P) is attained on supp(P); therefore that support is bounded and closed. If ν itself is supported in [L,U], push a competing P forward by nearest-point projection onto [L,U]; for any y outside the interval, K(x−proj(y))>K(x−y) for all x in the target interval. This strictly increases the density on every target x if P has positive exterior mass, and strictly decreases any finite F, so no optimum has exterior mass.

These general statements develop the prior existence and optimality test in a self-contained form, rather than a closed formula for each arbitrary ν; no novelty in general finite-value/existence/KKT is claimed.

## 4. Complete unique optimizer for smooth strictly log-concave targets

Assume now ν(dx)=q(x) dx, q(x)>0 for every x, q normalized, V(x)=−log q(x) real C² and V''(x)>0 on R. Smoothness is more than needed but avoids measure-derivative subtleties. Define tail slopes

    L_- = −lim_{x→−∞} V'(x) ∈(0,∞],
    L_+ =  lim_{x→+∞} V'(x) ∈(0,∞].

Their positivity follows from integrability of q and strict convexity (V' increasing; otherwise q fails to be integrable on one half-line). In particular q and sqrt(q) have exponentially bounded tails and (1) holds. Define

    I_+(x)=∫_0^∞ exp(α t) q(x+t)/q(x) dt,
    I_-(x)=∫_0^∞ exp(α t) q(x−t)/q(x) dt.

Values +∞ are allowed. If L_+>2α, let b_+ be the unique real solution I_+(b_+)=1/α; otherwise put b_+=+∞. If L_->2α, let b_- be the unique real solution I_-(b_-)=1/α; otherwise put b_-=-∞.

**Theorem 3.** The following cases give the unique optimal resetting probability measure.

(i) If b_-<b_+, define the positive integrable function g by

    g(x)=sqrt(q(x))                                      b_-≤x≤b_+,
    g(x)=sqrt(q(b_-)) exp[α(x−b_-)]                      x<b_- (finite b_-),
    g(x)=sqrt(q(b_+)) exp[−α(x−b_+)]                     x>b_+ (finite b_+).

Put p=g/∫g. The unique optimal measure is the distributional derivative expression

    P=p−p''/α².                                          (3)

On the interior (b_-,b_+) it has strictly positive density

    p(x)[1−V'(x)²/(4α²)+V''(x)/(2α²)];

away from the closed interval it has no mass, and it has atoms of strictly positive masses

    p(b_-)[α+V'(b_-)/2]/α²       at a finite left endpoint,
    p(b_+)[α−V'(b_+)/2]/α²       at a finite right endpoint.

At an infinite endpoint no atom is specified. Thus the reset support is explicitly the whole (possibly half-infinite or full) closed interval with these finite-endpoint atoms.

(ii) If b_-≥b_+, both endpoints are finite, and there is a unique b∈[b_+,b_-] with I_+(b)=I_-(b). The unique optimal measure is δ_b. This includes touching endpoints.

In all cases the minimum mean can be obtained by substituting p into the integral in Section 3; case (ii) has p(x)=K(x−b).

### 4.1. Endpoints and positivity

By strict convexity, for each t>0 the ratio q(x+t)/q(x) is strictly decreasing in x and q(x−t)/q(x) is strictly increasing. Thus I_+ is strictly decreasing where finite, and I_- strictly increasing. If L_+>2α, I_+ is finite and continuous for every finite x: for x in any compact range, q(x+t)≤C exp(−β t) for some β>α by its right tail, and denominators are bounded away from zero. Its limit at +∞ is 1/(L_+−α), interpreted as zero if L_+=∞. Indeed the integrand decreases pointwise to exp[−(L_+−α)t], and is dominated by any one finite initial integrand. This limit is strictly less than 1/α. At −∞, the integral over x+t in any fixed interval of positive q mass diverges because q(x)→0 and the factor exp(−α x)→∞. Consequently a unique finite root exists. When L_+≤2α, for every finite x the strict inequality V'(u)<L_+ for finite u gives I_+(x)>1/α by comparing its integrand to exp(−αt), including when integral diverges. Hence no finite root is needed and b_+=∞. Reflect the argument for b_-.

At a finite right root, V'(b_+)<2α: if it were ≥2α, strict convexity would force I_+(b_+)<1/α. Similarly V'(b_-)>−2α. At an infinite endpoint the corresponding strict inequality holds throughout its half-line by the limit slope. Thus in the interval (b_-,b_+) the derivative V' lies strictly between −2α and +2α. The displayed g is integrable by exponential tails. Interior differentiation gives the positive density in (3). Its derivative jumps downward at each finite endpoint, with jumps exactly the negatives of the stated atom masses times α². Exterior g''=α²g. Therefore (3) is a positive finite measure; the total mass is 1 because the integral of p is 1 and its distributional second derivative has mass zero (p' has bounded variation with limits zero, by the explicit pieces and convexity; on an infinite end bounded V' and integrable V'' there imply integrability of the displayed p''). Equivalently (3) integrated against smooth expanding cutoffs yields limit 1 since p integrable. The equation p=K*P follows by injectivity of the inverse operator in integrable functions or Fourier transform; K's Fourier transform is α²/(α²+t²), with the convention exp(itx). At coincident/crossed finite endpoints, continuity and strict monotonicity give a unique intersection I_+(b)=I_-(b) between the two roots, and its common value is at most 1/α.

### 4.2. Score inequality on the support interval

In case (i), write p=c g, c=(∫g)^{-1}, and w=q/p². On the central interval w equals the positive constant m=c^{-2}. Off the right endpoint r=b_+ when finite, one has

    w(r+t)=m exp[2αt] q(r+t)/q(r).

The root condition is exactly

    ∫_0^∞ exp(−αt) w(r+t) dt = m/α.                     (4)

The left endpoint has the analogous equation. Also w tends to zero at a finite endpoint's infinite tail because its slope L_+>2α (or L_->2α on the left). On any infinite end, w stays constant. In particular w is continuous bounded on R. Write S=K*w, a bounded C² function satisfying S''=α²(S−w) (convolution with this fundamental solution). For y inside the central interval, split the convolution into the left and right half-lines about y. At every finite endpoint the weighted tail extension has exactly the same integral as the constant m by (4); on infinite ends there is no extension. Thus S(y)=m throughout the entire central interval. At a finite endpoint r, S(r)=m, S'(r)=0, also by continuity.

For t>0, log(w(r+t)/m)=2αt−V(r+t)+V(r). Its derivative at zero is positive by the strict slope property at the finite endpoint. It is strictly concave, and eventually strictly decreases at a rate bounded away from zero (tail slope >2α). Consequently it crosses zero exactly once on t>0, say at t=t0, and w>m for 0<t<t0, w<m for t>t0. Solve the inhomogeneous second-order ODE from the boundary data to obtain for 0<t≤t0

    S(r+t)−m = −α∫_0^t sinh[α(t−u)] [w(r+u)−m] du <0.

On t>t0, w<m. The score tends to zero at that infinity (convolution of bounded w with integrable K, and w→0 pointwise at this end). If S−m became positive, it would have a positive interior maximum beyond t0, where S''=α²(S−w)>0, contradiction. Thus S≤m on the entire right exterior. Reflect for the left exterior. This is a global score bound, not only stationarity under variations supported in the central interval.

Since P is supported on that interval and S=m there, Tonelli yields F(P)=∫S dP=m. Theorem 2's optimality criterion proves P optimal, and full support of ν gives uniqueness.

### 4.3. Point-mass phase

For case (ii), P=δ_b, p=K(⋅−b), and w(x)=q(x)/p(x)². On each side it tends to zero since both tail slopes are >2α. At b,

    S(b) = (α/2) w(b) [I_+(b)+I_-(b)] = λ≤w(b),
    S'(b)= (α²/2) w(b) [I_+(b)−I_-(b)] =0.

The score convolution is again C². For t>0, log w(b+t) is strictly concave (second derivative −V''), and log w(b−t) likewise. On either half-line there is a finite last crossing of level λ, after which w<λ. More precisely w(b)≥λ and strict concavity of the log makes the superlevel set on t≥0 an interval [0,t0], possibly with t0=0. In the touching-root case where w(b)=λ, the corresponding slopes satisfy V'(b)<2α and V'(b)>−2α, so both t0 positive. In every case with finite t0>0 the above initial-value integral, now from S(b)=λ, S'(b)=0, gives S≤λ until t0, and strict inequality at t0 when w>λ on a nonempty open segment. If t0=0 the initial value is simply λ. After t0 the same interior maximum argument, with w<λ and S tending to zero, gives S≤λ on either half-line (including t0=0). Thus S≤S(b)=F(P); Theorem 2 again establishes global optimality. No extra critical-point assumption is used.

### 4.4. Gaussian example and comparison with source's clipped proposal

For q(x)=(β/π)^{1/2} exp(−β x²), β>0, both tail slopes are infinite. By symmetry I_+(x)=I_-(-x) and the two roots are negatives of each other. Put

    I_+(x)=∫_0^∞ exp[(α−2βx)t−βt²] dt.

If I_+(0)≤1/α, the optimum is δ_0. Otherwise the support interval is [−r,r], r>0 the unique root I_+(r)=1/α, and r<α/β. The latter follows both from the root slope criterion and directly because at x=α/β the integral is strictly less than 1/α. The optimal density is proportional to exp(−βx²/2) inside and matched exponential tails outside, with positive atoms in the resetting measure at ±r. For example, the transition condition is an explicit one-dimensional Gaussian integral independent of any numerical optimization.

The source's (62)–(67) clipping construction imposes derivative matching so that there are no boundary atoms and is a valid way to realize a prescribed stationary density locally; it does not establish the true global optimum. For its Gaussian central g, the derivative-matched clipping of the desired square-root target has endpoint α/β. In contrast our optimal endpoint is strictly smaller when the interval phase occurs, and the reset measure has endpoint atoms. Uniqueness proves that the derivative-matched construction is not the minimum here, in agreement with He's Gaussian phase calculation. In the point-mass phase it is also not optimal. This does not challenge the valid source inversion identity. For the separate exponential target treated in source Section 5.1, the cusp excludes our C² strictly convex formulation; their formula is explicit prior, not a result claimed anew here. Its global sufficiency follows immediately from the score criterion and is not needed for our smooth-target result.

## 5. Prior, limitations, and verification

The source's renewal/MFPT equation (49), Laplace convolution and differential inversion (55)–(56), unconstrained square-root optimum (54), and compact-support matching construction (62)–(67) are prior and essential. The source gives the explicit exponential target phase and known-side optimum, both credited. Standard Brownian Tanaka/Skorokhod ordering, strong Markov renewal, weak compactness of measures, convexity and scalar maximum principle are proof ingredients, not new general methods. The two He papers above are also prior for the exact symmetric-rate mean optimization (including finite-cap optimal rule), the general reset-location finiteness and attainment/KKT theorem, and the Gaussian special case of boundary atoms and point-mass phase. The distinct proposed claims concern the full stochastic-order law and the explicit globally optimal solution for all smooth strictly log-concave full-support densities including asymmetric one-sided and two-sided support clipping, boundary atoms and the point-mass phase.

No claim is made about the optimal symmetric spatial rate with a fixed finite cap, arbitrary history-dependent strategies that learn the target's side, physical resetting costs, higher-dimensional Brownian point targets, or a closed formula for arbitrary multimodal target laws. The explicitly solvable extension here is all smooth strictly log-concave full-support densities, not all target laws. Two independent internal mathematical reviews passed the proof. No external validation or formal verification.

Prior screen at writing: exact internal repository source identifier 1107.4225 gave zero hits. Broad indexed conventional searches for the symmetric spatial rate question, exact resetting location optimizer for Gaussian and general log-concave targets, and optimality via boundary atoms/KKT returned the original source, the Evans–Majumdar–Schehr 2020 resetting review, and nearby studies of fixed Gaussian resetting distributions or optimization over the time/constant rate rather than these location measures. However direct WRS search identified precisely two He papers above resolving both original mean questions. Accordingly there is no originality claim for the original questions, general KKT, and Gaussian example. Indexed site-restricted Hexagon/EvidencePress searches did not identify a matching work on the proposed extensions; these are not exhaustive direct archive checks. A direct supplemental check of the complete prior texts found P001345 Theorems 1–3 formulate mean optimization only (including geometric renewal attempt probability, but not the stochastic-order theorem and exit-time product law), and P001344's explicit cutoff theorem is Gaussian-only (with the same score argument in Appendix C); no general asymmetric strictly log-concave phase theorem was located. Priority remains provisional.
