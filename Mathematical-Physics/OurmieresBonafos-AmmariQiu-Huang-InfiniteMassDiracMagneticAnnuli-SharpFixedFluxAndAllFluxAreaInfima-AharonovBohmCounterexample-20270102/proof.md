# Sharp fixed-area spectral infima for Aharonov–Bohm infinite-mass Dirac annuli

2 January 2027.

## Abstract

We determine a sharp spectral optimization law for planar concentric annuli carrying a flat Aharonov–Bohm magnetic connection and infinite-mass boundary condition, for every nonnegative Dirac mass. For each fixed flux α in [0,1/2), the infimum of the lowest positive eigenvalue over concentric annuli of a prescribed area is the lowest regular fractional Bessel threshold of order −α at the equal-area outer radius, approached strictly only as the hole tends to zero in this class. We also determine the exact infimum over all fluxes and annuli of that fixed area: it is the unique energy λ>m for which the radial momentum times the area radius equals arctan √((λ+m)/(λ−m)), hence π/(4R_A) when m=0. It is approached by holes tending to zero and flux tending to one half from below, never attained by a genuine annulus. As a consequence for every fixed α∈(0,1/2) and m≥0, a sufficiently small concentric hole with this flat connection gives a first positive eigenvalue strictly below the nonmagnetic equal-area disk. This is a failure of comparison to the nonmagnetic disk, not a claim about a singular-flux disk with an unspecified selfadjoint extension. The exact massless small-hole Bessel branch is classical (Huang et al., 2018), and is fully credited. Our proofs provide the all-radii sharp lower, massive extension and exact variational infima.

## 1. Statement and conventions

Let A_{a,R}={x∈R²:a<|x|<R} with 0<a<R, area π(R²−a²). Fix area parameter R_A>0 and always impose R=√(R_A²+a²). Fix mass m≥0 and real flux α. Use magnetic Dirac expression

    D_{m,α}= σ·(−i∇−A_α)+m σ_3,
    A_α(r,ϑ)= (α/r) e_ϑ,

where σ are the standard Pauli matrices. This smooth vector potential on the actual annulus has zero magnetic field there, but phase holonomy 2πα around the hole. The minus sign in the coupling is fixed so the effective angular index is ℓ−α; switching sign of α gives the opposite convention. Impose the infinite-mass condition v=iν u on each boundary circle, where ν is its outward complex normal. The standard selfadjoint H¹ domain on the smooth annulus has compact resolvent; for each fixed a>0 the magnetic term is bounded, so this follows from the nonmagnetic realization by bounded selfadjoint perturbation (compactness of resolvent retained). Let λ_1^+(a,R;m,α) be its lowest positive eigenvalue.

For h∈(0,1/2] define Λ_h(R_A,m)>m as the unique positive eigen-threshold of the regular fractional radial branch with order ν=h−1/2∈(−1/2,0]. More explicitly write k=√(λ²−m²), c=k/(λ+m), and the regular branch on positive radius

    u_h(r)=J_{h−1/2}(kr),      
    w_h(r)=c J_{h+1/2}(kr).

The *first* angle π/4 hitting radius of this pair equals R_A precisely at λ=Λ_h. Equivalently it is the first positive threshold solution

    J_{h+1/2}(k R_A)/J_{h−1/2}(k R_A)
                             = (λ+m)/k                       (1)

before the first positive zero of the denominator. These are definitions via a regular fractional ODE on r>0, not a newly specified operator domain on a singular disk. Existence and uniqueness are proved below.

Theorem 1 (fixed flux). For every α∈[0,1/2), put h_0=1/2−α. For every true concentric annulus at fixed area and every m≥0,

    λ_1^+(a,√(R_A²+a²);m,α) > Λ_{h_0}(R_A,m).               (2)

Moreover

    lim_{a↓0} λ_1^+(a,√(R_A²+a²);m,α) = Λ_{h_0}(R_A,m).    (3)

Thus Λ_{h_0} is the exact strict infimum over all positive inner radii for each such fixed flux. At α=0, Λ_{1/2}=λ_1^+(D_{R_A};m), the ordinary nonmagnetic disk level as independently proved in the companion [N27].

Theorem 2 (all fluxes). Define Λ_*(R_A,m)>m as the unique solution of

    R_A √(λ²−m²) 
            = arctan √((λ+m)/(λ−m)).                         (4)

