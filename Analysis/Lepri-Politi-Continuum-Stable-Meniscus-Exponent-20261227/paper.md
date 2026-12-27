# Exact meniscus exponent for the continuum partially reflected stable-flight reservoir model

Internally audited manuscript, 27 December 2026. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. No physical apparatus, microscopic limit, or priority claim.

## 1. Source and exact scope

S. Lepri and A. Politi, *Density profiles in open superdiffusive systems*, PRE 83 (2011)030107, DOI10.1103/PhysRevE.83.030107, arXiv:1012.0423 https://arxiv.org/pdf/1012.0423. Equations (1)–(2) give the lattice jump law proportional to |m|^{-1−α} and an external-reservoir stationary master equation. The paragraph before Eq(5) explicitly weights every flight path by r^k where k is the number of reflections at either wall, and calls for similar treatment of reservoir source terms, not writing all source or special lattice endpoint formulas. Eq(4) defines a meniscus exponent in the continuum profile, and Eq(5) conjectures μ=α/2+r(α/2−1) from numerical evidence for reflecting coefficient r. We rigorously compute a different exponent for the natural continuum image-kernel model with precisely these specular reflection weights and reservoir terms given by the reversing wall-absorption rates. This is a continuum theorem, not a proof of convergence of their specific lattice model or the microscopic oscillator chain, nor a claim for Lévy walk crossing-density rather than landing-density. Restrict 1<α<2 and 0≤r<1 (physical positive reflection and nonzero killing); no r=1 stationary model claim, no negative signed-reflection claim.

The r=0 absorbing stable case and its α/2 exponent are prior and explicitly cited in original. Fractional powers x_+^β and their beta/gamma evaluations are classical; we derive the precise ratio below. Existing positive reflection operator work, e.g. *The Fractional Laplacian with Reflections*, DOI10.1007/s11118-023-10111-7, and *Stable processes with reflections*, DOI10.1016/j.spa.2025.104654, concerns reflected processes under differing return mechanisms; our kernel is explicitly defined and no universal equivalence asserted. Source 2019 review DOI10.3389/fphy.2019.00159 Eq29 repeats linear conjecture; 2013 exact Levy walk solution by Dhar-Saito-Derrida treats r=0. Current exact live repository search 1012.0423 returned zero. Conventional focused searches for Lepri–Politi meniscus arcsine formula and partially reflected stable boundary exponents found source, review and other reflection operators but no exact formula matching this model. Specialty/current priority incomplete. No claim first disproof of original discrete continuum-limit conjecture.

## 2. Exact model and theorem

Set interval I=(0,1), suppress the common positive stable-generator coefficient. In unfolded line the kth unit interval (k,k+1), k∈Z, folds to I via the inverse image
z_k(y)=k+y for even k, k+1−y for odd k, 0<y<1.
Starting at x∈I a jump to z_k crosses |k| walls to arrive at folded y. Surviving each crossing with probability r gives the symmetric image kernel

J_r(x,y)=Σ_{k∈Z} r^{|k|}|x−z_k(y)|^{-1−α}.

At r=0 only k=0 survives, also convention 0^0=1. Symmetry: even k have translation images paired ±k with same weight, odd reflections depend on x+y. At k=−1 the term is r(x+y)^{-1−α}; k=1 is r(2−x−y)^{-1−α}. All further terms uniformly bounded on the square since distances bounded away from zero and summable |k|^{-1−α}. In particular J≥|x−y|^{-1−α} and J≤C|x−y|^{-1−α} since x+y,2−x−y≥|x−y|.

Define left/right killing rates (from interior flight paths) by
K_0(x)=(1−r)/α Σ_{m≥0}[r^{2m}(x+2m)^{-α}+r^{2m+1}(2m+2−x)^{-α}],
K_1(x)=K_0(1−x), K=K_0+K_1.

Indeed the jth wall (j≥1) encountered by an unfolded flight is its first failure with probability (1−r)r^{j−1}; for a leftward jump j odd hits left, j even right, threshold distance x+j−1, and for rightward jump j even hits left, j odd right, threshold j−x. Integration of length tail ℓ^{-1−α} gives threshold^{-α}/α. This exactly accounts for killed trajectories; reflected and killed rates are associated to the same weighting as source Q. Reservoir terms are chosen by reversing killed wall paths, equivalent to the symmetric detailed balance normalization in which equal reservoirs of unit value yield a constant unit profile. Mathematically fix cold left value0, hot right value1, and define u as the weak variational solution of

A_r u(x)=K_1(x),  A_r f(x)=PV∫_I (f(x)−f(y))J_r(x,y)dy+K(x)f(x).

This definition fixes the continuum source convention precisely; if both reservoir values1, right side K gives u=1. At r=0 it reduces to the absorbing interval FDE with right source (1−x)^−α/α, mirroring the original source's left injection.

