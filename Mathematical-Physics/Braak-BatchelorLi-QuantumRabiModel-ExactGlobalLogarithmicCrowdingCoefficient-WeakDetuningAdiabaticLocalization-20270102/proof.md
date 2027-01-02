# The exact global logarithmic crowding coefficient in nonnegative Rabi pole intervals

2 January 2027.

## Abstract

For the quantum Rabi Hamiltonian, the largest possible number of levels of either parity in any nonnegative shifted unit pole interval, maximized over arbitrary detunings and arbitrary interval indices, is asymptotic to (log g)/π as the coupling g→∞. The lower path is the separatrix calculation of Batchelor and Li (2026). The global logarithmic order was established in the companion [N27]; we now identify the exact sharp leading coefficient. We also obtain the uniform leading profile as a function of the moving saddle-relative energy, and characterize exactly every asymptotically maximizing sequence. The new obstacle is arbitrary weak detuning relative to g²: in that regime the spin diagonalization can vary rapidly and a fixed-scale decomposition loses an entire logarithmic error. We prove that the normalized crowding tends to zero when Δ/g²→0, using a central quadratic-endpoint count and a geometric partition whose ratio can be taken arbitrarily large without deteriorating the local counting error. For detuning comparable to g², uniform scalar Weyl counts with bounded error and gap-protected lower-band elimination supply the exact separatrix coefficient. No uniform O(1) remainder for the full parameter supremum is asserted.

## 1. Statement

In oscillator units let

    H(g,Δ)=a†a+g(a+a†)σ_x+Δσ_z,        g>0, Δ∈R,
    B_n^s(g,Δ)=#{j:n≤E_j^s(g,Δ)+g²<n+1},
                            s=±, n∈Z_{≥0}.

Use the exact selfadjoint and parity convention of [BL26] and [N27]. All counts include exceptional integer levels in the half-open convention.

Theorem 1. For either parity, or even if the parity varies with g,

    lim_{g→∞} [sup_{Δ∈R,n≥0} B_n^s(g,Δ)]/log g =1/π.       (1)

Moreover every asymptotically maximizing sequence, with count/log g→1/π, must satisfy

    |Δ|/g²→1,       n/g²→0.                               (2)

The sharp condition in Theorem 4 below is that the barrier-relative physical energy may vary arbitrarily, but only subpolynomially in g, in any asymptotically maximizing sequence. The nonnegative shifted condition is indispensable: arbitrary real shifted unit intervals instead have order √g, with an exact global quartic variational leading constant established separately in [Q27].

The lower bound follows exactly from Batchelor–Li [BL26, Eq. (21)], who prove for every fixed nonnegative integer n and either parity

    B_n^s(g,g²−1/2)=(log g)/π+O_n(1).

They also show the exact tail bound (their Eq. (7))

    n≥g²+|Δ| ⇒ B_n^s≤2.                                   (3)

We import this throughout. He [H26] proves fixed-index logarithmic order uniformly in Δ; the companion [N27] proves an absolute C log(2+g) bound for all n simultaneously, but neither of these is the coefficient of (1). We fully credit the local Batchelor–Li coefficient, the fixed-index antecedent and the globally uniform order; the present contribution is its exact global leading coefficient over every moving index, with arbitrary detuning.

Parity exchanges under Δ↦−Δ, so it suffices to take Δ≥0. By (3), at the endpoints of any still relevant nonnegative pole interval the physical energy E=n−g² satisfies

    −g²≤E≤Δ+1.                                           (4)

We use fixed bounded enlargements of this range whenever shifting scalar thresholds. All uniform estimates carry over those bounded enlargements. The case Δ=0 is the exact displaced oscillator, one level per unit pole interval.

## 2. Recalled uniform form and scalar counting facts

The previous rigorously established [N27, §2] half-line realization is

    H=−(1/2)d²/dq² +(q²/2−1/2)I+√2 gq σ_x+Δ σ_z,   q≥0,

with opposite Dirichlet and Neumann components at zero. Pointwise diagonalize the spin matrix by a real orthogonal spin rotation (equivalently the unitary exp(−i atan(√2gq/Δ)σ_y/2)) preserving the zero trace conditions. Put

    R(q)=√(Δ²+2g²q²),
    V_±(q)=q²/2−1/2±R(q),
    A=U*U′,       ‖A(q)‖=gΔ/(√2 R(q)²).

In particular A is real skew-symmetric in this chosen two-component representation. The transformed kinetic form is (1/2)∫|f′+Af|². For convenience we impose Dirichlet in both components at zero, changing each strict cumulative count by at most one, because the added trace condition has codimension one in the form domain. Every interior Dirichlet cut has cost at most two in a cumulative count. Every resulting error in a window count is therefore at most twice the number of component constraints. These min-max codimension facts hold without assuming the endpoints are not eigenvalues.

For a scalar potential V and kinetic a∈[1/2,3/2], denote strict counts by N_a(E) and action by

    S(E;V)=∫ √(2(E−V)_+) dq.

The following exact estimates proved in [N27, §§2–3] are used with their stated uniform constants:

(i) If sup‖A‖≤A0 on an interval or the half-line, the rotated form is bracketed by (1±ε)T+V±C A0²/ε for 0<ε≤1/2, where T=−(1/2)d² in form sense. If V≥v_min, the resulting scalar diagonal strict count thresholds at E differ from E by at most C[ε|E−v_min|+A0²/ε]. This follows by replacing ±ε T with ±ε (T+V−v_min). The same statement for −h² d²/2 and connection h-independent is obtained by replacing A0 by h A0 in the additive error, i.e. C h² A0²/ε. We shall also use the unconverted kinetic coefficient (1±ε) in local cells.

(ii) If on a monotone interval of length ≤s one has |V′|≈D>0 and |V″|≤C D/s, then

    N_a(E)=a^-1/2 S(E;V)/π+O(1).

