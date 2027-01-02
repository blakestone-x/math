# Ahlfors-regular transverse damping eliminates the arithmetic obstruction: sharp all-offset bounds and exact fractal-interface saturation

2 January 2027 — proof manuscript.

## Abstract

We prove that for a finite positive transverse damping measure μ whose interval masses satisfy an upper Frostman bound of exponent s and whose support has matching upper covering-number growth of exponent s, the stationary resolvent is uniformly O(λ^{1/(1+s)}) over every real longitudinal offset. In particular this holds for all Ahlfors s-regular measures, 0<s≤1. Unlike general Frostman measures, the class has no arithmetic degradation at small s. Moreover for each 0<s<1 there is a fixed genuinely singular continuous Ahlfors s-regular two-branch Cantor measure achieving a matching stationary lower bound of constant times λ^{1/(1+s)} along transverse frequencies, not just in supremal exponent or by approximation with absolutely continuous strip densities. The lower construction solves the exact damped complement equation with prescribed Neumann data; a two-sided endpoint trace estimate at scale λ^{-1/(1+s)} yields boundary displacements of that order. Patching its actual solution to a Dirichlet oscillation with a small correction gives an L² residual in the exact measure-valued operator domain. Hence the energy-square-root decay on the natural generator graph domain has the sharp class power (1+s)/(2+s) even for fixed singular Cantor damping. These are transverse statements and fully credit earlier measure-form stabilization and structured singular-density rates.

## 1. Exact statements

Let T=R/(2πZ) with length L=2π and unnormalized Lebesgue measure. Fix 0<s≤1. Let μ be a finite positive nonzero Borel measure with mass m and support S. Suppose there exist finite A,B>0 such that

    μ(I)≤ A |I|^s                    for every circle interval I,
    N(S,r)≤ B r^{−s}                 for every 0<r≤1,          (1)

where N(S,r) is the least number of circle intervals of length at most r needed to cover S. In particular μ is nonatomic. Every Ahlfors s-regular measure satisfies (1): by definition it has upper interval mass as shown (up to a fixed factor, since any interval meeting S is contained in a comparable ball centered in S), and a uniform lower bound c r^s on radius-r balls centered in S. A maximal r-separated collection of centers gives the covering estimate by applying the lower bound to disjoint balls of radius r/3; choose scale factors to produce intervals of length r.

For λ≠0, E∈R define P_{λ,E}=−∂²−E+iλμ on L²(dx) in its natural form realization, with domain

    {u∈H¹(T): −u''−Eu+iλuμ∈L² in distributions}.

Theorem 1. There is c>0 depending only on A,B,m,s such that for λ≥1, E≥−1, K=max(1,√E_+), every normalized u in the operator domain satisfies

    ||P_{λ,E}u||₂ ≥ c min{K, K^{1+1/(1+s)} λ^{−1/(1+s)}, λ}.

Every pencil is invertible for λ≠0,E∈R, with elementary coercivity ||P u||≥|E| ||u|| for E<−1. With α=1/(1+s),

    sup_{E∈R} ||P_{λ,E}^{−1}||≤ C |λ|^α,    |λ|≥1.          (2)

This is uniform over profiles obeying the prescribed constants in (1) and a positive lower mass bound. In particular the energy-square-root decay on any closed compact connected transverse product T×Y is O(t^{−1/(1+α)}) on its natural graph domain, by the exact form and Sobolev inverse transfer of [F27, §3].

Theorem 2 (fixed singular sharpness). For every 0<s<1 there is a fixed Ahlfors s-regular singular continuous positive measure μ on T, supported on a two-branch self-similar Cantor set in a short closed interval J, with the following property. There exist a fixed E_0>0 and c>0 such that, for every sufficiently large λ,

    ||P_{λ,E_0}^{−1}|| ≥ c λ^{1/(1+s)}.                      (3)

Thus the stationary bound (2) is attained in exact power by this one fixed singular measure, with positive constant. On the two-torus product with the standard flat metric, take λ_j=(j²+E_0)^{1/2}. The j-th transverse eigenmode has exactly longitudinal offset E_0, and the same stationary lower holds at λ_j. Consequently the regularized energy decay power cannot exceed (1+s)/(2+s) for this fixed profile. The bounded s=1 endpoint is already sharp for a characteristic strip, [AL14,S17], and Theorem 2's argument also applies to a positive uniform density on J if desired.