**Theorem.** There is a unique finite-reservoir-energy weak solution u, 0≤u≤1, and u(x)=1−u(1−x) a.e. Its cold-boundary exponent is
β=α/2−π^{-1}arcsin(r sin(πα/2)).
There are c,C,δ>0 such that for a.e. 0<x<δ,
c x^β ≤ u(x) ≤ C x^β.
Thus log boundary exponent is β (with the natural interior representative if one invokes interior regularity; the essential limit suffices), and the hot deficit is comparable to (1−x)^β by symmetry. For 0<r<1, β is strictly larger than the line in source Eq(5) and strictly between α−1 and α/2; equality at r=0 and the formal r↑1 endpoint α−1. No leading prefactor or exact boundary equivalent claimed. The theorem resolves the continuum exponent rather than the discrete-to-continuum problem.

## 3. Variational well-posedness and comparison

Define energy
E(u)= 1/2 ∫_I∫_I (u(x)−u(y))² J_r(x,y)dxdy + ∫_I[K_0(x)u(x)²+K_1(x)(u(x)−1)²]dx.
All irrelevant common factors canceled. Its formal first variation divided by2 is precisely the stated weak equation. Let ℓ(x)=x be a smooth finite-energy reference: difference integral finite because α<2 and J≤C|x−y|^{-1−α}; K_0~((1−r)/α)x^{-α} near0 and bounded at1, K_1 symmetric. Thus weighted boundary energy finite. Set Hilbert space H of real v with norm² 1/2∫∫(v(x)−v(y))² J+∫K v² finite. Since K uniformly bounded below by positive constant for fixed r<1, this controls L². Completeness follows from L² completeness, almost everywhere subsequence and Fatou for the two quadratic norms (or closedness of difference and multiplier maps). Energy space of reservoir profiles is exactly ℓ+H by elementary square inequalities. On this affine space the energy is coercive strict positive quadratic in v plus bounded linear term from reference and weighted deviations, so Hilbert space Riesz or direct minimization gives unique u. Equivalently for φ∈H,
1/2∫∫(u(x)−u(y))(φ(x)−φ(y))J+∫[K_0 u+K_1(u−1)]φ=0.
All terms finite by Cauchy–Schwarz in weighted norms. Clip u to [0,1]; pair Lipschitz contraction and pointwise weighted squared distances lower energy and maintain affine admissibility, so uniqueness gives 0≤u≤1. Reflection x↦1−x interchanges K_i and preserves J, so uniqueness gives u(x)=1−u(1−x).

Localized weak comparison is elementary. If a barrier w∈H^{α/2}(I) satisfies finite homogeneous K_0-weighted energy near cold, dominates u on complement of a small cold strip, and A_r w≥K_1 on the strip in weak sense, test difference by (u−w)_+ supported on strip. This positive part belongs H: pair energy by Lipschitz clipping, near cold both u and w have finite K weighted norm, and away from cold the test is zero. Then (a−b)(a_+−b_+)≥|a_+−b_+|² plus K term gives nonpositive norm squared, hence u≤w. Similarly for subsolution w and test (w−u)_+. This also works for a compactly supported smooth interior subsolution with support away from either endpoint. In particular u is bounded below by a positive constant on any fixed compact interior interval J: choose smooth nonnegative bump ψ compactly supported inside I, positive on J; A_rψ bounded above on its support since kernel locally direct and other images smooth away walls, and outside support A_rψ≤0. K_1 has a positive minimum on support (direct term), so sufficiently small multiple of ψ is a global subsolution, with all terms finite (the residual near boundary may be bounded and test integrable). Comparison gives claim. No Harnack theorem needed.

## 4. Mellin power coefficient on half-line

Write A^+_r f=PV∫_0∞(f(x)−f(y))|x−y|^{-1−α}dy+∫_0∞(f(x)−r f(y))(x+y)^{-1−α}dy. This is direct restricted fractional operator plus reflected-return correction; equivalently direct+reflected conductance and killing (1−r)x^-α/α. For f(x)=x^γ, 0<γ<α, homogeneity gives A^+_r f(x)=x^{γ−α}(I_γ−r B_γ), with
B_γ=∫_0∞ t^γ/(1+t)^{1+α}dt=Γ(γ+1)Γ(α−γ)/Γ(α+1),
I_γ=PV∫_0∞(1−t^γ)|1−t|^{-1−α}dt+1/α.

Integration by parts on either side of1, using derivative of sign(t−1)|t−1|^{-α}, shows
I_γ=(γ/α)∫_0^1 [t^{γ−1}−t^{α−γ−1}](1−t)^{-α}dt.
The endpoint at0 cancels 1/α, at∞ vanishes γ<α, and the two near1 boundary terms cancel to O(ε^{2−α}), because leading difference linear and α<2. In the transformed upper interval t↦1/t, the altered common cutoff differs by O(ε²), again yielding O(ε^{2−α}). Difference integral converges at1 by cancellation and both exponents positive at0. By ordinary beta identity initially for α<1 or, with fixed γ∈(0,α), analytic continuation in the beta second argument z from Re z>0 to Re z>−1 (difference cancels leading at1), the integral is B(γ,1−α)−B(α−γ,1−α). Thus using Euler reflection Γ(z)Γ(1−z)=π/sinπz,
I_γ/B_γ = [sinπ(α−γ)−sinπγ]/sinπα
= sinπ(α/2−γ)/sin(πα/2).
This holds also integer singular gamma arguments by continuity of the integrals. Consequently A^+_r x^γ = B_γ [sinπ(α/2−γ)/sin(πα/2)−r] x^{γ−α}.

