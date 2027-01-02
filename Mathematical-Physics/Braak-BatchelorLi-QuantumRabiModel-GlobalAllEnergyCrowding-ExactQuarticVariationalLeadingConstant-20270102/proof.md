# The exact global square-root crowding law for the quantum Rabi spectrum

2 January 2027.

## Abstract

We determine the leading constant in the maximum number of same-parity quantum Rabi eigenvalues in an arbitrary real energy interval of width one, uniformly over every detuning, as the coupling grows. The maximum divided by √g converges to the attained maximum of the universal two-parameter quartic action increment of Batchelor and Li. We also characterize every asymptotically maximizing parameter sequence: its detuning and reference energy must remain in the bounded quartic crossover scaling, and all its scaled limit points maximize that same action increment. This global result complements the exact logarithmic growth order for nonnegative shifted pole intervals established in the companion [N27]. The local quartic count, including its precise leading function and uniform compact remainder, is an existing theorem of Batchelor–Li (2026), expressly imported. The new ingredient is global tightness over all detunings and *all* energies, derived from an exact quadratic change of variables in the lower adiabatic potential and uniformly integrable action shells. In particular a faster-than-square-root crowding path cannot occur at any energy, positive or negative.

## 1. Exact statement

Use oscillator units and notation as in [N27]:

    H(g,Δ)=a†a+g(a+a†)σ_x+Δσ_z,   g>0, Δ∈R.

Let E_j^s(g,Δ), j≥0, denote the parity-s spectrum, s=±, and for every real E set

    C_s(g,Δ;E)=#{j:E≤E_j^s(g,Δ)<E+1},
    M_s(g)=sup_{Δ∈R,E∈R} C_s(g,Δ;E).

The interval is a half-open interval in physical energy; allowing all real shifted energies E+g² is exactly equivalent. Changing Δ to −Δ exchanges the parity sectors. For g>0 the parity spectra themselves are simple by the Jacobi recurrence, but all the counting arguments use multiplicity and exact half-open endpoint conventions.

Define the universal quartic potential and action

    U_λ(y)=y⁴/16−λ y²/4,                y≥0, λ∈R,
    I_λ(ξ)=∫_0^∞ √(2(ξ−U_λ(y))_+) dy,
    F_λ(a,b)=[I_λ(b)−I_λ(a)]/π.

These are exactly the quantities of [BL26, Eqs. (81),(82)]. Let

    C_* = max_{λ,ξ∈R} F_λ(ξ,ξ+1).                     (1)

The maximum exists, is finite and strictly positive; its maximizing set K_* is a nonempty compact subset of R². We prove this below, without a numerical or uniqueness assertion.

Theorem 1. For each s, or even when s=s(g) varies arbitrarily,

    lim_{g→∞} M_s(g)/√g = C_*.                        (2)

In particular, for all g>0,

    sup_{Δ,E,s} C_s(g,Δ;E)≤C√(2+g),                  (3)

and this order is optimal.

After replacing Δ by |Δ| and swapping parity when necessary, put the exact scaled variables

    λ_g=(2g²−|Δ|)/g,
    ξ_g=E+|Δ|+1/2.                                   (4)

For any sequence g→∞ with arbitrary Δ=Δ_g, E=E_g and s=s_g:

(a) If |λ_g|+|ξ_g|→∞, then C_{s_g}(g,Δ_g;E_g)/√g→0.

(b) If (λ_g,ξ_g) lies in a fixed compact set, then uniformly on it

    C_{s_g}(g,Δ_g;E_g)/√g = F_{λ_g}(ξ_g,ξ_g+1)+O(g^-1/2).

This part is the directly imported compact local quartic theorem of Batchelor–Li, not new here.

(c) A sequence is asymptotically maximizing, i.e. C_{s_g}(g,Δ_g;E_g)/√g→C_*, if and only if its Euclidean distance from (λ_g,ξ_g) to K_* tends to zero. Thus every order-√g nonvanishing sequence has bounded scaled parameters after passage to any subsequence on which its normalized counts stay bounded below by a positive constant. No other detuning/energy scaling can achieve the maximum leading order.

The proof of (2) uses the new escape estimate (a) and the imported local compact law (b). It therefore gives a global leading constant as an exact variational expression, not a first derivation of the quartic action or its local asymptotic. We do not claim that (1) has been evaluated in closed form.