The proof is the scalar Liouville transformation and a turning cutoff p0=max(s^-1,D^(1/3)), detailed in [N27, §3.1]. The uniform remainder is from ∫|ℛ|dξ≤C[(s p0)^-1+D/p0³]. The same calculation works on a *longer* interval where |V′|≈D, |V″|≤CD/s but length is not ≤s, provided sD^(1/3)≥1: simply choose p0=D^(1/3), discard the low-momentum turning piece of length ≤C p0²/D and phase/count O(1), and integrate the remainder over monotone p by the same formula. Importantly no term proportional to interval length then occurs. We will use this longer-interval version and prove its estimates explicitly in §5.

(iii) Uniformly convex potentials with V′(0)=0 and V″ bounded above and strictly positively below have scalar count S(E)/π+O(1) and action increase O(1) in every bounded physical window, as proved in [N27, §3.2]. The large-detuning consequence [N27, Theorem 1] already bounds all B_n^s by an absolute constant if Δ≥4g² and g≥2.

(iv) On any monotone interval J where |V′|≥c D and length ≤L, the action derivative obeys

    S′(E;V)≤C sqrt(L/D)                                  (5)

uniformly in E: the potential range has length ≤C D L when also |V′|≤C D, and change of variable from q to V gives the estimate. Derivative means the a.e. derivative of the locally absolutely continuous action; integrate (5) across any threshold shift. This is the same elementary substitution as [N27, Eq. (12)].

We will require a more flexible scalar WKB estimate when a quadratic critical point meets the boundary. We now prove it.

## 3. Uniform scalar counting through a quadratic endpoint

Lemma 2. Let L>0 and let W∈C²([0,L]) be monotone, with W′(0)=0,

    c x≤|W′(x)|≤C x,       |W″(x)|≤C        (0≤x≤L),      (6)

for fixed positive c,C. For 0<h≤1 and arbitrary real e, either separated Dirichlet/Neumann endpoint conditions, the scalar operator −h² d²/2+W on [0,L] has strict count

    N_h(e)= (πh)^−1∫_0^L √(2(e−W(x))_+) dx + O_{c,C,L}(1). (7)

If W increases then its action derivative is bounded uniformly in e. If W decreases, its action derivative is bounded by

    C_{c,C,L} [1+log_+(1/|e−W(0)|)]                     (8)

for e≠W(0), with an integrable singularity allowed at that point. These statements are uniform over all W satisfying (6); no bound on W(0) is required.

Proof. In each allowed interval the unscaled classical momentum is p=√(2(e−W)). The equation y″+(p/h)² y=0 under Liouville change ξ=∫p(x)dx/h has potential remainder whose integrated absolute value is bounded by

    C h∫ [|p″|/p²+|p′|²/p³] dx
                  ≤ C h∫ [p^-3+x²p^-5] dx.            (9)

The first formula follows by differentiating y=p^-1/2 w(ξ); the common constant h^1/2 in the usual normalization does not affect the equation. The second follows from |p′|≤Cx/p, |p″|≤C/p+Cx²/p³ from (6). A bounded integral in (9) implies an O(1) phase-to-zero-count error by the exact scalar Prüfer argument in [N27, §3.1]. Any new scalar cut costs at most one in cumulative count, as already explained.

Suppose first W increases. If e≤W(0) there is no strict count. Otherwise let a>0 be the turning point W(a)=e, allowing a≥L when the interval ends before the turn. For this purpose extend W beyond L by a C¹ quadratic function with derivative comparable to x and second derivative bounded, for example W(L)+W′(L)(x−L)+(c/2)(x−L)². Only the location of the virtual turn uses the extension, not the scalar equation or differentiability across L. On the actual allowed interval [0,min(a,L)] one has

    p²≈a²−x²

by integrating (6) (and its extension). If a≤4√h, compare the whole allowed interval to the constant momentum at its left endpoint; the phase/count is O(a²/h)=O(1). The forbidden region contributes zero and a possible cut costs O(1). Otherwise put ℓ=h^(2/3)a^(-1/3)≤a/2 (altering an absolute factor is harmless). Remove the intersection with [a−ℓ,a]. It has length≤ℓ and p≤C√(aℓ), so its scalar count and action divided by h are bounded by C[1+ℓ√(aℓ)/h]=O(1). If it does not intersect [0,L] there is nothing to remove. On remaining x≤a/2 the contribution (9) is ≤Ch/a². On a/2≤x≤a−ℓ, putting w=a−x gives p²≈aw and x≈a, and the integral (9) is bounded by

    C h ∫_ℓ^∞ [(aw)^(-3/2)+a²(aw)^(-5/2)]dw
       ≤ C h[a^(-3/2)ℓ^(-1/2)+a^(-1/2)ℓ^(-3/2)]
       ≤C.

The action count (7) follows. The derivative bound follows separately from ∫_0^a (a²−x²)^-1/2 dx≤C.

Now suppose W decreases. For e≥W(0), put η=e−W(0)≥0, so p²≈η+x². If η≤h, remove x≤√h (or the full interval if shorter), where p≤C√h and count/action/h are bounded. For the remaining x≥√h, (9) is bounded by C h∫_{√h}^∞ x^-3 dx≤C. If η>h, (9) is instead bounded by

    C h∫_0^∞[(η+x²)^(-3/2)+x²(η+x²)^(-5/2)]dx
                                                  ≤ C h/η≤C.

If e<W(0), the allowed portion, if nonempty, starts at an inner turning point a>0 with W(a)=e. By (6),

    p²≈x²−a²,    x≥a.

Put ℓ=√h if a≤√h, and ℓ=h^(2/3)a^(-1/3) otherwise. Remove the intersection with [a,a+ℓ], where p²≤Cℓ(a+ℓ). Its count and action/h are bounded because ℓ√(ℓ(a+ℓ))/h≤C by the two definitions of ℓ. On the remaining portion use w=x−a≥ℓ; the integrand in (9) is bounded by C h w^(-5/2)(w+a)^(-1/2). The integral to infinity is at most C h/ℓ² when a≤√h, and at most C h a^-1/2 ℓ^-3/2 otherwise, hence bounded. This proves (7) in every case (the wholly forbidden case is immediate). For the derivative when e above the endpoint level, integrate (η+x²)^-1/2; when below it integrate (x²−a²)^-1/2 and use a≈√(W(0)−e). Both yield (8) on [0,L]. The action is locally absolutely continuous; the point of infinite derivative is harmless under integration. ∎

