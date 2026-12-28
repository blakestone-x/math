# Positive magnetic Robin rectangles: sharp strong-field minimum and exact collapsing width

Internally audited theorem: two independent mathematical cold audits passed; historical priority provisional. No current named conjecture solve claim. Tuyen Vu arXiv:2608.03843v1 https://arxiv.org/html/2608.03843v1 Eq(4) had the positive Robin quadratic form, although called nonhomogeneous Neumann, and Conjecture 1 asserted square minimization at all constant fields. **The author substantially revised this paper on December 8, 2026**: arXiv:2608.03843v2 https://arxiv.org/pdf/2608.03843v2 pp1–2, Eq(1), Theorem1, explicitly studies genuine magnetic Neumann (no boundary term) and proves the square is the unique maximizer for weak fields. Thus the old Robin minimization conjecture is superseded, not an unresolved question in the current source. The present theorem is independent sharp optimization of the positive Robin model, inspired by the literal old form; do not describe it as disproving the current Vu theorem. It is also different from the magnetic Dirichlet rectangle problem of Krejčiřík.

**Mandatory direct prior:** [He WRS-P005861-v1](https://worldresearchstate.com/research/papers/WRS-P005861/v/1/) already proves the exact fixed positive Robin parameter coefficient and optimal width under fixed area/perimeter and the old-v1 negative answer; explicitly excludes moving parameter joint limits. The distinct theorem here is only the uniform moving σ_B/√B→0 extension, even vanishing or diverging σ. See [priority editorial](Prior-Editorial.md). No fixed-parameter novel claim.

## 1. Statement

Fix either an area A>0 or a perimeter P>0. Consider planar rectangles with that area or perimeter. For B>0 and σ>0 define

λ(B,σ;R)=inf_{u∈H¹(R),u≠0} [∫_R |(−i∇−A_B)u|²+σ∫_{∂R}|u|²]/∫_R|u|²,

where curl A_B=B; use Landau gauge A_B=(-By,0) after orienting the short side in y. The form is gauge invariant. The sign B<0 has the same spectrum by complex conjugation.

Let B→∞ and allow arbitrary positive σ=σ_B with σ_B/√B→0. Define

b_*=(12σ/B²)^{1/3},    E_*=3σ/b_* = 3·12^{-1/3} σ^{2/3}B^{2/3}.

Then under either area or perimeter normalization,

inf_R λ(B,σ;R)=(1+o(1))E_*.

Furthermore, if b≤a are the short and long sides of asymptotically optimal rectangles (λ/E_*→1), then necessarily b/b_*→1. Conversely b/b_*→1 suffices for asymptotic optimality. Thus the sharp width and energy hold for every moving positive Robin parameter with σ/√B→0, including fixed σ, arbitrarily vanishing σ, and increasing σ=o(√B). For fixed σ>0 the square has energy at least cB, eventually strictly above the optimized rectangle. For every fixed B,σ>0 the minimum over rectangles is attained, by continuity and divergence as b↓0. No finite-field unique optimizer claim.

## 2. Elementary upper and coarse magnetic lower

Orient R=[0,a]×[−b/2,b/2]. The constant real trial in the Landau gauge gives exactly

λ≤B²b²/12+2σ/b+2σ/a.                                      (1)

Choose b=b_* for large B; then a=A/b or a=P/2−b, respectively, with a≥b. Since σ=o(√B), b_*=o(B^{-1/2}), so b/a→0 in both normalizations. The first two terms in (1) equal E_* at b_*, and the last is o(E_*). Indeed B² b_*³=12σ, so B²b_*²/12=σ/b_*.

We will use the uniform coarse Neumann lower bound, valid for every rectangle with a≥b:

inf_{||u||₂=1} ∫ |(−i∇−A_B)u|² ≥ c min(B,B²b²).          (2)

Here c>0 absolute. Proof: put s=min(b,B^{-1/2}) and partition each side of length d≥s into floor(d/s) equal intervals, each length in [s,2s]. Neumann bracketing on those rectangles gives the lower bound by the least magnetic Neumann energy of a cell. Scaling lengths by s reduces to rectangles each side in [1,2] and uniform field t=Bs²∈(0,1]. Their lowest Neumann energy is ≥c t², uniformly over these parameters. To justify uniformity without a specialized asymptotic theorem, below is a direct compact-cell argument.

On a [1,2]-side rectangle use centered A1=(-y,0) and choose a smooth compactly supported real stream function ψ in its central fixed square, with ∫ψ nonzero, define F=(-∂yψ,∂xψ). Then F has zero divergence and zero normal boundary, L² norm bounded, and |⟨A1,F⟩|=|∫ψ| bounded below independently of cell dimensions (by integration by parts; sign immaterial). For normalized u and kinetic energy q=||(-i∇−tA1)u||², write u=c0+v with c0 its spatial average. Uniform rectangle Neumann Poincaré gives ||v||≤C(||∇u||)≤C(√q+t). If q≥t², lower already. Otherwise ||v||≤Ct, hence for small t, |c0| bounded below since 1=area|c0|²+||v||². Testing kinetic vector against F and using ∫∇u·F=0 gives √q ||F||≥ t |c0| |⟨A1,F⟩|−Ct||v||≥c't for small t. For t bounded away from zero, the form family is continuous under affine transformation to the unit square, uniformly elliptic on the compact dimension/field parameter set. Its first eigenvalue is strictly positive: if zero, nonzero H¹ solution satisfies (-i∂j−tA1,j)u=0, whose distributional commutator is nonzero scalar t times u, contradiction. Compactness gives a positive uniform minimum there. This proves cell lower c t² for all t∈(0,1], and scaling gives (2). Boundary traces are not used in (2), so it also lower-bounds the positive Robin energy.

## 3. All potentially optimal shapes are in the thin-width scaling window

Let b be the short side of any rectangle with λ≤C E_* for fixed C. From (2),

min(B,B²b²)≤C' E_*.

Since E_*/B=3·12^{-1/3}(σ/√B)^{2/3}→0, eventually b<B^{-1/2} and b≤C'' b_*. In particular σ b≤C σ b_*→0, since σ b_*=12^{1/3}(σ/√B)^{4/3}.

In Landau gauge the transverse derivative is ordinary −i∂y. Dropping the nonnegative longitudinal kinetic and both short-edge boundary terms, apply the one-dimensional Robin Rayleigh inequality on [−b/2,b/2] in every x slice. It gives λ≥μ(b,σ), the lowest eigenvalue of −d²/dy² with positive Robin σ at both ends. Explicitly μ=k² with k tan(kb/2)=σ, 0<kb/2<π/2. For σ b→0 this gives μ=(2σ/b)(1+O(σ b)) by Taylor expansion of tan, uniformly along such sequences. Hence λ≤C E_* implies b≥c' b_*. We have proved uniformly on all potentially optimal rectangles

c_C b_*≤b≤C_C b_*.                                       (3)

For existence at individual fixed B,σ, the same transverse inequality tends to infinity as b↓0, and continuous dependence on positive side lengths follows by affine transformation of the forms to a fixed square, hence compactness of bounded sublevel sets on the normalization family.

## 4. Sharp magnetic lower on thin rectangles

We establish uniformly in (3) that the magnetic Neumann kinetic part alone is bounded below by

(1−o(1)) B² b²/12.                                        (4)

Let L0=B^{-1/2}. For large B the long side a≫L0 under either normalization. Partition it into floor(a/L0) equal intervals with lengths L∈[L0,2L0]; retain full transverse width b in each cell. Then b/L→0 and BLb→0 by b=O(b_*)=o(B^-1/2). It is enough by Neumann bracketing to prove (4) for a single rectangle Q=(0,L)×(−b/2,b/2), uniformly in these parameters, with gauge A_B=(-By,0).

Let d=Lb be the cell area, u normalized, q its cell kinetic, c0 its average, v=u−c0. The elementary rectangle Poincaré inequality gives

||v||≤(L/π)||∇u||≤C L(√q+Bb).

If q≥B²b²/12 the desired lower is immediate. Otherwise ||v||≤CBLb=o(1) and |c0|sqrt(d)=sqrt(1−||v||²)=1−o(1), uniformly.

Choose real Lipschitz cutoff χ(x) with values in [0,1], zero at x=0,L, one on [b,L−b], |χ'|≤1/b. Let ψ(x,y)=χ(x)(b²/8−y²/2) and F=(−∂yψ,∂xψ)=(χ y, χ'(b²/8−y²/2)). This divergence-free L² vector has zero normal trace on all four sides (ψ constant zero on the boundary); thus ∫∇u·F=0 for all H¹ u, by integration by parts, either weakly or through approximation. Its norm and A_B pairing obey

