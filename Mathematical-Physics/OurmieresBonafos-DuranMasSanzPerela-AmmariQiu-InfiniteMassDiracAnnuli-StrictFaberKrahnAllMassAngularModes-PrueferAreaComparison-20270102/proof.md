# Strict Faber–Krahn inequality for every concentric infinite-mass Dirac annulus, at every nonnegative mass

2 January 2027.

## Abstract

We prove that for every planar concentric annulus with infinite-mass (MIT bag) boundary condition and every nonnegative Dirac mass, the lowest positive eigenvalue is strictly greater than that of the disk having equal area. This treats all angular modes and all thickness-to-radius ratios, not only very thin rings or limiting boundary parameters. The proof uses the exact radial eigenspinor Prüfer angle. On nonnegative angular-index branches, an area-coordinate comparison with the regular disk angle supplies the strict lower bound, using a new elementary positive scalar barrier for the Bessel phase. On negative angular-index branches, the inward and outward phase speeds can be paired, giving a stronger lower bound in terms of the radial thickness. The proof also independently identifies the first radial disk threshold without using the recent simply connected Faber–Krahn theorem of Ammari–Qiu. We fully credit their simply connected result and earlier work of Duran–Mas–Sanz-Perela and others on quantum-dot boundary conditions. No theorem for arbitrary multiply connected planar domains is asserted.

## 1. Statement and exact conventions

Let A_{a,R}={x∈R²:a<|x|<R}, where 0<a<R. Its area is π(R²−a²), and write

    R_A=√(R²−a²)

for the radius of its equal-area disk D_{R_A}. Let m≥0 be the dimensionless mass parameter, and take the standard two-dimensional free Dirac differential expression

    D_m = −i(σ_1 ∂_x+σ_2 ∂_y)+m σ_3,
    σ_1=[0,1;1,0], σ_2=[0,−i;i,0], σ_3=[1,0;0,−1].

For spinor (u,v)^T the infinite-mass boundary condition of the selfadjoint planar Dirac realization is

    v=iν u                              on ∂Ω,               (1)

where ν is the complex outward unit normal ν_1+iν_2. On the outer circle ν=e^{iϑ}, on the inner circle ν=−e^{iϑ}. We use the standard H¹ boundary realization on these smooth domains; it is selfadjoint with compact resolvent, as in [AQ26, §2.2] and the standard quantum-dot Dirac literature. Denote the lowest positive eigenvalue by λ_1^+(Ω;m).

Theorem 1. For every 0<a<R and m≥0,

    λ_1^+(A_{a,R};m)>λ_1^+(D_{R_A};m).                       (2)

In fact every positive annular eigenvalue, in every angular momentum channel, is strictly greater than the disk ground level. No holes outside the concentric annulus model or altered boundary conditions are included. The strictness in (2) is for an actual annulus a>0.

In addition we prove the following auxiliary thickness estimate for the negative angular-index branches. Let λ>0 be a positive annular eigenvalue in an angular branch ℓ≤−1. Then λ>m and

    R−a ≥ 2 ∫_0^{π/4} dθ/(λ−m cos(2θ)).                      (3)

This inequality and the positive-index area-coordinate comparison suffice to resolve the stated radial family for every m. Bound (3) is not asserted for nonnegative angular branches.

The original planar infinite-mass Faber–Krahn conjecture is the question of Ourmières-Bonafos [O19, Problem 5.1]. The significant recent result [AQ26], arXiv:2610.08665, states the strict inequality for simply connected smooth bounded planar domains and all m≥0; annuli are outside its stated hypotheses. [DMS26a,b] establish boundary-regime and thin-domain comparisons under stated geometric conditions. Our result concerns all concentric annuli, rather than a new simply connected proof or a general non-simply-connected theorem. We check the exact closest current annular literature separately in §6.

## 2. Radial decomposition and positivity of the spectral parameter

In polar coordinates, take the angular spinor in integer channel ℓ∈Z in the form

    (u(r)e^{iℓϑ}, i w(r)e^{i(ℓ+1)ϑ})^T.

