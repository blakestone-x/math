# Exact separatrix spacing and parity splitting for the quantum Rabi model

Research manuscript, 26 December 2026. Independently internally audited; priority assessment provisional. The theorem concerns the spectrum of a mathematical Hamiltonian; no experimental or engineering validation is claimed.

## Abstract

Batchelor and Li recently proved that each fixed nonnegative shifted unit-energy interval of the strongly coupled quantum Rabi model can contain logarithmically many eigenvalues of each parity. Their broader separatrix counting law gives the leading number of states but not individual spacings, and the concluding section explicitly leaves the latter question open. We prove the local spacing law in the entire nondegenerate separatrix regime: for Δ=βg²−c, with β in a compact subset of (0,2), the same-parity gaps at compact barrier-relative energies are asymptotic to πκ_β/log g, where κ_β=sqrt((2−β)/β). More strongly the two parities locally alternate and their successive scaled gaps converge to the two deterministic, energy-dependent values δ_β(ξ) and π−δ_β(ξ), with δ_β(ξ)=arctan(exp(πξ/κ_β)). An exact Wronskian derivative of a scalar matching phase and controlled Liouville oscillations prove the first statement; the local inverted-oscillator solutions and a gamma reflection identity identify the second. The source-preprint scalar-channel comparison transfers both to the full matrix Hamiltonian. No claim is made about a fastest possible crowding rate over all parameters, negative-energy degenerate quartic crossover spacings, or asymptotic physical measurement.

## 1. Exact source and theorem

M. T. Batchelor and Z.-M. Li, *Spectral rigidity beyond Braak’s conjecture in the quantum Rabi model*, arXiv:2611.38075v1, 26 November 2026, https://arxiv.org/html/2611.38075v1, §3 Eq. (25), prove a parity-resolved separatrix window count. Their Eq. (29) and Appendix A.1 give an explicit scalar comparison. Their §7 concluding remarks, immediately following Eq. (90), explicitly leave both the fastest positive-window crowding rate and local spacing statistics in the separatrix and quartic regimes unresolved. This paper answers the nondegenerate separatrix local spacing question; the other questions remain distinct.

Use the source's units ħ=ω=1, g>0 and

    H=a†a+g(a+a†)σ_x+Δσ_z,
    Π=(-1)^{a†a}σ_z.

Let E_j^±, j=0,1,..., be its increasing parity eigenvalues. Fix c∈R and a compact parameter interval B⊂(0,2). Set

    Δ=βg²−c, β∈B,
    κ=κ_β=sqrt((2−β)/β),
    e_sep=−Δ−1/2, x_sep=e_sep+g²,
    ξ_j^s=E_j^s−e_sep=(E_j^s+g²)−x_sep.

For large g, Δ>0. The positive κ is uniformly bounded above and below on B. Define the continuous function

    δ_β(ξ)=arctan(exp(π ξ/κ_β)) ∈ (0,π/2).

**Theorem.** For every compact K⊂R, as g→∞, uniformly over β∈B and all j and s with ξ_j^s∈K,

    (log g)/κ · (E_{j+1}^s−E_j^s) = π+o(1).                     (1)

For every j with ξ_j^-∈K or ξ_j^+∈K, uniformly in these parameters,

    (log g)/κ · (E_j^+−E_j^-) = δ_β(ξ_j^-)+o(1),               (2)
    (log g)/κ · (E_{j+1}^-−E_j^+) = π−δ_β(ξ_j^+)+o(1).        (3)

In particular E_j^-<E_j^+<E_{j+1}^- for all such local triples and sufficiently large g. Thus the combined ordered spectrum locally alternates parities, with two complementary scaled gaps depending continuously on barrier-relative energy. On windows below the barrier the first gap is the smaller one and tends to zero as the fixed energy parameter ξ is sent to −∞ after the stated limit. At ξ=0 the two leading scaled gaps are π/4 and 3π/4; as ξ→+∞ after the stated limit both tend to π/2. No assertion is made for a compact window expanding with g or for β approaching 0 or 2.