For comparison, the companion [N27] proves simultaneously that the maximum over only nonnegative shifted pole intervals has strictly smaller order log g, and that the extremely large detuning regime |Δ|≥4g² has bounded counts there. Below we extend the latter boundedness to every real interval, and likewise prove the small-detuning uniform logarithmic bound for every real interval. The restriction to nonnegative shifted pole intervals in Braak's question remains essential.

## 2. Imported and already established ingredients

We spell out exactly which results are used, so only the new global argument requires verification here.

[BL26, Eq. (83)] proves the following on an arbitrary fixed compact λ-set and compact reference-energy set, uniformly including either parity and moving endpoints inside the compact set. For Δ=2g²−λg, e_sep=−Δ−1/2,

    #{j:a≤E_j^s−e_sep<b}
          = √g F_λ(a,b)+O(1).                         (5)

In particular, at λ=0, a=0,b=1 its Eq. (86) gives

    F_0(0,1)=B(1/4,3/2)/(π√2)>0                       (6)

(B is the usual beta integral). This establishes the √g lower example for each parity. The same source explicitly limits (5) to bounded λ and reference windows; it does not claim a global double-scaling overlap or maximize over all detunings/energies.

The companion [N27] independently proves the following scalar and matrix estimates. We give their precise form and section citation for this application:

* Nonnegative shifted pole-interval counts are bounded by C log(2+g) for every detuning and every nonnegative integer; hence every real interval whose lower endpoint E has E+g²≥0 also obeys 2C log(2+g), because it is contained in two consecutive such integer intervals. The exact tail theorem in [BL26, §4] is already imported there.
* In position q≥0, with opposite Dirichlet/Neumann component conditions at zero, the diagonal spin rotation has scalar potentials and connection

      R(q)=√(Δ²+2g²q²), 
      V_±(q)=q²/2−1/2±R(q),
      ‖A(q)‖=gΔ/[√2(Δ²+2g²q²)],

  assuming Δ≥0. Its exact covariant kinetic form is (1/2)∫|f′+Af|². If the connection norm is at most A0 and V_±≥v_min, then the rotated strict cumulative count is bracketed by the summed direct scalar counts at thresholds E±C[ε|E−v_min|+A0²/ε], for any 0<ε≤1/2, as proved by form inequalities in [N27, §2, Eqs. (6)–(8)]. This also applies on any tail with Dirichlet cuts.
* If a scalar potential is monotone on at most two contiguous intervals of a half-line or tail, p(q)=√(2(E−V(q))_+) has supremum bounded by C M (M≥2), and S(E+2)−S(E−2)≤K, where S(E)=∫p dq, its strict scalar count is

      N(E)=S(E)/π+O(1+K+log M).                       (7)

  The proof cuts at the critical points, at turning points, and at p=1. The low-p pieces have length controlled by the action increment K, and the remaining monotone p pieces have the usual integrated Prüfer logarithmic error [N27, §3.2, Eq. (13)].
* If V′(0)=0 and fixed positive constants bound V″ above and below, then the scalar count differs from S(E)/π by O(1) uniformly in E (any boundary Dirichlet/Neumann), and action increments of physical width C are uniformly bounded [N27, §3.2, Eq. (15)]. The underlying Liouville WKB error estimate is explicitly proved there.
* For g≥2, 0<Δ≤g²/2 and J=[s,t]⊂[1/g,g/4], t≤2s, the two-component Dirichlet cell count satisfies

      N_J(E)=[S_J(E;V_-)+S_J(E;V_+)]/π+O(1)

  uniformly for **all real E**, and each scalar unit-window action increase is O(1) on that cell [N27, §5, Eqs. (24),(27)]. For the outer tail q≥g/4 in this small-detuning regime, action increments of any fixed physical width are uniformly bounded for **all real E** [N27, §4.1, Eq. (19)]. The proofs of these statements do not assume a nonnegative shifted energy.

These precise ingredients are previously audited and need no new approximations. The small- and large-detuning extension below only checks their thresholds and counts remain controlled when E is negative. The remaining comparable-detuning regime is handled by new exact action bounds.

## 3. Reduction of all energies and exterior detuning regimes

Write Δ≥0 by the unitary parity swap. Since R(q)≤Δ+√2gq, the scalar matrix potential is bounded below by

    v_min=−g²−Δ−1/2.

The kinetic form is nonnegative, so H≥v_min in either parity.