For later use, in the decreasing case (8) shows that an energy increment of width at most 2δ (δ≤1/2) changes the action by at most C δ[1+log(1/δ)], uniformly near its endpoint saddle. Away from that endpoint energy by a fixed positive amount the action increase is O(δ). The increasing case always has O(δ) increase.

A related consequence of the increasing half of Lemma 2, with the same proof on [0,∞) whenever (6) holds there, is a uniform count/action bound on any truncated interval starting from a virtual minimum, or starting partway along that rising branch. In the proof simply integrate (9) over the actual subinterval of [0,a] and cut only the portion of its turning layer. The same action derivative beta bound applies. Reflection in coordinate also gives the analogous result on a decreasing branch *toward a quadratic minimum* when viewed in the reverse coordinate direction. We will apply these facts to strongly convex tails.

## 4. A uniform gap reduction at a lower saddle

Lemma 3. Let the scaled two-component form on an interval or half-line with both Dirichlet endpoints (at infinity use the form domain) be

    (h²/2)∫|f′+B(x) f|² dx+∫⟨f,diag(W_-,W_+)f⟩ dx,

where B is real skew-symmetric 2×2 and B,B′ uniformly bounded. Suppose at the energy e under study W_+−e≥c>0 everywhere, W_- is bounded below by w_min, and |e−w_min|≤C. Then its strict count at e is sandwiched by lower scalar counts at e±C′ h² for all sufficiently small h>0. Constants depend only on these fixed bounds.

Proof. Write the two components f for lower band and v for upper. The diagonal kinetic contributions after expansion are h²/2 times |f′|²+|v′|² plus positive B² modulus squares of f,v separately (since real 2×2 skew matrix has scalar B*B). The real part of the cross terms is bounded after integration by parts by

    C h² ∫ |v| (|f′|+|f|) dx.

Here integrate the v′ term onto the coefficient times f; there is no boundary contribution because both traces vanish at finite Dirichlet endpoints, and in the half-line by density of smooth compactly supported functions in the form domain. B,B′ bounded ensures the inequality passes to the form closure. This form-domain density holds for the smooth confining potentials used here: truncation by smooth cutoffs and local smoothing suffice, because W_± grow quadratically on the half-line. On a finite interval it is the standard H¹_0 density.

The upper diagonal part minus e is ≥c‖v‖²+(h²/2)‖v′‖²; absorb half its positive c‖v‖² into the cross term via Cauchy–Schwarz. The full shifted form is bounded below by

    (1−C h²) (h²/2)‖f′‖²+
      ∫(W_-−e−C h^4)|f|² + (c/2)‖v‖².

A negative-definite subspace for the full form projects injectively onto lower f (since pure v has positive form), and its image is negative-definite for the displayed lower comparison form; thus the full negative index is at most its index. Conversely taking v=0 and lower trial vectors gives the full index at least that of the scalar shifted form T_h+W_-−e+Ch², because the diagonal B-term is bounded by Ch². Here T_h=−h² d²/2 in form sense. For the relative kinetic comparison in the lower bound, replace T_h by T_h+W_-−w_min in its negative coefficient (T_h≤T_h+W_-−w_min). Since |e−w_min|≤C, the scalar threshold displacement after division by 1−Ch² is O(h²). This proves strict index bracketing, including eigenvalue endpoints. No assumption of bounded operator inverse or division by a vanishing lower-channel gap is used. ∎

Mixed parity traces, if retained, can be changed to both Dirichlet at a cost of at most one in the count; we do this first in every application. Artificial interior cuts likewise use Dirichlet. The lemma improves ordinary relative form shifts O(h) to O(h²) whenever the upper band is uniformly positive relative to e.

## 5. Weak detuning: the normalized logarithmic count vanishes

We prove the precise statement

    g→∞, Δ/g²→0 ⇒ sup_{n≥0,s} B_n^s(g,Δ)/log g →0.       (9a)

Here Δ may be any sequence and no rate in Δ/g² is imposed. Constants in the proof that depend on a fixed geometric ratio ρ are explicitly allowed only in terms that are o(log g) after this sequential limit.

Take an arbitrarily large but fixed ρ≥4. For large g with μ=Δ/g² sufficiently small (depending on ρ), define

    q0=ρ max(Δ/g, g^(-1/3)) < g/4.

Split the half-line at q0 and g/4, and partition [q0,g/4] into consecutive intervals J=[s,t] with t=min(ρs,g/4). There are at most

    1+log((g/4)/q0)/logρ ≤ 1+(4/3)log g/logρ

such cells. Each Dirichlet cut costs at most two in each cumulative count. We prove that each geometric cell has O(1) unit-window count with a constant **independent of ρ**, as does the outer tail. The central interval [0,q0] has count O_ρ(1+√μ log g). This implies

    limsup_{g→∞,,mu→0} sup_{n,s} B_n^s(g,Δ)/log g
                                                    ≤ C/logρ.

Sending fixed ρ to infinity proves (9a).

### 5.1 Large-ratio geometric cells: absolute error independent of their ratio

Let J=[s,t]⊂[q0,g/4], t≤ρs. Then s≥ρΔ/g and s≥g^-1/3. On this entire interval R(q)≈gq with absolute constants, since Δ≤gs/ρ, and exact differentiation gives

    |V_±′(q)|≈g,     |V_±″(q)|≤C g/s,

with opposite monotonicity signs (upper increasing, lower decreasing; q≤g/4). For the second bound one may use V_±″=1±2g²Δ²/R³, and 1≤Cg/s. The band values over J differ from each other by at most C gt (because q²≤C gq). From the exact connection,

    A0:=sup_J‖A‖≤C Δ/(g s²),     A0 t≤C ρΔ/(gs)≤C.       (10)