The separation follows by Fourier expansion in ϑ, since D_m commutes with the angular-channel decomposition and its boundary condition (1) pairs exactly these adjacent Fourier indices. More explicitly,

    ∂_x±i∂_y = e^{±iϑ}(∂_r±(i/r)∂_ϑ),

so the two components of D_m send the ℓ channel into itself. The H¹ trace condition (1) similarly restricts componentwise to each such pair. For any eigenfunction at positive λ, at least one Fourier pair is nonzero by Parseval; it obeys the same eigenvalue equation and the separated traces. The standard H¹ regularity (or direct local elliptic regularity) ensures that these coefficients solve the resulting ODE in distributions and smoothly away from r=0. On an annulus a>0 the coefficients and traces are smooth up to both endpoints by the regular first-order system.

A direct substitution into D_m ψ=λ ψ gives the exact radial system

    u′= (ℓ/r) u − (λ+m) w,
    w′= (λ−m)u − ((ℓ+1)/r) w.                               (4)

The signs are tied to the i in the lower spinor component and the outward normal convention (1). The radial boundary conditions are

    w(a)=−u(a),             w(R)=u(R).                        (5)

An eigenchannel on the annulus has u(a)≠0, as otherwise both components vanish there and uniqueness of the regular ODE would make it trivial. The coefficients in (4) are real, so multiply by a common phase and real normalization to arrange u(a)>0, w(a)=−u(a)<0, and u,w real on the full annulus. They do not vanish simultaneously anywhere by ODE uniqueness.

We show λ>m for every positive eigenvalue. Multiply the second equation of (4), in the form r w′+(ℓ+1)w=r(λ−m)u, by overline(u) and integrate along [a,R]. Integrating the derivative term by parts and using the first equation gives

    (λ−m)∫_a^R r|u|² dr
     = [r w overline(u)]_a^R
                      +(λ+m)∫_a^R r|w|² dr
     = R|u(R)|² + a|u(a)|² +(λ+m)∫_a^R r|w|² dr.             (6)

The right side is positive because λ>0,m≥0 and a nonzero solution cannot have w identically zero and u both boundary values zero. Thus λ>m. One may equivalently multiply by λ+m and eliminate w to obtain the exact factorized scalar form energy.

On the disk the same argument with the inner endpoint approached at r=0 yields λ>m, since its regular spinor is smooth and bounded at the center by interior Dirac elliptic regularity; the boundary term r w overline(u) vanishes there. These identities use no assumption about simplicity of the disk or annular ground eigenvalue.

For λ>m define

    k=√(λ²−m²),       H=ℓ+1/2,
    b(θ)=λ−m cos(2θ)>0.

When u,w do not vanish simultaneously the lifted real angle θ=arg(u+i w) is continuously differentiable along a radial interval, choosing any continuous real lift. From (4),

    θ′(r) = (u w′−w u′)/(u²+w²)
           = b(θ(r)) − (H/r) sin(2θ(r)).                     (7)

The annular lift starts θ(a)=−π/4 and satisfies θ(R)∈π/4+πZ by (5). It cannot reach −π/2 from above: at any such point its derivative by (7) would be λ+m>0, inconsistent with a first downward crossing. Hence its outer boundary angle must be π/4 or a higher representative, and it has a first hitting radius r_*≤R at π/4. We use only the portion ending at that first hit; no claim about monotonicity of the entire eigenstate or higher radial branches is needed.

For completeness the annulus has at least one positive eigenvalue without having to appeal to spectral asymptotics. Solve (4) with initial data u(a)=1,w(a)=−1 in the channel ℓ=0. Its real lifted angle is continuous in λ on compact parameter intervals, including λ=m. At λ=m, θ=0 is an equilibrium of (7), so the solution starting at −π/4 cannot reach it at finite radius by uniqueness. Thus θ(R)<0 at λ=m. As λ→+∞ the pointwise estimate θ′≥λ−m−1/(2a) implies θ(R)>π/4 eventually. Continuity supplies λ>m with θ(R)=π/4, so the smooth solution satisfies both boundary conditions and is a positive annular eigenchannel.