The source count (b−a)log g/(πκ)+O(1) is recovered in leading order by (1), but that counting theorem alone does not control consecutive gaps or parity offsets. The new result is this individual-spacing information.

## 2. Reduction to scalar half-line levels

The source writes the quantum Hamiltonian on q>0 as

    H=−(1/2)∂_q² I+(q²/2−1/2)I+sqrt(2)gq σ_x+Δσ_z.

After spin rotation its lower potential is

    V_g(q)=q²/2−1/2−sqrt(Δ²+2g²q²).

Define scalar half-line operators L_D,L_N=−(1/2)∂_q²+V_g with respectively Dirichlet and Neumann condition at q=0; their increasing eigenvalues are μ_j^D,μ_j^N. They have compact resolvent, simple spectra and strict interlacing μ_j^N<μ_j^D<μ_{j+1}^N. Indeed the Dirichlet form domain has one trace condition more than the Neumann domain, giving nonstrict interlacing by min–max; no common eigenvalue is possible, since the space of square-integrable right solutions of a confining scalar second-order equation at a real eigenvalue is one-dimensional, and imposing both zero value and derivative would give the zero solution. The same argument applies to a finite right Dirichlet interval.

In the source parity convention the positive sector has lower-channel Dirichlet condition and negative Neumann condition. The source Eq. (29) / Appendix A.1 establishes the strict count comparison

    N_{D/N}(e−Cg^{-2}) ≤ N_±^H(e) ≤ N_{D/N}(e+Cg^{-2})          (4)

uniformly for β∈B and e−e_sep in an arbitrarily fixed compact window, with upper sign D and lower sign N. We use this exact prior result, not as a new claim. The comparison applies at eigenvalue thresholds as well. It follows from a spin rotation with |θ'|≤C/g and |θ''|≤C/g², a positive upper block gap at least C' g² near the separatrix, Schur-completion of the quadratic form, and min–max; see source A.1 for strict-count and boundary details. These hypotheses are exactly satisfied here because B stays compactly inside (0,2).

Strict-count comparison implies corresponding individual eigenvalues agree within O(g^{-2}) whenever either lies in an interior compact energy window. To be precise apply (4) on a compact enlargement of K by a fixed positive margin. For the scalar μ_j, test thresholds E strictly above μ_j+Cg^{-2} and strictly below μ_j−Cg^{-2} to obtain E_j^H≤μ_j+Cg^{-2} and E_j^H≥μ_j−Cg^{-2} by the strict counts. Conversely testing around E_j^H gives the same bound whenever E_j^H is in the interior window. Increasing C or taking limits handles equality. Thus matching indices are exactly those of the ordered full spectra, not a separately shifted semiclassical level index. Since g^{-2}log g→0, it suffices to prove (1)–(3) for the scalar N,D spectra. We will ensure adjacent levels of those spectra to any level in K lie in a fixed enlarged compact window for large g, so the comparison also covers those neighbors.

## 3. A uniform logarithmic derivative of the scalar matching phase

