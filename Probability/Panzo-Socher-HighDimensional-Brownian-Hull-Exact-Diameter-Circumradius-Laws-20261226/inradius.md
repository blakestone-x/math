# High-dimensional Brownian convex hull: sharp free-center inradius and inverse order, exponential tails, and all moments

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `cbb36c10564c892a5ec6ecf1da87d76429bf8ccccc951548a869602dd8a06d96`. No exact leading inradius constant; no fixed-origin claim or other volume/surface asympt.


Internally mathematically audited, 26 December 2026. Hugo Panzo and Evan Socher, *Bounds on some geometric functionals of high dimensional Brownian convex hulls and their inverse processes*, Canadian Mathematical Bulletin 69 (2026) 222–235, DOI 10.4153/S0008439525101112, arXiv:2407.08712. Final published p.224, immediately before §2, explicitly leaves the inradius and its inverse as future investigation because the authors were unable to obtain matching orders of their expected values. The inradius is the largest Euclidean ball contained in the hull, with freely chosen center. We give matching orders in every fixed positive or negative moment and exponential dimension-dependent tail control. This completes the source's missing order question, not an exact asymptotic coefficient. It complements the distinct diameter and circumradius limit proof in this research program.

Direct primary and priority check: final source p.223 Eq. (1.2) uses strict exceedance for inverse processes, and Eq. (1.3) credits Eldan for the mean volume formula used below. Panzo's current author publication page https://sites.google.com/view/hugopanzo/publications-and-preprints lists the newer July 2026 planar inradius improvement arXiv:2607.26944, which is only dimension two. Focused direct author/title/high-dimensional inradius/random-walk Gaussian projection searches yielded no identical dimension-order answer. A particularly important distinct prior is *Absorption Probabilities for Brownian Convex Hulls in Arbitrary Dimension*, arXiv:2611.00381: its cited unit ball hitting process is **centered at the origin**, not a ball with optimizable center. The statements below concern free centers only. Searches of the user's live default branch for exact source ID 2407.08712 and Panzo Socher inradius before derivation returned zero at the time checked. A same-source diameter/radius manuscript is independently developing; this is a coordinated complementary missing question, not a separate priority assertion for that result. Focused conventional specialized archive-domain searches found no same answer; priority remains provisional, and this is not external peer review.

## 1. The theorem

For standard Brownian motion B in R^d (independent standard coordinates), let H_{d,t}=conv{B_s:0≤s≤t}. Write I_d(t) for its free-center inradius and I_d=I_d(1). Define T_d(r)=inf{t≥0:I_d(t)>r}, r>0, the strict-exceedance convention of the source.

There exist absolute constants a,c>0 such that for all integers d≥1, and all 0<x≤a/√2,

    P(√d I_d < x) ≤ exp(−c d a²/x²).                           (1)

Also, for every x>0,

    P(√d I_d ≥ x) ≤ min(1,(b_d/x)^d),                          (2)
    b_d=√d (2^{-d/2}/Γ(1+d/2))^{1/d} → √e.

In particular, for every fixed b>√e,

    P(a ≤ √d I_d < b) ≥ 1−O_b(exp(−c_b d))                     (3)

with some c_b>0, after making a smaller if needed. All positive and negative moments of the scaled inradius are bounded uniformly in dimension, and bounded away from zero:

    for every q>0:
    0 < inf_d E(√d I_d)^q ≤ sup_d E(√d I_d)^q < ∞,
    0 < inf_d E(√d I_d)^{-q} ≤ sup_d E(√d I_d)^{-q} < ∞.       (4)

The inverse process identity is T_d(r) =_law r² I_d^{-2}, hence

    E I_d = Θ(d^{-1/2}),  E T_d(r) = Θ(r² d),                   (5)
    for every fixed q>0, E T_d(r)^q = Θ_q(r^{2q} d^q).          (6)

All constants in (5)–(6) independent of d and r. The same probability window (3) and exponential tails control T_d(r)/(r² d). In particular for t≥2/a²,

    P(T_d(r)/(r² d)>t) ≤ exp(−c d a² t),                        (7)

and for t>0 its lower tail is bounded by min(1,(b_d√t)^d), with careful strict/weak endpoints as below. No exact limit constant for √d I_d is asserted.

## 2. Deterministic convex hull support inequality

Take any points x_0,…,x_m∈R^d and let C=(m+1)^{-1}Σ x_j. Put y_j=u·(x_j−C) for unit u and M(u)=max_j y_j. The y_j have zero sum, so M≥0 and

    Σ_{j=0}^m |y_j| = 2Σ_j (y_j)_+ ≤ 2(m+1) M(u).
    Σ_{j=1}^m |y_j−y_{j−1}| ≤ 2Σ_{j=0}^m |y_j| ≤ 4(m+1)M(u).