For every annulus and every real α,

    λ_1^+(a,√(R_A²+a²);m,α)>Λ_*(R_A,m).
    
The global infimum over all α∈R and a>0 is exactly Λ_*, approached along a sequence with α↑1/2 from below and a↓0. For m=0, Λ_*=π/(4R_A). Flux periodicity modulo integers is automatic by gauge multiplication by e^{i nϑ}, though the lower bound works directly for every real α.

Corollary 3. For m≥0 and any fixed α∈(0,1/2),

    Λ_{1/2−α}(R_A,m) < λ_1^+(D_{R_A};m).

Hence for all sufficiently small positive a with area-preserving R=√(R_A²+a²), the magnetic annulus has its first positive eigenvalue strictly smaller than the nonmagnetic equal-area disk. The comparison on the right is unambiguously the disk at zero vector potential, with no flux at its center. In particular this is not asserted as a comparison to a hypothetical disk with the same singular Aharonov–Bohm flux or any chosen point-defect selfadjoint realization.

We do not determine the fixed-flux infimum separately for α in [1/2,1) or its other representatives, except the uniform all-flux bound and global sharpness. Nor do we claim a result for arbitrary nonconcentric holes or nonflat fields on the annulus.

## 2. Exact radial magnetic system and general phase geometry

On the smooth annulus expand in angular channels

    ψ=(u(r)e^{iℓϑ}, i w(r)e^{i(ℓ+1)ϑ})^T,   ℓ∈Z.

The polar derivative identity and magnetic term change the nonmagnetic radial ODE in [N27] by replacing ℓ with ν=ℓ−α. Indeed the off-diagonal covariant angular derivative contains ∂_ϑ−iα, acting on e^{iℓϑ} by i(ℓ−α), with the lower component similarly shifted. Direct substitution yields the exact real equations

    u′= (ν/r)u − (λ+m)w,
    w′= (λ−m)u − ((ν+1)/r)w.                                 (5)

The boundary conditions are w(a)=−u(a), w(R)=u(R), with the sign difference coming from outward normals. Every eigenspinor has a nontrivial such pair by Fourier separation, so it suffices to bound positive λ in all channels. For one nontrivial annular pair choose a common phase so u(a)>0, w(a)<0 and both remain real by ODE uniqueness. They never simultaneously vanish.

The integrated identity from [N27, §2] works unchanged for real ν: multiply the second equation by r overline(u), integrate by parts and insert the first. It yields

    (λ−m)∫_a^R r |u|² dr =
      R |u(R)|² + a |u(a)|² +(λ+m)∫_a^R r |w|² dr >0

for λ>0. Hence all positive annular eigenvalues satisfy λ>m. Set b(θ)=λ−m cos(2θ)>0 and h=ν+1/2. The lifted angle θ=arg(u+i w) satisfies exactly

    θ′(r)= b(θ(r))−(h/r) sin(2θ(r)).                          (6)

Its initial angle is −π/4; outer angle π/4 modulo π. It cannot cross downward through −π/2 because derivative there is λ+m>0, so an actual eigenchannel must hit π/4 no later than R. Only this first hit will be used.

For completeness there is a positive eigenchannel for every real flux. Fix any ℓ and solve (5) with u(a)=1,w(a)=−1. The lifted angle is continuous in λ including λ=m, when θ=0 is an equilibrium of (6), and uniqueness gives θ(R)<0. As λ grows, θ′≥λ−m−|h|/a forces θ(R)>π/4 eventually. At an intermediate λ>m the outer angle equals π/4 and the smooth pair is an actual eigenfunction.

For h<0 the negative-phase argument of [N27, §4] is independent of the integer nature of ℓ: from the last crossing of −π/4 before its first zero the slope is strictly positive (every stationary point in the negative phase interval is a strict minimum by ∂_r of the ODE). On the positive interval slope is strictly positive by h<0. Pair the radii r_−(t)<r_+(t) for the phase values −t and +t. The respective inverse slopes obey

    1/(b(t)−|h| sin(2t)/r_−) +
    1/(b(t)+|h| sin(2t)/r_+)
                           ≥ 2/b(t).

Integrating from 0 to π/4 yields the exact thickness constraint

    R−a ≥ 2 I(λ),       I(λ)=∫_0^{π/4}dθ/b(θ)               (7)