## 3. Regular disk phase: a scalar barrier and exact first threshold

For any fixed λ>m, the regular disk solution in channel ℓ=0, normalized near the center, is

    u_0(t)=J_0(kt),       w_0(t)= (k/(λ+m)) J_1(kt)
                                (t≥0).

This follows from (4) by eliminating w and using the regular Bessel equation for u; the identity J_0′=−J_1 reproduces w. The pair is nonzero simultaneously for t>0 by uniqueness of the radial ODE, and is nonzero at zero since u_0(0)=1. Its phase θ_0(t) starts from zero and obeys

    θ_0′= b(θ_0) − sin(2θ_0)/(2t),  t>0,
    θ_0(t)=(λ−m)t/2+O(t³)        as t↓0.                     (8)

The small-t relation follows from standard Bessel power series or substitution of a regular radial Taylor expansion.

The following auxiliary inequality is the key to the area comparison.

Lemma 2. Until the first time θ_0 reaches π/4, we have θ_0(t)>0 for all t>0, and

    f(t):= t b(θ_0(t)) − sin(2θ_0(t)) ≥0.                    (9)

In particular θ_0′≥b(θ_0)/2>0 there, and the first hitting radius T_0(λ) is finite and satisfies

    T_0(λ) ≤ 2 ∫_0^{π/4} dθ/b(θ).                            (10)

Proof. By (8) the angle is initially positive. It cannot first return to zero from positive values, since at a positive-radius zero the derivative is λ−m>0. Thus it stays in (0,π/4) until the first hit, whether or not that hit has yet been shown finite. Abbreviate b=b(θ_0). From (8),(9) write θ_0′=b/2+f/(2t). Differentiating f gives the exact scalar linear equation along the known angle

    f′ = b(1−cos(2θ_0)+m t sin(2θ_0))
                     + (m sin(2θ_0)−cos(2θ_0)/t) f.         (11)

To verify, b_θ=2m sin(2θ), and f′=b+(2mt sin−2cos)θ′; substitute the displayed expression for θ′. The nonhomogeneous term is nonnegative on this angle range (strictly positive for t>0). The coefficient of f is −1/t+O(t) near zero by (8), while f(t)=O(t³). Let b_1(t) denote this coefficient, fix any t_1>0 prior to the hit, and multiply by the positive integrating factor exp(−∫_{t_1}^t b_1(s) ds). Near zero this factor is comparable to t, so its product with f tends to zero. The derivative of that product is nonnegative by (11). Integrate from a small positive radius and send it to zero; this proves f≥0. Equation (8) then gives θ_0′≥b/2≥(λ−m)/2. If the first hit never occurred, this fixed positive slope would eventually make the angle exceed π/4, contradiction. Finally integrate dt/dθ≤2/b along the strictly increasing angle to get (10). ∎

For clarity we determine the disk's ground level independently. The hitting radius T_0(λ) is strictly decreasing in λ∈(m,∞): if λ_2>λ_1, the angle in (8) starts with strictly greater slope for λ_2; at any possible first meeting before either hit, its derivative minus the other equals λ_2−λ_1>0, excluding a downward crossing. Hence the higher-λ phase is always greater before the first common angle range ends. The hitting radii are strictly ordered: if they were equal, the difference, positive earlier, would vanish at the common first hit, but its derivative there would be λ_2−λ_1>0, impossible. The parameter dependence is continuous by the regular Bessel solution (or continuous parameter dependence in the ODE starting at any positive radius) and the nonzero derivative at a hit from (9). For λ↓m the small k Bessel series show that u_0→1 and w_0→0 uniformly on every fixed bounded radius interval, so T_0(λ)→∞. For λ→∞ the slope bound above gives T_0(λ)≤π/(2(λ−m))→0. Consequently for each radius R_A there is a unique λ_D>m such that

    T_0(λ_D)=R_A.

