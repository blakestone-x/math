# Exact bandwidth-constrained width of a local quantum interference peak of prescribed absolute height

## Abstract

For a phase generator whose spectral range is at most Δ, we give the exact smallest width at fractional level β of a local interference probability peak with prescribed raw absolute height P, for every 0<P≤1 and 0<β<1. The answer over all pure or mixed probes and effects is

    W^opt_β(P) = (4/Δ) arccos[1−2sqrt(P)(1−sqrt(β))/(1+sqrt(P))].

It is achieved by a normalized three-component pure probe and rank-one effect, with no limit of spectral dimension or peak height needed. A geometric weighted-chord disk inequality controls arbitrary asymmetric crossings and, in fact, does not even require stationarity in its lower bound. Exact equality forces symmetric crossings and a three-point spectral distribution (two points at P=1); the accepted direction on the cyclic orbit is a rank-one projection. This strengthens the companion's sharp asymptotic bounded-spectrum coefficient to a complete finite-height tradeoff, as distinguished from its fixed-probe moment law and the separate normalized local-to-global height-ratio theorem. No optical implementation or improvement in unconditional metrology is claimed.

## 1. Scope and exact theorem

Let G be a selfadjoint phase generator, ρ a positive trace-class density operator of unit trace with support in a spectral interval of G of length at most Δ>0, and E an effect 0≤E≤I. Define the outcome probability

    p(t)=Tr(E exp(−itG) ρ exp(itG)).

We prescribe a local peak p(0)=P>0, with p(t)≤P on some neighborhood of zero. The peak may be secondary, and its global height is not prescribed. For a fixed fractional level β∈(0,1), define its two distances s,t>0 to first crossings p(−s)=p(t)=βP, taking a distance to be infinite if that crossing does not exist; the width is W=s+t. The proof's lower bound holds for arbitrary −s,t at that level regardless of whether they are first crossings, and only needs the three probabilities, not stationarity or a local maximum condition.

Theorem. For every admissible state/effect and finite crossing distances,

    W ≥ (4/Δ) arccos[1−2sqrt(P)(1−sqrt(β))/(1+sqrt(P))].        (1)

Equality is attained for every P∈(0,1] and β∈(0,1) by a pure state on generator spectrum {−Δ/2,0,Δ/2} and a rank-one orthogonal projection. The state and effect depend on P but not on β; they attain (1) simultaneously at every fractional level. If the actual generator interval is strictly shorter than Δ, the equality model uses the stated full bandwidth; the bound still holds without access to the three values, but attainment is only asserted for the full three-point model or an equally capable spectral support. Equality forces symmetric distances s=t and, on the purified cyclic subspace, the precise spectral law and effect action detailed in §4.

As P↓0 the right-hand side is asymptotic to

    (8/Δ) sqrt(1−sqrt(β)) P^(1/4),                             (2)

exactly the uniform asymptotic coefficient previously proved in our separate fixed-probe/absolute-bandwidth manuscript. At P=1, formula (1) reduces to the full-contrast width (4/Δ) arccos sqrt(β), and for β=1/2 gives π/Δ, agreeing with Wildfeuer's Theorem 1. The new result is the full finite-height formula and equality classification for the absolute local probability, not a new full-contrast bound.

The source is C. F. Wildfeuer, *Quantum limit on fringe narrowing in interferometry with photon-number-resolving detection*, arXiv:2612.49108v1 (30 December 2026), in particular Section III Corollary 1 (height-dependent Fisher bound), Section V.A Theorem 1 (global maximum bandlimit) and Section V.C Eq. (15) (secondary peaks). The present theorem instead uses the generator bandwidth and a specified absolute local probability, with no Fisher-information hypothesis.

## 2. A weighted chord disk inequality

We first give the elementary geometric inequality needed for the asymmetric endpoint comparison.

Lemma. For u∈[−π,π] and v∈[−1,1], put

    K(u,v)=exp(ivu)(cos u−iv sin u).

Then K(u,v) lies in the closed disk in the complex plane of diameter [cos u,1], namely

    |K(u,v)−(1+cos u)/2| ≤ (1−cos u)/2.                      (3)

For 0<|u|<π and 0<|v|<1, this disk inequality is strict. For u=0 the disk consists of the single point 1, and for u=±π it is the unit disk. For v=0 equality holds with K=cos u; for v=±1 equality holds with K=1.