for any such branch. The same proof covers any positive energy solution hitting the outer phase, with no fractional-domain assumption.

If h≥0, take the last zero of its phase before the first π/4 hit. Between these two radii the phase stays in [0,π/4]. It might not be assumed monotone, but its derivative in (6) is at most b(θ). Define G(θ)=∫_0^θ 1/b(t) dt. Then dG(θ(r))/dr≤1 throughout this interval. Integrate directly, obtaining

    R−a ≥ I(λ)                                               (8)

for all such branches; no monotonicity is needed in this case. For h=0 the stronger (7) also holds, but we need only (8).

## 3. Fractional regular phase comparison

Fix h_0∈(0,1/2] and λ>m. The branch

    u_{h_0}(r)=J_ν(k r),       w_{h_0}(r)=c J_{ν+1}(k r),
      ν=h_0−1/2,  c=k/(λ+m),

satisfies the system (5) with effective index ν, by the standard derivative relation for J_ν. For r>0 the pair cannot simultaneously vanish by ODE uniqueness. As r↓0 the Bessel powers give u_{h_0} positive (possibly diverging when ν<0) and

    w_{h_0}/u_{h_0}
        = (λ−m)r/(1+2h_0) + O(r³).

Let θ_{h_0} be its real lifted phase initially near zero. It solves

    θ_0′(t) = b(θ_0(t)) − (h_0/t) sin(2θ_0(t)), 
    θ_0(t)=(λ−m)t/(1+2h_0)+O(t³).                            (9)

Here θ_0 is a fractional reference phase, despite the index 0 on the symbol; it depends on h_0.

Lemma 1. Until the first hit at π/4, θ_0>0 for t>0 and

    f(t):=t b(θ_0(t))−2h_0 sin(2θ_0(t))≥0,
    θ_0′(t)≥b(θ_0(t))/2.                                   (10)

Consequently the first hitting radius T_h(λ) (h=h_0) is finite and T_h(λ)≤2I(λ).

Proof. At any positive-radius zero of θ_0 the derivative equals λ−m>0, so it cannot return to zero from its initially positive values until the first π/4 hit. On that interval abbreviate b=b(θ_0). By definition of f and (9),

    θ_0′= b/2+f/(2t).

Differentiating f once gives

    f′= b(1−2h_0 cos(2θ_0)+m t sin(2θ_0))
                 + (m sin(2θ_0)−2h_0 cos(2θ_0)/t) f.       (11)

The first term is nonnegative since h_0≤1/2 and θ_0∈[0,π/4]. The coefficient of f is −2h_0/t+O(t) near zero; f(t)=O(t) by (9). Multiply by the integrating factor which is comparable to t^{2h_0} at zero. The product tends to zero, and its derivative is nonnegative by (11). This proves f≥0 and therefore the displayed slope lower. It also proves a finite first hit, since the slope before it is at least (λ−m)/2. Integrating inverse slope ≤2/b over the phase interval proves T_h(λ)≤2I(λ). ∎

For any fixed h∈(0,1/2], T_h(λ) is continuous and strictly decreasing in λ>m. Indeed the initial slope in (9) is strictly increasing in λ, and at a first equality of two phases their derivative difference is exactly their λ difference, excluding a crossing. This shows the hitting radii are strictly ordered, including equality excluded at a common endpoint by the same derivative sign. Continuity follows from Bessel dependence on the parameter at each positive radius and the strictly positive derivative at a hit, with continuity toward zero controlled by the power series. As λ↓m, θ_0 tends to zero uniformly for r in any fixed interval away from zero, and also near zero by its uniform ratio expansion. Explicitly for k→0 its Bessel ratio is ((λ−m)r/(1+2h)(1+O(k² r²))) uniformly for bounded r. Thus T_h(λ)→∞. As λ→∞ its upper bound 2I(λ) tends to zero. This proves the unique threshold T_h(Λ_h)=R_A in §1. Before its first π/4 hit the upper component is positive (the phase stays in (0,π/4) starting from positive Bessel coefficient and no simultaneous zero), so the root equation (1) indeed occurs before its first positive zero.