For a real interval with E+g²≥0 we already have O(log(2+g)) count by [N27], which is o(√g). If E+g²<0 and E+1≤v_min, the interval has no eigenvalues (strict upper endpoint). Otherwise

    −g²−Δ−3/2 < E < −g².                              (8)

In particular its endpoints have |E−v_min|≤Δ+2, and the upper endpoint is ≤−g²+1≤Δ+1. These are the only additional energy bounds needed in the proof.

First let g≥2 and Δ≤g²/2. The case Δ=0 is the exact displaced oscillator count ≤1 in any unit interval. For positive Δ apply the dyadic partition of [N27, §6.1]: central interval [0,1/g], at most O(log(2+g)) dyadic cells in [1/g,g/4], and the terminal tail [g/4,∞). Adding the finitely many Dirichlet cuts changes each cumulative count by at most twice their number; this follows from the form trace codimension. The central interval has O(1) total count below E+1 by Neumann constant-potential comparison: the lower potential is ≥−Cg², upper threshold ≤Cg², and interval length 1/g. The dyadic cells have O(1) counts each in *any* real unit interval by the exact prior cell statement. On the tail, A0≤C/g; choose ε=g^-2. Bounds (8) and v_min imply that the scalar threshold displacement is O(1), even for arbitrarily negative starting E admitting a nonzero count. The scalar action increments in every bounded-width window are uniformly O(1) by the tail statement. The oscillatory momenta are bounded by Cg from v_min and (8) (and this remains true at all fixed shifted thresholds). Each scalar potential has at most two monotone portions. Equation (7) therefore bounds the full tail window count by O(log(2+g)). We obtain the uniform all-real bound

    Δ≤g²/2 ⇒ C_s(g,Δ;E)=O(log(2+g))   for all E.     (9)

For Δ≥4g² and g≥2, the exact derivatives satisfy

    V_±″(q)=1± 2g²Δ²/R(q)^3 ∈[1/2,3/2],
    V_±′(0)=0.

On the full half-line, A0≤Cg/Δ. Taking ε=1/[2(1+Δ)] and v_min as above, the form threshold displacement in (8) is O(1) for every negative shifted window admitting a nonzero count. Uniformly convex scalar estimate in §2 bounds each shifted scalar window count by O(1). This extends the prior nonnegative-window large-detuning bound to all real windows, so

    Δ≥4g² ⇒ C_s(g,Δ;E)=O(1)    for all E, g≥2.        (10)

For bounded g, the exact displacement inequality |E_j^s−(j−g²)|≤Δ [BL26, Eq. (17)] gives O(1) counts whenever Δ is bounded. Arbitrarily large Δ at bounded g is covered by the same convex comparison whenever Δ≥max(4,4g²), using the nonnegative-window tail theorem if needed, or the companion large-detuning form proof with the existing nonnegative theorem. Thus (3) over bounded g follows from the foregoing with absolute constants.

It remains to study the comparable detuning regime

    g²/2≤Δ≤4g²,       μ=Δ/g²∈[1/2,4],                 (11)

with (8). On the entire half-line the connection norm is ≤C/g and v_min≥−Cg²; choose ε=g^-2. The full strict cumulative count is thus bracketed by sums of scalar counts at E±C_0 for an absolute C_0, uniformly in all energies (8) and their fixed enlargements. In particular the scale of the threshold uncertainty is bounded in physical energy, which is sufficient for the global escape proof; we will use the more precise imported compact local theorem to identify the leading coefficient.

## 4. Exact lower-band action change in quartic variables

Set

    e_sep=−Δ−1/2,
    λ=(2g²−Δ)/g = g(2−μ),
    ξ=E−e_sep,
    u=(R(q)−Δ)/g ≥0.

This is an exact coordinate change from q∈[0,∞) to u∈[0,∞) for Δ>0. Indeed R=Δ+g u and R²−Δ²=2g² q², so

    q²=Δ u/g + u²/2 = μ g u+u²/2,
    dq/du=(μ g+u)/(2√(μ g u+u²/2))
          = √g [(mu+u/g)/√(2u(2mu+u/g))].         (12)

Consequently, *without* a Taylor remainder,

    V_-(q)−e_sep = q²/2−(R−Δ)
                 = (u²−2λu)/4 = Q_λ(u).             (13)