Proof. By complex conjugation and symmetry in v it suffices to take 0<u<π and 0≤v≤1; the endpoints are checked directly below. Put C=cos u and S=sin u. The square of the modulus is |K|²=C²+v²S², and Re K=C cos(uv)+vS sin(uv). Expanding the disk inequality gives

    |K|²−(1+C)Re K+C ≤ 0.

Since 1+C>0 and S²=(1+C)(1−C), this is equivalent to

    C cos(uv)+vS sin(uv) ≥ C+v²(1−C).                        (4)

To prove (4), view the left as a function f(z) of z=v² on [0,1], and set x=u sqrt(z). Equivalently f(z)=C cos x+(S/u)x sin x. For x>0 differentiation with respect to x² twice gives

    d²/d(x²)²[ C cos x+(S/u)x sin x ]
      = [(C−S/u)(sin x−x cos x)−(S/u)x² sin x]/(4x³).

The derivatives in z have the extra positive factor u⁴, so the sign is unchanged. For 0<x≤u<π we have S/u>0, sin x>0, sin x−x cos x>0 because its derivative is x sin x and it vanishes at zero, and C−S/u<0 because sin u−u cos u>0. Hence the second derivative is strictly negative in the interior. The function extends smoothly at z=0 by the even power series of cos x and x sin x. It is strictly concave, so it lies above its chord connecting z=0 and z=1, with strict inequality for 0<z<1. The endpoint values are f(0)=C and f(1)=C²+S²=1. This proves (4) and the stated strictness of (3). For u=0, K=1; for u=π or −π, |K|=1 and the disk in (3) is the unit disk (equality). For v=0 and v=±1 the asserted boundary values follow by substitution.

For later use, these disks are nested as |u| increases from 0 to π: if C₁≥C₂ the disk with diameter [C₁,1] lies in the disk with diameter [C₂,1]. Indeed their centers differ by (C₁−C₂)/2, exactly the difference between the larger and smaller radii; the triangle inequality proves inclusion. If 0<|u|<θ≤π and K lies on the boundary of the disk for θ, then K=1 is the only possible common boundary point of these nested disks, since they are internally tangent at 1. This follows from equality in the same triangle inequality. If v=0 and |u|>0 then K=cos u<1; if additionally |u|<θ, K is strictly inside the larger disk.

## 3. Exact lower bound and explicit attaining state

We may subtract the interval midpoint from the generator and restrict to its spectral subspace, so its norm there is ≤Δ/2; this common phase shift has no probability effect. Denote the shifted generator by S.

For mixed ρ, use the Hilbert–Schmidt Hilbert space on this spectral subspace, with ψ=ρ^(1/2) a unit vector, left multiplication by S as generator, and left multiplication by the compressed E as effect. Since

    ||E^(1/2) exp(−itS)ρ^(1/2)||_HS² = p(t),

the problem is identical to the vector problem on this Hilbert space. Left multiplication by S is bounded selfadjoint with norm ≤Δ/2; the left effect is a positive contraction. Thus we carry out the argument for one normalized vector ψ and an effect E on an arbitrary Hilbert space, writing p(t)=||E^(1/2) exp(−itS)ψ||². All vectors below are in that Hilbert space; in the mixed case they refer to the Hilbert–Schmidt representation.

Set a=sqrt(P)>0 and A₀=E^(1/2)ψ, so ||A₀||=a. Define the unit vector z=A₀/a and the possibly shorter vector b=E^(1/2)z=Eψ/a, so ||b||≤1. We have ⟨b,ψ⟩=a, a real positive number. Use the physics convention of conjugate linearity in the first argument. At a crossing h,

    |⟨b,exp(−ihS)ψ⟩|=|⟨z,E^(1/2)exp(−ihS)ψ⟩|
                         ≤ ||E^(1/2)exp(−ihS)ψ|| = sqrt(β)a.

Given negative and positive crossings at −s and t, with s,t>0, put W=s+t, v=(s−t)/W∈(−1,1), θ=ΔW/4 and define the operator

    K=(s/W)exp(−itS)+(t/W)exp(isS).

Weights are nonnegative and sum to one, so the preceding bound implies

    Re⟨b,Kψ⟩ ≤ sqrt(β)a.                                    (5)

