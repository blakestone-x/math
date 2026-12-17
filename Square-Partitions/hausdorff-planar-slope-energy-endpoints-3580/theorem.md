# A Hausdorff-only, slope-energy small-share band in planar relative isoperimetry
December 17, 2026. Research manuscript with independent internal audit. This is not a uniform band in the share independent of the body's shape, and not an all-share Hausdorff theorem.

**Theorem.** Let K be a planar convex body of area π and centroid zero, with d_H(K,D) sufficiently small for the unit disk D. Denote its radial function by 1+f and let P=⟨|f'|²⟩ be the normalized angular square slope. There is an absolute c>0 such that, if f is nonzero, then I_K(a)<I_D(a) for every 0<a≤cP, and by complement for π−cP≤a<π. No derivative-to-amplitude or regularity hypothesis is imposed. In fact, at any sufficiently small disk reference angle u where no strict improvement is possible, P≤C u². Another consequence of such failure is that, for an absolute a₀>0, the portion of slope energy in |k|≤a₀/u is at most C(P²+||f'||∞² P); this is o(P) uniformly as K approaches D.

Use the classical exact ball relative profile, e.g. [Ros, Theorem 1.5](https://www.claymath.org/wp-content/uploads/2022/03/cmip02.pdf#page=189). Below we use the same elementary chord identities as in the [companion Lipschitz-tame argument](../lipschitz-tame-planar-all-share-fences-3579/README.md), but rederive the estimates with no tame ratio.

## 1. A priori derivative estimates from convexity

Write ε=||f||∞, L=||f'||∞ and δ=||f||₂ for normalized angular measure. If d_H(K,D)≤h<1, support functions show (1−h)D⊂K⊂(1+h)D, hence ε≤h. With the actual radial bound we also have (1−ε)D⊂K⊂(1+ε)D. At a differentiability boundary point r e(θ), r=1+f(θ), an outward unit normal N satisfies r e·N≥1−ε. The radial normal formula gives e·N=r/sqrt(r²+(f')²) a.e., so L≤C sqrt ε. A convex body containing a positive inner disk has a Lipschitz radial function, for instance its reciprocal is the polar support function. Area normalization gives ⟨f⟩=−δ²/2, so Poincaré yields δ²−δ⁴/4≤P; thus δ²≤2P for ε small. The centroid equation gives |f̂(±1)|≤Cδ², from ∫ e(θ)(1+f)^3 dθ=0 and |f|≤ε.

We also need ||f'||₄²≤Cδ. The reciprocal r^(-1)=g is the support function of the polar body, hence g''+g≥0 distributionally. Since g is Lipschitz and bounded away from zero, g'' is a finite measure and the BV chain rule gives f''≤1+f+2(f')²/(1+f)≤C in distributions. At almost every θ with p=f'(θ)>0, this one-sided bound implies f'≥p/2 almost everywhere to its left for length p/(2C) (enlarge C to ensure no wrap-around issue); with p<0 use the right interval and f'≤p/2. Indeed f'−Cθ is locally nonincreasing in its BV representative. Comparing values on first and last quarter of that interval, their absolute values have average at least c p². The centered interval of twice this length retains at least half that average. Hence |f'(θ)|²≤C ℳ(|f|)(θ) for the centered Hardy–Littlewood maximal function on the circle. Its L² boundedness proves the claimed estimate. All norm comparison constants absorb normalizing angular measure.

## 2. Exact chord and a scale regularity consequence of failure

At small disk angle u set s=sin u and W_D=u−s cos u. For endpoints at θ±v define m=(f(θ+v)+f(θ−v))/2, w=(f(θ−v)−f(θ+v))/2, ρ=1+m. Fix the chord length precisely at 2s:

    s²=ρ² sin²v+w² cos²v.                               (1)

For fixed θ the right side is absolutely continuous in v, with derivative between c u and C u on [u/2,2u], by |m|≤ε, |w|≤Lv and |∂_v m|,|∂_v w|≤L. Values straddle s², giving a unique solution. Directly from (1),

    |v−u|≤ C(u|m|+w²/u)≤C u(ε+L²)≤C uε.                (2)

