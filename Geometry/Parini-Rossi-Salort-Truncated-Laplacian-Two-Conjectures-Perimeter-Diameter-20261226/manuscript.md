# Planar largest-Hessian eigenvalue: exact perimeter infimum and unconditional fixed-diameter minimizer existence

Complete solutions to two named conjectures of Parini–Rossi–Salort, with removal of the regularity hypothesis in their Reuleaux-triangle proposition. 26 December 2026. Independent internal mathematical audits passed; priority provisional.

## 1. Primary source and scope

Enea Parini, Julio D. Rossi and Ariel Salort, *Reverse Faber-Krahn inequality for a truncated Laplacian operator*, arXiv:2003.12107v1, 26 March 2020, [primary PDF](https://arxiv.org/pdf/2003.12107); Publicacions Matemàtiques 66 (2022), 441–455. Their equation (1) defines the generalized principal eigenvalue for a bounded open domain Ω⊂R^N by

    μ₁(Ω)=sup{μ∈R: there exists positive lower-semicontinuous φ in Ω
                      with −λ_max(D²φ)≥μφ in the viscosity sense}.

Here lower-test viscosity supersolution convention is used, λ_max is the largest Hessian eigenvalue. Under a suitable convexity assumption this quantity is attained by a positive continuous eigenfunction u that vanishes on the boundary.

Their Conjecture 4.1 (preprint p.8) asks whether the perimeter-constrained minimization of μ₁ over planar bounded open convex sets has no minimizer, with a sequence of rectangles at fixed perimeter and one side tending to zero as a minimizing sequence. Conjecture 4.2 asks existence of a minimizer under fixed planar diameter. Their Proposition 3.3 establishes the strict inequality μ₁(Reuleaux triangle of width 1)<π² **conditional** on C² interior regularity of its positive eigenfunction; the last page explains this missing smoothness is exactly what prevents their otherwise-complete compactness proof of Conjecture 4.2.

We prove both conjectures, with exact perimeter infimum 4π²/P², and prove the strict Reuleaux inequality without an interior C² assumption by using the distributional Hessian and the two independent families of diameters. We do not prove the identification of the diameter minimizer with the Reuleaux triangle (Conjecture 4.3), nor existence of continuous first eigenfunctions on arbitrary convex domains.

## 2. Prior facts used

The following facts are in the primary source or the cited earlier truncated-Laplacian work. They are prerequisites, not new claims:
- Domain monotonicity: Ω⊂D implies μ₁(Ω)≥μ₁(D), directly from the generalized eigenvalue definition.
- Dilation: μ₁(rΩ)=r^{-2}μ₁(Ω) by viscosity rescaling.
- For the Euclidean ball of radius R, μ₁=π²/(4R²).
- For a rectangular box with side lengths L_i, μ₁=π²/(Σ_i L_i²) (source §2 citing Birindelli–Galise–Ishii arXiv:1803.07362, Theorem 4).
- For every bounded open convex Ω, μ₁(Ω)≤π²/diam(Ω)² (source Proposition 3.1).
- Hausdorff continuity of μ₁ on full-dimensional convex domains (source Proposition 4.4): after a common interior translate, a convergent family lies between (1−ε)Ω and (1+ε)Ω, and monotonicity plus dilation gives continuity.
- Positive continuous boundary-zero eigenfunction on any bounded open intersection of balls of one common radius: Birindelli–Galise–Ishii, *A family of degenerate elliptic operators: maximum principle and its consequences*, arXiv:1612.01700, [primary PDF](https://arxiv.org/pdf/1612.01700), Definition (2.4) of C_R, Theorem 5.3 with H=0, k=1; take the negative of their negative eigenfunction of the smallest-Hessian operator, using λ_min(−D²u)=−λ_max(D²u). This yields exactly the positive principal eigenfunction for μ₁ above. In particular the width-one Reuleaux triangle, represented as the intersection of three open unit balls, satisfies the hypothesis even though its boundary has corners. No general flat-boundary eigenfunction assertion is needed.

## 3. Complete solution of Conjecture 4.1

**Theorem 1.** For any fixed P>0,

    inf{μ₁(Ω): Ω⊂R² bounded open convex, P(Ω)=P}=4π²/P²,

and this infimum is not attained. Rectangles with one side tending to zero and fixed perimeter form a minimizing sequence. Moreover every minimizing sequence, after bounded translations and subsequences, has a line segment of length P/2 as its Hausdorff limit.

Let K=closure Ω, and let R be its minimal enclosing circle radius. We first prove the elementary strict inequality

    P(K)>4R.                                                   (3.1)

The center c of a minimal enclosing circle lies in the convex hull of the compact contact set K∩∂B_R(c). Otherwise a strictly separating direction permits moving c slightly toward the contacts, decreasing all contact distances by a uniform amount, while all points away from the contacts have uniform radius slack; this would contradict minimality. More explicitly, writing c=0, a separating unit direction e has e·x≥η>0 for every contact. By compactness there is a neighborhood of the contacts in K with e·x≥η/2; for small δ, |x−δe|²≤|x|²−δη+δ²<R² throughout that neighborhood. On its compact complement, |x|≤R−γ for some γ>0, so δ<γ also yields strict inequality. Thus the claimed convex-hull condition holds.

Planar Carathéodory gives either two antipodal contacts or three contacts with c in their triangle (the single-contact possibility would force R=0, impossible for full dimension). In the antipodal case choose any third noncollinear point of K. Its triangle perimeter exceeds twice the antipodal distance 2R, by strict triangle inequality for the other two sides; hence its perimeter is >4R. In the nondegenerate three-contact case, consecutive central angular gaps α,β,γ sum to 2π and are each in (0,π] because their triangle contains the center. The perimeter of this inscribed triangle is 2R[sin(α/2)+sin(β/2)+sin(γ/2)]. Concavity of sine gives sin s≥2s/π for 0≤s≤π/2, strictly for 0<s<π/2. At least one angle lies strictly inside this interval, so the sum exceeds 2(α+β+γ)/(2π)=2. Again perimeter >4R. By monotonicity of planar convex perimeter, e.g. the Cauchy width formula, K has perimeter at least the corresponding triangle's perimeter. This proves (3.1).

Since Ω is the interior of K and K⊂closed B_R(c), Ω⊂open B_R(c): an interior point on the circle would have a neighborhood in K extending outside it. Consequently domain monotonicity gives

    μ₁(Ω) ≥ π²/(4R²) > 4π²/P(K)².                             (3.2)

For the opposite infimum bound, take rectangle side lengths ε and P/2−ε, 0<ε<P/2. The perimeter is P, and the prior formula gives

    μ₁=π²/[ε²+(P/2−ε)²] → 4π²/P²  as ε→0.

Strictness in (3.2) proves no full-dimensional minimizer exists. This answers the complete Conjecture 4.1.

For the final assertion, diam(K)≤P(K)/2 for every planar convex body, by taking a diameter pair and comparing boundary arcs or applying perimeter monotonicity to its degenerate segment. Thus after translating one point into the origin, a fixed-perimeter sequence is uniformly bounded. Blaschke selection gives a Hausdorff-convergent subsequence of closures. If its limit had nonempty interior, continuity from the source and perimeter continuity for compact convex planar sets would yield a minimizer, contrary to strictness. A lower-dimensional nonempty convex compact limit is either a point or a segment. Cauchy's perimeter formula extends continuously to these, giving 0 for a point and twice the length for a segment. As perimeter remains P>0, the limit is a segment of length P/2. This also characterizes all possible subsequential limits up to placement.

## 4. Viscosity restriction and one-dimensional rigidity

For the Reuleaux strictness and the next theorem, we establish elementary lemmas to avoid requiring a C² eigenfunction.

**Lemma 2 (directional restriction).** Suppose u is continuous on an open U⊂R² and satisfies −λ_max(D²u)≥λu in viscosity supersolution sense, where λ>0. Its restriction w to any line segment inside U satisfies

    w''+λw≤0

in the sense of distributions on the segment.

Proof. Fix a unit line direction e and orthogonal local coordinates (t,y) around an inside point of the line y=0. A C² function φ(t) touching w from below at t₀ may be made a strict lower touch by replacing it by φ(t)−δ(t−t₀)^4, without changing φ'' at t₀. Minimize u(t,y)−φ(t)+y²/η on a sufficiently small closed coordinate rectangle around (t₀,0). As η↓0, continuity and boundedness force y→0, and strictness of the lower touch forces t→t₀. For small η the minimizer is in the interior: the y-penalty excludes the horizontal edges and strictness/continuity exclude the t edges. The function φ(t)−y²/η plus a constant touches u from below there. The supersolution condition implies in particular −φ''(t)≥λu(t,y), since the largest Hessian eigenvalue is at least its directional e-entry φ''. Passing to the limit proves the one-dimensional viscosity condition for w. The quartic strictification had zero second derivative at t₀.

To pass to distributions without invoking a general viscosity/distribution equivalence theorem, choose locally a C² function F with F''=λw (possible because w is continuous). Then every C² lower test for w+F has second derivative at most zero, by the preceding viscosity inequality. Such a continuous function is concave: if it fell strictly below its interpolating chord on a compact subinterval, subtract a small positive-curvature parabola from that chord (choose φ(t)=line(t)+κ(t−a)(t−b) with κ>0 small), and translate down to touch the function from below at an interior negative minimum of the function minus φ. This lower test has positive curvature, contradiction. Thus (w+F)''≤0 in distributions, proving the lemma.

**Lemma 3 (critical chord equality).** If w∈C([0,1]) is positive on (0,1), w(0)=w(1)=0, and w''+π²w≤0 distributionally on (0,1), then w(t)=c sin(πt) with c>0.

Proof. The negative distribution w''+π²w is a nonpositive Radon measure in the open interval. Let χε be a smooth cutoff equal to 1 on [2ε,1−2ε], zero within ε of either endpoint, with 0≤χε≤1, |χε'|≤C/ε and |χε''|≤C/ε². Test with φε=χε sin(πt)≥0. Then by distributional differentiation,

    ∫ φε d(w''+π²w)=∫ w(t)[2π cos(πt)χε' + sin(πt)χε'']dt.

The bracket is supported within 2ε of the endpoints and bounded by C/ε (use sin(πt)=O(ε) there). Since w is continuous and zero at those endpoints, the right side tends to zero. On any compact subinterval inside (0,1), φε eventually equals the strictly positive function sin(πt). Nonpositivity of the measure then forces its mass on that subinterval to vanish. Thus w''+π²w=0 in distributions. For example, integrating twice or taking the standard distributional solution of this constant-coefficient ODE gives the usual classical sine-cosine solution. Endpoint and positivity conditions yield c sin(πt), c>0.

## 5. Unconditional strict Reuleaux bound

**Theorem 4.** For the interior R of the Reuleaux triangle of width 1,

    μ₁(R)<π².

Let A,B,C be the equilateral triangle's vertices, T the open equilateral triangle they enclose. As stated in the source, R= B₁(A)∩B₁(B)∩B₁(C) is a strictly convex width-one domain; the vertices lie on its boundary and T⊂R. The prior hula-hoop eigenfunction theorem in §2 gives u∈C(closure R), u>0 in R, u=0 on ∂R, a viscosity solution at μ₁(R). Prior Proposition 3.1 gives μ₁(R)≤π². Suppose equality.

For each ray from A through a point of T, the segment from A to its opposite point on the unit circle centered at A is a diameter chord lying in closure R, with its interior in R. To see this directly, put A=(0,0), B=(1,0), C=(1/2,√3/2). Such a ray has direction e=(cosϕ,sinϕ), 0<ϕ<π/3. Its point D=e on the unit circle about A satisfies |D−B|²=2−2cosϕ<1 and |D−C|²=2−2cos(π/3−ϕ)<1. The whole segment (0,D) is inside the two other open disks by strict convexity and continuity from the endpoints, and inside the open disk centered at A; thus it is exactly an interior full unit chord with endpoints on ∂R. The same reasoning is valid for rays from B and C.

Lemma 2 applies to the line restriction along any such diameter; Lemma 3 and boundary-zero data give u(A+t e)=c(e) sin(πt) along every ray through T, and analogously from B. In particular, along each fixed ray through T its second derivative in the radial variable is exactly −π²u.

We now convert this two-family information to a rigorous Hessian identity. On T define the symmetric matrix-valued distribution

    M=−D²u−π²u I.

For every constant unit vector e, Lemma 2 followed by Fubini in coordinates parallel/perpendicular to e shows that eᵀMe is a positive distribution, hence a nonnegative Radon measure. Indeed for each nonnegative smooth compactly supported test, integrate the nonnegative one-dimensional distributional evaluation for every parallel line. Polarization (using e₁,e₂,(e₁+e₂)/√2) makes every component M_ij a signed Radon measure. Its trace τ=M_11+M_22 is nonnegative; the component measures are absolutely continuous with respect to τ since for every Borel set the corresponding matrix is PSD (first obtain this for all rational directions by testing nonnegative functions, hence for every direction by density). In particular write M=A(x) dτ with A(x) symmetric PSD τ-a.e. and tr A=1 τ-a.e. unless τ vanishes. This standard measure decomposition also follows by applying the inequality |M_12(E)|²≤M_11(E)M_22(E) to every relatively compact Borel set E and using polarization. All claims are local on T.

On T let e_A(x)=(x−A)/|x−A| and e_B(x)=(x−B)/|x−B|. We claim both variable-field contractions e_Aᵀ M e_A and e_Bᵀ M e_B vanish as measures. For A, take any smooth test η compactly supported in T, set r=|x−A| and use polar coordinates around A. The definition of the distributional Hessian multiplied by smooth e_A gives

    ⟨Σ_{ij} e_{A,i} e_{A,j} ∂_{ij}u, η⟩
       = ∫ u Σ_{ij} ∂_{ij}(e_{A,i}e_{A,j}η) dx.

For the radial unit field in two dimensions, the double divergence on the right is η_{rr}+2η_r/r. This follows from div e_A=1/r and (e_A·∇)e_A=0. Multiplying by the polar area Jacobian r gives ∂_{rr}(rη). For each polar angle whose ray meets T, η lies compactly within that ray's chord, and u along the ray is an exact sine with second derivative −π²u. Integrate twice by parts along r (no boundary terms), and then Fubini over angles, to obtain

    ⟨Σ e_{A,i}e_{A,j}∂_{ij}u,η⟩=−π²∫uη.

Therefore e_Aᵀ M e_A=0 as claimed. The same calculation at B gives the second zero contraction.

For every x∈T, e_A(x) and e_B(x) are linearly independent, since x is not on the line AB. The two identities imply e_Aᵀ A(x)e_A=e_Bᵀ A(x)e_B=0 τ-a.e.; a positive semidefinite matrix that vanishes quadratically on two independent vectors is zero. This contradicts tr A=1 on any positive τ mass. Hence τ=0 and M=0 on T. Equivalently,

    ∂_{11}u=−π²u,    ∂_{22}u=−π²u,   ∂_{12}u=0

as distributions. Differentiating the first equality in x₂ yields −π²∂₂u=∂₂∂₁₁u=∂₁∂₁₂u=0. Similarly the second differentiated in x₁ yields ∂₁u=0. Distributional first derivatives both zero on the connected open triangle imply u constant there; its diagonal Hessian equation then forces u=0. This contradicts strict positivity. We conclude μ₁(R)<π² without any interior smoothness assumption.

This argument establishes precisely the missing strictness of the source Proposition 3.3. The two-family measure step is necessary: merely using an almost-everywhere Alexandrov Hessian identity would not exclude singular Hessian components.

## 6. Complete solution of Conjecture 4.2

**Theorem 5.** For every d>0 there exists a bounded nonempty open convex planar domain Ω of diameter d minimizing μ₁ among all such domains. A minimizer can be chosen to have constant width d.

Let m denote the infimum. Positivity of m follows from Jung's inequality and domain monotonicity/ball formula (or just a fixed-radius ball containing all translated diameter-d bodies). Scaling of Theorem 4 gives a legitimate full-dimensional competitor R_d with μ₁(R_d)<π²/d², so m<π²/d².

Let Ω_n be any minimizing sequence. Translate closures so they lie in a common fixed closed disk, using diameter d. Blaschke selection gives a subsequence of K_n=closure Ω_n converging in Hausdorff distance to a nonempty compact convex K with diam(K)=d. If K has empty interior, it is a segment of length d (not a point since d>0). The source Proposition 4.5 already proves that a planar convex shrinking sequence with diameter→d and area→0 has μ₁→π²/d². One may see it directly here by rotating the limit segment horizontal: K_n fit inside rectangles whose horizontal side length tends to d and vertical width tends to zero, with infinitesimal enlargement so the open rectangle contains Ω_n. By domain monotonicity and the rectangle formula, liminf μ₁(Ω_n)≥π²/d². The reverse upper follows from Proposition 3.1. This contradicts the strict upper bound m<π²/d².

Therefore K is full-dimensional; Ω=int K is a nonempty bounded open convex domain with diameter d. By source Proposition 4.4 Hausdorff continuity, μ₁(Ω)=lim μ₁(Ω_n)=m. Thus the minimizer exists. This is the original Conjecture 4.2, with the source's own remaining compactness argument now unconditional.

For the constant-width choice, use the standard planar diametrical completion theorem: any compact planar set of diameter d is contained in a compact convex body K' of constant width d. Since Ω⊂int K' (an interior point of a smaller set remains interior in the containing convex set), domain monotonicity gives μ₁(int K')≤μ₁(Ω)=m. Its diameter remains d, hence equality by definition of m. Thus some minimizer is of constant width. This does not identify it with a Reuleaux triangle.

## 7. Exact scope and prior

The original paper explicitly proves the conditional Reuleaux strictness assuming C² and identifies that as the obstacle to the diameter existence conjecture. It separately conjectures perimeter nonattainment and the thin-rectangle minimizing sequence. Our two answers concern exactly those statements, not the third conjecture about the shape of a diameter minimizer. The circumradius lower bound is classical planar convex geometry proved directly here; the key missing step for diameter existence is the viscosity/distributional strictness argument. The source's prior positive-eigenfunction, ball/rectangle and Hausdorff-continuity theorems are explicitly credited.

Conventional primary-source searches on 26 December 2026 for exact arXiv ID and title, Conjectures 4.1/4.2, Reuleaux truncated Laplacian strictness and perimeter/circumradius eigenvalue found the original paper, cited precursor and bibliographical material but no matching later proof. Exact repository searches for 2003.12107, Parini Rossi Salort Reuleaux and truncated Laplacian Reuleaux returned no matches. This is not exhaustive and first-publication priority is unresolved.