The regular disk spinor at λ_D satisfies the outward infinite-mass condition, so λ_D is a positive disk eigenvalue. We now show no smaller positive disk eigenvalue can occur in any other channel.

For ℓ≥0, the regular disk upper component is proportional to J_ℓ(kr), lower to (k/(λ+m))J_{ℓ+1}(kr) by (4). Regularity excludes the singular Bessel branch (for ℓ=0 its logarithmic derivative is not H¹, for ℓ≥1 its power singularity fails L²); equivalently derive the unique regular Taylor branch. Its real phase θ_ℓ starts at zero with initial slope (λ−m)/(2(ℓ+1)). For ℓ=0 it coincides with θ_0. For ℓ>0 this slope is strictly smaller. At any hypothetical first upward meeting with θ_0 before π/4, the derivative difference in (7) is −ℓ sin(2θ_0)/r<0. Thus θ_ℓ cannot reach π/4 earlier than θ_0. It cannot cross below zero, because at zero θ′=λ−m>0 as before. Its outer infinite-mass boundary gives θ_ℓ(R_A)=π/4 mod π, so it must first hit π/4 before or at R_A. (Again the angle cannot cross downward through −π/2.) Therefore T_0(λ)≤R_A and λ≥λ_D.

For ℓ≤−1, put p=−ℓ≥1. The regular upper component is proportional to J_p(kr), lower to −(k/(λ+m))J_{p−1}(kr) (substitute the derivative relation J_p′+(p/x)J_p=J_{p−1} into the first equation of (4)). Near r=0 choose the upper component positive and the lower negative; since lower order p−1 dominates, the phase starts at −π/2 from above. Its outer boundary angle must be π/4 or greater, by the same impossibility of downward crossing through −π/2. It therefore has a last crossing of −π/4 before its first zero, then crosses π/4. The negative-index thickness argument in §4 below applies to this portion of the radius interval, of length at most R_A, and gives R_A≥2∫_0^{π/4}1/b≥T_0(λ). Thus λ≥λ_D. This verifies the disk ground level λ_D=λ_1^+(D_{R_A};m) by elementary angular analysis independent of [AQ26]'s global domain theorem.

## 4. Negative angular index: paired phase speeds

We prove (3) for the annulus and the corresponding disk estimate just used. Let H=ℓ+1/2<0, put h=−H>0. Equation (7) becomes

    θ′= b(θ) + (h/r) sin(2θ).

Consider the first zero of θ after the starting negative values, which exists because the eigenchannel must hit π/4. Immediately after a zero the derivative equals λ−m>0, so it crosses positively and the first subsequent hit of π/4 is the endpoint of an interval on which θ∈[0,π/4]. It is strictly increasing on that interval, since both terms in the ODE there give a positive sum.

On the negative side take the last point at which θ=−π/4 before that zero. This point exists on the annulus (at least inner starting point, or a later one if θ initially decreases) and for the negative disk branches (phase near origin tends to −π/2 from above). Then θ lies in (−π/4,0) up to its first zero by continuity and the last/first crossing definitions.

On this negative interval θ′ is strictly positive. To justify this without assuming monotonicity of the eigenfunction, its radial equation is smooth for r>0, and if θ′=0 at an interior point with θ∈(−π/4,0), differentiating the exact equation at that point gives

    θ′′= −(h/r²) sin(2θ)>0.

Thus every zero of θ′ in that open phase interval is a strict local minimum of θ, with θ′ changing from negative to positive. The terminal value 0 is strictly larger than the initial −π/4, and the phase stays strictly above −π/4 in the open interval. Therefore it cannot have a negative derivative anywhere in the interval: a negative derivative somewhere would require an earlier positive derivative between the initial lower endpoint and that point (mean value theorem), and a first derivative zero between a positive and a negative value could not be a strict negative-to-positive change. The same reasoning excludes any interior zero of the derivative, because such a zero is a strict minimum with negative values of θ′ immediately before it. This proves the strict positivity, allowing an endpoint derivative to vanish harmlessly.