Now fix flux α∈[0,1/2), so h=ℓ+1/2−α. Positive h are exactly the channels ℓ≥0 and have h≥h_0=1/2−α. For such a channel use the area coordinate t=√(r²−a²), r=√(t²+a²), and write Θ(t)=θ(r). This satisfies

    Θ′(t)=(t/r)b(Θ(t))−h t/r² sin(2Θ(t)),
    Θ(0)=−π/4.

At a first potential meeting with the regular θ_0(t) before or at its π/4 hit, the derivative difference is bounded by

    Θ′−θ_0′
      ≤ (1−t/r)[−b(θ_0)+h_0(1+t/r) sin(2θ_0)/t].           (12)

This follows by replacing h by h_0 in the negative term (since sin≥0 at contact) and factoring 1/t−t/r²=(1−t/r)(1+t/r)/t. By (10), (2h_0 sin(2θ_0)/t≤b(θ_0)), so the bracket is at most −(1−t/r)b(θ_0)/2, strictly negative since a>0. Thus equality cannot occur at a first meeting from below, exactly as in [N27]. The annular phase cannot hit π/4 before or at T_{h_0}(λ), and its first hit radius in area coordinates is at most R_A. Consequently

    T_{h_0}(λ)<R_A,      and hence λ>Λ_{h_0}(R_A,m).

For negative effective angular h use (7) and Lemma1:

    T_{h_0}(λ) ≤2I(λ) ≤ R−a < R_A,

again giving strict λ>Λ_{h_0}. This covers every channel for the fixed flux range, proving (2).

## 4. Sharpness as the hole vanishes, in the true annular domain

We next prove (3). The massless version of the regular small-hole branch for −1/2<ν<0 is explicitly known [Huang18, §2.7.2 Eq. (84), p.22]. We give the massive argument and the precise eigenvalue convergence needed for the infimum, entirely in actual regular annuli.

First let 0<α<1/2, so in ℓ=0 we have ν=−α∈(−1/2,0). For λ>m the two independent radial solutions can be combined as

    u(r)=J_ν(kr)+ B J_{−ν}(kr),
    w(r)=c[J_{ν+1}(kr)−B J_{−ν−1}(kr)].                      (13)

Both satisfy the exact radial first-order equations (5). The minus sign on the second lower component follows from

    (ν/x)J_{−ν}(x)−J_{−ν}′(x)=−J_{−ν−1}(x)

using the usual Bessel derivative and recurrence. The upper solutions are independent for noninteger ν. Set the inner data w(a)=−u(a) exactly by choosing

    B_a(λ)=−[J_ν(ka)+c J_{ν+1}(ka)]/
                      [J_{−ν}(ka)−c J_{−ν−1}(ka)].         (14)

For λ in any fixed compact subinterval of (m,∞), k and c are positive and bounded above and below. The Bessel power series as x↓0 give

    J_ν(x)∼(x/2)^ν/Γ(ν+1),
    J_{−ν−1}(x)∼(x/2)^{−ν−1}/Γ(−ν),

with the other two terms of strictly higher powers in their respective numerator/denominator (−1/2<ν<0). Thus the denominator is nonzero for all sufficiently small a, uniformly in such λ, and

    B_a(λ)=O(a^{2ν+1}) →0                                  (15)

uniformly there. This is the familiar small-hole choice of branch, with positive exponent 2ν+1; it would fail at exact half flux ν=−1/2, so that case is not substituted into (15).

The outer boundary residual at radius R(a)=√(R_A²+a²) is

    H_a(λ)=
       c J_{ν+1}(kR(a))−J_ν(kR(a))
         + B_a(λ)[−c J_{−ν−1}(kR(a))−J_{−ν}(kR(a))].

By (15) it converges uniformly on every compact λ interval in (m,∞) to

    H_0(λ)=c J_{ν+1}(kR_A)−J_ν(kR_A).

At λ_0=Λ_{h_0}(R_A,m), the regular phase hits π/4 at R_A and both components are positive. By strict monotonic comparison of the λ-dependent phase, H_0 is negative at λ just below λ_0 and positive at λ just above λ_0: select nearby λ so the two components remain positive at R_A (continuous parameter dependence), and use the first hit comparison and the strictly positive derivative at π/4 from Lemma1. Equivalently, in a sufficiently small neighborhood of the root the continuous phase at that radius lies on opposite sides of π/4 for the smaller/larger λ. Thus given any sufficiently small η>0 we can fix λ_-<λ_0<λ_+ inside (λ_0−η,λ_0+η) with H_0(λ_-)<0<H_0(λ_+). For all small a the same signs hold for H_a, which is continuous there by (14). The intermediate value theorem yields a positive λ_a∈(λ_-,λ_+) for which the outer residual vanishes.