The distinction from [F27]'s general Frostman exponent max{1/(1+s),2/s−3} is exact: the support covering hypothesis removes the high-longitudinal arithmetic case. Our new lower construction is singular continuous Ahlfors regular, not the previously known absolutely continuous power-singular strips of [KW26].

## 2. Upper bound: a geometrically sparse set of sublevel cells

The Fredholm form realization, kernel exclusion and weak real/imaginary identities are as in [F27, §2]. For completeness, H¹(T)→C(T) compact makes the finite measure form compact H¹→H⁻¹ and the pencil Fredholm of index zero. A kernel vector must satisfy ∫|u|²dμ=0 by the imaginary form identity, hence uμ=0 and a free periodic Helmholtz equation everywhere. A nonzero free solution has finitely many zeros unless it is a nonzero constant (which has none); nonatomic nonzero μ cannot be supported there. Thus invertibility holds for λ≠0. The real identity gives negative-offset coercivity.

Normalize ||u||₂=1 and set F=||P u||₂, D=λ∫|u|²dμ. Then D≤F and ||u'||₂²=E+Re⟨P u,u⟩. For F≤K define Y=(u,u'/K), whose L² norm squared is between 1 and 3. The distribution u'' is a nonatomic finite measure plus L¹ density, hence u' has a continuous BV representative and u is continuously differentiable. Choose an initial point with |Y(0)|² equal to its spatial mean and translate; both conditions (1) are unchanged by translations. Let S_E(x)=exp(x[0,K;−E/K,0]) and Z=S_E(−x)Y. For x on the lifted full circle,

    dZ=S_E(−x)(0,(iλu dμ − f dx)/K),  f=P u.

The matrices have uniform bounds and ||S_E(x)−S_E(y)||≤C_0 K |x−y|, by rotation at E≥1 and bounded generator otherwise. Fix the small excursion threshold δ_0>0 of [F27]. Before its first exit the normalized state has |Y|≥a_0>0, and within every cell of a fixed small length η/K its variation is ≤a_0/4. For precision divide the lifted interval into consecutive cells of length exactly η/K except its truncated last cell, retaining only the part preceding the first exit. The cell derivative argument from [F27] gives: if a cell contains a point with |u|≤ε≤a_0/2, all such points in it lie in a single interval of length ≤C ε/K. Indeed at one such point |u'|/K≥a_0/2; project derivatives on that complex direction and use the uniform state variation to bound the real directional derivative below by Ka_0/4, so the real projection traverses [−ε,ε] within that length.

Unlike the arbitrary Frostman case only cells meeting S can contribute positive μ mass. A cover of S by ≤B (K/η)^s intervals of length η/K is available from (1). Each cover interval meets at most a fixed number (at most four, allowing the cut wrap and end) of the partition cells. Thus the number of cells meeting S is O(B K^s), even after truncation to the first-exit interval. Applying the first condition (1) to the short sublevel interval in each such cell yields

    μ({|u|≤ε} before exit) ≤ C A B K^s (ε/K)^s
                           ≤ C_{s,η} A B ε^s.               (4)

This replaces the factor K^{1−s} in the arbitrary Frostman bound and is the exact mechanism suppressing the arithmetic loss.

Split the damping integral as in [F27]:

    ∫_0^T |u|dμ
       ≤ C_{s,η} A B ε^{1+s} + D/(λε).

Choose ε_s=η_0 min(1,(K/(λ A B))^α) for small absolute η_0 (constants may depend on s). Then λ A B ε_s^{1+s}/K≤η_0^{1+s}. If F≤γ K ε_s with small γ≤1, integrate the exact Stieltjes equation to the hypothetical first exit and obtain

    δ_0 ≤ C[η_0^{1+s}+γ+√L γη_0],

a contradiction by choosing η_0 and then γ small enough. Thus (4) holds on the full circle. Choose a fixed observation level ε_obs∈(0,a_0/2] with C A B ε_obs^s≤m/2. It depends only on the prescribed constants and is independent of K. Then D≥λ(m/2) ε_obs². Hence in this case F≥c λ, while if the assumed threshold F≤γKε_s fails we have F≥c min(K,K^{1+α}λ^-α). This proves the claimed lower. Minimize over all K≥1, take account of negative E, and conjugate for λ<0. This proves (2) with the claimed uniformity, without restricting E to λ². The product form and energy result follows exactly from [F27, §3].