These constants are absolute even for arbitrarily large chosen ρ.

The scalar local count for kinetic a∈[1/2,3/2] is S/(pi√a)+O(1) with an absolute error despite the possibly long ratio. Indeed use p=√(2(E−V)_+/a), cut off p<g^(1/3). Its allowed length is at most C g^(-1/3) by |V′|≥c g, so count and action O(1), and forbidden contribution is zero. The Liouville bound on remaining p≥g^(1/3), from differentiation and monotone change of variables in p, is at most

    C∫_{g^(1/3)}^∞ [1/(s p²)+g/p⁴]dp
               ≤C[(s g^(1/3))^-1+1]≤C.

The length of J does not enter this estimate. This explicitly verifies the longer-interval use of the scalar estimate from §2.

Fix any real E, let P=max(1/t, √(1+max_J(E−V_-)_+)). If P t≤C_* (large absolute constant) then the full cell count and both actions are O(1) by constant-potential Neumann comparison, as before. Otherwise P comes from the energy term and choose ε=A0/P (Δ=0 already settled); by (10), ε≤1/C_* times an absolute constant. Choose C_* large so ε and constants times it are safely below 1/8. Form bracket with kinetic (1±ε) and δ=C A0 P. The scalar count-to-action errors are O(1). The kinetic factor changes the action by at most Cε tP≤CA0t≤C, since all momenta at E±δ ≤CP.

For the potential threshold shift, if P≤C_3√(gt), the monotone action bound (5) with D≈g and length≤t yields

    S(E+δ)−S(E−δ)≤C δ √(t/g)
                 ≤C A0 √(gt)√(t/g)=C A0 t≤C.

If P>C_3√(gt), both bands throughout J and all shifted thresholds are deeply allowed with p≥cP, by the variation bound Cgt and smallness δ/P². Then the action difference is ≤Cδ t/P≤CA0t≤C. Thus the full two-component cumulative count differs from summed scalar actions divided by π by O(1) absolute, for every E.

The scalar unit-window action difference is ≤C√(t/g)≤C by (5) and t≤g/4. Subtracting the cumulative count bounds at the two endpoints proves an absolute O(1) cell window count independent of ρ. This is the required geometric improvement over a fixed dyadic partition.

### 5.2 Outer tail: absolute O(1) window counts

For μ sufficiently small on q≥g/4, the exact second derivatives V_±″=1±2g²Δ²/R³ lie between 1/2 and 3/2, with absolute constants since R≥c g². The lower potential has its unique minimum in this tail, at q_m=√((4g^4−Δ²)/(2g²)), and satisfies |V_-′|≈|q−q_m| on both sides by integrating the curvature bound. Cut once at q_m with Dirichlet trace. In reflected coordinate distance from the minimum on the finite left segment, and ordinary distance on the right, the rising scalar branches satisfy (6) with constants absolute and with no upper length restriction needed for the increasing proof of Lemma 2: its residual estimate uses only c,C and virtual turning radius a; it did not use L in that case. Both branches thus have count S/π+O(1) and bounded action derivative uniformly, including the truncated segment on the left. The upper potential on the tail has positive derivative at q=g/4. Extend it quadratically to the left to a virtual minimum with second derivative one: at b=g/4 define extension V(b)+V′(b)(q−b)+(q−b)²/2 down to q=b−V′(b). The extension is C¹ and piecewise C² with derivative comparable to distance from the virtual minimum, satisfying the increasing-version bounds; on the actual tail the same proof uses only its smooth derivative and this virtual origin. Hence its count and density likewise are bounded uniformly.

On the tail A0≤C/g, and at relevant energies (4) the lower global potential bound v_min≥−g²−Δ−1/2 and |E−v_min|≤C g² permit ordinary form comparison with ε=g^-2. The threshold shifts are absolute O(1). The scalar action and count bounds just proved make the actual tail unit-window count O(1) absolute, as asserted.

### 5.3 Central interval: quadratic endpoint and near-saddle gap

If Δ^{3/2}/g is bounded by a fixed absolute constant, then Δ≤C g^{2/3}, q0≤C_ρ g^-1/3. The full matrix potential on [0,q0] is ≥−C_ρ g^{2/3}, while the upper threshold in (4) is ≤Δ+2≤C g^{2/3}. Constant-potential Neumann comparison bounds its entire count below this threshold by O_ρ(1). This handles, for example, Δ^{3/2}/g≤10, as well as Δ=0 already treated.

Otherwise write q=(Δ/g)x, x∈[0,ρ], so that q0=ρΔ/g, and set

    h=g/Δ^{3/2}<1/10,    
    e=(E+1/2)/Δ,
    W_±(x)= μ x²/2 ±√(1+2x²).

The scaled matrix expression divided by Δ is exactly a two-component semiclassical operator with kinetic −h² d²/2, potentials W_± and connection given by the rotation angle atan(√2x); the connection and its derivative are bounded uniformly. This rescaling includes the constant −1/2 through the definition of e. The unit physical window has reduced width δ=1/Δ. On [0,ρ], if μ is sufficiently small depending on ρ, then

    c_ρ x≤|W_±′(x)|≤C_ρ x,    |W_±″|≤C_ρ,

with W_- strictly decreasing and W_+ increasing. Indeed W_±′=x(μ±2/√(1+2x²)). The potentials are bounded in magnitude by C_ρ on this finite interval. Counts can be nonzero only for e in a fixed compact interval (depending on ρ): lower bound from the minimum potential, upper bound e≤1+O(1/Δ) by (4). If the unit window straddles the minimum lower potential, take its bounded enlargement, which remains compact. All threshold estimates below are thus applied only in that compact interval.

For each scalar band the bounded-error count (7) holds at every reduced energy. The scaled lower endpoint energy is W_-(0)=−1, and W_+(0)=1. Their action derivatives are uniformly bounded away from the lower saddle energy −1, with the logarithmic bound (8) near that energy.

