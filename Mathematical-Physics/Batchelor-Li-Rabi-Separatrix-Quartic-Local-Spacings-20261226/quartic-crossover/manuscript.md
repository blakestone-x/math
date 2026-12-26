# Local quantum Rabi spacings across the quartic crossover: regular, hyperbolic, harmonic and critical scales

Research manuscript, 26 December 2026. Independently internally audited; priority assessment provisional. This is a companion to the fixed-β separatrix spacing result, not a separate named conjecture count. No experimental validation is claimed.

## Abstract

The recently established quartic crossover count in the strongly coupled quantum Rabi spectrum describes cumulative densities but leaves individual spacings undetermined. We derive rigorous individual same-parity and combined-parity gaps on the regular above- and below-barrier energy windows, on the microscopic hyperbolic window about the nondegenerate quartic saddle, and at the harmonic and degenerate quartic low-lying scales. In particular at the genuine quartic critical scale the ordered levels converge to the eigenvalues of a universal one-dimensional quartic oscillator, and the full matrix spectrum inherits its exact leading spacings. A uniform individual-eigenvalue reduction with O(h²) errors from the Rabi matrix Hamiltonian to the half-line quartic family is proved, where h=g^{-1/2}; this improves the source's count-only comparison for spacing purposes. The error is smaller than every gap scale asserted here; below the barrier we conclude paired gaps o(h), not exponentially small full-matrix gaps. We do not claim a uniform classification of arbitrary intermediate simultaneous approaches to all critical energies.

## 1. Source and scalar reduction

M. T. Batchelor and Z.-M. Li, *Spectral rigidity beyond Braak’s conjecture in the quantum Rabi model*, arXiv:2611.38075v1 (26 November 2026), https://arxiv.org/html/2611.38075v1, derive the quartic crossover in §6, Eq. (80)–(83), with uniform O(1) window-count error and classical density. Section 7 explicitly leaves local spacing statistics in both separatrix and quartic regimes open. Use their Hamiltonian, parity convention, and oscillator units:

    H=a†a+g(a+a†)σ_x+Δσ_z,  Π=(-1)^{a†a}σ_z,
    Δ=2g²−λ g, h=g^{-1/2}, e_sep=−Δ−1/2,
    ξ_j^±=E_j^±−e_sep.

Here E_j^± are the ordered parity eigenvalues, indexed from zero. For bounded λ and large g, Δ>0. The lower-channel half-line Dirichlet condition belongs to parity +, and Neumann to parity −, as in source Appendix A.1.

The source Appendix B.1, Eq. (B.2), gives strict-cumulative-count comparison between H and the lower scalar half-line operator to threshold errors O(g^{-2})=O(h^4), uniformly for bounded λ and bounded ξ. As proved in the fixed-β companion, strict-count comparison gives individual matching-index errors O(h^4) on interior compact threshold windows. After the scaling q=sqrt(g)y the shifted lower scalar operator becomes

    A_{h,λ}=−h²/2 ∂_y²+W_{h,λ}(y),
    W_{h,λ}(y)=g y²/2+Δ−sqrt(Δ²+2g³ y²).

The candidate limiting scalar potential/operators are

    U_λ(y)=y⁴/16−λ y²/4,
    Q_{h,λ}=−h²/2 ∂_y²+U_λ(y),

on y≥0 with respective Dirichlet or Neumann at 0. Denote ordered eigenvalues of Q by q_j^D(h,λ), q_j^N(h,λ). All levels of these scalar confining operators are simple and D,N strictly interlace N_j<D_j<N_{j+1}, by min–max and uniqueness of the decaying scalar solution. Here and below labels D,N refer to scalar conditions, not the physical signs until transferred.

**Individual reduction lemma.** Uniformly for bounded λ and eigenvalues in any fixed compact ξ-window,

    ξ_j^+ = q_j^D(h,λ)+O(h²),
    ξ_j^- = q_j^N(h,λ)+O(h²).                                  (1)

