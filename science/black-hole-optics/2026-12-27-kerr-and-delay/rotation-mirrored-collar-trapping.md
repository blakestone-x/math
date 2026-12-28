# Dynamical obstruction in the finite-mass mirrored Kerr collar

Candidate analytical theorem, 27 Dec 2026. For independent specialist review; not formally verified or a claim of priority. This is independent of the spherical plateau instability from checkpoint 95: it detects genuine rotating near-horizon collar dynamics at every fixed strictly subextremal spin.

## Statement

Work in units M=1 (restore lengths and times by M). Fix |a|<1, r_h=1+sqrt(1-a²), r_-=1-sqrt(1-a²), s(r)=1-r_h/r. Use the exact Kerr coefficient collar of checkpoint 96, **rotating-bounded-fill.md** (finite proper mass/volume regular initial fill-in). In the unsaturated *mirrored* portion of that construction, -κ/3<s<-s0, s0=δ/(r_h+δ), the initial data are exactly

    F=-s, h=B² dr²/F + γ,
    K_{rφ}=L/sqrt(F), K_{θφ}=sqrt(F) N,
    all other covariant K components zero,

where the fixed analytically continued factored Kerr coefficients B,γ,L,N are smooth and axis regular; B²=Σ/[r(r-r_-)], Σ=r²+a² cos²θ, Δ=(r-r_h)(r-r_-), A=(r²+a²)²-a² Δ sin²θ, γ_θθ=Σ, γ_φφ=A sin²θ/Σ. In the same collar, f is the centered fixed smooth radial physical-velocity bump realizing the Hamiltonian density e and j=0, as in sections 1–3 of checkpoint 96. Only a fixed open subset of this collar near r_h, ending at s=-s0, is needed; elsewhere the data may differ arbitrarily subject to smooth complete initial Einstein–Vlasov (EV) constraints. In particular the shape of the rounded neck, inner cap, momentum data away from the collar and exterior are immaterial. Use smooth nonnegative compactly momentum-supported massive Vlasov matter, with unit rest mass.

**Theorem.** For every fixed strictly subextremal spin and fixed collar width κ>0 small enough for these smooth Kerr coefficients, centered bump, there exist d>0, β∈(0,1), δ_*>0, all independent of δ, so that every smooth noncompact Cauchy completion containing this exact centered mirrored collar for 0<δ<δ_* has a smooth strictly future-trapped S² in its maximal globally hyperbolic development. The sphere is in the future domain of dependence of the mirrored portion alone, i.e. it forms before the rounded neck or inner cap can influence it. The proper time along initial timelike normals to it is βd B_h(θ) (in the construction below), positive and uniformly bounded independently of δ. Its future null geodesic incompleteness follows from Penrose's theorem. No assumption of cosmic censorship, stationarity, actual regular future null infinity or spherical symmetry is used. No implication of a global event horizon is asserted without further causal hypotheses.

Consequently the bounded-proper-mass base fill-in of checkpoint 96 is not future complete, even if the old static spherical plateau has been entirely removed or given arbitrary outward-moving matter. This obstruction also applies to the partial modification of Section 7 (cap correction only) when the mirrored near-neck collar itself is left centered; it does **not** apply to the section 6 ultra-outgoing boost throughout that collar, nor the entirely outgoing small-spin version. The latter can have divergent physical K and no smooth limiting mirrored development. The theorem shows a local necessity to change the near-neck momentum/geometry, not merely the cap.

## 1. Smooth mirror continuation to its own marginal surface

Choose x<0 as the dimensionless radial coordinate satisfying dr/dx=sqrt(-s(r)), with x=0 at r_h. Existence of an even smooth extension r_*(x) with

    r_*(0)=r_h, r_*'(0)=0,
    r_*''(0)=-s'(r_h)/2=-1/(2r_h),
    r_*(x)=r_h-x²/(4r_h)+O(x⁴)

follows by setting y=sqrt(r_h-r) for x<0. Then dx/dy=-2 sqrt(r_h-y²), hence x=-2 int_0^y sqrt(r_h-z²) dz. Invert smoothly through x=0; y(x) odd, r=r_h-y² even. The reflected solution has r_*'(x)<0 for x>0. For x<0 radial coordinate change gives exactly

    h=B(r_*,θ)² dx² + γ(r_*,θ),
    K_{xφ}=L(r_*,θ), K_{θφ}=r_*'(x) N(r_*,θ).