||F||² = (∫χ² dx) b³/12 + (∫|χ'|² dx) ∫_{−b/2}^{b/2}(b²/8−y²/2)² dy
      = L b³/12 [1+O(b/L)],

|⟨A_B,F⟩|= B(∫χ dx)b³/12
      = B L b³/12 [1+O(b/L)].

Indeed first x integral is L+O(b); second is O(1/b); the polynomial squared transverse integral is O(b⁵), so error O(b⁴). Consequently |⟨A_B,F⟩|/(sqrt(d)||F||)=Bb/√12·(1+O(b/L)). Testing the kinetic vector against F and separating constant/mean-zero pieces yields

√q ≥ |c0| |⟨A_B,F⟩|/||F|| − ||A_B||∞||v||
    ≥ Bb/√12(1−o(1)).

The error is o(Bb) because ||v||=o(1). This proves the uniform (4) on every cell, hence on the full rectangle by summing weighted cell inequalities for arbitrary global u. The coefficient 1/12 is exactly the thin-strip transverse moment; the divergence-free test prevents incorrectly allowing a gradient to cancel the bulk magnetic potential.

## 5. Add the full leading transverse Robin contribution

The kinetic lower and transverse Robin lower cannot simply be added because both use the transverse derivative. Split off a vanishing fraction of the kinetic. Let δ=(σ b_*)^{1/2}; eventually 0<δ<1, δ→0, and σ b/δ→0 uniformly in (3). In the chosen gauge,

q_R[u]+σ∫_{∂R}|u|²
 ≥ (1−δ) q_R[u] + δ∫_R |∂y u|² + σ∫_{two long sides}|u|².

The first term is bounded below by (1−o(1))B²b²/12 times ||u||² by (4). The last two terms, sliced in x, give the one-dimensional Robin eigenvalue δ μ(b,σ/δ)=(2σ/b)(1+O(σ b/δ)), hence

λ≥ (1−o(1)) [B²b²/12+2σ/b]                             (5)

uniformly for all potentially optimal shapes. All errors are relative to the natural scale E_*, even if E_* itself vanishes as σ varies.

Combining (1) and (5), put t=b/b_*. Then λ/E_*≥(1−o(1))(t²+2/t)/3, uniformly in the compact away-from-zero t range (3). The positive function (t²+2/t)/3 uniquely minimizes at t=1, with value one (factor t²+2/t−3=(t−1)²(t+2)/t). The trial at t=1 gives the matching upper. Thus convergence of the minimum and the full near-minimizer characterization follow. Conversely any t→1 gives upper→1, since b/a→0, and the global lower already shown.

For the fixed square under the same normalization, (2) gives lower cB for large B. Since E_*/B→0, the square cannot minimize, even in the old literal positive Robin model σ=1.

## 6. Priority and exact scope

Primary v1 source form (4) is positive Robin, despite wording; primary v2 December8 explicitly replaces it with true Neumann and proves weak-field maximization. No claim about v2 strong-field maximization. True Neumann minimization is trivially zero infimum over arbitrarily thin rectangles and has no positive width scale. Dirichlet shape optimization is a different problem.

Relevant direct priors:
- Vu v2 itself identifies the *fixed-domain weak-field Neumann* B² coefficient with torsion (Eq(4) torsion problem and Theorem1). Our thin-cell divergence-free stream function is the elementary torsion/Hodge mechanism, not a first weak-field coefficient theorem.
- Krejčiřík, *Is the Optimal Magnetic Rectangle a Square?*, J. Geom. Anal.36 (2026) 116, DOI10.1007/s12220-026-02356-6 https://link.springer.com/article/10.1007/s12220-026-02356-6 concerns Dirichlet weak-field square minimization.
- *On Shape Optimization with Large Magnetic Fields in Two Dimensions*, arXiv:2509.08412 / J. Geom. Anal. DOI10.1007/s12220-026-02363-7 https://link.springer.com/article/10.1007/s12220-026-02363-7 proves strong-field Dirichlet near-optimal rectangles tend toward square, opposite boundary condition.
- Laugesen, *The Robin Laplacian — Spectral conjectures, rectangular theorems*, arXiv:1905.07658, nonmagnetic Robin shape prior.
- Lotoreichik and related authors, *On the isoperimetric inequality for the magnetic Robin Laplacian with negative boundary parameter*, arXiv:2108.05256, negative Robin and maximization/moderate fields, different regime.
- *Counterexample to Strong Diamagnetism for the Magnetic Robin Laplacian*, DOI10.1007/s11040-020-09350-6, fixed disc and negative Robin strong coupling, different question.

Conventional exact-ID + magnetic Robin rectangle minimization, strong fields thin width/2/3 searches returned these related works, no direct matching sharp positive-Robin shape/width theorem found. Repo exact2608.03843 code search zero. Direct WRS located the exact He fixed-parameter prior above; Diderot and conventional moving-parameter search clear. Historical priority provisional. No first general magnetic thin-domain theorem, no general planar-domain shape claim, no device performance, and no claims for σ comparable to or above √B.
