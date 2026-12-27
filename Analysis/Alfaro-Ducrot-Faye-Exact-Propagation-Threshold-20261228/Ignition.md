# Exact logarithmic threshold for ignition reaction–diffusion in every dimension

Independent internal mathematical audits passed. Complete answer to the stated ignition numerical prediction; external priority provisional. Pure PDE model, no real combustion or other hardware prediction.

## Source and prior

Matthieu Alfaro, Arnaud Ducrot and Grégory Faye, “Quantitative estimates of the threshold phenomena for propagation in reaction-diffusion equations,” SIAM Journal on Applied Dynamical Systems 19 (2020), DOI10.1137/19M1292187. Latest arXiv:1910.04016v1 Oct9 2019 https://arxiv.org/abs/1910.04016, full https://arxiv.org/pdf/1910.04016 and author-posted final https://www.math.univ-toulouse.fr/~gfaye/articles/ADF-threhold_final.pdf directly checked. Assumption1.1, Eq1.6, Proposition1.2 pp3–4 specify ignition equation and ball plateau, extinction/propagation threshold. Their Theorem1.3 p4 proves lower coefficient 1/sqrt(r+) and upper 2/sqrt(r−), for local linear bounds. §5.1 p12 and Table1 explicitly predicts for f(u)=(u−θ)_+(1−u) that L*_ε/log(1/ε)→1/sqrt(1−θ), in one dimension, from simulations. We prove the predicted coefficient and extend to every fixed spatial dimension and all ignition laws with finite positive right derivative at ignition threshold, without requiring sharpness of each finite-ε threshold. The lower estimate is entirely prior; new content is the matching upper estimate via an explicit expanding-amplitude, shrinking-radius two-phase subsolution. Distinguish bistable f<0 below θ: proof does not treat it or purported universal formula for that separate numerical class.

Prior conventional exact-source, author/followup, and descriptive searches located original SIADS2020, later Alfaro–Ducrot–Kang SIAM J Math Anal 55 (2023) nonlocal diffusion and Faye–Zhao DCDS-S DOI10.3934/dcdss.2026099 fractional Laplacian thresholds; those are different operators and do not establish the precise local ignition coefficient indexed here. Theorem1.3 and Proposition1.2 prior below are used directly. Indexed specialist searches of exact ID/title and ignition logarithmic threshold including WRS, Left to Solve, certXiv, AIProofWatch, Hexagon, aiXiv yielded no matching proof; direct complete registry search access not established. Live repository search blakestone-x/math exact 1910.04016 zero on current snapshot; no known concurrent overlap reported. Priority remains provisional, not first-discovery assurance.

## 1. Theorem

Fix any integer d≥1 and θ∈(0,1). Let f:R→R be locally Lipschitz, f=0 on (−∞,θ]∪[1,∞), f>0 on (θ,1), and suppose

    a=lim_(s↓0) f(θ+s)/s ∈ (0,∞).

Let u be the bounded solution of u_t=Δu+f(u) on R^d with u(0,x)=(θ+ε) 1_{|x|<L}, 0<ε<1−θ. Write L_ext(ε)=sup radii for which u→0 uniformly and L_prop(ε)=inf radii for which u→1 locally uniformly, precisely source definitions. Then

    L_ext(ε)/log(1/ε) → 1/sqrt(a),
    L_prop(ε)/log(1/ε) → 1/sqrt(a).

In particular, when their finite-ε threshold is sharp, the same holds for L*_ε. For source prototype f(u)=r(u−θ)_+(1−u) on [0,1], extended zero below0/above1, a=r(1−θ), giving exact 1/sqrt[r(1−θ)], including all θ∈(0,1). This confirms source §5.1 for r=1,d=1 and gives full all-d, all such ignition-law version. No claim about a=0 or bistable models. No result about exact equality L_ext=L_prop at finite ε beyond known prior conditions.

### Lower bound (source prior)

Given any a_+>a and any 0<a_-<a, by right derivative and ignition nonnegativity there are positive right neighborhoods of θ in which source Assumption1.1(i) holds with r+=a_+, and (ii) holds with r−=a_−; (ii) also holds below θ since f=0≥a_−(u−θ). Therefore their Theorem1.3 yields liminf L_ext/log≥a_+^−1/2. Let a_+↓a. Proposition1.2 assures both thresholds positive finite for each ε and that a fixed height above θ on a sufficiently large ball propagates. Comparison gives L_ext≤L_prop. Thus it remains only to prove limsup L_prop/log≤a^−1/2.