Equation (13), which keeps the quadratic in u exact even outside the compact crossover, is the central device. It is consistent with the quartic potential of [BL26], since setting u=y²/2 gives Q_λ(u)=U_λ(y). We distinguish this exact algebraic transformation from any claim that the full quantum operator has been reduced exactly to a quartic oscillator: its kinetic coefficient and coordinate Jacobian still depend on g,λ.

For (8),(11) and every fixed δ>0, the original lower-band action increment across thresholds E±δ is supported in the set V_-(q)≤E+δ. The reduced energy E/g² is bounded absolutely, μ∈[1/2,4], and the scalar potential satisfies V_-(q)≥q²/2−1/2−Δ−√2gq. It follows that q/g≤C there for large g, hence u/g=(R/g²−μ) is bounded by a universal constant (depending on δ only through a fixed bound). Thus the bracket in (12) is bounded by C u^-1/2 on the support of this difference, uniformly over g, μ and the energies under discussion, even at u=0 in the integrable extended sense.

Writing

    S_-(E)=∫_0^∞ √(2(E−V_-(q))_+) dq,

we infer the exact inequality

    [S_-(E+δ)−S_-(E−δ)]/√g
        ≤ C ∫_0^∞ u^(−1/2) Φ_δ(ξ−Q_λ(u)) du,        (14)

where

    Φ_δ(z)=√(2(z+δ)_+)−√(2(z−δ)_+)≥0.

The integrand on the right is extended to all u≥0; outside the actual support of the action difference it vanishes in any event. The corresponding upper-band uniform action increment is O(1), since for (11) one has V_+′(0)=0 and 1≤V_+″≤5, so [N27, §3.2] applies at every energy. We may therefore restrict attention to (14).

## 5. Uniform integrability and escape of the quadratic action shells

For fixed A>0 define

    L_A(λ,ξ)={u≥0: |Q_λ(u)−ξ|≤A}.

The completed square Q_λ(u)=(u−λ)²/4−λ²/4 shows that L_A has Lebesgue length ≤C√A, uniformly over λ,ξ. To see this in detail, the square of u−λ is in an interval of length 8A, intersected with [0,∞). On either side of λ its possible unsigned lengths are at most √(8A), since √x−√y≤√(x−y) for x≥y≥0; splitting into both sides gives the assertion, and intersecting the half-line cannot increase the measure. For nonnegative u, the weight u^-1/2 is decreasing. An elementary rearrangement integral therefore gives

    ∫_{L_A(λ,ξ)} u^(−1/2)du ≤ 2√|L_A(λ,ξ)| ≤ C A^(1/4).  (15)

This holds even when the two roots merge, including the critical origin.

Moreover for every fixed A>0,

    ∫_{L_A(λ,ξ)} u^(−1/2)du →0
                       as |λ|+|ξ|→∞.                (16)

Indeed on u≥M the weighted integral is at most C√A/√M independently of all parameters. On the compact interval [0,M], if |λ|→∞ then the derivative |Q_λ′(u)|=|u−λ|/2≥|λ|/4 eventually, so the length of its intersection with L_A is at most C A/|λ|; the decreasing-weight bound again makes its weighted mass tend to zero. If λ stays bounded along a subsequence and |ξ|→∞, this intersection is empty for large parameters. These two alternatives show convergence to zero for every escaping sequence: otherwise select a subsequence with a fixed positive mass and then a further subsequence on which λ is bounded or tends in absolute value to infinity, yielding a contradiction. Letting M→∞ proves (16).

On |z|≤2δ, Φ_δ(z)≤C√δ; for z≥2δ the identity for the square-root difference gives Φ_δ(z)≤Cδ z^-1/2, and for z≤−2δ it is zero. Decompose into the inner shell |ξ−Q_λ|≤2δ and successive dyadic shells 2^jδ<|ξ−Q_λ|≤2^{j+1}δ, j≥1. Equations (15) and the pointwise bounds on Φ give, uniformly over λ,ξ,

    ∫_0^∞ u^(−1/2)Φ_δ(ξ−Q_λ(u))du
           ≤ C δ^(3/4) [1+∑_{j≥1} 2^(−j/4)]
           ≤ C′ δ^(3/4).                             (17)

For every fixed δ, each individual shell integral tends to zero along an escaping sequence by (16), and its bound in (17) is a summable geometric majorant independent of the sequence. Hence

    ∫_0^∞ u^(−1/2)Φ_δ(ξ−Q_λ(u))du →0
                                 as |λ|+|ξ|→∞.      (18)

