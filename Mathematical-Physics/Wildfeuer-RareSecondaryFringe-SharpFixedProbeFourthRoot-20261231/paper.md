# Sharp fourth-root narrowing of rare local interference peaks for fixed quantum probes

## Abstract

Rare postselected interference probabilities need not attain their global maximum at the feature of interest. For an arbitrary fixed pure phase probe with finite fourth spectral moment, we determine the exact small-height asymptotic of the narrowest local peak over all physically admissible measurement effects. The coefficient is governed by the norm of the quadratic spectral vector after projection away from the constant and linear spectral vectors. The width scales as the fourth root of the local event probability, rather than its square root. We treat all two-sided fractional-width levels, identify the only exceptional spectra, prove asymptotic rigidity, and derive a sharp universal coefficient for all pure or mixed probes with a common bounded generator interval. The results concern local, potentially secondary peaks and arbitrary abstract effects; no improvement of unconditional sensing precision or measurement implementation is claimed.

## 1. Scope, model and conclusions

C. F. Wildfeuer, *Quantum limit on fringe narrowing in interferometry with photon-number-resolving detection*, arXiv:2612.49108v1 (30 December 2026), Section V.C, Eq. (15), distinguishes secondary peaks from global maxima. The paper's Bernstein–Szegő estimate for a secondary peak of height P_1 below the global height P is proportional to sqrt(P_1/P) when that ratio is small. Its Section V.B treats the very different regime of a rare GLOBAL peak with a wide, noncompact spectral distribution. We address absolute local height for a fixed probe, not the global maximum problem. A separate argument would be required to determine the optimal constant solely in terms of the ratio of local to global height.

Let H be a complex Hilbert space, G a selfadjoint generator, and ψ a normalized vector in Dom(G²). For any bounded selfadjoint effect 0 ≤ E ≤ I, define

    ψ_t = exp(−itG)ψ,    p_E(t) = ⟨ψ_t,Eψ_t⟩.

Thus p_E is the probability of one outcome of the two-outcome measurement {E,I−E}. For a fixed fractional height β in (0,1), a local peak at t=0 of height P in (0,1) means p_E(0)=P and p_E(t)≤P in some neighborhood of zero. Let h_+,h_->0 be the distances from zero to the first points on each side where p_E=βP. If one does not exist, define the width to be +∞. Otherwise set W_β(E,P)=h_++h_-. Equivalently this is the length of the connected component of {p_E>βP} containing zero. The usual full width at half maximum (FWHM) has β=1/2. Define W_β(P) as the infimum over effects with a local peak at zero of height P, with the infimum of the empty set taken as +∞. Translation of the peak location can always be absorbed into the effect by unitary conjugation.

Write μ=⟨ψ,Gψ⟩ and H₀=G−μI. Let K=span{ψ,H₀ψ}, Π_K its orthogonal projection, and

    r = (I−Π_K) H₀²ψ,       κ=||r||.

The same κ is obtained by projecting G²ψ away from span{ψ,Gψ}, since G²−H₀² is affine in G. For the centered scalar spectral law under ψ, let m_j=⟨H₀^j⟩ (the fourth moment interpreted as ||H₀²ψ||²). If m₂>0 then

    κ² = m₄−m₂²−m₃²/m₂.                                      (1)

Theorem 1 (fixed pure probe). If κ>0, then for every fixed β in (0,1),

    lim_{P↓0} W_β(P)/P^(1/4) = 2 sqrt[2(1−sqrt(β))/κ].         (2)

A rank-one orthogonal projection achieves the limit with a strict local maximum at exactly the prescribed height P. The theorem applies irrespective of whether G has discrete, continuous or mixed spectrum.

If κ=0 and the spectral law has exactly two distinct values g_1<g_2 of strictly positive weights w,1−w, then for all 0<P≤4w(1−w),

    W_β(P) = 4 arccos(sqrt(β))/(g_2−g_1).                      (3)

If the spectral law is supported at a single point, probabilities are constant in t and all widths are infinite; no genuine peak exists.