## 2. Moving radial interior superspectral shape

Fix any c>1/sqrt(a). Choose 0<α<a sufficiently close to a and v>0 sufficiently small such that

    c > 1/sqrt(α)+v/α.                                  (2.1)

Choose fixed δ∈(0,1−θ) such that f(θ+s)≥αs for all s∈[0,δ]. Put k=sqrt(α), ℓ=log(1/ε), L=cℓ, T=(log(δ/ε))/α for ε<δ. Define the radial function

    F(r)=∫_(S^(d−1)) exp(v r ω·e_1) dσ(ω),   r≥0,

where σ is normalized surface probability (for d=1 equally weighted signs). Then F(|x|) is smooth on R^d, ΔF=v²F, F(0)=1, F'(r)>0 for r>0 by pairing signs, F'/F≤v, and

    log F(r)/r→v,       F'(r)/F(r)→v       as r→∞.        (2.2)

To see both limits, every cap ω·e_1>1−η has positive mass for fixed η>0, giving lower exponential rate v(1−η); upper ≤e^{vr}. The tilted distribution proportional to e^{vr ω·e_1} concentrates near ω·e_1=1: mass on ≤1−η is at most e^{−vrη/2}/σ{ω·e_1>1−η/2}. Its expected cosine tends1, proving derivative limit.

Fix B=v/(8k)>0 and fixed C_0>0 so large that B e^{C_0}>2θ. Set

    b_0=L−(ℓ+C_0)/k.

For all sufficiently small ε, b_0>0 and log F(b_0)−v²T→∞: indeed divided by ℓ the limit is

    v(c−1/k)−v²/α >0                                 (2.3)

by (2.1). For all t∈[0,T], define b(t)>0 implicitly

    F(b(t))=F(b_0)e^{−v²t}.

Existence, uniqueness and C¹ follow from F strictly increasing from1 to∞. Since its minimum right-hand side at t=T→∞, b(T)→∞; b(t)≥b(T). Differentiation yields b'(t)=−v²/(F'(b)/F(b))≤−v. By (2.2), for all sufficiently small ε and all t∈[0,T], F'(b)/F(b)≥v/2. Also (d−1)/b(t)≤v for all sufficiently small ε (d fixed, d1 trivial).

Let A(t)=εe^{αt}≤δ and define for r=|x|≤b(t)

    w_in(t,r)=A(t)[1−F(r)/F(b(t))].

It satisfies 0≤w_in≤δ, zero at b(t), smooth at origin. Since 1/F(b(t))=e^{v²t}/F(b_0) and ΔF=v²F, exactly
    (∂_t−Δ)w_in = α w_in.
Thus U_in=θ+w_in satisfies (∂_t−Δ)U_in≤f(U_in) throughout the inner region by the local lower reaction bound. Crucially this uses the single positive branch only; there is no artificial amplification of a negative deficit there.

## 3. Negative phase with no reaction and gluing

For r≥b(t) put z=r−b(t)≥0 and
    Z(z)=B(e^{kz}−e^{−kz}),    Z≥0, Z'>0, Z''=α Z.