If h stays bounded below by any positive constant depending on ρ, the entire central count is O_ρ(1) by comparing to the constant minimum potential on the finite scaled interval and using bounded e. We may therefore assume h sufficiently small (depending on ρ and subsequent fixed thresholds). Also Δ≥c g^{2/3} in this regime, so δ=1/Δ→0.

If the reference energy e is at distance at least 1/4 from −1, use ordinary scaled relative form comparison ε=h, bounded B and min potential bounds. The shifted reduced thresholds differ from e by O_ρ(h), so for sufficiently small h (and δ small) stay at distance at least 1/8 from −1. Both bands have uniformly bounded action derivative there. The exact unit-window count then is at most

    C_ρ[1+h^-1(δ+h)]
       ≤ C_ρ(1+√μ),

since h^-1δ=√Δ/g=√μ.

If |e+1|<1/4, then W_+≥1 and its gap above e is bounded below by a fixed positive constant; the unit reduced upper endpoint and fixed small comparison shifts retain this gap. Use Lemma 3 to compare full strict counts to the lower scalar at e±C_ρ h² (and similarly endpoint e+δ). The reduced comparison window has width η=δ+C_ρ h². Lemma 2's action derivative logarithm, integrated over that interval, gives the uniform count bound

    C_ρ[1+h^-1 η(1+log_+(1/η))].

This is at most

    C_ρ[1+√μ log(2+g)]                             (11)

because η≥δ implies log_+(1/η)≤log Δ≤2 log g in the weak regime, so the δ term is bounded by √μ(1+2log g), while η≥C_ρ h² bounds the h² part by C_ρ h(1+log_+(1/h)), uniformly bounded for h≤1. Enlarging constants covers the finite h range already treated. This proves the claimed central interval bound including every relevant energy. It is valid for both original parity conditions by the bounded zero-endpoint trace cost.

Combining (10),(11), all cuts, and the outer absolute count, the constant in front of log g/logρ is absolute, whereas C_ρ only multiplies 1 and √μ log g. Thus taking g→∞ with μ→0, then ρ→∞, indeed proves (9a). In particular no fixed-ratio accumulation of O(1) counting errors can manufacture a spurious extra logarithmic coefficient.

## 6. Comparable detuning: exact global upper coefficient

Fix c>0 and consider g large with c≤μ=Δ/g²≤4. We may take c≤1 without loss. We use original energies (4). After q=gx, put h=g^-2 and reduced energy e=(E+1/2)/g². The exact scaled matrix form divided by g² has kinetic −h² d²/2 and diagonal band potentials

    w_±(x)=x²/2±√(μ²+2x²),    x≥0.

The connection in x and its derivative are uniformly bounded depending only on c. The reduced threshold range, including any fixed physical enlargements, obeys e≥−1−O(g^-2), e≤μ+O(g^-2). Its band minima are bounded below independently of g. Ordinary form comparison ε=h yields physical threshold shifts O_c(1).

We first improve the scalar count error to O_c(1) on the entire relevant reduced range:

    N_{±,h}(e)= (πh)^−1∫_0^∞√(2(e−w_±(x))_+) dx
                                                       +O_c(1).   (12)

Here and below zero is Dirichlet (Neumann changes count by at most one). To prove this uniformly, choose g sufficiently large so e≥−1−c²/16. The lower band minimum is −1−μ²/4 if μ≤2, and −μ if μ≥2; thus it is uniformly below this energy range, by at least 3c²/16 for c≤1. The upper band is increasing and its only stationary point is zero. The lower band has at most one positive-radius minimum, and zero is its possible saddle or minimum. Its quartic degeneracy at μ=2 cannot enter the present energy range, by the displayed separation.

Choose a small fixed x0>0 (depending on c is allowed) such that on [0,x0] the upper band derivative is comparable to +x with uniform constants. For μ≤3/2 the lower derivative is comparable to −x there, since 1−2/√(μ²+2x²) is uniformly negative when x0 small enough. Both then satisfy Lemma 2. For μ≥3/2 the lower endpoint value −μ is at least a fixed amount below every relevant e, and by choosing x0 small the entire [0,x0] is deeply allowed with classical momentum bounded below by a positive constant. Its Liouville remainder O(h) gives the same O(1) counting error directly. Thus the endpoint region is uniformly handled without treating a degenerate quartic origin as a quadratic one.

On the remainder [x0,∞), the allowed part lies in a fixed compact [x0,X] by confinement, with forbidden tail beyond X. Consider the compact set of parameters μ∈[c,4], e in the fixed bounded relevant energy range e≥−1−c²/16, and x∈[x0,X]. On the level set w_±(x)=e the derivative cannot vanish: the upper band has no stationary point there, and the lower stationary value is its minimum already strictly separated. By compactness, there exist d,d′>0 such that |w′_±|≥d′ whenever |w_±−e|≤d on that compact set. All first and second derivatives are uniformly bounded there. Cut at the endpoints of the near-turning strips |w−e|≤d, at their critical points if necessary, and at x0,X. The number of cuts is bounded uniformly because each band has at most two monotone portions. On near-turning portions the derivative is uniformly comparable to a positive constant with fixed bounded second derivative, so the monotone local lemma in §2 applies to the potential w/h² and energy e/h² on a bounded interval (use a fixed length scale X and D≈h^-2). This gives O(1) count error independent of h. Deep allowed pieces have p_classical≥√(2d), so their Liouville remainder O(h) on the compact interval gives O(1) count error; forbidden pieces contribute zero. This establishes (12) using a uniformly finite number of cuts, not an O(log g) collection. It is valid at all form-shifted thresholds in this range as well.

The physical lower-band saddle value is e_sep=−Δ−1/2. Let ξ=E−e_sep=E+Δ+1/2 at the left endpoint of the unit interval. Fix a small positive η, independent of g, with η<c/8. We distinguish the far and near saddle regimes.