Theorem 2 (uniform bounded-spectrum optimum). Fix Δ>0, β in (0,1). Take the infimum over arbitrary Hilbert spaces, pure or mixed normalized states, and selfadjoint generators whose support on the state lies in some interval of length at most Δ, with 0≤E≤I as before. Then the optimal absolute-height width W^{band}_β(P) obeys

    lim_{P↓0} Δ W^{band}_β(P)/P^(1/4) = 8 sqrt(1−sqrt(β)).     (4)

The same limit holds with generators on the fixed three-dimensional spectrum {−Δ/2,0,Δ/2}. An explicit fixed pure probe with weights (1/4,1/2,1/4) attains it. The lower bound is uniform even when the probe, generator, dimension and detector change with P. It does not concern the ratio P/P_main if the main height also vanishes.

## 2. Hilbert-space calculus and a lower bound

Use the centered generator H₀, which changes ψ_t only by an irrelevant scalar phase. We use the physics inner-product convention (conjugate linear in the first variable). Define a=E^(1/2)ψ, b=E^(1/2)(−iH₀ψ), c=E^(1/2)(−H₀²ψ). Then

    ||a|| = sqrt(P),
    Re⟨a,b⟩ = 0,
    ||b||² + Re⟨a,c⟩ ≤ 0.                                     (5)

Indeed, ψ in Dom(G²) implies twice continuous Hilbert-space differentiability of ψ_t by spectral calculus. The first and second derivatives of p_E at the local maximum give (5), using only that 0 is a local maximum, not that it is strict.

In particular,

    ||b||² ≤ sqrt(P) ||H₀²ψ||.                                 (6)

This bound holds for EVERY effect with the given local peak. The vector Taylor formula in Hilbert norm is

    E^(1/2)ψ_t = a+tb+(t²/2)c+R_E(t),
    ||R_E(t)|| ≤ t² ω(|t|),       ω(u)→0 as u↓0.                (7)

For the fixed probe one can take ω(u) = (1/2)sup_{|s|≤u} ||(exp(−isH₀)−I)H₀²ψ|| by the integral remainder formula. Contractivity of E^(1/2) makes it independent of E. No sixth spectral moment is assumed.

Assume κ>0. Then m₂>0. The projection in (1) explicitly yields

    H₀²ψ = m₂ψ + (m₃/m₂) H₀ψ + r.

Applying the contraction E^(1/2), using (6) and ||a||=sqrt(P), gives

    ||c|| ≤ κ + m₂ sqrt(P)
              + |m₃/m₂| ||H₀²ψ||^(1/2) P^(1/4)
           = κ+O(P^(1/4)),                                     (8)

uniformly over all admissible E for the fixed probe. This is also the justification for (1), by orthogonality of ψ and H₀ψ and centered moments.

Project the Taylor expression onto the real direction a/√P. The linear term vanishes by (5). Thus

    sqrt(p_E(t)) ≥ Re⟨a/√P,E^(1/2)ψ_t⟩
                 ≥ sqrt(P) − ||c||t²/2 − t² ω(|t|).            (9)

At any β-level crossing t (on either side), the left equals sqrt(βP). Therefore each finite positive crossing distance h satisfies

    sqrt(P)(1−sqrt(β)) ≤ h²[κ/2+O(P^(1/4))+ω(h)].              (10)

If along any sequence P→0 a crossing distance divided by P^(1/4) becomes unbounded, it cannot violate the desired lower bound; otherwise h→0, the bracket tends to κ/2. This proves a uniform lower liminf

    liminf h/P^(1/4) ≥ sqrt[2(1−sqrt(β))/κ]

for each of the two distances and hence at least twice this constant for their sum. The quantifier over all possible effects is valid because both (8) and (7) are uniform; approximate minimizing choices suffice even if a minimum at some P does not exist.

## 3. A rank-one detector attains the limit