If θ≥π the desired lower bound already holds, since the arccos in (1) lies in (0,π/2) for β>0. Otherwise for each spectral value g of S set u=gW/2. Then |u|≤θ<π. Since s=(1+v)W/2 and t=(1−v)W/2, the scalar value of K is exactly

    (s/W)exp(−itg)+(t/W)exp(isg)
       = exp(ivu)(cos u−iv sin u) = K(u,v).

The lemma and disk nesting show that every scalar value belongs to the disk of diameter [cos θ,1]. By normal functional calculus this gives the operator norm bound

    ||K−C₀ I|| ≤ D₀,
       C₀=(1+cos θ)/2,       D₀=(1−cos θ)/2.

Using ⟨b,ψ⟩=a, ||b||≤1, ||ψ||=1,

    Re⟨b,Kψ⟩ ≥ C₀ a−D₀.

Combining with (5) and rearranging,

    (1+cos θ)a−(1−cos θ) ≤ 2sqrt(β)a,
    cos θ ≤ 1−2a(1−sqrt(β))/(1+a).

Since 0≤θ<π and cos is decreasing, this proves (1) for both symmetric and asymmetric crossings and without any derivative hypotheses. If either crossing fails to exist the bound is automatic; if the interval length actual is less than Δ we may still use this upper cap.

For exact attainment let σ=Δ/2 and take S diagonal with eigenvalues {−σ,0,σ}. In that order choose real normalized state vectors

    ψ = [sqrt((1+a)/4), sqrt((1−a)/2), sqrt((1+a)/4)],
    χ = [sqrt((1+a)/4), −sqrt((1−a)/2), sqrt((1+a)/4)].

Their overlap is a. The allowed effect E=|χ⟩⟨χ| gives the real amplitude and probability

    F(h) = ⟨χ,exp(−ihS)ψ⟩
         = (1+a)cos(σh)/2 − (1−a)/2,
    p(h)=F(h)².

At zero F=a, p=P. For small positive h, F strictly decreases from a and stays positive, so zero is a strict local maximum of p. The first fractional crossing on the positive side satisfies F=√β a and is

    h = (1/σ) arccos[1−2a(1−sqrt(β))/(1+a)].

The negative crossing is the reflection; both occur before the first zero of F. Therefore W=2h equals (1) exactly for every β, with the same ψ,E for each prescribed P. The maximal probability is one, attained at σh=π where F=−1. The narrow local peak may thus be a secondary peak, and the global event height is not independently constrained. At a=1 the central coefficient is zero, yielding the usual balanced two-point full-contrast probe.

For (2), let a↓0 and use arccos(1−x)~sqrt(2x). This gives arccos[1−2a(1−sqrt(β))/(1+a)]~2sqrt[a(1−sqrt(β))], which proves the fourth-root limit.

## 4. Rigidity of exact equality

We prove precise equality conditions whenever a quantum model and two fractional crossings attain the width (1). Set a=√P, and retain S,ψ,E,b,v,θ from §3 (using the Hilbert–Schmidt representation for a mixed state). Then

    0<θ=arccos[1−2a(1−sqrt(β))/(1+a)]<π/2,

since β∈(0,1), a>0 and 2a/(1+a)≤1. We have D₀>0. Equality of the final bound forces equality of both endpoint estimates and of the Cauchy–Schwarz/operator norm estimates leading from (5) to C₀ a−D₀. In particular

    ||b||=1,      (K−C₀ I)ψ = −D₀ b.                        (6)

Indeed the real part of the inner product between b and (K−C₀ I)ψ must be exactly −D₀, while their norms are ≤1 and ≤D₀; equality in Cauchy–Schwarz forces proportionality with the negative real phase.

The spectral norm saturation in (6) implies that the scalar boundary equality |K(u,v)−C₀|=D₀ holds almost everywhere with respect to the spectral measure of ψ for S. If 0<|v|<1, Lemma 1 is strict for every 0<|u|≤θ<π, so those positive spectral distances all lie strictly inside the disk for θ. Thus the scalar law would be supported only where u=0, i.e. Sψ=0; the orbit would be constant and no fractional crossings possible. Since s,t>0, |v|<1 always, and it follows that v=0, hence s=t.