### 6.1 Far from the saddle

If |ξ|≥ηg², the reduced energy is separated from the lower endpoint value −μ by at least η. Every shifted comparison threshold from the ordinary O_c(1) physical form shift remains separated for large g. The scalar action derivative in the scaled variables is uniformly bounded depending on c,η: one can use the exact quadratic substitution r=√(μ²+2x²) from [N27, §4.2]. Its two roots are uniformly separated because the lower minimum is at least a fixed amount below the energy range, and the only logarithmic root collision at r=μ is precisely the lower saddle, excluded here. The upper band has no such logarithmic collision (its origin minimum gives a bounded beta integral). Equivalently the endpoint derivative bound follows from Lemma 2 away from the decreasing endpoint value and the near-turning strips in the preceding proof; far pieces are uniformly allowed or forbidden. Hence the physical action increase over any fixed-width shifted comparison window is O_{c,η}(1). The reduced action and physical one differ by g² scaling, so derivative in physical energy is exactly derivative of the reduced action in e. Applying (12) and ordinary form bracketing yields B_n^s=O_{c,η}(1) in this regime.

### 6.2 Near the lower saddle: gap-protected scalar count and coefficient

Now |ξ|<η g². The scaled reduced energy e is within η of −μ, so the upper band is separated by a gap ≥2c−2η>0 over the whole half-line at both endpoints (allow the unit physical width and small threshold enlargements). Impose both Dirichlet at zero at bounded count cost. Lemma 3 with h=g^-2 applies on the whole half-line: connection and derivative bounded, lower potential has a uniform lower bound, reduced e bounded. Thus for either endpoint of the original window the full strict count is bracketed by the *lower* scalar counts at reduced thresholds shifted by O_c(h²), that is, physical energies shifted by O_c(g^-2). This is the uniform precise small shift needed for the leading constant. Together with (12) the actual window count is at most

    [S_-(E+1+C_c g^-2)−S_-(E−C_c g^-2)]/π + O_c(1),   (13)

where S_-(t)=∫_0∞√(2(t−V_-(q))_+)dq is in physical variables.

Since E≥−g², near-saddle membership implies

    μ≤1+η+O(g^-2).

Indeed ξ=E+Δ+1/2≥(μ−1)g²+1/2. Define κ_μ²=2/μ−1, uniformly positive in this range, with κ_μ²≥2/(1+η+o(1))−1. We estimate the action derivative in (13) more precisely, including moving ξ.

Choose 0<r_0<1 sufficiently small depending on c. On 0≤q≤r_0 g the exact formula

    −V_-′(q)/q = 2g²/R(q)−1

gives bounds

    b:=κ_μ²−C_c r_0² ≤ −V_-′(q)/q ≤ κ_μ²

with b>0. This follows directly from R/g²=√(μ²+2(q/g)²) and μ≥c, using the elementary Taylor or rational difference bound on the inverse square root. In particular for a fixed shifted physical threshold t, writing ζ=t−e_sep:

If ζ>0, on this near-origin interval the classical kinetic square satisfies

    2(t−V_-(q))≥2ζ+b q².

Its contribution to S_-'(t) is at most b^-1/2 asinh(r_0 g√b/√(2ζ)), bounded by

    b^-1/2 [log g+(1/2)log_+(1/ζ)] + C_{c,r_0}.

If ζ<0, either there is no allowed portion before r_0g, or there is a unique turning radius a>0 with V_-(a)=t (lower potential decreasing on this interval). Then allowed momentum satisfies p²≥b(q²−a²); also a≥√(2|ζ|/κ_μ²) by the upper derivative bound. Integrating from a to r_0g gives ≤b^-1/2 arcosh(r_0g/a) and the same bound with |ζ|. The value ζ=0 is allowed to have infinite derivative at that single energy.

Outside q≥r_0g, the change r=√(μ²+2(q/g)²) has bounded Jacobian dx/dr on the allowed part, uniformly over μ∈[c,4] with fixed r_0 and bounded scaled energy. The scalar potential is a quadratic in r; integrating its reciprocal square-root over allowed r is bounded by its full beta integral. This gives an absolute-in-g contribution C_{c,r_0}, even if the roots approach each other (the integral is independent of their separation). Thus for every threshold relevant in (13), except the single saddle value,

    S_-'(t)≤ b^-1/2 [log g+(1/2)log_+(1/|t−e_sep|)]
                                      +C_{c,r_0}.       (14)

This is an a.e. derivative bound; the action is locally absolutely continuous by Tonelli as before. Over a physical interval of width 1+O(g^-2), the integral of log_+(1/|t−e_sep|) is uniformly bounded, regardless of the moving saddle-relative position (the function is integrable on [-1,1] and zero outside). Consequently (13),(14) imply

    limsup B_n^s(g,Δ)/log g
          ≤ [π √(2/(1+η)−1−C_c r_0²)]^-1            (15)

uniformly over the near-saddle regime c≤μ≤4 and nonnegative shifted indices, as long as the positive expression is chosen by r_0 small. Here η,c,r_0 are fixed while g→∞. The far regime is o(log g) by §6.1. First send r_0↓0 and then η↓0 (always η<c/8). The right side of (15) tends to 1/π. We obtain the sharp uniform comparable-detuning upper leading coefficient.

## 7. Global limit and necessary scaling of maximizing sequences

By (3), the large-index tail need not be revisited; Δ=0 exact; Δ≥4g² has O(1) counts by [N27]. For any sequence g→∞, n=n_g≥0, Δ=Δ_g and parity, reduce Δ to |Δ|. If a subsequence has μ→0, §5 shows the normalized count tends to zero. Otherwise, after passage to a further subsequence with c≤μ≤4 for some c>0 (or the already bounded large detuning regime), §6 gives limsup at most 1/π. This proves the same global limsup: if it failed, a sequence exceeding the bound by a fixed positive amount could be selected and forced into one of these regimes, contradiction. The known exact local lower path Δ=g²−1/2 of [BL26] gives liminf of the maximum at least 1/π. The supremum is finite at every g by [N27], so choices within one level of it suffice for the sequence argument. This proves (1) for either or varying parity.