## 3. Exact endpoint Neumann response for a short damped complement

We now prove the singular sharpness using a more general endpoint condition. Let the circle be represented as the interval [0,L] with endpoints identified. The short damped complement is J=[0,D] and the open undamped gap is (D,L). Put L_g=L−D>0 and E_0=(π/L_g)². Choose D sufficiently small that

    2 E_0 D² ≤ 1/4.                                         (5)

Let μ be any finite nonatomic nonnegative measure on J of mass m, satisfying a two-sided lower endpoint mass bound

    μ([0,r])≥c_0 r^s,   
    μ([D−r,D])≥c_0 r^s                (0<r≤r_0),             (6)

with 0<r_0≤D. No assumption on its interior support is needed here. We show (3) whenever (5),(6) hold.

For any w∈H¹(J), by the absolutely continuous representative and Cauchy-Schwarz,

    |w(x)|² ≤ 2|w(y)|² + 2D ||w'||²_{L²(J)}    (x,y∈J).

Integrate y against μ/m and x against Lebesgue measure to get the elementary weighted Poincaré estimate

    ||w||²_{L²(J)} ≤ 2D² ||w'||² + (2D/m) ∫ |w|²dμ.          (7)

Thus the positive quantity

    B_λ(w)= ||w'||² + λ ∫|w|² dμ

defines an equivalent H¹ squared norm for fixed λ>0, by (7) and continuity of the finite-measure form under H¹→C. For all sufficiently large λ the rotated form

    q_λ(w,v)=∫_J (w' overline(v')−E_0 w overline(v)) dx
                                      + iλ∫_J w overline(v)dμ

satisfies

    Re(e^{−iπ/4} q_λ(w,w))
      = (||w'||²−E_0||w||²+λ∫|w|²dμ)/√2
      ≥ c B_λ(w)                                             (8)

with absolute c>0. Indeed (5),(7) leave coefficient at least 3/4 before ||w'||² and λ−2E_0D/m before ∫|w|², which is at least λ/2 eventually. The form is bounded in the B_λ norm for fixed λ, or uniformly for large λ by (7).

Put ε=λ^{-1/(1+s)}. For large λ, ε≤r_0. For y∈[0,ε],

    |w(0)|² ≤ 2|w(y)|²+2ε ||w'||².

Integrate y against μ restricted to this interval, divided by its mass, use (6), and recall ε^{-s}=λε. Repeat at D. We obtain the exact endpoint trace estimate

    |w(0)|²+|w(D)|² ≤ C ε B_λ(w).                            (9)

The constants depend only on the fixed endpoint mass lower bound and interval. This is the local scale relation; no regular density and no pointwise complex impedance assumption is imposed.

Given arbitrary fixed complex derivative data d_0,d_D, solve the complex Neumann variational problem on J

    q_λ(w,v) = d_D overline(v(D))−d_0 overline(v(0))
                                   (all v∈H¹(J)).             (10)

The right side is bounded by C √ε (|d_0|+|d_D|) B_λ(v)^{1/2} by (9). Multiply both sides by e^{-iπ/4}, apply the complex Lax-Milgram theorem with (8) on the Hilbert space of the equivalent B_λ norm, and conclude unique w∈H¹(J) with

    B_λ(w)^{1/2} ≤ C √ε (|d_0|+|d_D|).

Combining with (9) gives the crucial displacements

    |w(0)|+|w(D)| ≤ C ε (|d_0|+|d_D|).                       (11)

Equation (10) for compactly supported interior tests implies exact distribution

    -w''−E_0 w+iλwμ=0              in the interior of J.

Its derivative distribution is a finite nonatomic measure, so w' has a continuous BV representative up to the endpoints (finite variation and no atoms, with finite one-sided limits). The representative w is C¹ on the closed J. Integration by parts for w' BV and v absolutely continuous yields

    ∫_J w' overline(v')dx 
      = w'(D−) overline(v(D))−w'(0+) overline(v(0))
                          −∫_{(0,D)} overline(v) d w'.

This identity follows by the standard Stieltjes product rule or by distribution integration and trace approximation. Since μ has no endpoint atoms, the interior equation cancels the other form terms in (10). The endpoint values of v are arbitrary, so (10) gives precisely

    w'(0+)=d_0,      w'(D−)=d_D.                              (12)