For energy e=e_sep+ξ (ξ in a fixed compact interval K', chosen larger than K), write

    P(q)=2(e−V_g(q))
         = 2ξ−q²−2Δ+2sqrt(Δ²+2g²q²),
    p(q)=sqrt(P(q)) when P(q)>0.

Choose a large fixed Q and a small constant η>0, independent of g and of β∈B. For sufficiently large g, [Q,ηg] is allowed, and uniformly on it

    p(q)≈q,   |p'(q)|≤C,    |p''(q)|≤C/q,
    p(q)^{-1}=(κ q)^{-1}[1+O(q^{-2}+g^{-2}+q²/g²)].           (5)

Here and below p≈q denotes two-sided bounds with fixed positive constants, not equality. These estimates follow directly by expanding sqrt(Δ²+2g²q²) at q/g small: P(q)=κ²q²+2ξ+O(g^{-2}(q²+q⁴)), uniformly because β lies in a fixed compact B. Taking Q large and η small makes the relative error less than 1/2. Exact derivatives are

    P'=2q(2g²/R−1), P''=−2+4g²Δ²/R³,
    R=sqrt(Δ²+2g²q²),

so P'=O(q), P''=O(1) on this region, yielding the derivative estimates in (5). In particular

    ∫_Q^{ηg} dq/p(q) = (log g)/κ + O_Q(1).                    (6)

To verify the error bound directly, integrate q^{-1} times each of q^{-2},g^{-2},q²/g² in (5); each contributes O_Q(1), uniformly in β and ξ.

The outer positive turning point q_t satisfies q_t/g→2sqrt(2−β) uniformly on the compact windows. This follows from scaled P/g² and its simple positive zero when ξ/g² and c/g² vanish; at the limiting zero the derivative with respect to q/g is bounded away from zero on B. For q between ηg and q_t, write ℓ=q_t−q. Then uniformly

    p(q)≈sqrt(g ℓ),    |p'(q)|≤C sqrt(g) ℓ^{-1/2},
    |p''(q)|≤C sqrt(g) ℓ^{-3/2}.                               (7)

For justification, factor the smooth scaled P/g² by its simple outer zero in the compact interval from η to that root. The quotient is positive, uniformly bounded above and away from zero, because the limiting P is positive between the inner zero and outer root and η>0 is fixed. P' is O(g), P'' is O(1). These give (7); the same estimates appear in source A.2. For q≥q_t, V'_g=q(1−2g²/R) is positive and at least c_0 g: at q_t the factor is positive uniformly on B and thereafter it increases with q. Thus

    V_g(q)−e ≥ c_0 g(q−q_t), q≥q_t.                           (8)

We work first on [0,R_b] with fixed right Dirichlet boundary R_b chosen larger than q_t+2g^{-1/3} for all ξ under discussion. It may be taken arbitrarily large, e.g. R_b≥C_B g, and estimates below are independent of R_b. Let f_R solve the scalar real equation f''+P f=0 with f_R(R_b)=0, f'_R(R_b)=−1, and f_s the left solution satisfying N data (1,0) or D data (0,1) at q=0. These solutions depend smoothly on e for each finite g,R_b, and neither has simultaneous value and derivative zero at a point.

At Q use the nonzero real vector v(f)=(sqrt(p(Q)) f(Q), f'(Q)/sqrt(p(Q))) and let θ_f be its angle, choosing continuous real-valued angle lifts in e on the compact interval. Equality of left and right solution directions modulo π is exactly the eigenvalue condition. Put

    Θ_s(e)=θ_{f_R}(e)−θ_{f_s}(e).

The energy derivative of θ_f is exact. Let a dot denote ∂_e and let W=f dot(f')−f' dot(f). Then W'=-2 f² by differentiating the ODE. The angle formula gives

    θ'_f(e) =
      [ W(Q) − (∂_e p(Q)/p(Q)) f(Q) f'(Q) ] / |v(f)|².        (9)

Since ∂_e p=1/p, the extra term divided by |v|² has absolute value at most 1/(2 p(Q)²), using |f f'|≤|v|²/2. At the left endpoint W(0)=0 because initial data are constant in e; at the right endpoint W(R_b)=0 for the same reason. Consequently

    θ'_{f_R} = 2 ∫_Q^{R_b} f_R² dq / |v(f_R)|² + O(Q^{-2}),
    θ'_{f_s} = −2 ∫_0^Q f_s² dq / |v(f_s)|² + O(Q^{-2}).      (10)

For fixed Q, the latter integral ratio is O_Q(1) uniformly in g,β,ξ. Indeed on [0,Q] the shifted potential V_g−e_sep converges uniformly to −κ² q²/2, the initial data fixed, and fundamental matrices and their inverses are uniformly bounded by an elementary Gronwall bound. Since p(Q) is bounded above and away from zero for fixed Q, the denominator is uniformly positive. The same bound can also be read directly from compactness of the limiting fundamental matrices.

We now estimate the right integral ratio in (10), uniformly over all nonzero right solutions with the stated right boundary. On any allowed interval define the Liouville coordinate z(q)=∫_Q^q p(u)du and w(z)=p(q)^{1/2} f_R(q). Direct differentiation gives

    w_{zz} + (1+r)w=0,
    r = 3(p')²/(4p⁴) − p''/(2p³),                            (11)
    (w,w_z) = (sqrt(p) f_R, f'_R/sqrt(p)+(p'/(2p²))sqrt(p) f_R).

The unperturbed first-order system for (w,w_z) is a rotation, and Duhamel's formula with Gronwall controls its difference from that rotation by exp(∫|r|dz)−1 times the initial norm. In particular by (5),

    ∫_{Q}^{ηg} |r| p dq ≤ C∫_Q^{ηg} q^{-3}dq ≤ C/Q².        (12)

The initial norm |(w,w_z)(0)| equals |v(f_R)|(1+O(Q^{-2})) by (5). Thus for a suitable real phase φ, uniformly on [Q,ηg],

    f_R(q)^2 / |v(f_R)|² =
         [cos²(z(q)+φ)+O(Q^{-2})]/p(q).                     (13)

This estimate is uniform in the arbitrary initial angle φ and amplitude of f_R. The oscillatory part integrates to a bounded error: integration by parts using z'=p shows

    |∫_Q^{ηg} e^{2iz(q)} dq/p(q)|
       ≤ C/p(Q)²+C/p(ηg)²+C∫_Q^{ηg}|p'|/p³ dq
       ≤ C/Q².

Combining this with (6) and (13),

    ∫_Q^{ηg} f_R² dq / |v(f_R)|²
      = (1/2κ)log g + O(Q^{-2}log g)+O_Q(1).                (14)

The remaining allowed and forbidden region contributes only O(1) to the integral ratio, including the turning point. Here are the details to avoid relying on a phase-connection approximation.

Let ℓ_0=g^{-1/3}, L=q_t−ℓ_0, T=q_t+ℓ_0. Propagate (11) from ηg to L. By (7),

    ∫_{ηg}^L |r|p dq ≤ C g^{-1/2}∫_{ℓ_0}^{Cg} ℓ^{-5/2} dℓ
                       ≤ C.

The initial Liouville norm at ηg is at most C|v(f_R)| by (12), so throughout [ηg,L] Gronwall gives |w|+|w_z|≤C|v(f_R)|. Therefore its integral ratio is bounded by C∫_{ηg}^L dq/p(q)=O(1) using (7). At L, p≈g^{1/3}, |p'|=O(g^{2/3}); converting back to f_R and f_R' in (11) gives

    |f_R(L)|≤C |v(f_R)| g^{-1/6},
    |f'_R(L)|≤C |v(f_R)| g^{1/6}.

On [L,T], rescale q=q_t+g^{-1/3}y. Since P(q)=O(g^{2/3}) uniformly there by the simple-turning-point derivative bound, the rescaled ODE has bounded coefficients on y∈[−1,1]. The initial value and rescaled derivative at y=−1 are both O(|v|g^{-1/6}); bounded fundamental matrices give |f_R|≤C|v|g^{-1/6} on [L,T]. Its integral ratio is O(g^{-2/3}).

Finally f_R has no zeros in [T,R_b) and may be taken nonnegative there: a real nonzero solution with two zeros in the forbidden region would violate integration of f''=2(V_g−e)f against f between them. Our right initial data choose positive sign to the left of R_b. By (8), on [T,R_b], f_R''≥k² f_R for k=c_1 g^{1/3}>0. The scalar maximum principle for −d²/dq²+k², applied to the positive exponential supersolution matching f_R(T) and dominating the zero right boundary, gives

    0≤f_R(q)≤ f_R(T) exp(−k(q−T)).

Explicitly the supersolution minus f_R has nonnegative endpoint values and its operator image nonnegative; a negative interior minimum is impossible. Its squared integral ratio is at most Cg^{-1/3}/k=O(g^{-2/3}). This proof also works with the right boundary at any R_b>T, with a uniform constant. Summing the three portions proves the asserted O(1) tail.

By (10) and (14), for each sufficiently large fixed Q,

    Θ'_s(e) = (log g)/κ + O(Q^{-2}log g)+O_Q(1),              (15)

uniformly on β∈B, ξ∈K', over both left boundary conditions and all right cutoffs R_b≥C_B g. The constants in the Q^{-2} term do not grow with Q; all fixed-Q dependence in bounded inner solution estimates is absorbed in O_Q(1). Taking first g→∞, then Q→∞, the relative derivative error can be made arbitrarily small. We use this two-stage estimate for spectral gaps, not a claim that every fixed matching Q gives an exact derivative asymptotic with error o(log g).

## 4. Same-boundary spacings

For large g and fixed sufficiently large Q, (15) gives positive derivative bounded below by a fixed positive multiple of log g. Each scalar eigenvalue in the compact window is a root Θ_s(e)∈πZ; conversely every such root is an eigenvalue. Since the angle difference is continuous and strictly increasing there, two consecutive eigenvalues with both endpoints in the window have phase difference exactly π. Otherwise an intermediate integer multiple would yield another eigenvalue. Mean value or integration of (15) now gives

    (log g)/κ · (μ_{j+1}^s−μ_j^s) = π+O(Q^{-2})+o_{g,Q}(1).

If the first endpoint is in K, enlarged strictly inside K', its next neighbor occurs within O(1/log g), by the derivative lower bound and the intermediate value theorem applied to the next integer multiple. The same holds for a preceding neighbor when needed. Thus uniform interior-neighbor statements follow. Taking Q arbitrarily large proves (1) for the finite interval with an error uniform in the right cutoff.

For each fixed g,β the finite-interval scalar eigenvalues with right Dirichlet cutoff decrease to the half-line values as R_b→∞. This is the standard min–max domain exhaustion: extend form-domain functions of compact support by zero, use cutoff approximation in the confining form domain, and use form-domain inclusion for the opposite inequality. Apply the finite-interval uniform estimate on a compact enlargement of the barrier window so that nearby eigenvalues remain inside it for sufficiently large R_b. Pass to the limit for each ordered index. Because the estimates were independent of R_b, uniformity in g,β,j is preserved. This proves the same-boundary spacing theorem for the half-line and then for H via (4).

## 5. Exact offset between left boundary conditions

We identify the phase difference θ_D−θ_N modulo π at the matching Q, as g becomes large and then Q becomes large. It depends only on the left equation, not on the right cutoff. For fixed Q, uniform convergence of the coefficients and initial data on [0,Q] gives uniform convergence of both solution vectors to those of the inverted oscillator

    f'' + (κ² q²+2ξ) f=0                                    (16)

with D and N data. These nonzero vectors are uniformly bounded away from zero on compact β,ξ windows at fixed Q. Thus the angle differences converge uniformly (taken modulo π). The D/N determinant f_N f'_D−f'_N f_D=1 at all q, since it is 1 at q=0 and the scalar equation has no first-derivative term. Scaling to v does not change the determinant. In particular their angle difference has a unique representative in (0,π) modulo 2π, which also is the representative modulo π. This applies to all finite g and limiting solutions.

An outgoing complex solution of (16) is

    W(q)=D_ν(z),   z=e^{-iπ/4}sqrt(2κ) q,
    ν=−1/2+iξ/κ.

Indeed the classical parabolic-cylinder equation is D_ν''+(ν+1/2−z²/4)D_ν=0, and substitution z²=−2iκq² proves (16) exactly. We use the classical special-function facts from NIST DLMF §§12.1, 12.2 and 12.5, in particular D_ν(z)=U(−ν−1/2,z), equations (12.2.6)–(12.2.7) and (12.5.1). Its asymptotic on this ray is

    W(q)=C_{κ,ξ} q^{-1/2} exp(i[κq²/2+(ξ/κ)log q]) (1+O(q^{-2})),
    W'(q)=iκ q C_{κ,ξ} q^{-1/2}
                exp(i[κq²/2+(ξ/κ)log q]) (1+O(q^{-2})),     (17)

with C_{κ,ξ} nonzero. Uniformity in compact κ>0 and real ξ is elementary from the integral representation (12.5.1): since Re(−ν−1/2)=0,

    D_ν(z)=e^{-z²/4}/Γ(−ν) ∫_0∞ t^{-ν−1} e^{-zt−t²/2} dt.

On the stated ray Re z=|z|/sqrt(2)>0. Replacing e^{-t²/2} by 1 gives Γ(−ν) z^ν; the absolute difference is O(|z|^{-5/2}) by |e^{-t²/2}−1|≤t²/2 and the exponential bound. The magnitude of the leading integral is bounded above and below by constants times |z|^{-1/2} on compact parameters. Differentiating under the integral produces an extra t, with its own O(|z|^{-3/2}) bound for the derivative integral; together with differentiating e^{-z²/4} this yields the derivative estimate of (17). This proves the quoted uniform leading asymptotic without any problem from a complex-order asymptotic estimate at a Stokes boundary. It also shows W and its conjugate are independent: their Wronskian is nonzero, since (17) gives asymptotically positive imaginary part Im(conj W W')=κ|C|², which is constant for a real second-order ODE.

Every real solution of (16) is the real part of C W for some complex C. Up to a nonzero real scaling, choose C_D=i/W(0), C_N=i/W'(0), giving D and N conditions respectively; these denominators are nonzero by the values below. By (17), with p_lim(q)=sqrt(κ²q²+2ξ)=κq(1+O(q^{-2})), the vector (sqrt(p_lim)f, f'/sqrt(p_lim)) of each real solution asymptotically has angle

    −[κq²/2+(ξ/κ)log q+arg C_{κ,ξ}+arg C] modulo π,
    
with an O(q^{-2}) error uniform in parameters. Indeed its two components asymptotically form a nonzero constant amplitude times (cos phase,−sin phase). Changing the real scaling has no effect modulo π. Therefore θ_D−θ_N modulo π tends, as Q→∞, to arg(C_N/C_D)=arg(W(0)/W'(0)) modulo π.

The exact values at zero are

    D_ν(0)=2^{ν/2} sqrt(π)/Γ((1−ν)/2),
    D_ν'(0)=−2^{(ν+1)/2} sqrt(π)/Γ(−ν/2),

obtained from DLMF (12.2.6)–(12.2.7) with a=−ν−1/2. Thus if t=ξ/(2κ),

    W'(0)/W(0)=−2 sqrt(κ)e^{-iπ/4}
                     Γ(3/4−it)/Γ(1/4−it).

The ratio has phase determined exactly by Euler reflection:

    Γ(3/4−it)/Γ(1/4−it)
       = π / [ |Γ(1/4−it)|² sin(π/4+iπt)].

Here sin(π/4+iπt)= (cosh(πt)+i sinh(πt))/sqrt(2), with positive real part. Hence arg of the gamma ratio is −arctan(tanh(πt)). Taking the reciprocal and ignoring the minus sign, the resulting offset modulo π is

    π/4 + arctan(tanh(πt)) = arctan(e^{2πt})
                          = δ_β(ξ).

The identity follows from the addition formula for tangent; both angles lie in (0,π/2). The positive determinant noted earlier selects the representative in (0,π) and hence this exact δ, not its complement. We have proved, uniformly for compact β,ξ,

    θ_D(e)−θ_N(e) = δ_β(ξ)+O(Q^{-2})+o_{g,Q}(1) mod π,       (18)

where the difference is represented in (0,π). The O(Q^{-2}) follows from (17), and the o_{g,Q}(1) from the fixed-Q ODE convergence. On compact windows δ is bounded away from zero and π (indeed from π/2 as well); thus the modular limit identifies actual representatives without wrap ambiguities. The result is independent of R_b.

## 6. Alternating gaps in the combined spectrum

Let the left-matching phase difference Δ_Q(e)∈(0,π) be the representative in (18). Choose continuous lifts of θ_D,θ_N with θ_D−θ_N=Δ_Q, possible since their determinant is strictly positive. Then Θ_N−Θ_D=Δ_Q exactly, because the right phase is common. At a Neumann eigenvalue e_N, Θ_N(e_N)=kπ, so Θ_D(e_N)=kπ−Δ_Q(e_N). Monotonicity and (15) imply its next Dirichlet root occurs when Θ_D reaches kπ, and no earlier root occurs. Strict interlacing identifies this with the same-index Dirichlet level e_D. Thus

    ∫_{e_N}^{e_D} Θ'_D(e) de=Δ_Q(e_N).

At that Dirichlet eigenvalue Θ_N(e_D)=kπ+Δ_Q(e_D), so the next Neumann root satisfies

    ∫_{e_D}^{e_{N,next}} Θ'_N(e) de=π−Δ_Q(e_D).

With the derivative estimate (15) these gaps are O(1/log g) and uniformly inside an enlarged compact window when either initial level lies in K, by the same monotonicity argument as §4. Substitute (18) and (15), take g→∞ for each large fixed Q, then Q→∞. This proves

    (log g)/κ (μ_j^D−μ_j^N)=δ_β(μ_j^N−e_sep)+o(1),
    (log g)/κ (μ_{j+1}^N−μ_j^D)=π−δ_β(μ_j^D−e_sep)+o(1),

uniformly for compact windows and uniformly in R_b. Pass to the half-line by the same min–max exhaustion as §4 and then to H by (4). Uniform continuity of δ on the compact β,ξ windows ensures replacing scalar energies by nearby full Hamiltonian energies changes the offsets only by o(1). Since δ is bounded away from zero on these windows, both actual scaled gaps remain positive for large g, hence true strict parity alternation. This proves (2)–(3).

## 7. Meaning and limits; prior context

For an energy-resolved description, any sequence of levels whose barrier-relative energies tend to a finite ξ and β tends to a fixed interior value has the deterministic same-parity scaled gap π and the two deterministic merger gaps δ and π−δ, with the parity and ordering in (1)–(3). This identifies local spacing behavior throughout the fixed nondegenerate separatrix regime, beyond the average count originally given. It does not establish a global statistical fluctuation law for all eigenvalues or all parameter paths, a uniform bound on the largest Braak interval counts, or a quartic-crossover spacing law. The theorem remains uniformly away from β=0 and β=2 and treats fixed compact relative energies only, exactly as stated.

The source Batchelor–Li §3 and A.1 is credited for the separatrix scaling, the parity-to-scalar comparison, the potential estimates and the window count; their §7 asks local spacing statistics. The local phase derivative and its explicit offset above draw on standard Sturm oscillation/min–max, Liouville transformations and the classical parabolic-cylinder integral/value identities in the NIST DLMF (https://dlmf.nist.gov/12.1, https://dlmf.nist.gov/12.2, https://dlmf.nist.gov/12.5), all explicitly cited. The inverted oscillator transmission-related special functions are classical; we do not claim their standalone discovery. Their application here is to the individual ordered full Rabi eigenvalues through the established adiabatic comparison. Conventional exact-source/title and quantum Rabi separatrix spacing/parity-splitting searches on 26 December 2026 identify the source's open statement and prior large-index/spacing work at other fixed parameter regimes, but no matching fixed-β separatrix individual gap formulas. Priority remains provisional, particularly because older semiclassical double-well literature contains related quantization mechanisms; no first-priority claim or external validation is made.