For (2), suppose B_n^s/log g→1/π. The weak- and large-detuning bounds exclude subsequences with μ→0 or μ≥4 (and μ=4 is harmless). Hence μ stays in a compact subinterval of (0,4]. The far-saddle estimate §6.1, for every fixed η>0 small, implies |ξ|/g²→0; otherwise such a subsequence would have normalized count zero. Since n≥0 and ξ=n−g²+Δ+1/2, every subsequential limit μ_0 satisfies μ_0≤1 and n/g²→1−μ_0 along that subsequence.

If μ_0<1, then throughout the near-saddle proof (14) one can use κ_μ²→2/μ_0−1>1. Sending r_0↓0 gives the strictly smaller upper coefficient 1/[π√(2/μ_0−1)]<1/π. This contradicts the maximizing assumption. Hence μ_0=1 for every subsequential limit, proving μ→1 and n/g²→0. We do not infer that ξ itself is bounded. The precise subpolynomial characterization and full uniform profile are proved in §7.1.

## 7.1 Exact uniform logarithmic profile and full characterization of maximizing sequences

The preceding proof in fact supplies a stronger quantitative description than the supremum coefficient. Define, for g>1 and the exact barrier-relative left endpoint ξ,

    μ=|Δ|/g²,    t=min(μ,1),
    ξ=n−g²+|Δ|+1/2,
    L_g(ξ)=[log g−(1/2)log(2+|ξ|)]_+.

Theorem 4. Uniformly over all n≥0, Δ∈R and either parity,

    B_n^s(g,Δ)
        = (1/π)√(t/(2−t)) L_g(ξ) + o(log g)          (16)

as g→∞. In particular a parameter sequence is asymptotically maximizing for (1) if and only if

    |Δ|/g²→1,
    log(2+|n−g²+|Δ|+1/2|)/log g→0.                    (17)

This strengthens (2); no bounded barrier-relative endpoint assumption is needed for (17). It is a first-order profile, not a uniform O(1) remainder.

We prove the slight strengthening of the near-saddle action estimates required for this conclusion. Fix c>0 and suppose c≤μ≤4, |ξ|=o(g²), with n in the nonnegative pole range. Necessarily every subsequential limit of μ is ≤1. Hence in the near-saddle quadratic derivative bounds from §6.2, κ_μ²=2/μ−1 stays uniformly positive and bounded (as g grows), with appropriate constants depending on c. We use the same upper/lower scalar count bracketing and O_c(1) scalar count errors. In particular the actual window count is also bounded *below* by

    [S_-(E+1−C_c g^-2)−S_-(E+C_c g^-2)]/π−O_c(1),     (18)

because each cumulative count is bracketed at threshold shifts ±C_c g^-2 and the upper band is excluded. The bracket width is positive for large g.

Fix small r_0>0 with b=κ_μ²−C_c r_0²>0. The upper bound from §6.2 is sharpened by retaining the |ζ| dependence in the elementary asinh/arcosh formula. On q≤r_0g and ζ=s−e_sep>0, asinh(r_0g√b/√(2ζ)) is at most

    [log g−(1/2)log(2+|ζ|)]_+
       +(1/2)log_+(1/|ζ|)+C_{c,r_0}.

Indeed for ζ≥1 use asinh(x)≤log(1+2x) and compare x to g/√(2+|ζ|); the positive part gives a uniform constant when this latter ratio is ≤1. For 0<ζ<1 use the same bound, split ζ^-1/2 as the extra factor, and note log(2+ζ) is bounded. For ζ<0 the arcosh upper bound from the inner turning radius a≥c√|ζ| yields the same estimate using arcosh x≤log(2x) for x≥1; if the allowed intersection is empty its contribution is zero. The outer interval contribution is bounded as before by the exact quadratic r substitution. Consequently, for a.e. s in the comparison windows,

    S_-'(s) ≤ b^-1/2[
       L_g(s−e_sep)+(1/2)log_+(1/|s−e_sep|)] + C_{c,r_0}. (19)

The logarithmic singularity at ζ=0 is integrable and the extra log_+ term has bounded integral over every interval of bounded length.

For a lower estimate choose any fixed ε>0 and take a sufficiently large C_{c,r_0,ε}. On

    C_{c,r_0,ε} √(2+|ζ|) ≤ q ≤ r_0 g,

whenever the interval is nonempty, we have p²=2(s−V_-(q))≥b q²−2|ζ|>0. The interval is therefore allowed. The upper derivative bound −V_-′(q)/q≤κ_μ² on this same region gives

    p²≤κ_μ² q²+2|ζ|≤(κ_μ²+ε) q²

by increasing the fixed lower factor. Integrating reciprocal momentum over this interval gives

    S_-'(s) ≥ (κ_μ²+ε)^-1/2 [L_g(s−e_sep)−C_{c,r_0,ε}].  (20)

If this right side is negative the inequality is immediate; if the interval is nonempty its logarithmic length is log g−(1/2)log(2+|ζ|) plus the fixed constant log(r_0/C_{c,r_0,ε}); otherwise the positive part L_g is at most a constant depending on those factors. Thus (20) holds in all cases needed, including the singular energy in the sense of a.e. derivative.

The function ξ↦log(2+|ξ|) is globally 1/2-Lipschitz. It follows that replacing s−e_sep by the left-endpoint ξ in L_g changes it by O(1) uniformly for s in either comparison window, both of width 1+O(g^-2). Integrating (19),(20) and applying the upper (13) and lower (18) count brackets yields

    (κ_μ²+ε)^-1/2 L_g(ξ)/π −O_{c,r_0,ε}(1+g^-2 log g)
               ≤ B_n^s(g,Δ)
               ≤ (κ_μ²−C_c r_0²)^-1/2 L_g(ξ)/π
                                      +O_{c,r_0}(1+g^-2 log g). (21)