For t∈(0,π/4) let r_−(t) be the unique radius where θ=−t on that negative interval and r_+(t) the unique radius where θ=t on the positive interval. Clearly r_−(t)<r_+(t). Write

    b_t=λ−m cos(2t)>0, 
    B_−(t)=h sin(2t)/r_−(t),
    B_+(t)=h sin(2t)/r_+(t).

Then B_->B_+>0, and b_t−B_->0 by the established slope positivity. Inverse speeds for the two traversals have sum

    1/(b_t−B_−) + 1/(b_t+B_+)
      ≥ 1/(b_t−B_+) + 1/(b_t+B_+)
      = 2 b_t/(b_t²−B_+²)
      ≥ 2/b_t.                                              (12)

The inverse derivatives are the usual reciprocals by strictly positive slopes in the open intervals. Integrate on compact subintervals t∈[ε,π/4−ε] and then let ε→0 by monotone convergence; the full inverse-length integrals equal the radial lengths because the phase maps are continuous and strictly monotone on the closed traversal intervals (any endpoint derivative zero causes at most an improper integral, with its value the finite length). This proves that the total radial distance of these two consecutive traversals is at least (2int_0^{π/4}1/b_t). On the annulus it is at most R−a, yielding (3). On the disk negative branch it is at most R_A, yielding the estimate used at the end of §3.

For an annulus with a>0, combine (3) and (10) to obtain

    T_0(λ) ≤ 2∫_0^{π/4}dθ/b(θ) ≤ R−a < √(R²−a²)=R_A.

By strict decrease of T_0, λ>λ_D. This proves (2) for all negative angular-index branches.

## 5. Nonnegative angular index: strict comparison in area coordinate

Let ℓ≥0, so H=ℓ+1/2≥1/2. Let θ be the annular phase, starting at θ(a)=−π/4, and put

    t=√(r²−a²),       r(t)=√(t²+a²),
    Θ(t)=θ(r(t)),      0≤t≤R_A.

In this area coordinate πt² is the area enclosed by the annular subring from a to r. The angular equation (7) becomes, for positive t,

    Θ′(t)= (t/r)b(Θ(t)) − H t/r² sin(2Θ(t)).                (13)

Compare with the regular disk phase θ_0(t) at the same λ. Initially Θ(0)=−π/4<θ_0(0)=0. Prior to the first disk hit at T_0(λ)>0, θ_0 lies in (0,π/4) by Lemma2. If at some positive t before or at that hit the annular phase equals the disk phase θ_0(t) (and before annular first hit), equations (8),(13) give

    Θ′−θ_0′
       = −(1−t/r)b(θ_0)
            +(1/(2t)−H t/r²) sin(2θ_0)
       ≤ (1−t/r)[−b(θ_0)+(1+t/r) sin(2θ_0)/(2t)].           (14)

The inequality uses H≥1/2 and sin(2θ_0)≥0. The algebra in the last step is

    1/(2t)−t/(2r²)= (1−t/r)(1+t/r)/(2t).

By Lemma2, sin(2θ_0)/t≤b(θ_0), so the bracket in (14) is at most

    −b(θ_0)(1−t/r)/2 <0,

since a>0 makes t/r<1 and b>0. Hence the derivative difference is strictly negative at every such potential contact, including a contact at π/4. A first meeting from the initially smaller side would have nonnegative derivative difference, contradiction.

It follows that the annular phase cannot hit π/4 earlier than, or at the same area radius as, the disk phase. More explicitly, if its first hit occurred at any t≤T_0(λ), continuity of the positive difference at the initial point and of both phases gives either a prior first equality or equality at that endpoint, both impossible by (14). The annular eigenvalue has a hit at area radius at most R_A, so

    T_0(λ)< R_A.

Again strict decrease gives λ>λ_D. This completes the proof for all nonnegative angular-index branches, and thereby all positive annular eigenvalues. Since the standard selfadjoint compact-resolvent operator has a first positive eigenvalue, strict inequality for each such eigenvalue proves (2). It is not necessary to prove any simplicity statement or to identify which annular angular branch is minimizing.