At such λ_a the nontrivial solution (13) obeys both boundary conditions exactly on the genuine annulus [a,R(a)]; its smooth coefficients there define a proper H¹ spinor eigenvector. There is no singular-origin extension assumption. Thus λ_1^+ at that annulus is at most λ_a. Combine with strict lower (2), and let η↓0, to prove (3).

At α=0, the corresponding order ν=0 in (13) uses the independent solutions J_0,Y_0 rather than J_0,J_{−0}. Write u=J_0+B Y_0 and w=c(J_1+B Y_1). The inner condition gives

    B_a(λ)=−[J_0(ka)+cJ_1(ka)]/[Y_0(ka)+cY_1(ka)].

The numerator remains bounded, while Y_1(x)∼−2/(πx) dominates the logarithmic Y_0(x) at zero. On compact λ intervals in (m,∞), B_a→0 uniformly. The same sign-change argument applies to the regular disk threshold; [Huang18, Eq. (81)] already gives its massless formal small-hole branch. Strict lower (2) for α=0 is also the companion theorem [N27]. This proves (3) over the full stated fixed-flux range.

## 5. Exact all-flux area infimum and nonmagnetic-disk contrast

Since any real flux gives either h≥0 or h<0 in each angular channel, (7),(8) imply

    I(λ)≤R−a<R_A.

The function

    I(λ)=∫_0^{π/4} dθ/(λ−m cos(2θ))

is continuous and strictly decreasing from infinity to zero as λ runs from m+ to infinity. For m=0 this is immediate; for m>0, near θ=0 the denominator at λ↓m has a quadratic zero and the integral diverges, while the large λ bound is elementary. Set uniquely Λ_* by I(Λ_*)=R_A. Then the displayed strict inequality implies λ>Λ_* for every positive eigenvalue on any genuine annulus and real flux. Substituting y=tan θ gives the exact elementary integral

    I(λ)= (1/k) arctan √((λ+m)/(λ−m)),   k=√(λ²−m²).

Hence its threshold condition is exactly (4); for m=0 the value is π/(4R_A).

For sharpness, let h_j↓0 with h_j>0 (take α_j=1/2−h_j). We claim Λ_{h_j}→Λ_*. The fractional Bessel functions in §3 converge as their order tends to −1/2 at every positive radius, uniformly for λ on compact subintervals of (m,∞), by standard locally uniform convergence of Bessel series in order and argument. At the limiting order the exact half-integer formulas are

    J_{−1/2}(x)=√(2/(πx)) cos x,
    J_{1/2}(x)=√(2/(πx)) sin x.

Thus the limiting regular pair at radius R_A has upper and lower coefficients proportional to cos(kR_A), c sin(kR_A). Its first positive phase π/4 threshold is kR_A=arctan(1/c), exactly (4), with both components positive there. Equivalently its phase solves the h=0 equation θ′=b(θ), starting θ=0, and has hit radius I(λ).

To ensure convergence of the first threshold, note that the regular angle obeys θ_h′≤b(θ_h) before its first positive hit; integrating gives T_h(λ)≥I(λ). Thus at any λ_-<Λ_* it cannot hit by R_A. Choose λ_+>Λ_* arbitrarily close to Λ_* such that the limiting phase at R_A lies strictly between π/4 and π/2. Near zero choose a common small t0 where the regular phases lie in (0,π/8), using the uniform small-argument Bessel expansion for h near zero. On [t0,R_A] the fractional spinor pairs converge uniformly to the nonzero limiting half-order pair, so their continuous phase lifts converge uniformly. Hence θ_h(R_A)>π/4 at λ_+ for small h, implying T_h(λ_+)≤R_A. Strict monotonicity of T_h squeezes Λ_h between λ_- and λ_+ and proves its convergence to Λ_*.

By (3), for each j choose a_j>0 small enough that the actual annular first positive eigenvalue at flux α_j differs from Λ_{h_j} by at most 1/j, and also choose a_j≤1/j. Then the fixed-area annular eigenvalues converge to Λ_*. Together with the strict all-flux lower bound this proves Theorem 2. In particular the magnetic infimum is not claimed achieved by an annulus at exactly half flux or by taking half flux first: the selected order of limits is important.