All expressions extend smoothly through x=0, because r_h>r_- and coefficients are analytically extended to a fixed collar about r_h. Define outward spatial unit normal ν=B^-1 ∂x. The tangent trace of K is zero. If ℓ±=n±ν with n future unit normal, and the K sign convention is θ+=H+tr_S K (opposite convention changes only signs of K), then on the initial slice

    H=r_*' H0, H0=A_r/(2BA)>0,
    θ±=±r_*' H0,
    D(θ):=(s'(r_h)/2) H0(r_h,θ)>0,
    ∂x θ+(0,θ)=-D(θ),  ∂x θ-(0,θ)=+D(θ).           (1)

The spatial deformation velocity at x=0 is B_hν. Both future expansions vanish at x=0; indeed both null second fundamental forms vanish there, not just their traces. The spatial sphere second fundamental form has factor r_*'; tangential K vanishes as well, since K_{θφ}=r_*'N and all other tangential components zero. K_{xφ} may be nonzero at x=0 but is not a tangential-tangential component.

Hamiltonian and momentum constraint identities from checkpoint 96, sec.1:

    16π e = E0+F E1+F_r E2,
    E2=-H0/B, E0=R_γ-2Δ_γ B/B-2γ^{φφ}L²/B²,
    E0+s E1+s' E2=0,
    j=0 identically for the exact Kerr coefficients independently of F.

The third identity is the original Kerr vacuum Hamiltonian, analytically continued. All E_i are smooth fixed coefficients at r_h; E0(r_h)=s'(r_h) H0(r_h)/B_h>0, E2<0 there. For F=-s and x→0 from below, F_r=-s', so the density on the limiting marginal surface is

    e_h=s'(r_h) H0(r_h)/(8π B_h),      8π B_h e_h=2D.  (2)

These identities preserve j=0 across the smooth continuation. With the fixed radial velocity-space bump ψ(v) nonnegative, smooth, compact on |v|<1/4 and normalized to integral 1, the realization is f=e ψ(v)(1-|v|²)³ in physical massive momentum p=v/sqrt(1-|v|²). The transformed measure p^0 d³p=(1-|v|²)^(-3)d³v yields, on all of the mirrored region,

    p_rad=T(ν,ν)=λ e,  λ=∫ v_rad² ψ(v)d³v>0,
    T(n,ν)=0.

λ is independent of position by isotropy; it is strictly positive because a nonzero smooth nonnegative function cannot be supported in the plane v_rad=0. δ-independent, finite, possibly small. The argument needs λ>0, not large pressure. A distributional zero radial-pressure limit is not covered.

## 2. Exact compact EV extension for local evolution

It is important not to rely on a uniform local existence time of the entire δ-dependent manifold, which has rapidly growing neck derivatives. Construct instead one fixed smooth exact constrained EV extension on a compact manifold C=S¹_x×S² containing the mirror neighborhood x≈0. This extension is independent of δ.

Choose η>0 very small. Let r''(x)=r_*''(x) χ(x/η)+b ξ(x/η) be smooth even, χ=1 for |x|≤η, vanishing |x|≥2η, nonnegative, with 0≤χ≤1. ξ is even nonnegative, supported 3≤|x/η|≤N with a long plateau, bounded by 1, and strictly positive on part of this interval. First choose N sufficiently large (fixed) and then η sufficiently small. Choose b>0 to make the integral of r'' over x≥0 zero. Since near zero r_*''≈-s'(r_h)/2, taking N large ensures b≤s'(r_h)/8. Integrate with r(0)=r_h and r'(0)=0. Then r is even, coincides with r_* for |x|≤η, has r'≤0 on x≥0, and is constant for |x|≥Nη (r' becomes 0 exactly by the chosen integral). Make it periodic on a circle of circumference >2Nη. Uniformly |r-r_h|=O_N(η²), |r'|=O_N(η), r''≤s'(r_h)/8.

Use the same formulas h=B(r,θ)² dx²+γ(r,θ), K_{xφ}=L(r,θ), K_{θφ}=r'(x)N(r,θ) everywhere on this circle. They are smooth regular tensors including the polar axes; r_h-r_->0. On portions r'≠0 the coordinate change from x to r gives F=(r')², F_r=2r''; where r'<0 it reverses both original K components, leaving the quadratic Hamiltonian unchanged and the zero momentum constraint unchanged. Thus the constraints for the x-data are

    16π e=E0+(r')² E1+2 r'' E2,   j=0.                 (3)

These algebraic finite-jet identities extend to r'=0 by continuity (vary the pointwise jet r' to nonzero while keeping r,r'' fixed; no division by r' occurs in the smooth x-coordinate metric or extrinsic curvature). Choose η small so that on the range of r, E0/(-E2)≥3s'(r_h)/4 and E2<0, uniform in angles. Then E0+2r''E2≥(s'(r_h)/2)(-E2)>0. The term (r')²E1 is uniformly O(η²); choose η further small to preserve strictly positive e. Generate f with the same centered smooth radial ψ. Formula (3) ensures all constraints exactly, without solving a gluing PDE. This yields a compact exact EV solution locally in time by smooth local Cauchy existence; the extension need not be asymptotically flat or globally nonsingular and is not the spacetime for Penrose's theorem.

Use its smooth Gaussian normal coordinates (τ,x,θ,φ) for a short common neighborhood of initial compact slice τ=0; set t=τ/B_h(θ) using angular labels constant on the initial normal geodesics. This yields smooth t-slices spacelike for sufficiently small |t| and deformation velocity ∂t=B_h n on the initial slice. At t=x=0, ∂x=B_hν and the normal (t,x) part of the metric is B_h²(-dt²+dx²), with no cross terms to S² (the initial shift vanishes). Any causal vector consequently satisfies |dx/dt|≤1 there. By compactness of S², continuity of the metric and strict positivity of lapse, for each ε>0 a uniform neighborhood |t|,|x|<ε_0 exists on which |dx/dt|≤1+ε for all causal directions, including nonradial ones. One elementary justification is to write the ADM inverse lapse and shift for t-levels: the bound is |shift^x|+lapse sqrt(h^{xx})→1 uniformly. Smooth expansions θ±(t,x,ω) are defined on S_{t,x} using future timelike normal to t-level and increasing-x unit spatial normal within it.

## 3. Null focusing at the limiting marginal sphere: the key strict inequality

At S_{0,0}, the time and space deformation directions B_h n and B_hν add/subtract to B_h ℓ±. First variations of expansions are linear in the instantaneous normal deformation field. With both expansions and shears zero at S_{0,0}, a variable angular lapse B_h in the null deformation contributes no extra derivatives: deform along the future null geodesic congruence starting orthogonally to S, with affine parameter λ_aff=t B_h(ω); the cut's expansion with respect to the generator is the congruence expansion at that parameter. Rescaling the normal to the t-slice convention can affect the derivative only by a term proportional to the initial expansion, which is zero. Thus Raychaudhuri and Einstein's equations give pointwise

    (∂t+∂x) θ+ = -8π B_h T(ℓ+,ℓ+)
    (∂t-∂x) θ- = -8π B_h T(ℓ-,ℓ-).

All evaluations here are at t=x=0. This does not require any Killing field in the evolved matter spacetime. Using (1), (2) and T(ℓ±,ℓ±)=e_h+p_rad gives the exact quantitative identity

    ∂t θ±(0,0,ω) = D-8π B_h e_h(1+λ)
                     = -D(1+2λ).                    (4)

The reflected Kerr spatial slope has magnitude D. Even a cold centered source contributes exactly enough density to give time-slope magnitude D; the strict positive radial pressure makes time-slope magnitude *larger* than the spatial one. This strict inequality makes it possible to trap before any causal signal from the rounded neck. A zero-pressure argument based merely on density would have no strict causal margin.

Choose constant β in (1/(1+2λ),1) and ε>0 small enough that (1+ε)β<1. By smoothness of the fixed compact development, uniformly in ω and small d>0,

    θ+(βd,-d,ω) =  dD[1-β(1+2λ)]+o(d),
    θ-(βd,-d,ω) = -dD[1+β(1+2λ)]+o(d).

Since min D>0 and the bracket in the first line is strictly negative, both expansions negative everywhere for fixed sufficiently small d. Choose d also so the entire causal past cone estimate from (βd,-d) stays inside the |t|,|x| neighborhood of sec.2 and the x-slab is within |x|<η: for 0≤t≤βd,

    x ∈ [-d-(1+ε)βd, -d+(1+ε)βd] ⊂ (-η,-c d],
    c=1-(1+ε)β>0.

The upper bound is strictly negative. The rounded neck in actual data begins at x=x_δ<0 defined by s(r_*(x_δ))=-s0. As δ→0, x_δ→0 (indeed |x_δ|~2sqrt(r_h δ)). For fixed d choose δ_* so |x_δ|<c d for all 0<δ<δ_*, and choose η within the unsaturated band -κ/3<s<0. Hence every backward causal curve from S_{βd,-d} reaches the initial slice entirely within the genuine mirrored collar -κ/3<s<-s0. The speed bound prevents exit through either radial edge of the neighborhood, and angular directions are compact. The exact compact EV development is therefore isometric by geometric Cauchy uniqueness within this domain of dependence to the corresponding region in each actual full Cauchy development, regardless of possibly severe neck or cap gradients. Its strictly future-trapped S² occurs in the true rotating evolution.

Massive EV gives null convergence R(ℓ,ℓ)=8π∫f(p·ℓ)²dμ≥0. The actual MGH development has noncompact Cauchy slice, so standard Penrose trapped-surface theorem implies future null-geodesic incompleteness. The compact auxiliary spacetime is used only locally, and no Penrose theorem is invoked on that compact Cauchy manifold.

## 4. Extensions, limits, and falsification routes

**Conditional generalization.** Suppose the centered exact mirrored collar is replaced by data admitting a fixed smooth local EV extension across x=0, with the same h, tangential K components, and K_{xφ}, but with a bounded smooth rank-one normal addition K(ν,ν)=k(x,ω); f smooth nonnegative and realizes the constraints, and the extension on an open strip of each δ family is independent of δ. No assumption of centered velocities, axial symmetry of f, or anisotropic pressure is necessary. The Hamiltonian is unchanged because tangential trace K=0 (rank-one square cancels trace square). Momentum constraint shows j(ν)=0 at x=0: for normal tensor k ν⊗ν, contraction of div(K-trKh) with ν equals k H (up to sign), and H=0 there; original source vanishes. Formula direct: div(kν⊗ν)·ν=ν(k)+k divν, while ∇k·ν=ν(k), giving kH. Hence T(n,ν)=0 there, e_h is unchanged, and p_rad>0 pointwise because smooth nonnegative f at that point has e_h>0 and cannot be supported in a codimension-one momentum plane. By compactness min(p_rad/e_h)>0. Both formulas (1) and χ±=0 persist. Replacing fixed λ by λ(ω)=p_rad/e_h in (4) and choosing β>max_ω 1/(1+2λ(ω)) gives identical trapping. This conditional statement presumes the fixed smooth constrained local extension and positive pressure margin; we do not construct it for arbitrary k. In particular it shows why bounded regular rank-one corrections *that extend smoothly through the mirrored horizon* cannot fix this collar even by modifying the velocity bump. A δ-dependent non-smooth limit, p_rad→0, or singular rank-one addition k∼F^-1/2 lies outside this proof. 

More generally the outgoing first-order trapping margin is 8π B_h[T(ℓ+,ℓ+)-e_h]>0, i.e. p_rad>2j_rad if j_rad=-T(n,ν). This gives a strict outer-trapped derivative only; to infer future null incompleteness from it requires the compact-interior one-sided Penrose theorem and the corresponding global separation hypotheses (see previous checkpoint 96). We use the stronger two-expansion version above.

**What this does not show.** Even fixed subextremal spin, bounded proper mass/volume, and an exact exterior finite gate are compatible with the *initial data* construction of checkpoint 96. This theorem shows dynamical failure of the particular centered reflected collar from a different local mechanism independent of the cap configuration. It does not prove all rotating exact Kerr-ended one-ended EV data collapse, nor does it identify a new observational estimator of horizons. It does not exclude the high-boost outgoing kinetic variant: there k blows up and T(ℓ+,ℓ+) can be much smaller than e; the strict inequality can fail. The spherical outgoing Q proof is unaffected. No uniformity as a→extremal: B coefficients may degenerate and D margin depends on spin.

**Dead-end retained.** Simply using the smooth finite proper mass to apply ordinary small-data EV stability is invalid. The neck transition derivatives can diverge, and a global positive compactness margin disappears. Nor is it enough to focus a null ray launched from just inside the rounded neck: evolution derivatives there may fail uniform control on the time scale of the shrinking neck. The fixed compact mirrored extension and strict pressure-induced cone margin bypass both issues. A proof based solely on e (zero radial pressure) reaches β≥1, where causal isolation fails; no conclusion in that limit.

## 5. Relation to literature / verification status

Known geometric theory used here: Raychaudhuri's equation and the null variation of a marginal expansion; see Andersson, Mars and Simon, *Local existence of dynamical and trapping horizons*, Phys. Rev. Lett. 95, 111102 (2005), https://arxiv.org/abs/gr-qc/0506013 ; Mars, *Stability of MOTS*, https://utf.mff.cuni.cz/ae100prg/pdf_proceedings/Mars.pdf, especially pp.6–8 (variation along null direction). Standard smooth EV Cauchy existence/uniqueness: Ringström, *On the Topology and Future Stability of the Universe*, Oxford (2013), ch.19, https://doi.org/10.1093/acprof:oso/9780199680290.003.0019 ; Andréasson, *The Einstein-Vlasov System/Kinetic Theory*, Living Rev. Relativity 14, 4 (2011), https://link.springer.com/article/10.12942/lrr-2011-4 . Standard Penrose theorem, using actual noncompact Cauchy slice. Related stationary quasiblack-hole regularity restrictions in Lemos–Zaslavskii, https://arxiv.org/abs/0707.1094, have different hypotheses. Earlier checkpoint95's cylindrical static slab argument was spherical, not near rotating mirror. No exhaustive priority search or novelty claim. The identity and local argument above require independent verification of the imported factored-Kerr constraints; checkpoint95 and 96 gave such derivations and tests. This proof provides a reproducible symbolic/finite numerical check of the local coefficients and cone margin separately, not formal verification of PDE existence or the trapped-surface theorem. No actual numerical evolution, astronomical significance or discovery claim.