This establishes the exact exterior derivative data. The possibly singular damping terms have been retained in the form and not replaced by approximate impedance.

## 4. Patching to the gap and exact L² residual

On the open gap take

    φ(x)= sin(π(x−D)/L_g),      D≤x≤L.

It is a nonzero Dirichlet eigenfunction with −φ''=E_0φ and φ(D)=φ(L)=0. Its endpoint directed derivatives are φ'(D+)=π/L_g and φ'(L−)=−π/L_g. In (10) prescribe

    d_0=φ'(L−),    d_D=φ'(D+).

Let w be its exact exterior solution. By (11) the two endpoint displacements w(0),w(D) have magnitude O(ε). Choose a cubic Hermite correction h on [D,L] with h(D)=w(D), h(L)=w(0), and h'(D)=h'(L)=0. For example using v=(x−D)/L_g, take

    h(x)=(1−3v²+2v³) w(D) + (3v²−2v³) w(0).

Since L_g is fixed, ||h||_{H²(D,L)}≤C(|w(0)|+|w(D)|)≤C ε.

Define the periodic function u on T by u=w on J and u=φ+h on [D,L]. Its values agree at D and at the identified 0/L. Its derivative also matches, by (12) and the zero h' endpoint conditions. It is in H¹ and in fact globally C¹ with BV derivative. The distribution u'' equals the interior measure derivatives and gap derivatives with no extra atoms at either matching point, because the one-sided derivatives agree. The damping measure μ has no endpoint atoms and is supported on J. Consequently the full distribution is exactly

    P_{λ,E_0} u =
           0 on J,    −h''−E_0 h on the gap.

This is an L²(dx) function of norm O(ε); in particular u is in the true stationary L² operator domain. Its L² norm is bounded below by ||φ+h||_{L²(gap)}≥||φ||−C ε≥c>0 for large λ. Normalize and apply the inverse to conclude

    ||P_{λ,E_0}^{−1}|| ≥ c/ε = c λ^{1/(1+s)}.

The pencil is indeed invertible for nonatomic μ by §2's kernel/Fredholm argument, which did not use its covering bound for invertibility. This proves (3) for every sufficiently large λ at the same fixed E_0, for any profile satisfying (5),(6). No resonance approximation or spectral asymptotic matching has been invoked, and this lower proof does not require an E_0-dependent sequence of damping measures.

For the two-torus product, choose the exact transverse Fourier eigenfunction e^{ijy}/√(2π) and λ_j=√(j²+E_0). Then multiplication by that eigenfunction sends this scalar test to the product domain and its stationary residual is exactly the product of the scalar residual with the eigenfunction. This follows either by the distribution product identity or the product weak form. L² norms are preserved and offset λ_j²−j²=E_0, proving the product lower. The reverse generator comparison (|(iλ−A)^{-1}|≥ |λ||P_X(λ)^{-1}|), proved by choosing only the velocity source in [F27, §3], and the Borichev–Tomilov equivalence exclude any stronger graph-domain energy power for this fixed μ.

## 5. Fixed genuinely singular Ahlfors regular saturating measure

For 0<s<1 choose ρ=2^{-1/s}∈(0,1/2). On the short interval J=[0,D] of §3 use the two-branch self-similar Cantor set S generated by the contractions x↦ρx and x↦D(1−ρ)+ρx. At each step retain both children, of length Dρ^j at level j, and give equal conditional probability 1/2. The corresponding probability μ is the pushforward of the fair Bernoulli sequence measure under the unique nested interval map. It is nonatomic (each cylinder mass 2^{-j}) and singular with respect to Lebesgue measure (level-j total length D(2ρ)^j→0). Its support is exactly S and includes both endpoints 0,D.