Finally fix 0<α<1/2 and h_0=1/2−α<1/2. Compare its regular fractional phase with the ordinary disk phase h=1/2 for the same λ. Its initial slope is strictly greater by (9). If they first agreed at a positive intermediate angle before a first hit, the derivative difference at that equality would be (1/2−h_0)sin(2θ)/t>0, excluding a downward crossing. Hence its first hitting radius is strictly smaller than the disk's (equality at a common endpoint excluded by the same derivative sign). At λ=λ_D=Λ_{1/2}, this means T_{h_0}(λ_D)<R_A. Since the fractional hitting radius decreases strictly with λ, Λ_{h_0}<λ_D. Combining with (3) proves Corollary 3.

## 6. Prior work, exact scope

[N27] *Strict Faber–Krahn inequality for every concentric infinite-mass Dirac annulus, at every nonnegative mass*, 2 January 2027, immutable repository source https://github.com/blakestone-x/math/blob/889032320978055e8417748fe0782c9867e88218/Mathematical-Physics/OurmieresBonafos-DuranMasSanzPerela-AmmariQiu-InfiniteMassDiracAnnuli-StrictFaberKrahnAllMassAngularModes-PrueferAreaComparison-20270102/proof.md . Its nonmagnetic angular comparison and negative phase speed pairing are used here with the precise fractional generalization.

[Huang18] Liang Huang, Hong-Ya Xu, Celso Grebogi, Ying-Cheng Lai, *Relativistic quantum chaos*, Physics Reports 753 (2018), 1–128, actual primary PDF https://chaos1.la.asu.edu/~yclai/papers/PRep_2018_HXGL.pdf , §2.7.2, printed pp.21–23. Equations (74)–(80) give the circular ring massless Aharonov–Bohm radial Bessel equations and exact two-boundary condition; Eq. (84) explicitly gives the massless small-hole regular branch for −1/2<ν<0, and Eq. (81) treats integer order. Eq. (86) notes the distinct exact-half-flux limiting branch. We fully credit these massless Bessel/flux antecedents and make no first construction of the small-hole AB regular branch claim. Our contribution is the sharp comparison for *every actual annulus radius and arbitrary m≥0*, the rigorous fixed-area infimum at fixed α, and the exact global all-flux infimum, with independent Prüfer inequalities and massive eigenvalue limit.

[AQ26] Habib Ammari, Jiayu Qiu, *On the Dirac Faber-Krahn Conjecture*, arXiv:2610.08665v2. Strict nonmagnetic equal-area disk comparison in simply connected domains, distinct from this flat-connection problem on annuli.

[DMS26a,b] Duran, Mas, Sanz-Perela, quantum-dot Dirac/∂̄-Robin shape optimization and eigenvalue bounds, arXiv:2507.18698 and 2605.30228. Prior nonmagnetic parameter-regime comparisons.

[Per26] M. Perreault, *Riesz means of the two-dimensional infinite-mass Dirac operator on massive disks, cylinders, and annuli*, Arithmoí Library, https://library.arithmoi.org/library/explorations/riesz-means-two-dimensional-infinite-mass/read/ . Adjacent nonmagnetic annular eigenvalue/Riesz asymptotics.

Independent cold reconstructions by the director, discovery specialist and prior specialist each verified the full 22,672-byte proof, including all actual angular channels, fractional endpoint branches, exact area and thickness comparisons, the massive small-hole limit, and the coupled flux/vanishing-hole sequence. The scoped current dual normalized registry gate at 13:43 UTC covered 14,045 WRS and 5,391 AIRR records. The nearest annular/disk spectral records do not contain the claimed massive fixed-area infima. The direct current literature check identified Huang et al. 2018 as the exact massless vanishing-hole antecedent; its actual primary equations are expressly credited above. The repository gate at main 60ad84f found the earlier simply connected nonmagnetic and chiral Dirac work but no matching magnetic fixed-area annular optimization. This scoped literature check is not an assertion of universally exhaustive priority. The theorem concerns smooth flat connections on true annuli with a>0; the limiting fractional equation is used only to state and approach a numerical spectral threshold, never as a choice of selfadjoint domain on a punctured or singular disk.