Let W be the area between chord and outward radial arc. If W>W_D for one orientation, the disk is strictly beaten at this share: shorten the inward minor circular segment of the reference disk to segment area B_D−(W−W_D) at fixed chord. Indeed |W−W_D|≤C(u³ε+u²L) by (4) below and elementary bounds, B_D is comparable to u², and the arc stays in K. For the last point, chord direction is O(u+L) from the tangent at angle θ, and its midpoint O(u+ε) from e(θ); in centered chord coordinates the entire segment |x|≤s at inward depth 1/4 lies in (1−ε)D for small u and ε. At depths between 0 and 1/4, convexity gives interior points. The new circular minor arc is within this strip except its endpoints. Its relative perimeter strictly decreases with its positive segment area when the chord is fixed. Its prescribed region has wall segment W plus its new circular segment, hence exactly the original disk share. Thus failure to improve requires Δ:=W−W_D≤0 at every θ.

In chord coordinates the outward radial arc is the lower graph g(x), convex on [−s,s], with endpoints at zero. Its projection x has derivative 1+O(L+u) a.e. along the small angular interval, by projection of the radial tangent and chord direction; the central angle then has |x(θ)|=O((L+u)v) by integration from both endpoints. For an absolute c₀>0 all angles |α−θ|≤c₀u therefore lie in |x|≤s/2. The identity W=½∫(s²−x²)dg' bounds the tangent variation on this central interval by O(u), since W≤W_D=O(u³). Chain a bounded number of such intervals and use tangent angle α+π/2−arctan(f'(α)/(1+f(α))) to get

    |f'(α)−f'(β)|≤C u when |α−β|≤4u                     (3)

at differentiability angles. Intermediate chaining angles can be chosen a.e. Use (3) to differentiate the right side of (1) in θ at fixed v: the result is O(u²L), because ∂_θ w=(f'(θ−v)−f'(θ+v))/2=O(u), ∂_θ m=O(L), and |w|≤Lu. Monotonicity in v implies v is Lipschitz with ||v'||∞≤C uL. Then θ↦θ±r(θ) is uniformly bi-Lipschitz for r=t v or r=u+t(v−u), 0≤t≤1, allowing differentiation and L² composition bounds. Differentiating (1) with v=v(θ) a.e. and dividing by the lower bound c u on its v derivative gives the pointwise bound
     
    |v'|≤ C[u(|f'(θ+v)|+|f'(θ−v)|)+|w|].
     
Here (3) controls the difference in the w term. Since |w|≤½∫_{−2u}^{2u}|f'(θ+x)| dx, Minkowski and bi-Lipschitz change of variables give ||v'||₂≤C u sqrt P. Also ||m||₂≤Cδ, ||w||_p≤Cu||f'||_p for p=2,4, and (2) and the a priori L⁴ bound imply ||v−u||₂≤C uδ.

## 3. Weak remainder as a function plus one angular derivative

For J_r=∫_{−r}^r f(θ+x)dx−r[f(θ−r)+f(θ+r)], Green's formula gives

    W=ρ²G(v)+ρJ_v+½∫_{−v}^v (f(θ+x)−m)² dx
                    + sin v cos v·w²,
    G(v)=v−sin v cos v.                                 (4)

As a constant-wall comparison put v_*=arcsin(s/ρ), so 0≤v_*−v≤Cw²/u, and ρ²G(v_*) is the area of the fixed-chord segment in a radius-ρ circle. Its derivative in radius at 1 is 2(u−tan u) and its second derivative is O(u³) (both from integrating the difference of the two square roots sqrt(ρ²−x²)−sqrt(ρ²−s²) for |x|≤s). Because G'(v)=O(u²), changing v to v_* and accounting for the last term in (4) costs O(u w²) pointwise, hence O(u³P) in L¹. The squared integral term is also O(u³P) in L¹ by bounding |f(θ+x)−m| by ∫_{−2u}^{2u}|f'(θ+y)|dy. The radius Taylor error is O(u³m²), with L¹ norm O(u³δ²). Replacing m in its linear term by m_u, the endpoint mean at u, is harmless: integrate its derivative in v along r=u+t(v−u), bound the L¹ norm by C||v−u||₂ sqrt P≤Cuδ sqrt P, and multiply by O(u³). All these calculations also give the crude pointwise |W−W_D|≤C(u³ε+u²L) promised in §2 before any failure assumption, since |J_v|≤Cu²L.