Let η=r/κ. It is a unit vector orthogonal to ψ and H₀ψ, and ⟨η,H₀²ψ⟩=κ>0. For 0<P<1 define

    χ_P = sqrt(P)ψ+sqrt(1−P)η,      E_P=|χ_P⟩⟨χ_P|.

The vector has unit norm, making E_P an allowed orthogonal projection, not an unbounded linear functional or postselection renormalization. The amplitude g_P(t)=⟨χ_P,exp(−itH₀)ψ⟩ satisfies

    g_P(0)=sqrt(P),       g'_P(0)=0,
    g''_P(0)=−sqrt(P)m₂−sqrt(1−P)κ.

In particular p''_{E_P}(0)=2sqrt(P) g''_P(0)<0 for every 0<P<1, so zero is a strict local maximum. Applying the same uniform Taylor remainder and t=P^(1/4)s,

    g_P(P^(1/4)s)/sqrt(P) → 1−κ s²/2,
    p_{E_P}(P^(1/4)s)/P → (1−κ s²/2)²                        (11)

uniformly on each compact s interval. Set d_β=sqrt[2(1−sqrt(β))/κ], the first positive crossing on the limiting decreasing peak from 1 to β. Its derivative there is strictly negative, since β>0 and d_β>0. For every sufficiently small ε>0 the limiting profile lies strictly above β on [0,d_β−ε], strictly below β at d_β+ε, and similarly for the reflected interval. Uniform convergence and the intermediate value theorem locate the first two crossings of the actual profile between (d_β−ε)P^(1/4) and (d_β+ε)P^(1/4) on each side. Therefore (11) proves the matching upper bound of Theorem 1.

This construction depends on the first four spectral moments and the centered quadratic residual; no global shape assumption or slowly varying tail approximation is used.

## 4. Rigidity of asymptotically optimal narrow peaks

The proof also controls the limiting local shape for every asymptotically optimal sequence of effects. Suppose P_j↓0 and admissible E_j satisfy W_β(E_j,P_j)/P_j^(1/4)→2d_β. For each j let a_j,b_j,c_j be as in §2, and write

    u_j=a_j/sqrt(P_j),     v_j=b_j/P_j^(1/4).

Then ||u_j||=1, ||v_j|| is uniformly bounded, and Re⟨u_j,v_j⟩=0. The individual lower bounds imply that both crossing distances divided by P_j^(1/4) tend to d_β. Uniform Taylor expansion and boundedness allow replacement of the scaled endpoints by ±d_β with o(1) error in norm, so

    ||u_j ± d_β v_j + (d_β²/2)c_j||² → β.                      (12)

Take the real scalar product in each expression with u_j; it equals 1+(d_β²/2)Re⟨u_j,c_j⟩. By (8), its lower limit is at least 1−κ d_β²/2=sqrt(β). By (12), the upper limit is at most sqrt(β). We obtain Re⟨u_j,c_j⟩→−κ and, since ||c_j||≤κ+o(1), the norm identity

    ||c_j+κu_j||²=||c_j||²+κ²+2κRe⟨u_j,c_j⟩ →0.

For either sign in (12), its real projection on u_j tends to sqrt(β) while its full norm tends to sqrt(β). Consequently subtracting sqrt(β)u_j from those vectors gives norm tending to zero. Subtract these two conclusions to get v_j→0 in norm.

Inserting these two norm limits in (7) establishes the universal limiting profile

    p_{E_j}(P_j^(1/4)s)/P_j → (1−κ s²/2)²

uniformly on compact s intervals, not merely for the exhibited attaining detector. Also E_j^(1/2)r = −c_j + o(1) by (8)'s underlying decomposition, so ||E_j^(1/2)η||→1. Since 0≤E_j≤I, ||(I−E_j)η||²≤⟨η,(I−E_j)η⟩→0. Hence the effect asymptotically accepts the normalized residual η, while rejecting both ψ and H₀ψ in norm (from (6) and ||E_j^(1/2)ψ||=sqrt(P_j)). These are necessary conditions for optimal narrowing.