The source proves a count-only comparison to Q using Dirichlet–Neumann bracketing with O(1) count errors; those errors are not sufficient for individual gap asymptotics. We instead prove (1) by an exponentially accurate large fixed Dirichlet cutoff. The O(h^4) comparison of H to A is the source's result, fully credited.

First both W and U have a uniform lower bound for bounded λ. In fact W attains minimum −λ²/4 if λ≥0 and g large, and 0 if λ≤0, by elementary differentiation (or source B.5–B.6); U has the same lower bound. On every fixed [0,Y], W=U+O_Y(h²) uniformly for bounded λ, by expansion of the square root; this is source Eq. (B.4). Both increase beyond a common fixed Y_0 and exceed any selected bounded energy ceiling plus 1 there for sufficiently large g. For W this follows from its derivative formula

    W'(y)=g y(1−2g²/sqrt(Δ²+2g³y²))

and its unique possible positive minimum at y²=2λ−λ²/(2g), together with convergence on [0,Y_0]. For U it is immediate. Thus on y≥Y_0 the potentials are uniformly forbidden for all eigenvalues below a chosen ceiling E_0.

Let V stand for either W or U. The number m of half-line eigenvalues below E_0 is O(1/h), uniformly: split at Y_0 by removing continuity (Neumann bracketing). The right piece has potential >E_0, so contributes zero such eigenvalues; the left piece is bounded below by a Neumann interval kinetic operator minus a fixed constant, whose explicit cosine spectrum has O(1/h) levels below E_0. For a normalized low eigenfunction u, energy and the uniform lower bound yield ||u'||_2≤C/h. The one-dimensional Sobolev estimate |u(y)|²≤2||u||_2||u'||_2 on the half-line (integrate derivative of |u|² to infinity) gives |u(y)|≤C h^{-1/2}. In the forbidden region the decaying real solution is of constant sign, since two zeros are impossible for u''=2(V−E)u/h² and its square-integrable solution cannot have a last zero followed by growth. More formally a zero there would allow integration of the nonnegative form on the whole tail with Dirichlet boundary, forcing the solution zero, using form-domain cutoff approximation. The positive solution then satisfies u''≥2u/h², and the maximum principle gives

    |u(y)|≤C h^{-1/2} exp(−sqrt(2)(y−Y_0)/h), y≥Y_0.

One may apply the principle on [Y_0,R] and add the vanishing boundary term u(R) exp(−sqrt(2)(R−y)/h), then send R→∞ using bounded u. Thus the L² tail of every low eigenfunction beyond Y_0+1 is exponentially small uniformly.

Choose a real smooth cutoff χ equal to 1 on [0,Y_0+1], zero at and beyond Y=Y_0+2, between 0 and 1. The cutoff preserves either left boundary condition in the form sense. For the first m low eigenfunctions u_i, their cutoff Gram matrix differs from identity by entrywise O(exp(−c/h)) after absorbing polynomial factors. Their energy form matrix satisfies the exact integration-by-parts relation

    a_V(χu_i,χu_j) =
       (E_i+E_j)/2 ⟨χu_i,χu_j⟩
       +(h²/2)∫(χ')² u_i u_j.

This follows by adding the two eigenfunction weak equations tested against χ²u_j and χ²u_i. The last integral is exponentially small because χ' is in the forbidden tail. Since m=O(1/h), operator-norm matrix errors are also O(exp(−c'/h)) for some c'>0. In particular the cutoff preserves dimension of each span of the first k≤m eigenfunctions. The min–max principle applied to those spans gives the kth eigenvalue on [0,Y] with right Dirichlet condition no more than its half-line counterpart plus O(exp(−c'/h)); the reverse inequality is immediate by zero extension of the restricted form domain. This is an individual-eigenvalue statement, not just count bracketing.