For v=0, K=cos(sS), with scalar cos u ranging over [cos θ,1]. Its distance to C₀ equals D₀ only at the two endpoints; within |u|≤θ<π these are exactly u=0 and u=±θ. Hence the spectral law for S is supported at g=0 and g=±σ. Write ψ=ψ_-+ψ_0+ψ_+ for its orthogonal spectral components at these values. By (6),

    b=ψ_-−ψ_0+ψ_+.

The real overlap ⟨b,ψ⟩=a and normalization give the center weight ||ψ_0||²=(1−a)/2 and combined endpoint weight ||ψ_-||²+||ψ_+||²=(1+a)/2.

Moreover both inequalities in (5) must be equalities individually because both weights are positive. The complex endpoint amplitudes ⟨b,exp(−isS)ψ⟩ and ⟨b,exp(isS)ψ⟩ each have real part sqrt(β)a and modulus at most sqrt(β)a; hence they are equal to that positive real number. In the spectral decomposition, the imaginary part at s equals (||ψ_-||²−||ψ_+||²) sin θ, which vanishes with sin θ>0. We obtain the exact weights

    ||ψ_-||²=||ψ_+||²=(1+a)/4,    ||ψ_0||²=(1−a)/2.

Finally, b=Eψ/a and ||b||=1 imply ⟨ψ,E²ψ⟩=a²=⟨ψ,Eψ⟩. As E−E² is positive, (E−E²)ψ=0 (take its square root), and so E b=b. The spectral calculus for E gives E^(1/2)b=b, and E^(1/2)ψ=a b since Eψ=a b and E acts on ψ with spectral support only at its values zero or one. The two endpoint Cauchy–Schwarz equalities give

    E^(1/2) exp(−isS)ψ = sqrt(β)a b,
    E^(1/2) exp(isS)ψ = sqrt(β)a b.

To justify equality in their vector form, note that the unit vector z=E^(1/2)ψ/a is now b, its inner product with each endpoint vector equals the full norm sqrt(β)a, and the Cauchy–Schwarz equality condition applies.

If a<1 all three spectral components of ψ are nonzero. The vectors ψ, exp(isS)ψ and exp(−isS)ψ span their three-dimensional cyclic subspace: their coefficient matrix is a Vandermonde up to a column factor, with distinct phase values exp(−iθ),1,exp(iθ). If a=1 the center component is zero and ψ together with either endpoint phase vector span the two-dimensional cyclic subspace. Thus E^(1/2) carries the whole cyclic subspace into span{b}. Since b is a unit vector in that subspace and E^(1/2)b=b, selfadjointness gives on it

    E^(1/2)f = b⟨b,f⟩.

The effect E itself therefore equals the rank-one projection onto b when restricted to that orbit subspace. This completes the equality classification. It does not assert E globally equals a rank-one operator on unused degrees of freedom, and for mixed ρ the statement is made on the Hilbert–Schmidt cyclic subspace.

## 5. Antecedents and scope of priority

The direct source is Wildfeuer arXiv:2612.49108v1, Section V.C distinction between secondary and main fringes, Section V.A global bandwidth and Section III Fisher-information height bound. Our earlier fixed-probe companion proves the exact fixed pure probe small-height law with a spectral quadratic residual, asymptotic rigidity, and uniform absolute-height bandwidth asymptote (2). The separate ratio companion proves a different exact bound when the local/global probability ratio, not absolute height, is prescribed; the two optimizations must not be conflated. The present theorem is the finite-absolute-height refinement including exact equality.

The raw WRS 14,045-entry register contains no source-ID match, direct own source-ID search identified global rare and full-contrast lossy fringe work, but no finite absolute-height local bound. Targeted rolling 90-day and historical exact searches identified no matching theorem in this model. Classical bandwidth or Fisher speed limits and superoscillatory interpolation are antecedents, not claimed novel. In particular the elementary disk comparison is proved explicitly and its historical priority as a scalar inequality is not independently asserted.

All optimality statements concern abstract allowed quantum effects, not a fixed input state, ordinary photon counting, unconditional estimation precision or optical engineering. For P<1, the exhibited local peak is not the highest peak of the outcome, whose global height is one. This does not contradict the source's higher restrictions on main/global peaks or its rare-global-width analysis.