Define U_out=θ−A(t) Z(z). It is ≤θ. On the region wherever U_out>0, f(U_out)=0 by ignition. Direct radial derivative gives
    (∂_t−Δ)U_out
      = −A(t)[αZ−b'(t)Z'−Z''−(d−1)Z'/r]
      = −A(t)[−b'(t)−(d−1)/r] Z' ≤0
because −b'≥v≥(d−1)/b(t)≥(d−1)/r. This also holds in its negative continuation with f=0, but we use a compactly supported nonnegative profile.

Define the whole subsolution

    U(t,x)=θ+w_in(t,|x|)               if |x|≤b(t),
           max{0, θ−A(t) Z(|x|−b(t))} if |x|≥b(t).

It is continuous at moving b(t) (both equal θ), and at outer clipping radius b(t)+Z^{-1}(θ/A(t)) (both equal0). It is bounded in [0,θ+δ], locally piecewise smooth, compactly supported uniformly in t for each fixed ε: radius≤b_0+Z^{-1}(θ/ε)<∞. The outward radial derivative jump at b is
    U_r(out)−U_r(in)
      = −A·2kB + A F'(b)/F(b)
      ≥ −A v/4 + A v/2 >0.
At clipping radius derivative likewise jumps upward from −A Z'<0 to0. Distributional spatial Laplacian has at each interface exactly surface delta with coefficient the outward derivative jump (normal points radial outward), hence contributes a nonnegative measure to ΔU. The moving interfaces cause no distributional time derivative delta, since U is continuous with matching traces on both sides; integration by parts in the time-dependent regions cancels the boundary terms. Thus ∂_tU−ΔU−f(U)≤0 in distributions on [0,T]×R^d with the prescribed continuous initial trace. Origin smooth since F(|x|) smooth and b>0. Equivalently use piecewise integration across smooth moving radial hypersurfaces; d1 interfaces are two moving points and the same outward derivative rule.

The standard parabolic comparison principle applies to this bounded compactly supported weak subsolution and bounded solution 0≤u≤1. One can justify directly: spatially integrate the difference against its positive part with smooth approximations, on any finite ball containing the subsolution support all times and u≥0 outside. f Lipschitz on [0,1], so 1/2 d/dt ||(U−u)_+||² ≤Lip(f)|| (U−u)_+||² after subtracting nonnegative gradient energy and accounting for nonpositive interface residual; initial ordering implies zero positive part by Gronwall. The piecewise locally Lipschitz U has time derivative and spatial gradient in L² on finite cylinders for each ε; mild solution with indicator initial datum converges in local L², so initial trace ordering in L² is adequate. No smoothness of discontinuous initial datum is required.

At t=0, for |x|≤L, U≤θ+ε. For |x|≥L, z=|x|−b0≥(ℓ+C0)/k and
    ε Z(z)≥B(e^{C0}−ε²e^{−C0})≥θ
for sufficiently small ε by C0 choice. Hence U=0 there. Thus U(0,·)≤(θ+ε)1_{B_L} a.e., and comparison proves U≤u for t∈[0,T].

## 4. Transition to propagation

At t=T, A(T)=δ. For each fixed R>0, b(T)→∞, so entire B_R lies in inner region eventually and
    inf_(|x|≤R) U(T,x)
      ≥ θ+δ[1−F(R)/F(b(T))] ≥ θ+δ/2
for all sufficiently small ε. By source Proposition1.2 choose fixed R sufficiently large that initial height θ+δ/2 on B_R propagates to1 locally uniformly. Since u(T,·) dominates this plateau and 0≤u≤1, autonomous comparison yields propagation from the actual original initial radius L=cℓ. Therefore L_prop(ε)≤c log(1/ε). Send ε↓0 then c↓1/sqrt(a), obtaining limsup≤1/sqrt(a). Together with prior lower and ordering of thresholds proves both limits.

## 5. Significance and exact boundaries

The mechanism avoids factor-two loss of a global linear comparison that incorrectly amplifies all below-threshold negative deficits at the same rate as the ignition perturbation. A growing positive core comes from exact positive radial Helmholtz eigenfunction; the deficit phase solves a different local reaction (zero) and its smooth-enough interface has favorable derivative sign. Independent tunable inward speed v→0 gives optimal leading thickness 1/sqrt(a), not heuristic matching. All constants chosen fixed before ε→0, and curvature cost absorbed because b(T) diverges. No assumptions on differentiability beyond positive right derivative at θ and Lipschitz reaction. If only 0<a_-≤liminf slope≤limsup slope≤a_+<∞, same proof gives the source lower coefficient 1/sqrt(a_+) and improved upper coefficient 1/sqrt(a_-), but equality only when right slope limit exists. Bistable below-threshold f<0 invalidates exterior inequality and remains separate. No finite-ε threshold equality or second-order terms claimed. No practical physical ignition system inferred.

**Mandatory source credit:** The authors published the [2021 erratum, DOI 10.1137/20M1385603](https://doi.org/10.1137/20M1385603), requiring the bistable lower linear reaction inequality on the entire interval from 0 to a point above the ignition threshold. The cubic satisfies it. The present bistable matching upper uses that corrected theorem, not the original weaker assumption; the ignition matching upper is independent of that earlier upper. This is the authors' correction, not a new erratum discovery.
