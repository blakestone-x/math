# Exact bistable threshold coefficient for the cubic in every dimension

Independent internal mathematical audits passed; external priority provisional. Separate mechanism from ignition companion, same ADF program. Pure PDE, not physical combustion or biological protocol.

## Source and prior

Alfaro–Ducrot–Faye SIADS19 (2020) DOI10.1137/19M1292187, latest arXiv1910.04016v1 https://arxiv.org/pdf/1910.04016, author final https://www.math.univ-toulouse.fr/~gfaye/articles/ADF-threhold_final.pdf. Source Assump1.1, Eq1.6 initial ball, Prop1.2, Thm1.3 gives lower 1/sqrt(r+) and upper 2/sqrt(r−). Source cubic Eq1.8 f(u)=r u(u−θ)(1−u), θ<1/2; Cor1.5, §5.1 Table2/Figure2 show finite-range numerical fitted scaled slopes sqrt[θ(1−θ)] s_m in roughly 1.53–1.69, suggest nonlinear θ dependence, explicitly give no elaborated guess. We establish exact asymptotic scaled coefficient 2 independent of θ; finite ε numerical fits are not mathematical counterexamples and authors did not conjecture a precise different limit. Opposite missing bound from ignition: for bistable prior upper sharp, whereas ignition prior lower sharp.

Classical translating compact eigenfunction subsolution and KPP speed 2sqrt(a) are prior, e.g. Aronson–Weinberger Adv Math30 (1978)33–76 DOI10.1016/0001-8708(78)90130-5, direct https://memoriam.cse.umn.edu/hfw/Math/AandW78.pdf §§4–5. Distinct argument uses a tiny translating positive bump of reflected negative phase, subtracting growing initially negative plateau offset at controlled rate, optimizing speed-growth competition. Construction directly below, no uniform halfspace spreading theorem required.

Current source, primary author Matthieu Alfaro publications https://alfaro.perso.math.cnrs.fr/ and direct author/followup/conventional exact searches located original and distinct nonlocal competition, Alfaro–Ducrot–Kang2023 nonlocal diffusion, Faye–Zhao2026 fractional diffusion. No indexed matching local cubic exact threshold proof found. Same source ID live repo zero at program start; ignition candidate separately submitted within swarm. Prior indexed specialist WRS/LTS/certXiv/AIProofWatch/Hexagon/aiXiv exact-ID and descriptive searches as in ignition note no match; full specialty catalog search not established. Priority provisional.

## 1. Statement

Fix d≥1, θ∈(0,1). Let f be locally Lipschitz, zero outside [0,1], f(θ)=0, f<0 on (0,θ), f>0 on (θ,1), integral_0^1 f>0. Suppose f C¹ in a neighborhood of θ with a=f'(θ)>0. For bounded solution u_t=Δu+f(u), initial (θ+ε)1_{B_L}, define source thresholds L_ext and L_prop. Then

    liminf_(ε↓0) L_ext(ε)/log(1/ε) ≥ 2/sqrt(a).          (1.1)

If additionally f(s)≥a(s−θ) for all s≤θ and θ≤s≤θ+δ_0 for some δ_0>0, then

    lim_(ε↓0) L_ext(ε)/log(1/ε)
      = lim_(ε↓0) L_prop(ε)/log(1/ε) = 2/sqrt(a).        (1.2)

In particular source cubic f(u)=r u(u−θ)(1−u) on [0,1], zero outside, r>0, 0<θ<1/2, satisfies hypotheses, a=rθ(1−θ), giving exact 2/sqrt[rθ(1−θ)] every d. No finite-ε equality outside existing sharp-threshold conditions. (1.1) broader than source Assump1.1 but no matching upper for unrestricted bistable f.

## 2. Reflection and translating compact bump

Set z=θ−u, g(z)=−f(θ−z), so z_t=Δz+g(z), g C¹ near0, g(0)=0, g'(0)=a. Initial z=−ε inside B_L, θ outside. Original comparison guarantees 0≤u≤1, hence θ−1≤z≤θ.

Fix c∈(0,2/sqrt(a)), ℓ=log(1/ε), L=cℓ. Choose s with ac<s<2sqrt(a), then η>0 small so

    s²/4<a−η,      (a+η)c/s<1.                         (2.1)

Choose δ∈(0,min(θ/2,(1−θ)/2)) with a−η≤g'≤a+η on [−δ,δ]. Pick R fixed large so first Dirichlet eigenvalue λ_R of −Δ on B_R has λ_R+s²/4<a−η (scales R^-2). Let φ_R be its positive first eigenfunction, smooth in ball and up to smooth boundary, normalized φ_R(0)=1, zero at boundary, sup M_R<∞. By strong positivity/Hopf lemma its outward normal derivative is strictly negative (d1 interval endpoints likewise). Set β=δ exp(−sR/2)/(2 M_R)>0.