This is the essential new tightness statement. It is not a pointwise expansion in u/g; it controls simultaneously the small u singular Jacobian, quadratic-root collisions, distant roots moving with the parameters, and the integrable infinite shell tail.

Combining (14),(17), for every fixed bounded-width physical interval in (8),(11) the lower-band action increment is ≤C√g. Combining (14),(18) gives the stronger o(√g) increment if the exact scaled variables escape. The same statements apply after shifting E by any bounded amount, since such a shift changes ξ by only a bounded amount and leaves λ unchanged. The upper-band increment is O(1) as noted.

## 6. Uniform count and exact escape in the comparable regime

For g large, (8),(11) and any fixed threshold enlargements imply that max oscillatory momenta of both scalar bands are ≤Cg, by the lower potential bound v_min. The derivatives (17) of [N27], or direct differentiation here, show each potential has at most two monotone pieces. Apply (7) to the scalar counts at the endpoints of the shifted comparison windows, with K their action increments across energy E±2. By §5 these are uniformly O(√g); the logarithmic error is o(√g). The bounded threshold shifts of §3 give

    C_s(g,Δ;E)≤C√g

in the comparable regime. Explicitly subtract the lower scalar cumulative count bound at E−C_0 from the upper at E+1+C_0. The result is a sum of two scalar action increments of width 1+2C_0 divided by π and two endpoint errors O(1+K+log g). All action increments are uniformly bounded by (17) after a common fixed enlargement.

When |λ|+|ξ|→∞ in the comparable regime, every one of these action increments is o(√g) by (18), including the endpoint error-controlling increments. Hence the same upper bound becomes o(√g). Nonnegativity of the actual count gives exact convergence to zero.

Together with §§2–3, this proves (3) and Theorem 1(a) with full uniform global quantifiers. For an arbitrary escaping sequence, if the normalized counts failed to tend to zero, choose a subsequence with a positive lower bound. The nonnegative-energy, small-detuning, and large-detuning regimes are already o(√g) by [N27], (9), (10), so this subsequence must eventually lie in the comparable regime with negative shifted energy and nonempty window; its own λ,ξ still escape, contradicting §5. This also checks sequences that alternate between regimes. No single subsequence with favorable parameters is assumed to control every other one.

## 7. Global optimization and rigidity of maximizing sequences

For the variational function itself set u=y²/2. Then dy=du/√(2u) and Q_λ(u)=U_λ(y) exactly, so

    π F_λ(ξ,ξ+1)
      = ∫_0^∞ [√(2(ξ+1−Q_λ(u))_+)
                       −√(2(ξ−Q_λ(u))_+)] du/√(2u).

By (17),(18), or bounding this increment by the symmetric δ=1 increment, it is uniformly bounded and tends to zero as |λ|+|ξ|→∞. On a compact parameter set the allowed u's are uniformly bounded by the quadratic growth, so continuity follows by dominated convergence, with the integrable weight u^-1/2 at zero. Positivity of one value follows from (6). Thus C_* in (1) is finite positive and attained on a nonempty compact set K_*.

The imported compact law (5) proves Theorem 1(b). Choose any maximizing pair (λ_*,ξ_*). For each g sufficiently large put Δ=2g²−λ_*g>0, E=−Δ−1/2+ξ_*. Equation (5) gives

    C_s(g,Δ;E)/√g = C_*+O(g^-1/2)

for either parity. This supplies liminf of M_s(g)/√g at least C_*, uniformly even if s varies.

For limsup, suppose a sequence g→∞ and parities has normalized supremum bounded strictly above C_* by a positive number. Choose actual parameters with counts within one of the supremum (the supremum is finite by (3); in fact integer-valued counts attain a maximum on their parameter set once bounded). Their normalized counts are bounded below by a positive number. The global escape estimate (a) forces the scaled variables to be bounded along this sequence: otherwise an unbounded subsequence with norm tending to infinity would have normalized count tending to zero. Pass to a convergent subsequence of scaled variables. The compact law (b) and continuity of F give a limiting count ratio equal to some F_λ(ξ,ξ+1)≤C_*, contradiction. Thus (2) holds exactly.