For 1<α<2, physical root β in (α−1, α/2] given above is unique there, derivative of sine term strictly negative on this branch (cosπ(α/2−γ)>0). Pick η>0 sufficiently small with β+η<α and cos still positive, so coefficient at β is zero and at β+η strictly negative. Because asin is strictly convex on positive arguments, for 0<r<1, asin(r sinπα/2)<r asin(sinπα/2)=rπ(1−α/2), proving discrepancy with the linear Eq(5).

## 5. Transfer of power barriers to finite interval

Near cold x=0, J_r(x,y)=|x−y|^{-1−α}+r(x+y)^{-1−α}+bounded kernel; right reflection k=1 is bounded for x<1/4, all other images uniform. K(x)=(1−r)x^{-α}/α+O(1) there, and hot source K_1(x) bounded and positive. Let v_γ be any bounded smooth-away-from-zero nonnegative finite interval function equal to x^γ near0; use γ=β or β+η. Then
A_r v_γ(x)=A^+_r x^γ+O(1) as x↓0.
Indeed differences in images/killing contribute O(1), and replacing v_γ away from cold by power x^γ and extending halfline differ only at y≥a fixed positive cutoff. For x near0, those kernels are bounded by C y^{-1−α} at∞, integral against 1+y^γ finite precisely γ<α. All O(1) terms uniform near0 for fixed parameters. Hence A_r vβ=O(1), and A_r v_{β+η}=−c_η x^{β+η−α}+O(1), c_η>0.

Choose smooth positive-away-from-zero upper barrier w_+(x) equal to x^β−x^{β+η} near0 (positive there), smoothly extended to a strictly positive bounded function on every [δ,1], e.g. constant near1. It has A_r w_+≥c_η x^{β+η−α}−C→+∞ as x↓0. Choose sufficiently small δ so A_r w_+≥sup_{x<δ}K_1+1, then choose multiplier C≥1 large so C w_+≥1≥u on [δ,1]; multiplication preserves upper inequality. Upper comparison gives u≤C x^β near0.

Choose lower barrier w_−≥0 equal to x^β+x^{β+η} near0, supported inside [0,1/2] by a smooth nonnegative cutoff, and smooth except0. A_r w_−≤−c_η x^{β+η−α}+C→−∞. Shrink δ so A_r w_−≤0<K_1 for x<δ. On exterior of strip, w_− supported in compact [δ,1/2] and bounded; the smooth bump lower bound from §3 gives u≥c'>0 on that compact. Choose positive multiplier c small so c w_−≤u throughout complement (outside support zero). Subcomparison gives u≥c x^β near0.

We justify the barrier weak tests explicitly at the singular endpoint. For γ≥β>α−1>(α−1)/2, any cutoff-power belongs H^{α/2}(I) and has finite ∫_0^δ x^{-α}x^{2γ}dx because 2γ−α>−1. Pair seminorm near0: restrict 0<y<x<δ, use y=tx to reduce to product ∫_0^δ x^{2γ−α}dx times ∫_0^1(1−t^γ)^2(1−t)^{-1−α}dt, finite since α<2. Smooth extension elsewhere preserves membership; J≤C direct. The homogeneous weighted energy of upper barrier can diverge near hot endpoint but test is supported on cold strip where weighted energy finite, so no unjustified global homogeneous membership. To identify pointwise A_r w against these localized tests, truncate direct PV at |y−x|>ε. Uniform in ε for x near0, this term is bounded by C(1+x^{γ−α}): on |y−x|<x/2 use symmetric cancellation of first derivative and bound second derivative C x^{γ−2}, integrate |y−x|^{1−α}; on complement scale y/x, or use the power growth and bounded tails, obtaining C x^{γ−α}. Reflected and killing terms likewise bounded by C(1+x^{γ−α}) using x+y kernel scaling. This bound is integrable against φ∈H supported near0 by Cauchy–Schwarz with weight x^-α and ∫ x^{2γ−α} finite. Thus dominated convergence identifies actual weak action with PV pointwise integral, while double-form integral converges by energy Cauchy–Schwarz. All comparison tests legitimate without assuming pointwise regularity of u. This proves two-sided a.e. asymptotics and exact essential log exponent. Reflection symmetry gives hot endpoint. The source's density exponent prediction is therefore not the exact exponent of this explicit continuum specular reflection reservoir model. Whether the original finite-lattice realization converges to this operator with precisely these source terms remains separate.

No commercial, hardware, full fractional-Navier–Stokes or microscopic heat-conduction assertions. 