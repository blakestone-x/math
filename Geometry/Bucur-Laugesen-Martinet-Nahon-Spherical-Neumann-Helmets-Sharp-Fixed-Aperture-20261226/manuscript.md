# Rigorous thin-helmet spectrum and full sharp fixed-aperture comparison on S²

Rigorous answer to the explicit asymptotic question in Bucur–Laugesen–Martinet–Nahon §5. 26 December 2026. Independent internal mathematical audits passed; priority provisional.

## 1. Primary source and scope

Dorin Bucur, Richard S. Laugesen, Eloi Martinet and Mickaël Nahon, *Spherical caps do not always maximize Neumann eigenvalues on the sphere*, arXiv:2503.15385v1, 19 March 2025, [primary PDF](https://arxiv.org/pdf/2503.15385). Their Theorem 1 rigorously disproves maximality of the cap for large area fractions (above a threshold slightly below 0.81, using small hole perturbations). Section 5, pp.12–15, introduces thin helmet/basket domains, demonstrates numerical counterexamples for smaller apertures, explicitly asks for their precise thin-width eigenvalue asymptotics, and gives a nonrigorous argument using a thin-graph model. Near the end of §5, after the displayed cotangent comparison, the authors state that the comparison appears to hold throughout the graph-nonresonant interval but do not prove it.

We prove their first-positive-eigenvalue asymptotic rigorously, including the graph-dominated side and the entire nonresonant comparison interval. We credit their proposed helmet geometry, graph eigenvalue, formal first-order coefficient and numerical conjecture to them; the contribution is the variational proof and global analytic comparison. The two separate general open questions on p.2 (all domains of area at most half the sphere, and simply connected domains near full area) remain unanswered here.

## 2. Definitions and main theorem

Use spherical coordinates t∈[0,π], φ∈R/(2πZ), with t the geodesic distance from the north pole. Let Cθ={t<θ} for fixed 0<θ<π. Write λ(θ)=μ₁(Cθ) for its first positive Neumann Laplace–Beltrami eigenvalue. Source Proposition 2 gives the corresponding two-dimensional eigenspace spanned by g(t)cosφ and g(t)sinφ. Choose the sign and scale of g so these two functions are L²(Cθ)-orthonormal. In particular g(θ)≠0: the Neumann ODE condition g'(θ)=0 together with g(θ)=0 would force g identically zero.

Set ℓ=π−θ. Define the open helmet

    H_{θ,ε}=Cθ ∪ {x∈S²: |x₁|<ε or |x₂|<ε},   0<ε≪1.

This is a connected Lipschitz domain for all sufficiently small ε at fixed θ. Let ν(θ)=π²/(4ℓ²).

**Theorem.** For every fixed θ∈(0,π),

    μ₁(H_{θ,ε}) → min{λ(θ),ν(θ)}.                              (1)

If λ(θ)<ν(θ), then

    μ₁(H_{θ,ε})
       = λ(θ)+4ε g(θ)²√λ(θ) cot(√λ(θ)ℓ)+o(ε).                (2)

The error in (2) is locally uniform for θ varying in compact subintervals with strict λ<ν. Let θ₁ denote the unique aperture satisfying λ(θ₁)(π−θ₁)²=π²/4; this uniqueness is proved in §7. Then for every fixed θ>θ₁ and all sufficiently small ε, H_{θ,ε} has larger first positive Neumann eigenvalue than the cap of the same area. The opposite strict inequality holds for every fixed θ<θ₁ and small ε. The same statement holds in the section's original exactly-area-preserving family (shrink the base cap before adding the straps). At θ=θ₁ this main proof gives the leading limit (1); the linked resonance companion gives the strict negative comparison. Thus θ₁ is the infimum of fixed apertures giving small-ε helmet counterexamples.

In particular θ₁<5π/8, yielding rigorous counterexamples at prescribed area fraction (1−cos(5π/8))/2≈0.69134 of the sphere, well below the source's earlier rigorous range near 0.81. The numerical value about 0.61π for θ₁ quoted by the source is not used as a rigorous bound.

## 3. Exterior strip geometry and compactness lemma

Put ε'=arcsin ε, and Sε=H_{θ,ε}\overline{Cθ}. Its area is 8ℓε+O(ε²), as follows from the description below. Boundary interfaces have zero two-dimensional measure, so omitting them does not change integrals. The four strips outside the cap correspond to meridians φ=0,π/2,π,3π/2 from the cap boundary to the south pole. They form a thin star graph with four arms of equal length ℓ. We give the coordinate details to control the order-ε energy and the center junction.

### 3.1 Arm coordinates

For the arm along φ=0, use Fermi coordinates

    X(s,y)=(cos y sin(θ+s), sin y, cos y cos(θ+s)),

where |y|<ε', and s increases toward the south pole; the other three arms are rotations. For θ fixed, the cap boundary meets the strip at s=a(y), the unique small solution of cos y cos(θ+a(y))=cosθ. The implicit function theorem gives a(y)=O(y²), a'(y)=O(|y|), uniformly for |y|≤ε'. The sign of a(y) is immaterial. The metric is cos² y ds²+dy². Cut all four arms at s=ℓ−4ε, for sufficiently small ε with 4ε<ℓ. Along these trimmed arm rectangles the strips are disjoint, because the other horizontal coordinate has magnitude cos y sin(θ+s)≫ε away from the south pole (at the cut its magnitude is about 4ε). They are exactly the regions |y|<ε', a(y)<s<ℓ−4ε in their respective coordinates.

Map a common rectangle (t,y)∈(0,ℓ)×(−ε',ε') onto each trimmed arm by

    s=a(y)+(ℓ−4ε−a(y))t/ℓ.

The pulled-back metric and area form are (1+Oθ(ε)) comparable as positive quadratic forms to the Euclidean product metric and area: ∂s/∂t=1+O(ε), ∂s/∂y=O(ε), cos y=1+O(ε²). In particular each mass integral and Dirichlet integral differs from the corresponding rectangular integral by a relative O(ε) factor, uniformly for all H¹ functions. The lengths in the parameter t are exactly ℓ. The boundary mean at t=0 uses normalized Lebesgue dy; this is uniformly equivalent to normalized boundary arclength, and the exact parametrization is smooth with derivatives bounded above and below uniformly.

### 3.2 Junction coordinates and trace/Poincaré estimates

The remaining node Jε lies within O(ε) of the south pole. Use orthographic coordinates (X,Y)=(x₁,x₂); the metric is the Euclidean one plus O(ε²) there. The node is the union of a central square and four arms, cut by curves X=±sin(4ε)√(1−Y²) or Y=±sin(4ε)√(1−X²). Explicitly on a horizontal arm with |Y|≤ε and |X|≥ε, its outer cutoff is |X|=sin(4ε)√(1−Y²); similarly for the vertical arms. Thus after scaling by ε it is uniformly bi-Lipschitz equivalent to the fixed cross

    ([−4,4]×[−1,1]) ∪ ([−1,1]×[−4,4]).

For clarity, the map is the identity on the central unit square and rescales the longitudinal coordinate linearly on each outer rectangle: on the positive horizontal rectangle, x∈[1,4] maps to 1+(x−1)([sin(4ε)/ε]√(1−ε²y²)−1)/3, y unchanged, and similarly for the other arms. These formulas agree on the shared edges, have bounded Lipschitz constants and inverses, and their derivatives tend uniformly to the identity on each rectangle. The mapping of each outer cutoff corresponds to the Fermi interface, with y there related smoothly through Y=sin y. Consequently normalized dy averages on the four interfaces are uniformly bounded trace-average functionals on the scaled fixed cross, equal to 1 on the constant function 1; their boundedness follows from the ordinary H¹ trace theorem on the cross. Poincaré and trace inequalities on that fixed connected Lipschitz domain, scaled back to two dimensions, give, for w∈H¹(Jε) and interface averages b_i,

    |b_i−b_j|² ≤ C∫_{Jε}|∇w|²,                                  (3)
    ∫_{Jε}|w|² ≤ Cε² (|b_i|²+∫_{Jε}|∇w|²).                     (4)

Indeed subtract the average over Jε, use Poincaré and trace on the scaled cross, then use the interface average to control the subtracted constant. The factors follow because in dimension two the scaled gradient energy is unchanged and mass scales as ε². This avoids any assumption on pointwise continuity of w at the junction.

### 3.3 Compactness and coercivity

Let wε∈H¹(Sε) be any sequence with

    (2ε)^{-1}∫_{Sε}(|∇wε|²+|wε|²)≤C.                           (5)

On each trimmed arm in (t,y) coordinates, define f_{i,ε}(t) to be the normalized transverse dy average. Jensen's inequality and the metric comparison imply a uniform H¹(0,ℓ) bound on each f_{i,ε}. Passing to a subsequence, they converge weakly H¹ and uniformly to f_i, since one-dimensional H¹ boundedness gives equicontinuity with square-root modulus. The elementary interval Poincaré inequality in y yields

    (2ε)^{-1}∑_i ∫_{arm_i} |wε−f_{i,ε}|²=O(ε²).

Equation (3) and (5) show the endpoint values f_i(ℓ) all agree. Equation (4), with the boundedness of f_{i,ε}(ℓ), shows scaled node mass tends to zero. Therefore

    (2ε)^{-1}∫_{Sε}|wε|² → ∑_i ∫_0^ℓ f_i²,                   (6)
    liminf (2ε)^{-1}∫_{Sε}|∇wε|² ≥ ∑_i ∫_0^ℓ |f_i'|².        (7)

The interface averages B_{i,ε}=f_{i,ε}(0) converge to f_i(0). The factors 2ε are correct since ε'/ε→1, and the node mass and length truncation have lower order. Only nonnegative node gradient contributions were discarded in (7).

Let E(w)=∫_{Sε}(|∇w|²+|w|²), and q_λ(w)=∫_{Sε}(|∇w|²−λ|w|²). For every fixed λ<ν(θ), we claim that there are c,C>0 such that for all small ε and all w∈H¹(Sε),

    q_λ(w) ≥ c E(w)−C ε∑_i |B_{i,ε}|².                        (8)

The star Dirichlet spectral inequality for graph functions with common center value and all four f_i(0)=0 is

    ∑∫|f_i'|² ≥ ν(θ)∑∫|f_i|²,   ν=π²/(4ℓ²).

It follows by the one-sided Dirichlet/Neumann Poincaré inequality on each interval (no imposed condition at ℓ), and equality is attained simultaneously by f_i(t)=sin(πt/(2ℓ)), with common center value. This proves the graph eigenvalue exactly.

For (8), set c=(ν−λ)/(2(1+ν))>0 (if needed decrease c to at most 1/2). If no bound with some C and small-ε range exists, take ε_k→0 and w_k violating (8) with C=k, and normalize E(w_k)=2ε_k by homogeneity. Since q_λ/(2ε)≥−max(λ,0), the violated estimate forces ∑|B_{i,ε}|²→0. Apply (5)–(7); f_i have zero left endpoints. If m=∑∫f_i², normalized gradient =1−m in the limit, and (7) gives 1−m≥ν m. Hence

    lim q_λ(w_k)/(2ε_k)=1−(1+λ)m≥(ν−λ)/(1+ν)>c

for λ≥0; all applications below have λ≥0. This contradicts violation of (8). Thus (8) holds for the needed λ. The same proof is sequentially uniform for aperture θ varying in a compact interval where λ is bounded away from ν; rescale each t to a fixed unit interval, with all coordinate constants uniform.

## 4. Cap interface estimates and spectral limit

For v∈H¹(Cθ), its interface averages satisfy the logarithmic bound

    ∑_i |B_{i,ε}(v)|² ≤ Cθ (1+|log ε|) ||v||²_{H¹(Cθ)}.        (9)

To verify it, use the bounded trace map H¹(Cθ)→H^{1/2}(∂Cθ), and parametrize the fixed boundary circle by angle. An average over an arc of length comparable to ε with normalized dy weight is a smooth positive density supported on the arc, with total 1 and magnitude O(ε^{-1}); in angular coordinates its derivative is O(ε^{-1}) (and its jump endpoints O(ε^{-1})). Thus its Fourier coefficient is bounded by C min(1,(ε|k|)^{-1}), by direct integral bound and one integration by parts including the two endpoint jumps. Cauchy–Schwarz against the H^{1/2} Fourier norm gives the bound on the squared dual norm

    C∑_{k∈Z} (1+|k|)^{-1} min(1,(ε|k|)^{-2})
     ≤ C(1+|log ε|).

This proves (9); the same holds uniformly for θ in compact intervals. A smooth cap function v has B_{i,ε}→v(q_i), where q_i denotes the corresponding cap-boundary point at φ=iπ/2; this also holds uniformly on any fixed finite spectral subspace.

Take any real u∈H¹(H_{θ,ε}) with mean zero, and let v=u|Cθ, w=u|Sε. The interface traces agree. Write v=a₀φ₀+v_⊥, where φ₀=|Cθ|^{-1/2} is the normalized constant and v_⊥ has mean zero on the cap. Since ∫H u=0,

    a₀² ≤ Cθ ε ∫_{Sε}w² ≤ Cθ ε E(w).                           (10)

For λ₀ satisfying 0<λ₀<min(λ(θ),ν(θ)), the cap spectral inequality gives

    ∫_{Cθ}(|∇v|²−λ₀v²) ≥ cθ ||v_⊥||²_{H¹}−λ₀a₀².

Apply (8) with λ₀, using (9), (10), and the common interface traces. On summing the two regions, error terms Cε(1+|logε|)||v_⊥||² and Cε E(w) can be absorbed by the positive terms for all sufficiently small ε. Hence the total q_{λ₀}(u)≥0 for every mean-zero u. The Rayleigh principle yields liminf μ₁(H_{θ,ε})≥min(λ,ν).

For the reverse bound from ν, take on each arm the graph function sin(πt/(2ℓ)), constant in y, and constant 1 on the node, zero on the cap. It is H¹ because its traces coincide at every interface. Its mass and energy are 2ε times the graph mass and energy plus o(ε), by the geometry above. Subtract its global mean, which is O(ε), changing mass only by O(ε²) and no gradient. Its Rayleigh quotient tends to ν.

For the upper bound from λ, take a normalized smooth first eigenfunction v on the cap and extend to the straps by continuous graph functions with prescribed v(q_i) at t=0 and a common center value at t=ℓ; use any piecewise smooth interpolation. Match the exact transverse cap trace by the correction construction in the next section. This extension has strap mass and energy O(ε), and subtracting the global mean changes mass only by O(ε²). Its quotient tends to λ. This proves (1), including resonance λ=ν.

## 5. Rigorous first-order coefficient below graph resonance

Suppose λ=λ(θ)<ν(θ). On the four-arm star, define the quadratic action

    Q(f)=∑_{i=0}^3 ∫_0^ℓ (|f_i'|²−λ f_i²)

over continuous-at-center H¹ functions f_i, with prescribed left endpoint values f_i(0)=c_i. Since λ<ν, the action is strictly coercive on the subspace of zero left endpoints. The unique minimizer solves −f_i''=λ f_i, the given endpoint values, and the Kirchhoff equation ∑f_i'(ℓ)=0. This follows by variational differentiation and integration by parts.

For a cap first-mode v=g(t)(A cosφ+B sinφ) with ||v||²= A²+B², the endpoint data are g(θ)(A,B,−A,−B). Let k=√λ. Their sum is zero. The unique minimizing star function is

    f_i(t)=c_i sin(k(ℓ−t))/sin(kℓ).

It has common center value zero and the Kirchhoff equation since ∑c_i=0. The denominator is nonzero because 0<kℓ<π/2. The exact minimal action, obtained by integrating (f_i f_i')', is

    Q_min(v)=k cot(kℓ)∑_i c_i²
            =2 g(θ)² k cot(kℓ)(A²+B²).                      (11)

### 5.1 First-order upper bound

Take normalized v in the cap first eigenspace. Extend by the minimizing f_i in the rectangular arm coordinates, constant across y; use the common center value (zero) on Jε. At t=0 the actual cap trace differs from c_i by a smooth function d_{i,ε}(y)=O(ε) with derivative O(1), since the cap eigenfunction and interface parametrization are smooth. Add on each arm d_{i,ε}(y)χ(t/ε), where χ is a fixed smooth cutoff equal to 1 at 0 and zero for t≥ε. This matches the exact trace. Its Dirichlet energy is O(ε²): its support area is O(ε²), both coordinate derivatives O(1). Its mass is O(ε⁴). Cross terms with the uncorrected graph extension, whose Dirichlet energy is O(ε), are O(ε^{3/2})=o(ε) by Cauchy–Schwarz, and mass cross terms also o(ε). Thus the extended u has

    ∫H (|∇u|²−λu²)=2ε Q_min(v)+o(ε),     ||u||²_L²(H)=1+O(ε).

Its mean integral is O(ε) (cap mean zero; the bounded extension and area Oε). Subtract the mean to make the function admissible; gradient unchanged, mass changes by O(ε²). The variational upper bound is

    μ₁(H)−λ ≤ 2ε Q_min(v)+o(ε).                               (12)

### 5.2 First-order lower bound

Let uε be a real first positive Neumann eigenfunction on H, normalized in L² and mean zero, and restrict to vε and wε on cap and straps. The cap decomposition is now

    vε=a₀ φ₀+v₁+z,

with v₁ in the two-dimensional first positive eigenspace and z orthogonal to constants and that eigenspace. The next cap eigenvalue is strictly greater than λ by Proposition 2 and discreteness. Thus q_λ(vε)≥cθ||z||²_{H¹}−λ a₀². The bound (10) holds. Uniform H¹ finite-dimensional smoothness of v₁ and ||v₁||≤1 give bounded interface averages; by (9),

    ∑|B_{i,ε}(vε)|² ≤ Cθ(1+ a₀²+(1+|logε|)||z||²_{H¹}).

Combining this with (8), (10), and the cap form estimate yields

    q_λ(uε)≥c' (||z||²_{H¹}+E(wε))−Cε

for all small ε after absorbing error terms Cε E(wε) and Cε(1+|logε|)||z||². On the other hand q_λ(uε)=μ₁(H)−λ≤Cε by (12). Therefore

    ||z||²_{H¹}+E(wε)=O(ε),    a₀²=O(ε²),   ||v₁||²→1.        (13)

By (9), interface averages of z tend to 0, with squared bound O(ε log(1/ε)). Those of a₀φ₀ also tend to 0. Pass along any subsequence realizing the liminf of the first-order shifts; by finite-dimensional compactness v₁→v in the normalized first eigenspace. Apply (5)–(7) using (13): graph limit f has endpoint data v(q_i) and a common center value. The liminf exterior form is at least 2ε times the limiting graph action, in the precise sense

    liminf q_λ(wε)/(2ε) ≥ Q(f) ≥ Q_min(v).

The cap form q_λ(vε)≥−λ a₀²=−O(ε²) by (13), so its scaled liminf is nonnegative. Consequently

    liminf (μ₁(H)−λ)/(2ε)≥Q_min(v).

Every normalized first-mode v has the same Q_min by (11). Together with (12), this proves (2) without assuming a simple cap eigenvalue, nor invoking formal eigenfunction perturbations across the thin interface.

All estimates here are uniform for θ in compact subintervals with λ<ν by the sequential uniformity established in §3, trace estimate in §4, and smooth variation of the cap eigenspace and higher spectral gap on such intervals. The latter follows by pulling each cap diffeomorphically to a fixed reference disk (metric smoothly varying for θ in a compact subinterval), using the min-max principle for gap continuity; normalized radial Sturm–Liouville first eigenfunction in the m=1 sector varies continuously in H¹ and smoothly on boundary collars by its regular ODE. The same compactness proof can therefore be applied along θ_ε→θ within a strict gap. This is sufficient for the exactly-area-preserving variant.

## 6. Equal-area cap comparison on the entire nonresonant interval

The area addition is 8ℓε+O(ε²), from the four arm rectangles of width 2ε and length ℓ−O(ε), plus the O(ε²) node. If Θ(ε) is the comparison aperture of the same area, then

    Θ(ε)=θ+8ℓε/(2π sinθ)+o(ε).

The cap eigenvalue derivative (either standard Neumann shape derivative or the source's direct §5 calculation) is

    λ'(θ)=π sinθ g(θ)²(1/sin²θ−λ(θ)).                          (14)

For completeness, the multiplicity-two eigenspace has derivative matrix scalar because the aperture variation is rotational, and its diagonal integral on the circle is ∫ (|∇u|²−λu²) dS = π sinθ g(θ)²(1/sin²θ−λ) using g'(θ)=0 and ∫cos²φ dφ=∫sin²φ dφ=π. Thus λ(Θ(ε)) expands as

    λ(θ)+4ℓε g(θ)²(1/sin²θ−λ(θ))+o(ε).                        (15)

Subtracting (15) from (2), the first-order sign is the sign of

    k cot(kℓ)−ℓ(1/sin²θ−k²),   k=√λ.                           (16)

We prove this sign is **strictly positive throughout** λ<ν, as conjectured numerically in the source. From the m=1 cap eigenfunction Rayleigh quotient, λ>1: the angular derivative contribution divided by mass equals the weighted average of 1/sin²t, strictly larger than 1 because it exceeds 1 except at one latitude and g nonzero on an open set. Thus x=kℓ≥ℓ>0. The gap λ<ν gives x<π/2, so in particular ℓ<π/2. Define F(x)=x cot x+x². For 0<x<π/2,

    F'(x)=x+cot x(1−x cot x)>0,

since tan x>x. Hence F(x)≥F(ℓ), and

    F(ℓ)−ℓ²/sin²ℓ = ℓ cotℓ (1−ℓ cotℓ)>0.

Using sinθ=sinℓ, this says F(x)>ℓ²/sin²θ, exactly (16)>0 after dividing by ℓ. Therefore all nonresonant cap-dominated apertures yield rigorous strict counterexamples for sufficiently small ε.

When λ>ν, (1) instead gives μ₁(H)→ν<λ(θ), while the equal-area cap eigenvalue tends to λ(θ); hence no counterexample at that fixed aperture for sufficiently small ε.

In the original equal-area family of source §5, let the base aperture θ_ε<θ be chosen so |H_{θ_ε,ε}|=|Cθ|. Existence follows from continuous monotonicity of area in base aperture near θ (strict increase there because most of each latitude lies outside the straps). The uniform area formula gives θ_ε=θ−8ℓε/(2π sinθ)+o(ε). Apply the locally uniform (2) and (14) along θ_ε→θ. The same first-order difference (16) results, and the strict opposite inequality below the threshold follows from the sequentially uniform proof of (1). The exact resonance comparison is addressed in the linked companion.

## 7. Exact threshold existence and a rigorous smaller-area example

The source Proposition 2 and the cited Langford–Laugesen cap analysis identify a unique Θ∈(0.70π,0.71π) where λ(Θ)sin²Θ=1, with λ(θ)sin²θ>1 for θ<Θ and <1 for θ>Θ. By (14), λ'(θ)<0 on (0,Θ). At θ≤π/2, λ>1 and ℓ≥π/2 imply λℓ²>π²/4. At θ=π/2, λ=2 (the coordinate x₁ is the first m=1 Neumann eigenfunction by source Proposition 2).

A simple Rayleigh test proves λ≤2 for θ≥π/2: use the restriction of x₁=sin t cosφ, which has zero mean by symmetry. With c=cosθ≤0 the quotient is

    R(θ)=(4−3c−c³)/(2−3c+c³) ≤2,

since c−c³≤0. The denominator is positive for c∈(−1,0]. Therefore for θ≥Θ>0.70π, λℓ²≤2(0.30π)²<π²/4. On (π/2,Θ), λ and ℓ are strictly decreasing and positive, so their product λℓ² decreases strictly and continuously. It follows that the equation λℓ²=π²/4 has exactly one solution θ₁, with λ>ν below it and λ<ν above it.

Set θ=5π/8, ℓ=3π/8, c=−√(2−√2)/2∈(−1/2,−1/3). Here R(θ)<16/9, because this inequality reduces to 4+21c−25c³<0; the polynomial is increasing on [−1/2,−1/3] and is negative at −1/3. Hence λ(θ)ℓ²≤R(θ)ℓ²<π²/4. This proves θ₁<5π/8. The exactly-area-preserving family gives counterexamples at area fraction (1−c)/2≈0.69134. No floating-point computation or unverified numerical eigenvalue enters this bound. The linked exact 49π/80 Rayleigh certificate improves this rigorous area bound to between 67.3% and 67.35%. The stronger numerical threshold estimate θ₁≈0.61π in source §5 remains attributed to their calculation.

## 8. Verification and prior-art boundary

The primary 2025 paper explicitly supplies the geometry, proposed graph eigenvalue and proposed asymptotic; its Theorem 1 uses a different small-hole proof only at larger apertures. The present proof uses basic H¹ trace/Poincaré estimates, one-dimensional graph variational compactness, cap spectral orthogonality and the explicit comparison inequality; it avoids applying Arrieta's simple-eigenvalue thin-dumbbell expansion to a multiple cap eigenvalue and graph junction without justification. The proof gives no full asymptotic of the entire Neumann spectrum, no general assertion for arbitrary domains, and no simply connected counterexample.

Conventional direct-source searches 26 December 2026 for the exact paper, author/title and helmet Neumann eigenvalue asymptotics returned the original nonrigorous section and discussion, no matching rigorous proof. Internal repository read-only exact arXiv query 2503.15385 was empty. These checks are incomplete; priority remains provisional.