For part (c), if count ratios tend to C_*>0, the same escape argument bounds the scaled variables. On every subsequence with a convergent further subsequence, its limit belongs to K_* by (b) and continuity. This is equivalent to distance from K_* tending to zero: a bounded sequence at distance≥ε on some subsequence would have a limit outside the closed K_*. Conversely, if the distance tends to zero, compactness of K_* bounds the scaled variables, and their action-function values converge to C_* by continuity (or the same subsequence argument). Then the compact law (b) gives convergence of actual ratios. This proves all claimed rigidity.

The compactness argument identifies the exact leading constant over all detunings and energies, even when a maximizing energy and detuning depend irregularly on g. It does not require a separate maximizer calculation for F, nor any interchange of an uncontrolled parameter limit with the compact local asymptotic.

## 8. References and exact priority scope

[BL26] Murray T. Batchelor and Zi-Min Li, *Spectral rigidity beyond Braak's conjecture in the quantum Rabi model*, arXiv:2611.38075v1 (26 November 2026), https://arxiv.org/html/2611.38075v1 . In §6 Eqs. (80)–(83), they introduced the exact scaled detuning λ, quartic U_λ, universal function F_λ and a quantum asymptotic with uniform O(1) count error for bounded λ and compact reference-energy windows. Eq. (86) gives the explicit positive quartic endpoint constant. Section 6.1 expressly limits the quantum estimate to bounded λ, not a uniform double-scaling overlap. Their §3 separatrix theorem supplies logarithmic crowding in the original nonnegative shifted pole intervals and §4 proves exact tail restoration. We fully credit and import the local quartic counting theorem, not claim it as new.

[N27] *Optimal logarithmic crowding in all nonnegative pole intervals of the quantum Rabi model*, 2 January 2027, immutable repository source https://github.com/blakestone-x/math/blob/27c7e64743ac605fa1e36d941cb9d24697704188/Mathematical-Physics/Braak-BatchelorLi-QuantumRabiModel-OptimalUniformLogarithmicNonnegativePoleIntervalCrowding-AllDetunings-20270102/proof.md . Exact global nonnegative-shift upper bound and detailed uniform scalar estimates and dyadic matrix comparison used here. Its proof uses Batchelor–Li's exact tail and credits He [H26] for the fixed-index nonnegative logarithmic theorem. No all-real square-root global constant is asserted there.

[H26] He, *Uniform logarithmic crowding in fixed shifted Rabi windows*, WRS-P006651 v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006651/v/1/ . The actual theorem gives Θ_n(log(2+g)) for fixed nonnegative integer n, uniformly in Δ, with constants allowed to depend on n or a specified finite collection. It is an exact antecedent to fixed nonnegative windows, not this optimization over arbitrary real shifted energy at the negative quartic regime.

[H26b] He, WRS-P006176 v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006176/v/1/ . The actual pp. 1–3 treat parity-resolved local gaps in the bounded quartic scaling λ_g→λ and a microscopic fixed-index expansion, importing the compact-window law of [BL26, Eqs. (80)–(83)]. These are distinct local statistics or fixed-index questions and have no optimizer over arbitrary real energy and detuning or escape estimate. We credit this exact nearest current record.

The earlier own repository packet *Batchelor–Li Rabi separatrix and quartic local spacings* (26 December 2026), https://github.com/blakestone-x/math/tree/60fe06b002fc13891444a2e309762eec992dc3ba/Mathematical-Physics/Batchelor-Li-Rabi-Separatrix-Quartic-Local-Spacings-20261226 , expressly excludes the uniform fastest-crowding and arbitrary simultaneous-parameter-path question. No premise from that packet is needed in this proof.

Independent cold mathematical reconstructions by the director, prior specialist and discovery specialist each verified the complete proof, including the global all-energy reduction, exact quadratic coordinate, weighted sublevel escape, summable dyadic shells, scalar count error transfer, and compact variational optimizer using the imported local quartic law. At 14:00 UTC the scoped dual normalized title/statement registry gate covered 14,045 WRS and 5,391 AIRR records; the nearest actual WRS-P006176 local parity-gap result and the fixed nonnegative WRS-P006651 are expressly credited above, and no matching global escape or variational maximum result was found. Direct current literature returned Batchelor–Li's exact compact local law. The existing own local-spacing packet is credited and the exact already-published nonnegative companion is pinned. The distinct contribution is the global optimization and parameter tightness. This is a scoped check, not a claim of exhaustive universal priority.