On this common finite interval, V=W and V=U differ in supremum norm by O(h²), so min–max bounds the difference of all their finite-interval ordered levels by O(h²). Combining both cutoff estimates with the source H-to-A comparison proves (1). If a level of only one realization is initially in the chosen window, using a larger ceiling and the finite-interval comparisons first locates its counterpart within a fixed enlargement, then applies the same estimates. The argument proves uniform bounds whenever either energy is in the interior compact window. All these comparisons preserve the global ordered index from zero.

## 2. Regular energies: explicit local gaps in the entire well or across the origin

Define

    I'_λ(ξ)=∫_{U_λ(y)<ξ, y≥0} [2(ξ−U_λ(y))]^{-1/2}dy,         (2)

at regular energies. This is the derivative of the action I_λ used by the source (Eq. 82); the simple turning point singularities are integrable. Our theorem uses compact regular parameter sets of precisely one of these types:

(A) |λ| bounded and ξ restricted to a positive compact interval (ξ≥ε>0).

(B) λ restricted to a compact subset of (0,∞), ξ<0 restricted to remain at distance at least ε>0 from both 0 and the minimum −λ²/4, with −λ²/4+ε≤ξ≤−ε.

**Theorem 1 (regular quartic spacings).** In either regime, uniformly for parameters and level indices with relative energy in the prescribed compact regular set, as h→0,

    h^{-1}(ξ_{j+1}^s−ξ_j^s) = π/I'_λ(ξ_j^s)+o(1), s=±.        (3)