For any center y and vector V with |V|≤s let ξ=x−y−Vt and define

    W(t,x)= β exp(−V·ξ/2) φ_R(ξ) if |ξ|<R,
             0                    otherwise.

Uniformly 0≤W≤δ/2. Inside, direct calculation −V·∇(e^{−V·ξ/2}φ)−Δ(e^{−V·ξ/2}φ)=e^{−V·ξ/2}[−Δφ+|V|² φ/4] gives

    (∂_t−Δ)W = [λ_R+|V|²/4] W ≤(a−η)W≤g(W).

Outside zero, g(0)=0. Continuous zero trace across the moving smooth boundary means no singular time derivative; outward derivative jumps from negative β exp(...) ∂νφ to zero, making a nonnegative spatial Laplacian surface measure. Hence W is a bounded weak subsolution globally. This is classical translating compact bump construction, fully precise here.

## 3. Subtract small negative offset and compare

Set T=(L+R)/s, h(t)=ε exp[(a+η)t] on [0,T]. By (2.1),

    h(T)=exp[(a+η)R/s] ε^{1−(a+η)c/s}→0.

For all sufficiently small ε, h(t)≤δ/2. Both W,W−h in [−δ,δ], so g(W)−g(W−h)≤(a+η)h. Thus U=W−h satisfies distributionally

    (∂_t−Δ)U ≤ g(W)−(a+η)h ≤g(U).

No global KPP inequality or g' bound is needed, only near0. At moving boundary same derivative jump, matching trace. U is bounded, locally Lipschitz in t,x piecewise, outside moving ball equals −h(t). Comparison on R^d with actual bounded z is valid for such a distributional subsolution and a bounded weak solution: g Lipschitz on the common compact range, convex positive-part approximation gives ∂_t(U−z)_+−Δ(U−z)_+≤C(U−z)_+ in distributions, so bounded whole-space heat-kernel maximum principle implies (U−z)_+(t)≤e^{Ct}e^{tΔ}(U−z)_+(0). Equivalently use standard bounded parabolic comparison, with spatial penalization growing at infinity. No growth or boundary issue; a.e. initial trace acceptable for discontinuous indicator. Interface residual sign favorable.

If B_R(y) outside B_L (tangent allowed) then W(0)=0 inside B_L, U(0)=−ε=z_0 there, outside U(0)≤δ/2<θ=z_0. Hence z≥W−h through T. For each arbitrary target x choose e=x/|x| or any unit direction at0, and

    y=[max(L,|x|)+R] e.

B_R(y) outside B_L, distance |x−y|≤L+R. Choose V=(x−y)/T, |V|≤s. At t=T bump center exactly x, so W(T,x)=βφ_R(0)=β independent of all x,y,V,ε. Apply comparison separately for each x at the common T; yields z(T,x)≥β−h(T)≥β/2 uniformly R^d for small ε. No dependence on direction, position, time, or chosen bump.

Therefore u(T,·)≤θ−β/2. Since f<0 in (0,θ), spatially constant ODE solution starting θ−β/2 decreases to0, and comparison implies uniform extinction. Thus all c<2/sqrt(a) give L=cℓ extinguishing, proving (1.1).

## 4. Match prior upper and verify cubic

Under added inequality above, ADF Assumption1.1(ii) holds r−=a; (i) holds any r+>a by derivative continuity. Source Thm1.3 gives limsup L_prop/log≤2/sqrt(a). With (1.1) and L_ext≤L_prop this proves both limits.

For cubic let t=u−θ, a=rθ(1−θ), so f(θ+t)−at=r t²(1−2θ−t). For u∈[0,θ] sign nonnegative, and for t≥0 sufficiently small (<1−2θ) likewise; u≤0 trivially f=0≥a(u−θ). Also ∫_0^1 f=r(1−2θ)/12>0, strict signs. C¹ near θ positive derivative a, globally Lipschitz zero extension. Thus precise source cubic matches. The resulting coefficient differs in limiting behavior from impression of θ-dependent sub-2 scaled finite ε slopes in source Table2, but does not dispute measured slopes. Ignition f=0 below θ violates g'(0+)=a and has different coefficient.

No exact coefficient for all smooth bistable outside extra inequality, no growing d, finite-width exact threshold, arbitrary shapes or physical implementation. Universal extinction lower uses only local derivative continuity around unstable equilibrium. Classical compact bump and existing ADF upper fully credited.

**Mandatory source credit:** The authors published the [2021 erratum, DOI 10.1137/20M1385603](https://doi.org/10.1137/20M1385603), requiring the bistable lower linear reaction inequality on the entire interval from 0 to a point above the ignition threshold. The cubic satisfies it. The present bistable matching upper uses that corrected theorem, not the original weaker assumption; the ignition matching upper is independent of that earlier upper. This is the authors' correction, not a new erratum discovery.