As y_j−y_{j−1}=u·(x_j−x_{j−1}), it follows that

    h_K(u)−u·C = M(u)
       ≥ [4(m+1)]^{-1} Σ_{j=1}^m |u·(x_j−x_{j−1})|,         (8)

where K=conv{x_j}. Any compact convex K equals the intersection of its support halfspaces; consequently if M(u)≥r for every unit u, then C+r B_2^d⊂K. This includes nonsymmetric K and does not infer inradius merely from a lower bound on width (which alone would be insufficient without additional asymmetry control). Estimate (8) controls the **same explicit center** in all directions.

## 3. Elementary uniform Gaussian absolute-deviation bound

Set m=128d. Let G be an m×d matrix whose entries are independent N(0,1). We prove

    P( inf_{||u||_2=1} (1/m)||Gu||_1 ≥ 1/16 ) ≥ 1−e^{-d}.    (9)

Elementary sphere nets: a maximal ε-separated subset of S^{d−1} is an ε-net with ≤(1+2/ε)^d points, by comparing disjoint radius ε/2 Euclidean balls inside radius 1+ε/2. This holds also d=1.

For each fixed unit v, ||Gv||² has χ²_m law. At t=1/4 the mgf is 2^{m/2}, giving

    P(||Gv||_2>2√m) ≤ exp(−m+(m/2)log2).

On a 1/2-net (size≤5^d), the probability any such failure is ≤ exp(d log5−m(1−log2/2)). On its complement, ||G||_{2→2}≤4√m: for any u choose v within 1/2, so ||Gu||≤2√m+||G||/2, then take supremum. No independence between net vectors is required.

For each fixed unit v, p=P(|N(0,1)|≥1/2)≥1/2 because the density bound P(|N|<1/2)≤1/√(2π)<1/2. The independent Bernoulli indicators 1{|(Gv)_j|≥1/2} have mean ≥1/2. Hoeffding bounds the probability that fewer than m/4 occur by exp(−m/8). If ≥m/4 occur, ||Gv||_1/m≥1/8. Take a 1/64-net of ≤129^d points. Probability of any failure there is ≤ exp(d log129−m/8). On the simultaneous good operator-norm event,

    (1/m)||G(u−v)||_1 ≤ ||G(u−v)||_2/√m ≤4||u−v||_2 ≤1/16.

Thus every unit u has ||Gu||_1/m≥1/16. Since m=128d, the sum of the two failure bounds is

    exp(−d(128(1−log2/2)−log5))
      + exp(−d(16−log129)) ≤ e^{-d}

for every d≥1 (each exponent coefficient exceeds 2, so sum≤2e^{-2d}≤e^{-d}). This proves (9) explicitly, with intentionally nonoptimized constants.

## 4. Brownian lower tail and inverse moments

Apply (8) to x_j=B_{j/m}, j=0,…,m. Independent Gaussian increments are rows G_j/√m. On (9), uniformly unit u,

    Σ_j |u·(x_j−x_{j−1})|
       = ||Gu||_1/√m ≥ √m/16.

Therefore the grid hull, and hence the full Brownian hull, contains the ball of radius √m/[64(m+1)] about its grid sample mean. As m≥1, this radius is at least 1/(128√m)=a/√d with

    a=1/(128√128)>0.
    P(I_d≥a/√d)≥1−e^{-d}.                                     (10)

This constructive lower bound uses only 128d increments, not a dense approximation or hull enumeration.

For a positive integer k, partition [0,1] into k equal subintervals. Translate each segment to start at zero. The k segment hulls are independent and distributed as k^{-1/2} H_{d,1}; their inradii J_j are translation invariant. Each is contained in the full hull, so I_d≥max_j J_j. In particular

    P(I_d < a/√(dk))≤e^{-dk}.                                 (11)

For 0<x≤a/√2 choose k=floor(a²/x²)≥2. Then a/√k≥x and k≥a²/(2x²). Equation (11) yields

    P(√d I_d < x) ≤ exp(−d a²/(2x²)).

This is (1) with c=1/2. The strict inequality is intentional, sufficient for negative-moment tails. Equation (10) also gives the left side of (3).

For p>0 the random variable Y_d=√d I_d has E Y_d^{-p}=p∫_0^∞ z^{p−1}P(Y_d^{-1}>z)dz, with tail for z≥√2/a bounded by exp(−d a² z²/2)≤exp(−a² z²/2). This proves uniform upper bound on every negative moment and implies I_d>0 almost surely. No event of zero inradius is hidden.