The remaining terms are J_v−J_u and mJ_v. They are respectively integrals over 0≤t≤1 of

    −A[f'(θ+r)−f'(θ−r)],

with r=u+t(v−u), A=(v−u)r for the first, and r=t v, A=m t v² for the second. This follows from dJ_r/dr=−r[f'(θ+r)−f'(θ−r)] a.e. In each case ||A||₂≤Cu²δ, ||A'||₂≤Cu² sqrt P, ||r'||∞≤CuL. For A', use ||v'||₂≤Cu sqrt P, ||v−u||∞≤Cuε and the chain-rule bound ||m'||₂≤C sqrt P from the bi-Lipschitz maps. Put S=f(θ+r)−f(θ−r); then ||S||∞≤C uL and ||S||₂≤C u sqrt P. By the chain rule the integrand above is

    −(A S)' + A'S + A r'[f'(θ+r)+f'(θ−r)].

Termwise Cauchy–Schwarz gives L¹ bounds Cu³P on the last two terms (using δ²≤2P and L small), and gives ||A S||₂≤Cu³ Lδ. Combining with the previous pointwise terms, in periodic distributions,

    Δ=L_u f+R₀+R₁',      ||R₀||₁≤Cu³P,   ||R₁||₂≤Cu³ Lδ,
    L_u f(θ)=∫_{−u}^u f(θ+x)dx−tan u[f(θ−u)+f(θ+u)].      (5)

The factors of u are uniform and no second derivative or smooth cutoff of f was assumed. The use of an angular distributional derivative in (5), rather than bounding all Fourier tests by their C¹ norm, is important in the next estimate.

## 4. A forbidden low-frequency profile, and conclusion

Assume failure so Δ≤0. Its mean by (5) is O(u³P): L_u on constants is 2(u−tan u)=O(u³), multiplied by ⟨f⟩=−δ²/2. For every k, |Δ̂(k)|≤−⟨Δ⟩≤Cu³P. By (5),

    |a_k(u) f̂(k)| ≤ C u³P + |k| |R̂₁(k)|,
    a_k(u)=2[sin(ku)/k−tan u cos(ku)]   (k≠0).

For 2≤|k|≤a₀/u with a₀>0 an absolute sufficiently small constant, a_k(u)≥c u³ k². Indeed divide by 2u, put x=|k|u, expand sinc x, cos x and tan u/u to obtain (x²−u²)/3+O(x⁴+u²x²+u⁴); x≥2u and x≤a₀. Therefore, using ∑ k^(-2)<∞ and Parseval for R₁,

    ∑_{2≤|k|≤a₀/u} k²|f̂(k)|² ≤ C(P²+u^(−6)||R₁||₂²)
                              ≤ C(P²+L²P).

The ±1 contribution is ≤Cδ⁴≤CP² by the centroid identity. Since P≤L²≤Cε, the low-frequency part is less than P/2 when ε is sufficiently small. For the complementary frequencies, average f' over angular shifts in [−u,u]. By (3) the L² difference from f' is at most C u (the a.e. assertion suffices by Fubini). The averaging multiplier is sinc(ku), and |1−sinc(ku)| is bounded below by a strictly positive constant for |k|u≥a₀. Consequently the high-frequency slope energy is O(u²). Together these facts force P≤C u² under failure. If 0<a≤cP, choose the disk angle u with a=a(u) and use a(u) comparable to u² to contradict that bound with c small. Complement gives the opposite shares. Strictness uses P>0 for a non-disk: if P=0, the radial function is constant and area makes it one.

**Scope.** The estimate gives a quantitative endpoint band with a shape-dependent size and a structural necessary condition for any Hausdorff-local counterexample outside it. It does not close the gap up to the fixed compact band in 3524. No external validation or priority claim.