The proof is entirely one-dimensional after exact rotational separation and uses no variational comparison of changing domains for the Dirac operator, which in general lacks the simple domain monotonicity of the Dirichlet Laplacian.

## 6. Prior scope and references

[O19] T. Ourmières-Bonafos, in D. Krejčiřík, S. Larson, V. Lotoreichik (eds.), *Shape optimization with surface interactions*, AIM Problem List (2019), Problem 5.1. Original graphene quantum-dot Faber–Krahn question.

[AQ26] Habib Ammari, Jiayu Qiu, *On the Dirac Faber-Krahn Conjecture*, arXiv:2610.08665v2, November 2026 (first version October 2026), https://arxiv.org/html/2610.08665v2 . Actual Theorem 1.1 explicitly assumes smooth bounded simply connected planar domains and proves the strict equal-area disk minimization for all masses m≥0, with a nonvanishing eigenspinor/degree-one sphere map argument. We fully credit this simply connected result and do not claim a first solution of the original simply connected conjecture. The present proof is a separate rotational ODE comparison for concentric annuli, outside that theorem's topological hypotheses, and does not rely on its global eigenspinor nonvanishing result.

[DMS26a] Joaquim Duran, Albert Mas, Tomás Sanz-Perela, *A connection between quantum dot Dirac operators and ∂̄-Robin Laplacians in the context of shape optimization problems*, Journal of Functional Analysis 290 (2026), article 111398, DOI 10.1016/j.jfa.2026.111398, arXiv:2507.18698.

[DMS26b] Joaquim Duran, Albert Mas, Tomás Sanz-Perela, *Eigenvalue Bounds for Quantum Dot Dirac Operators*, arXiv:2605.30228 and DOI 10.1007/s11785-026-02074-5. Their results include partial comparisons for thin domains and quantum-dot boundary regimes, some not requiring simple connectivity; their remark on sufficiently thin annuli is an explicit antecedent. We make no first thin-annulus priority claim, only the exact all-radii infinite-mass comparison.

[Per26] M. Perreault, *Riesz means of the two-dimensional infinite-mass Dirac operator on massive disks, cylinders, and annuli*, Arithmoí Library exploration, 2026, https://library.arithmoi.org/library/explorations/riesz-means-two-dimensional-infinite-mass/read/ . Nearby exact annulus spectral Bessel calculations, thin-annulus asymptotics and universal Riesz-mean failures. The present all-angular first-eigenvalue disk comparison is a distinct statement subject to the final exact prior gate.

[BF17] R. Benguria, S. Fournais, E. Stockmeyer, H. Van Den Bosch, *Spectral gaps of Dirac operators describing graphene quantum dots* (2017). Earlier area lower bounds.

[LO19] V. Lotoreichik, T. Ourmières-Bonafos, *A sharp upper bound on the spectral gap for graphene quantum dots*, Math. Phys. Anal. Geom. 22 (2019), article 13, arXiv:1812.03029. Earlier reverse Faber–Krahn comparison under geometric constraints.

Independent cold reconstructions by the director, prior specialist and discovery specialist each checked the full 22,056-byte mathematical manuscript on January 2, including all angular branches, the disk phase barrier, paired inverse slopes and strict area comparison. The final editorial version adds the explicit positive eigenvalue shooting argument and corrects author metadata. A fresh dual normalized title/statement search at 13:43 UTC covered 14,045 WRS and 5,391 AIRR records; no exact annulus all-mass comparison was found. The closest retrieved WRS primary manuscripts (P005347 on finite-mass disk spectral ratios, P002296 on a third eigenvalue and P002237 on rectangles) have different scopes. The direct Perreault primary treats Riesz means of annuli, not this first-eigenvalue comparison. This is a scoped literature check, not a claim of exhaustive worldwide priority. The theorem does not assert the same verdict for nonconcentric holes, general multiply connected domains, magnetic flux, or alternate boundary conditions.