## 5. Upper tail by the exact mean volume

A Euclidean ball inside the hull has volume κ_d I_d^d≤V_d(H_{d,1}), κ_d=π^{d/2}/Γ(1+d/2). The classical Eldan expectation, quoted in the source Eq. (1.3), is

    E V_d(H_{d,1})=(π/2)^{d/2}/Γ(1+d/2)^2.

Thus E I_d^d≤2^{-d/2}/Γ(1+d/2). By Markov we obtain (2) exactly. Stirling implies b_d→√e. In particular b_d≤B for some absolute B≥1, and for fixed b>√e, b_d/b≤r_b<1 for sufficiently large d. Combine (2) with (10) to yield (3), adjusting finite constants if desired.

For fixed q>0 and integers d≥q, Lyapunov's inequality gives E Y_d^q≤(E Y_d^d)^{q/d}≤b_d^q≤B^q. For the finitely many d<q, all moments of I_d finite by I_d≤sup_{0≤t≤1}||B_t|| (use ball diameter ≤ hull diameter ≤2 sup norm) and Brownian max moments. This proves uniform upper positive moments without requiring an invalid use of a d-th moment bound for orders larger than d. Uniform positive lower moments follow (10): E Y_d^q≥a^q(1−e^{-1}). Uniform negative lower moments follow from e.g. P(Y_d≤2B)≥1−2^{-d}≥1/2 by (2), so E Y_d^{-q}≥(2B)^{-q}/2. This proves (4).

The volume argument also gives the sharper mean upper asymptotic limsup_d √d E I_d≤√e, and Jensen yields liminf_d E T_d(1)/d≥1/e. These constants are bounds only, not asserted sharp. The new achievement is matching dimensional orders and moment scale.

## 6. Strict-exceedance inverse law

For completeness, I_d(t) is continuous and nondecreasing in t: monotonicity by hull inclusion. Brownian uniform continuity on compact time intervals ensures continuity of the hull in Hausdorff metric; support functions differ by at most Hausdorff distance. For compact convex K, I(K)=max_{c∈K} min_{||u||=1}(h_K(u)−u·c). Equivalently one can maximize over all c∈R^d, since any positive minimum forces c∈K by separation, and some c∈K gives nonnegative minimum. Hence support sup-norm perturbation bounds |I(K)−I(K')| by Hausdorff distance, proving continuity even at degenerate hulls.

For any t>0, the strict hitting definition and continuity yield

    {T_d(r)<t}={I_d(t)>r}.

Indeed an earlier exceedance persists by monotonicity; a strict exceedance at t already holds shortly before t by continuity. Brownian scaling says I_d(t)=_law √t I_d. Hence

    P(T_d(r)<t)=P(I_d>r/√t)=P(r² I_d^{-2}<t).

This equality of strict distribution functions gives the stated law irrespective of possible plateau/equality events at the threshold. The limit of the right side is one as t→∞, proving finite hitting almost surely. Equation (4) transfers to (5)–(6). For t≥2/a², P(T_d(r)/(r²d)>t)=P(Y_d<t^{-1/2})≤exp(−da²t/2). For t>0, P(T_d(r)/(r²d)≤t)=P(Y_d≥t^{-1/2})≤min(1,(b_d√t)^d). The first threshold is strict and the second weak, exactly matching (1) and (2). No claims of concentration at a unique limit or actual pathwise equality with inverse functional at time one.

## 7. Scope

The free-center distinction is decisive: the maximizing center can depend on the path; our explicit feasible center is an average of O(d) sampled path values. This is a mathematical hull result, not a statement about when the hull contains a prescribed neighborhood of its initial point, where known time scales differ drastically. The source's original question was to match inradius and inverse expected-value orders; (5) resolves that order question and (1)–(7) add uniform tail/moment information. Exact limiting constants, shape of near-extremizing centers/directions, joint fluctuations with diameter/circumradius, and volume/surface inverse sharp constants remain open here.

Primary prior credits: Eldan, *Volumetric properties of the convex hull of an n-dimensional Brownian motion*, Electron. J. Probab. 19 (2014), https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/view/2571/0.html; Panzo–Socher final DOI above; planar Panzo et al. source and arXiv:2607.26944; classical sphere net and scalar Hoeffding concentration. The actual new lower argument is deterministic centered support via total variation of discrete projected increments and simultaneous Gaussian ℓ1 control, amplified by independent subpath blocks. Independent mathematical review required before publication.