The constants are fixed before the g limit. Sending ε,r_0↓0 after dividing by log g shows the normalized leading formula whenever c≤μ≤4, |ξ|=o(g²) and μ has a limit in (0,1]. The coefficient √(t/(2−t)) in (16) is asymptotically the same as κ_μ^-1 in precisely this situation, since μ→b≤1 and the continuous truncation t=min(μ,1) makes no limiting difference.

For full uniformity, suppose (16) failed. Choose a sequence g→∞ of parameters and parities whose absolute normalized error stays bounded below by a positive constant. Reduce the sign of Δ by the parity swap. If n≥g²+Δ, the imported tail theorem (3) gives B≤2 and ξ≥2Δ+1/2; on a subsequence μ→0 the coefficient √(t/(2−t))→0, while if μ is bounded away from zero then |ξ|≥c g² and L_g(ξ)=O(1). Thus the error tends to zero in the tail. On other subsequences restrict to (4). If μ→0, both terms normalized by log g tend to zero by §5 and the coefficient factor. If μ≥4, B=O(1), and ξ≥(μ−1)g²+1/2 forces L_g=0 for sufficiently large g. Otherwise pass to a subsequence μ→b∈(0,4]. If |ξ|/g² has a positive lower bound on a further subsequence, the far-saddle bound in §6.1 gives B=O(1) (choose η below that lower bound) and L_g=O(1). We may therefore pass to a further subsequence with |ξ|=o(g²), necessarily b≤1 by nonnegative n. In this last case (21), and then ε,r_0→0, make the normalized error arbitrarily small, a contradiction. All possibilities have been exhausted. This proves the uniform remainder in (16), in the exact sense of supremum divided by log g tending to zero.

Finally the leading factor √(t/(2−t)) lies in [0,1], and L_g/log g also lies in [0,1]. A product of these two factors tends to one exactly when both do. For a maximizing sequence (2) already forces μ→1, and L_g/log g→1 is precisely the second condition in (17). Conversely both conditions imply the factors tend to one and hence the actual count ratio tends to 1/π by (16). This proves the stronger iff characterization.

## 8. Exact scope and references

[BL26] Murray T. Batchelor and Zi-Min Li, *Spectral rigidity beyond Braak's conjecture in the quantum Rabi model*, arXiv:2611.38075v1 (26 November 2026), https://arxiv.org/html/2611.38075v1 . Exact count convention Eq. (3), compact barrier-relative lower asymptotic Eqs. (21),(25), and tail restoration Eq. (7), imported above. Their §7 expressly leaves whether logarithmic crowding is fastest possible for all nonnegative pole intervals unresolved, while §6 proves the separate local square-root law in negative shifted windows. We give a new uniform leading coefficient, not a first lower separatrix law or a replacement spectral inequality.

[H26] He, *Uniform logarithmic crowding in fixed shifted Rabi windows*, WRS-P006651 v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006651/v/1/ . Primary Theorem 1 proves Θ_n(log(2+g)) uniformly in detuning for fixed n≥0 or any prescribed finite collection; its constants need not be uniform in n. No all-moving-index sharp coefficient is entailed by that scope.

[N27] *Optimal logarithmic crowding in all nonnegative pole intervals of the quantum Rabi model*, 2 January 2027, immutable repository source https://github.com/blakestone-x/math/blob/27c7e64743ac605fa1e36d941cb9d24697704188/Mathematical-Physics/Braak-BatchelorLi-QuantumRabiModel-OptimalUniformLogarithmicNonnegativePoleIntervalCrowding-AllDetunings-20270102/proof.md . Proves the previously missing global logarithmic order with an absolute constant, explicitly not the 1/π global leading coefficient. Its exact form and scalar counting estimates are used here, with the strengthened uniform arguments proved section by section.

[Q27] *The exact global square-root crowding law for the quantum Rabi spectrum*, 2 January 2027, immutable repository source https://github.com/blakestone-x/math/blob/f1d48764cfc8a8a3a5f0e35b949e9f369569e980/Mathematical-Physics/Braak-BatchelorLi-QuantumRabiModel-GlobalAllEnergyCrowding-ExactQuarticVariationalLeadingConstant-20270102/proof.md . Global variational leading coefficient over arbitrary real physical/shifted unit intervals, in which negative-energy quartic windows dominate at order √g; distinct from the nonnegative-index theorem here.

The earlier own repository *Batchelor–Li Rabi separatrix and quartic local spacings*, 26 December 2026, immutable https://github.com/blakestone-x/math/tree/60fe06b002fc13891444a2e309762eec992dc3ba/Mathematical-Physics/Batchelor-Li-Rabi-Separatrix-Quartic-Local-Spacings-20261226 , explicitly excludes fastest-crowding and arbitrary simultaneous paths. No premise of that local-spacing packet is required.

Independent cold mathematical reconstructions by the director, prior specialist and discovery specialist each verified the full uniform coefficient and profile proof, including the quadratic endpoint WKB, exact gap trace/codimension reduction, arbitrary-ratio weak-detuning cells, uniform comparable scalar count, two-sided saddle travel-time estimates and sequence characterization. At 14:06 UTC the scoped dual normalized title/statement registry search covered 14,045 WRS and 5,391 AIRR records. The actual He WRS-P006651 fixed-index scope is explicitly credited above; the other close WRS-P007208 concerns two square-root gap conditions for a general moment-method counting estimate, not Rabi spectrum. No exact all-moving-index sharp coefficient or uniform profile was found. Direct current and Hexagon searches returned the local Batchelor–Li antecedent with coefficient 1/π at μ=1, not the global coefficient. The own published nonnegative and all-real parent results are pinned and the earlier local spacing packet explicitly distinguished. This is a scoped current-source check, not exhaustive universal priority. The specific output is the global leading coefficient, exact uniform moving-window leading profile and maximizing-sequence characterization, not a uniform O(1) correction, first disproof of Braak's count bound, or claim about all real intervals.