## 5. Complete treatment of degenerate spectral laws

If κ=0 and m₂>0, the scalar centered spectral law is supported on the zeros of the polynomial x²−(m₃/m₂)x−m₂ by (1) and the spectral theorem. This is a real monic quadratic and has at most two roots; positive variance implies exactly two atoms both of positive weight. Conversely any two-point law has κ=0 since x² is affine on its support. If m₂=0, the law is a single atom and p_E is constant for all E.

With two spectral values let normalized orthogonal components be ψ_1,ψ_2 and ψ=√w ψ_1+√(1−w)ψ_2. The two-dimensional cyclic orbit gives for every effect

    p_E(t)=A+B cos(Δt)+C sin(Δt),     Δ=g_2−g_1>0,

with A≥sqrt(B²+C²) by global nonnegativity. Stationarity forces C=0. If the peak is nonconstant and at zero, then B>0 and P=A+B≤2A. A crossing p_E(t)=βP yields

    cos(Δt) = 1−(1−β)P/B ≤ 1−2(1−β)=2β−1.

The first positive and negative distances are equal and each at least arccos(2β−1)/Δ=2 arccos(sqrt(β))/Δ (or no crossing exists). This proves the lower bound in (3).

Set χ=√(1−w)ψ_1+√w ψ_2; it is normalized, and its overlap with ψ_t has squared modulus 4w(1−w) cos²(Δt/2) by direct expansion. For 0<P≤4w(1−w) take E=[P/(4w(1−w))]|χ⟩⟨χ|, an allowed effect. The width at fractional level β is exactly (3). A single atom makes p_E(t)=P constant and the β-level is never reached.

## 6. Uniform sharp absolute-height bound under a bandwidth cap

We next prove Theorem 2 directly, not by taking pointwise fixed-probe limits with an unjustified interchange of infima and limits.

Let S be a spectral shift of G by the midpoint of the prescribed interval, restricting to the cyclic support of the probe. Then ||S||≤Δ/2 on this subspace, and by spectral calculus

    ||S²−(Δ²/8)I|| ≤ Δ²/8.                                   (13)

For mixed states let ρ be the positive trace-class density operator and assume its support is contained in a spectral subspace of G on that interval. Work on the Hilbert space of Hilbert–Schmidt operators with ψ=ρ^(1/2) a unit vector, let exp(−itS) act by left multiplication, and E^(1/2) also act by left multiplication. The identity ||E^(1/2)exp(−itS)ρ^(1/2)||_HS²=Tr(E exp(−itS)ρ exp(itS)) supplies exactly the probability. Compress to the relevant spectral interval, which suffices for all orbit vectors; all bounds (13) and the bounded-generator Taylor estimates hold on this orbit. Thus it is enough to give the uniform vector argument.

Define a,b,c as in §2 using S instead of H₀; (5) remains true because the midpoint shift is only a phase. By (13),

    ||c|| = ||E^(1/2) S²ψ||
           ≤ (Δ²/8) sqrt(P) + Δ²/8.                           (14)

The norm of the third derivative of exp(−itS)ψ is at most (Δ/2)³ (the orbit stays in this spectral subspace), and the Taylor remainder in (7) is bounded by (Δ/2)³ |t|³/6 uniformly over every probe and effect, even when all vary with P. At any first crossing distance h, (9) gives

    sqrt(P)(1−sqrt(β)) ≤ (Δ²/16)(1+sqrt(P)) h²
                       + (Δ³/48) h³.                          (15)

For h/P^(1/4) bounded, dividing by sqrt(P) and taking liminf proves h/P^(1/4)≥4 sqrt(1−sqrt(β))/Δ asymptotically; unbounded distances satisfy the lower limit automatically. Adding the two distances proves the lower bound (4), uniformly. Equation (15) is also a finite-P bound on each distance.