In regime (A), the parities strictly alternate locally, and uniformly

    h^{-1}(ξ_j^+−ξ_j^-) = π/(2I'_λ(ξ_j^-))+o(1),
    h^{-1}(ξ_{j+1}^-−ξ_j^+) = π/(2I'_λ(ξ_j^+))+o(1).            (4)

In regime (B),

    ξ_j^+−ξ_j^- = O(h²),
    h^{-1}(ξ_{j+1}^-−ξ_j^+) = π/I'_λ(ξ_j^+)+o(1).              (5)

Here the signed difference in (5) need not be assumed positive for the full matrix. The merged spectrum consists locally of almost-degenerate opposite-parity pairs on the h scale, with pair-to-pair spacing (3). The scalar parity splitting is exponentially small, but (1) yields only O(h²) for the true Rabi pair, and no stronger conclusion is asserted.

Proof: we first give the scalar matching-phase argument at regular energies. It is essentially the precise phase-derivative method in the fixed-β companion, with h explicit; the turning-layer details are provided for this different scaling. For real solutions of

    f'' +(p(y)²/h²)f=0, p(y)=sqrt(2(ξ−U_λ(y))),

on allowed portions, match at an interior allowed point Y_m (or at y=0 in regime A). Put v=(sqrt(p)f,h f'/sqrt(p)), θ=arg(v_1+i v_2) with continuous lift in energy. Work initially with finite right Dirichlet cutoff R sufficiently far in the uniformly forbidden region; choose right data f_R(R)=0,f_R'(R)=−1 and usual constant left D or N data at 0. Differentiating the equation in energy yields W'=−2f²/h² for W=f ∂_ξ f'−f'∂_ξ f. The exact angle derivative is

    ∂_ξ θ = [hW−(∂_ξ p/p)h f f']/|v|².

The final term is bounded by 1/(2p²) because ∂_ξ p=1/p. At the interior matching point p is bounded below uniformly. As before the energy derivative of the matching angle Θ_s=θ_R−θ_s is therefore

    Θ'_s = (2/h)[ ∫_{Y_m}^R f_R²/|v_R|²
                      + ∫_0^{Y_m} f_s²/|v_s|² ] + O(1).     (6)

At Y_m=0 omit the left interval; the boundary directions have exactly constant angles 0 for N and π/2 for D. All energy derivatives are at fixed λ and fixed matching point (for regime B one may take the minimum Y_m=sqrt(2λ), independent of ξ). The eigenvalue condition is exactly Θ_s∈πZ.

In regime (A) there is one positive simple turning point y_t>0 with allowed interval [0,y_t); in regime (B) two simple positive turning points y_a<Y_m<y_b. On these compact sets the turning slopes are uniformly bounded above and away from zero, the turning locations remain bounded, and the two turning points in (B) remain separated. This follows from the explicit quartic roots or continuity on a compact set excluding critical energy values.

We show the normalized right (and when present left) L² integrals approach half the corresponding integral in (2). On any allowed interval bounded away by a fixed η>0 from its turning endpoints, use z=h^{-1}∫p dy, w=p^{1/2} f. Then w satisfies

    w_zz+(1+r)w=0,
    r=h²[3(p')²/(4p⁴)−p''/(2p³)],
    w_z=h f'/sqrt(p) + (h p'/(2p²))sqrt(p) f.

The starting norm at the matching point equals |v|(1+O(h)). The accumulated perturbation on that regular region is O_η(h) because ∫ |r| dz = h∫(3(p')²/(4p³)+|p''|/(2p²)) dy. By Duhamel from pure rotation, uniformly in the initial angle and amplitude,

    f²/|v|²=[cos²(z+φ)+O_η(h)]/p.

Integration by parts of the exponential e^{2iz}, now z'=p/h, gives oscillatory integral O_η(h). Thus the ratio integral on the regular region tends uniformly to one half the integral of 1/p there.

The turning layers contribute negligibly in the two-stage limit h→0, η→0. Near a simple turning point at distance d on the allowed side, p≈sqrt(d), |p'|≤C d^{-1/2}, |p''|≤C d^{-3/2}. Continue the Liouville evolution to distance d_0=h^{2/3}. Its accumulated perturbation is bounded by C h∫_{d_0}^η d^{-5/2} dd≤C. Hence the Liouville norm remains at most C|v|, and the integral ratio in this allowed turning-near region is bounded by C∫_0^η d^{-1/2} dd≤C sqrt(η). At the boundary of the removed layer, p≈h^{1/3} and conversion back gives |f|≤C|v| h^{-1/6}, |f'|≤C|v| h^{-5/6}. Rescale across the layer of width O(h^{2/3}); its ODE coefficient is bounded and its initial rescaled derivative has size O(|v|h^{-1/6}), so the same amplitude bound holds across it. The layer ratio integral is O(h^{1/3}).

Beyond the outer turning layer, the forbidden gap is ≥c h^{2/3} and monotone increasing, hence the square of the decay rate in f'' is ≥c h^{-4/3}. The solution with right Dirichlet boundary has constant sign there, and the exponential comparison of §1 (or its finite-interval version) gives L² tail ratio O(h^{-1/3} h^{2/3})=O(h^{1/3}). For the inner turning point in (B), the potential is decreasing from y=0 to the minimum, so on the forbidden side up to distance h^{2/3} from the inner turning point the gap has the same lower bound. The left solution keeps one sign in that interval (with zero allowed only at Dirichlet origin), by the positive initial data and f''≥k²f while f≥0. If L is the right edge of that forbidden interval, comparison with f(L) cosh(ky)/cosh(kL) for N or f(L) sinh(ky)/sinh(kL) for D, k=c h^{-2/3}, gives integral ratio O(h^{1/3}). This uses the maximum principle for −d²+k² and preserves the respective boundary condition. The comparison integrals are at most C f(L)²/k since L is bounded away from zero in this compact regular set. These estimates also prove uniformity in arbitrary sufficiently large right cutoff R.

Together the estimates in (6) give

    h Θ'_s(ξ)=I'_λ(ξ)+o(1)                                   (7)

uniformly on the regular compact sets. The function I' is continuous, bounded above and away from zero there, as follows by the same simple-root factorization and integrable d^{-1/2} estimates. The phase is increasing for small h, so consecutive roots in a compact window have phase increment π exactly and neighbors of a level in its interior lie within O(h), using a compact enlargement staying regular. Integration of (7) proves (3) for scalar levels. In regime A the left boundary angles differ by π/2 exactly, so the intermediate D and next N phase increments are π/2 and π/2, proving (4) for scalar levels. Pass finite right cutoffs to the half-line by min–max exhaustion exactly as in the fixed-β companion (uniform cutoff bounds ensure uniform estimates).

In regime B we additionally show scalar D and N same-index levels differ exponentially. For the low N eigenspace below a fixed negative ceiling −ε/2, there exists a fixed little interval [0,b] on which U_λ−E≥ε/4 for all those eigenvalues and compact λ; choose b small enough uniformly since U_λ(0)=0. Normalize real eigenfunctions, use energy to bound their supremum by C h^{-1/2} as in §1. In that interval f''≥c h^{-2}f for the positive N solution (or its negative), which by f'(0)=0 has constant sign and is bounded by |f(b)| cosh(k y)/cosh(k b), k=c'/h. Thus their norm on [0,b/2] is exponentially small. Multiply by a smooth cutoff vanishing at 0, equal to one for y≥b/2, with derivative supported in the first half of that forbidden region. The Gram and energy-form matrix estimates in §1, now applied to the first k N eigenfunctions below the negative ceiling, show D_j≤N_j+O(exp(−c/h)). Min–max always gives D_j≥N_j. The number of involved eigenfunctions remains O(h^{-1}), so polynomial factors are harmless. This proves the scalar doublet estimate. Combining it with same-parity (3) gives the second relation in (5), and using (1) transfers all regular statements to H. The transfer error O(h²) is o(h) and accounts for our stated matrix doublet bound.

## 3. Microscopic hyperbolic spacings inside the quartic crossover

Let λ lie in a compact positive interval (bounded away from zero), and now take energies ξ=h t with t in a fixed compact real interval. Define

    κ_λ=sqrt(λ/2), G=h^{-1/2}=g^{1/4},
    δ_λ(t)=arctan(exp(π t/κ_λ)).

**Theorem 2 (quartic saddle microstructure).** For all ordered levels with ξ_j^s/h in a compact t-window,

    (log G)/(h κ_λ) · (ξ_{j+1}^s−ξ_j^s)=π+o(1),

and for corresponding opposite parity pairs,

    (log G)/(h κ_λ) · (ξ_j^+−ξ_j^-)=δ_λ(ξ_j^-/h)+o(1),
    (log G)/(h κ_λ) · (ξ_{j+1}^-−ξ_j^+)=π−δ_λ(ξ_j^+/h)+o(1).

All errors are uniform over the compact λ,t windows. In particular the local saddle spacing here is of order h/log(1/h), not h of the regular regime.

Proof: an exact dilation of the quartic scalar model, y=sqrt(h)q and ξ=h t, makes Q_{h,λ}/h unitarily equivalent to

    −(1/2)∂_q² − λ q²/4 + q⁴/(16G²).

Its nondegenerate barrier is at q=0, energy 0; its curvature parameter is κ_λ. This is the same scalar separatrix mechanism as the fixed-β companion. For clarity, all analytic hypotheses of that proof can be checked explicitly here. The allowed momentum squared is

    P(q)=2t+κ_λ² q²−q⁴/(8G²).

On [Q,ηG] for fixed large Q and sufficiently small η, uniformly p≈q, |p'|≤C, |p''|≤C/q and 1/p=(κ_λ q)^{-1}[1+O(q^{-2}+q²/G²)], so ∫ dq/p=(log G)/κ_λ+O_Q(1). The outer turning point q_b/G tends to sqrt(8)κ_λ=2sqrt(λ) uniformly; the rescaled positive outer root is simple, and p≈sqrt(G(q_b−q)) with the same derivative bounds as in the companion. Beyond it the quartic potential derivative is uniformly ≥cG and increasing (by its explicit polynomial derivative at and beyond q_b). On [0,Q], the potential converges uniformly to −κ_λ²q²/2. Thus all the matching-angle estimates of the fixed-β separatrix proof, including finite-right-cutoff derivative, turning layer of width G^{-1/3}, and forbidden-tail comparison, apply verbatim replacing g by G and ξ by t. The inverted oscillator boundary phase computation gives exactly δ_λ(t). It follows that the scalar t spacings and interlacing offsets are those stated. Translating them back into ξ gives the h factor. The full-matrix error O(h²) from (1) is o(h/log G), so the actual individual ordered Rabi levels inherit the conclusions, including the alternating signs on compact t windows. This uses the mathematical fixed-β companion as a proved analytic input; no independent additional assumption about physical dynamics.

## 4. Universal critical low-lying quartic spacings

Let Λ denote a bounded real parameter and take λ=h^{2/3}Λ. With

    T_Λ=−(1/2)∂_q² + q⁴/16−Λ q²/4

on q≥0, denote its ordered D and N eigenvalues t_j^D(Λ),t_j^N(Λ).

**Theorem 3 (genuine critical gap scaling).** For bounded Λ and every fixed ordered index j (or uniformly over levels whose rescaled energy ξ/h^{4/3} remains in a compact interval),

    ξ_j^+/h^{4/3}=t_j^D(Λ)+O(h^{2/3}),
    ξ_j^-/h^{4/3}=t_j^N(Λ)+O(h^{2/3}).                         (8)

Thus every individual same-parity or merged gap divided by h^{4/3} tends to the corresponding exact gap of the universal quartic D/N oscillator. The two parities locally alternate strictly for large g. This pins down the nondegenerate positive gap scaling at the genuine critical point λ=0, and the bounded microscopic parameter crossover, including changing sign of Λ.

Proof: the dilation y=h^{1/3}q gives the exact unitary equality Q_{h,h^{2/3}Λ}=h^{4/3}T_Λ for both boundary conditions. Combine with (1): O(h²)/h^{4/3}=O(h^{2/3}). Uniformity for each fixed j follows from uniform bounds on t_j^s(Λ) over compact Λ via min–max and the confining comparison q⁴/16−Λq²/4≥q⁴/32−C. The same comparison bounds uniformly the number of eigenvalues below any fixed upper bound, hence handles all indices with rescaled energies in a compact interval. For each bounded index, continuity in Λ follows from infinitesimal form boundedness of q² relative to q⁴ and min–max; simple strict D/N interlacing then makes the adjacent gap minima on compact Λ positive. Therefore the convergence in (8) yields the ordering and all stated gaps.

## 5. Harmonic microscopic limits away from the degenerate minimum

We also record the two nondegenerate ground-region limits of the same crossover, which are distinct from the saddle window.

**Theorem 4 (harmonic low-lying scales).** For fixed j and λ in a compact negative interval bounded away from zero, put ω_λ=sqrt(|λ|/2). Then

    ξ_j^-/h → (2j+1/2)ω_λ,
    ξ_j^+/h → (2j+3/2)ω_λ.

For λ in a compact positive interval bounded away from zero, put m_λ=−λ²/4. Then

    (ξ_j^s−m_λ)/h → (j+1/2)sqrt(λ), s=±.

Both statements are uniform on their indicated compact parameter intervals. The first supplies interlaced half-line oscillator gaps; the second supplies same-index doublets of splitting o(h) and pair-spacings h sqrt(λ)(1+o(1)).

For negative λ, y=sqrt(h)q gives Q/h=−∂²/2+|λ| q²/4+h q⁴/16. The positive quartic term gives a lower bound by the half-line harmonic oscillator, while min–max on its first j+1 eigenfunctions gives an upper bound within O(h): their quartic moments are finite and uniformly bounded over the specified λ interval by elementary oscillator scaling. The harmonic spectrum on the full line is (j+1/2)ω_λ; restricting to even (N) and odd (D) states gives the displayed respective sequences. Source comparison (1) is o(h).

For positive λ the identity U_λ(y)−m_λ=(y²−2λ)²/16 gives, with y_m=sqrt(2λ), after y=y_m+sqrt(h)q and subtraction/division by h,

    (Q−m_λ)/h = −∂_q²/2 + q²(2y_m+sqrt(h)q)²/16
       on q≥−y_m/sqrt(h).

Its potential converges uniformly on compact q-intervals to λ q²/2 and is uniformly ≥c q² on its domain because 2y_m+sqrt(h)q≥y_m>0. Both left boundary conditions now recede to −∞; their limit is the full-line harmonic oscillator of frequency sqrt(λ).

For explicit variational justification, upper bounds on each fixed index follow by compactly supported approximations to the corresponding harmonic finite-dimensional trial eigenspaces, since the supports eventually lie strictly inside the expanding domains and potentials converge there. For lower bounds, take a sequence h→0, λ_h in the specified compact set, pass to λ_h→λ_*>0, and take normalized eigenvectors of the first j+1 levels with bounded scaled energy supplied by the upper bounds. The energy bound and c q² confinement imply uniform L² tails bounded by C/R² and uniform H¹ bounds on each compact interval eventually in the domain. Extract a subsequence by local Rellich compactness and diagonalization, yielding orthonormal limits in L²(R) by the tail bound and local convergence. For every linear combination of those eigenvectors, lower semicontinuity of the kinetic form and local uniform convergence of the potentials, followed by increasing compact intervals using nonnegative energies, bounds the limiting harmonic quadratic form by the liminf of its energy along the subsequence; on the finite span the limsup of the original form is at most the limsup of the jth ordered energy times the squared coefficient norm. Taking a subsequence along the liminf of the jth energy, min–max for the j+1 orthonormal limits forces that liminf at least the jth full-line harmonic eigenvalue. This proves convergence for both D and N. Arbitrary sequences in the compact λ set give uniformity, by continuity of the limiting oscillator eigenvalues and the trial upper bounds. Transfer (1) is again o(h). No exponential full-matrix splitting is claimed in this regime either.

## 6. Scope and prior

The quartic effective potential, classical action and source H-to-scalar comparison are explicitly credited to Batchelor–Li §6/App B. The order-index cutoff refinement (1), regular individual spacings and the 3 microscopic scale formulas are derived here, using standard min–max, elementary turning-point Liouville estimates, and the separately proved fixed-β matching-angle theorem as analytic input for §3. The existence of the quartic and harmonic scaling Hamiltonians is classical in Rabi transition literature and source §6; only the explicit ordered-eigenvalue/gap conclusions with precise error transfer are asserted here as the companion contribution, not discovery of the quartic critical point or a new universal potential.

Conventional searches of exact source and Rabi quartic crossover spacings found the source's explicit §7 open statement, prior fixed-parameter high-energy spacing work and established quartic low-energy scaling background. We do not claim first priority for related low-energy oscillator limits and do not claim an exhaustive prior review. These theorems cover regular compact windows, bounded microscopic hyperbolic windows with λ bounded away from zero, genuinely quartic windows λ=h^{2/3}Λ with Λ bounded and ξ/h^{4/3} bounded, and fixed-index harmonic regions. They do not assert uniform results in every intermediate energy/parameter path (e.g., microscopic variables tending to infinity while approaching a critical energy, or λ tending to zero at intermediate scales), the maximum positive shifted unit-window count over all g,Δ, or whole-spectrum stochastic spacing law. The full quantum Hamiltonian is used for every transferred ordered eigenvalue, but no experiment, unassisted physical system, or exact exponentially small matrix splitting is claimed.