We record its Ahlfors regularity. Let ℓ_j=Dρ^j. Distinct level-j intervals have separation at least D(1−2ρ)ρ^{j−1}=c_ρℓ_j, by considering their first distinct branches; the minimum is for siblings at level j. Given a real interval of length r≤D choose j with ℓ_j≤r<ℓ_{j−1}. It meets at most C_ρ intervals of level j, by their separation (r/ℓ_j<1/ρ). Each has mass 2^{-j}=(ℓ_j/D)^s≤(r/D)^s. Therefore μ(I)≤C_{ρ,D} r^s, and larger intervals are harmless. Circle-wrapping intervals split in two. Conversely for x∈S and 0<r≤D, choose j with ℓ_j≤r<ℓ_{j−1}. The level-j interval containing x lies entirely in the radius-r ball about x, because its length ≤r. Its mass (ℓ_j/D)^s≥(ρ r/D)^s. This proves the lower Ahlfors bound, including for both endpoints with one-sided balls inside J. It gives (6) directly. The covering bound in (1) also follows explicitly because the N_j=2^j intervals of length ℓ_j≤r have N_j=(D/ℓ_j)^s≤(D/(ρr))^s. Thus (1), (5), (6) all hold for the same fixed singular continuous measure. Apply §§2–4 to finish Theorem 2.

This exact lower saturates the upper class power by an actually singular measure with exact dimension s, including very small s where the arbitrary-Frostman class has the worse arithmetic power. The geometric cover and endpoint mass estimates explain both sides. We make no assertion about an exact leading constant of the resolvent or exact uniform semigroup lower at each time.

## 6. References and scope

[F27] *A sharp dimension-dependent decay law for transverse Frostman measure damping: a localization–arithmetic phase transition* (2027-01-02), immutable parent: https://github.com/blakestone-x/math/blob/2a4c6eff4c07200e1f87d6a0da2d5dd0a5a7200e/Analysis/ChristiansonSchenckTaylor-KleinhenzWang-FrostmanTransverseMeasureDamping-SharpDimensionDependentWaveDecay-ArithmeticPhaseTransition-20270102/proof.md . Sections 2 and 3 supply the general measure-domain free-interaction and product-wave form comparison; their key quantitative change is proved explicitly here.

[B27] Bounded damping companion, immutable https://github.com/blakestone-x/math/blob/e7da7b0e79a61a80b12fe4f4a5653bb3fdb00d25/Analysis/Kleinhenz-Deng-ArbitraryBoundedTransverseDamping-UniformSquareRootResolvent-UndampedGapSaturationQuantization-20270102/proof.md .

[L27] Finite L^p companion, immutable https://github.com/blakestone-x/math/blob/783f2bc2bb5376499efff8cdb0cb0aaf73d32d88/Analysis/KleinhenzWang-Deng-ArbitraryIntegrableTransverseDamping-SharpLpUniformResolvent-FixedProfileLittleO-20270102/proof.md .

[CST25] H. Christianson, E. Schenck, M. Taylor, *Wave Decay with Singular Damping*, arXiv:2503.04917 (2025), later DOI 10.1177/09217134261469835. Actual primary https://arxiv.org/html/2503.04917v1 treats compact measure forms and strong stability, including fractal-support examples. Its general qualitative results are credited, not claimed new here.

[KW26] P. Kleinhenz, R. P. T. Wang, *Sharp Polynomial Decay for Polynomially Singular Damping on the Torus*, Ann. PDE 12(1), 6 (2026), DOI 10.1007/s40818-025-00230-2. Exact polynomially singular density upper/lower rates credited. The present self-similar singular measures are not densities and their exact lower is proved directly.

[AL14] N. Anantharaman and M. Léautaud, with Appendix B by S. Nonnenmacher, *Sharp polynomial decay rates for the damped wave equation on the torus*, Anal. PDE 7, 159–214 (2014); [S17] R. Stahn, *Optimal decay rate for the wave equation on a square with constant damping on a strip*, ZAMM 68, 36 (2017). Bounded strip antecedents.

[BT10] A. Borichev and Y. Tomilov, *Optimal polynomial decay of functions and operator semigroups*, Math. Ann. 347 (2010), 455–478.

Three independent cold mathematical reconstructions (research director, prior-art reviewer, and discovery reviewer) accepted the complete proof, including the fixed singular Cantor response and C¹ domain patch. Fresh WRS (14,045) and AIRR (5,391) normalized topic and independent statement-level searches (13:26 UTC) found no matching sharp Ahlfors transverse all-offset bound or fixed exact singular Cantor saturation theorem. Focused current primary-source searches identified CST's qualitative fractal measure framework and KW's polynomial singular density results, fully credited above, but no matching covering-count or fixed singular-interface theorem. No result about non-transverse arbitrary fractal damping or universal sharp leading constants is asserted.