For the three-point spectrum {−Δ/2,0,Δ/2}, take weights 1/4,1/2,1/4. The mean is zero, m₂=Δ²/8, m₃=0, m₄=Δ⁴/32, so κ=Δ²/8. In §3's construction η has the same coefficients as ψ on the two endpoint eigenspaces and the opposite coefficient at the center. Explicitly, in an eigenbasis ordered from negative endpoint to center to positive endpoint,

    ψ=(1/2,1/√2,1/2),   η=(1/2,−1/√2,1/2).

At P small the transition amplitude is

    g_P(t) = (sqrt(P)+sqrt(1−P))cos(Δt/2)/2
           + (sqrt(P)−sqrt(1−P))/2.

Its local height at t=0 is P exactly, and its first β crossing satisfies

    cos(Δh/2) = 1−2sqrt(P)(1−sqrt(β))/(sqrt(P)+sqrt(1−P)).

For small P the arccos gives first positive h<π/Δ and the amplitude remains positive between zero and this crossing. This explicitly verifies the coefficient in (4), relying only on arccos(1−x)~sqrt(2x). Its global probability height tends to one as P→0; the arbitrarily narrow local feature is a low secondary peak.

## 7. Spectral examples and interpretation

For a Poisson number distribution of mean N>0, centered moments are m₂=m₃=N and m₄=N+3N². Equation (1) gives κ=√2 N. For a fixed Gaussian spectral distribution of variance s²>0, m₃=0 and m₄=3s⁴, so κ=√2 s². A pure coherent state with number generator has quantum Fisher information F_Q=4N. More generally both examples give F_Q=4m₂ and

    sqrt(F_Q) W_β(P) ~ 4·2^(1/4) sqrt(1−sqrt(β)) P^(1/4).

For β=1/2 the coefficient is approximately 2.574. The Poisson law requires no Gaussian approximation to obtain this fixed-probe result. The narrowing comes from cancellation of the amplitude and its first derivative, while the centered quadratic spectral vector remains accepted. The squared limiting parabola (11) explains why the width scales as a fourth root of probability.

There is no conflict with the source's global-peak logarithmic law, or with its universal positive-height Fisher information bound: the constructed narrow peak is not required to be globally highest. For fixed probe it has height tending to zero and cannot on this basis improve unconditional sensing or estimation. All probabilities considered are raw measurement outcome probabilities, not probabilities divided by a postselection success rate.

## 8. Antecedents and priority scope

Wildfeuer's source directly supplies the distinction between main and secondary peaks, the Bernstein–Szegő approach and Eq. (15). The new claim here is the exact optimal absolute-height local-peak asymptotic for every fixed pure probe with finite fourth spectral moment, its optimal-profile rigidity, full treatment of degenerate laws, and uniform sharp absolute-height bandwidth coefficient. The constructions are abstract quantum effects and do not assert that simple photon counting realizes them.

Classical superoscillatory interpolation, including A. Kempf and P. J. S. G. Ferreira, *Unusual properties of superoscillating particles*, J. Phys. A 37 (2004), 12067–12076; P. J. S. G. Ferreira and A. Kempf, *Superoscillations: Faster Than the Nyquist Rate*, IEEE Trans. Signal Process. 54 (2006), 3732–3740, DOI 10.1109/TSP.2006.877642; and D. G. Lee and P. J. S. G. Ferreira, *Superoscillations of prescribed amplitude and derivative*, addresses small amplitudes and optimal interpolation/derivative constraints. Those principles are antecedents to the construction; this manuscript does not claim novelty of vector projection, minimum-energy interpolation, small-amplitude superoscillation or Chebyshev polynomials as such.

The same repository's Wildfeuer global coherent and squeezed rare-peak results, and full-contrast lossy-fringe/rotated-Dicke/multimode results, are complementary; specifically the prior own global-peak claims concern a different optimization and must be credited. All exact source-ID matches were checked before freeze. The raw WRS register and targeted rolling-90-day and historical searches identified no matching fixed-probe local-peak or sharp absolute-height bandwidth theorem; this is a scoped prior screen, not proof of absence. No claim is made about optimum for a variable peak-to-global-height ratio in this manuscript.
