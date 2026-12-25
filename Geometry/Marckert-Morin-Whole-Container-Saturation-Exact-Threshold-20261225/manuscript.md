# Whole-container saturation in the area-tilted affine-perimeter problem: an exact general variational threshold, a curvature-distribution criterion, and arbitrarily late saturation near the disk

Research manuscript, December 25, 2026. The exact prior proof (26,217 UTF-8 bytes, SHA256 3f47938894d6c01de5a5bbfdc45c2812a3284423bb365e035501a3a4294b9c3d) passed two independent internal mathematical cold audits, documented in Marckert-Morin-Whole-Container-Saturation-Director-Independent-Cold-Audit-20261225.md and Marckert-Morin-Whole-Container-Saturation-Exact-Threshold-Independent-Taranenko3-Cold-Audit-20261225.md. This revision adds audit/priority documentation and the equivalent support-function reading of (3), not a new mathematical argument. The deterministic functional is that of Marckert–Morin [1, §1.3], and their probabilistic Theorem 1.19 establishes conditional monotonicity after saturation occurs. The companion [2] gives their general-domain conjectured logarithmic asymptotic and whole-hull conditional LDP with unique shape. The present distinct result determines when the shape fills the entire container, including an explicit threshold on all C² positively curved support functions and counterexamples to any claim that positive continuous curvature or even proximity to the disk forces uniformly prompt saturation. The classical support-function representation of affine perimeter, its concavity properties, mixed area, and Brunn–Minkowski are prior tools. No new first claim for the source's solved bi-pointed case, disk case, or conditional monotonicity. No machine verification or external priority assertion.

## 1. Main result and notation

Let K be any full-dimensional compact convex body in R², not necessarily smooth. Write h=h_K for its support function on the circle, A=|K|>0 for its area, and L for affine perimeter, in its standard normalization. Let S_K=h''+h denote the distributional radius-of-curvature measure on the circle (a finite nonnegative measure); decompose

    S_K = r dθ + σ_s,

where r≥0 is the absolutely continuous density with respect to the usual angle measure dθ on [0,2π), and σ_s the singular part. Standard planar affine perimeter formula [3, §4, Proposition 4.2 and preceding formula] gives

    L=L(K)=∫ r^{2/3} dθ.                            (1)

For any compact convex C⊂K put Φ_λ(C)=L(C)^3 |C|^λ, λ≥0, with the same convention at λ=0 as in [2]. We call K saturated at λ if K itself maximizes Φ_λ over convex subsets C⊂K. Let

    λ_c(K)=inf{λ≥0: K is saturated at λ},

with inf ∅=+∞. If the set is nonempty it is a closed upper ray, since for each fixed C⊂K with positive Φ, increasing λ weakly favors the maximal area K and continuity gives the closedness. We also prove this exact structure below from the threshold formula. An affine transformation of K does not change λ_c because area is scaled by the absolute determinant and L³ by the same factor [1, §1.3]. Thus unit area is not necessary.

**Theorem A (all convex bodies).** If any of the following holds, then λ_c(K)=∞:

(i) σ_s is nonzero;

(ii) r vanishes on a set of positive angle measure;

(iii) r>0 a.e. but q=r^{-1/3} is not integrable.

In the remaining case S_K=r dθ, r>0 a.e. and q∈L¹, we have L>0. For each proper nonempty compact convex subset D⊊K define

    Δ_K(D)=∫ (h_K−h_D) r dθ >0,
    Γ_K(D)=∫ q r_D dθ − L,

where r_D is the absolutely continuous curvature density of D, and Γ_K(D)=+∞ if its nonnegative integral is infinite. Then

    λ_c(K) =
       max( 0, (2A/L) sup_{D⊊K} Γ_K(D)/Δ_K(D) ).      (2)

In particular λ_c may still be infinite in this remaining case. If it is finite, saturation holds exactly for λ≥λ_c, including equality. For every λ>0 the maximizing body is unique, as in [2]; at λ=0 the separate uniqueness theorem is due to Bárány [4]. Thus the statement concerns the actual maximizing shape, not just K sharing its objective with another body.

**Theorem B (explicit continuous-curvature criterion).** Suppose h∈C²(S¹) and its radius r=h+h'' is strictly positive everywhere. Define the continuous q=r^{-1/3}. For any λ≥0, K is saturated if and only if the periodic distribution

    μ_λ = (λ/A) r dθ + (2/L)(q''+q)                  (3)

is nonnegative (equivalently a finite nonnegative Borel measure). If ν=q''+q is not a finite signed measure, then λ_c=∞. Otherwise write its Jordan negative part ν_-. For this case λ_c is finite precisely when ν_- is absolutely continuous with respect to r dθ with essentially bounded density, and

    λ_c(K)=(2A/L) || dν_-/[r dθ] ||∞,               (4)

with value ∞ when the domination condition fails. In particular, if h∈C⁴ and r>0, then

    λ_c(K)=(2A/L) max_θ [ −(q''(θ)+q(θ))/r(θ) ]_+ . (5)

Equivalently, (3) says that q+(λ L/(2A))h_K is itself a support function: its distributional radius of curvature equals (L/2)μ_λ. At λ=0 this is precisely the classical elliptic-type criterion q support, and its planar saturation equivalence is prior (Bárány–Prodromou 2006, as explicitly summarized by Schneider 2014 [6]; monotonicity also due to Leichtweiß and Lutwak). Thus no new claim for that zero-tilt characterization, but (3) extends it to a positive area tilt. Formula (5) is a computable finite threshold for every such smooth K, including nonsymmetric ones. For a C² positively curved K, a negative singular component of q'' rules out *any* finite threshold. The threshold is affine-invariant as a scalar even though the coordinate formula is expressed using Euclidean normal angle.

**Theorem C (regularity and nonuniformity).** There is a centrally symmetric body with C² support function and positive continuous radius of curvature whose λ_c is infinite. There is also a sequence of origin-symmetric C∞ strictly positively curved bodies with support functions converging to the unit-disk support in C² but whose finite thresholds tend to infinity at an explicit linear rate. Thus no bounded saturation threshold can be inferred from arbitrary C² proximity to the disk. These examples are constructed in Section 5.

The term h∈C² and r>0 is equivalent to a C² boundary with everywhere positive continuous Euclidean curvature: the normal-angle parametrization of the strictly convex boundary has tangent derivative r u_perp, so arclength gives curvature 1/r, continuous positive. We use this equivalence only for interpreting the examples; the explicit hypotheses in (3) are on the support function and radius.

## 2. Universal obstructions to finite saturation

The following elementary smoothing argument also applies to highly irregular curvature measures. See [3, §4] for the support-function measure decomposition and (1). The nonnegative extended affine perimeter vanishes on lower-dimensional sets and on polygons. If L(K)=0, K cannot maximize Φ_λ for any finite λ since K contains a positive-area disk with positive affine perimeter. Thus we may assume L>0 in the proofs of obstructions.

### 2.1. Singular curvature always forbids finite saturation

Translate the origin into the interior of K, so aB⊂K⊂bB for fixed 0<a<b. Let κ_δ be a nonnegative even smooth periodic mollifier of mass1 supported on angular distance ≤δ from zero, with ||κ_δ||∞≤c/δ, for small δ. Define the rotational Minkowski average K_δ by support function h_δ=h*κ_δ. It is a convex body (as an average of rotated support functions); h_δ''+h_δ has nonnegative smooth density

    r_δ = a_δ+s_δ,    a_δ = r*κ_δ,    s_δ = σ_s*κ_δ.

The derivative commutes with convolution in distributions. Total mass S_K(S¹) is finite, so r_δ≤b₀/δ for fixed b₀. If σ_s has mass M_s>0, then ∫s_δ=M_s and for a_δ,s_δ≥0

    (a_δ+s_δ)^{2/3}−a_δ^{2/3}
       ≥ (2/3)(b₀/δ)^{-1/3}s_δ.                  (6)

Indeed the derivative of x^{2/3} decreases, hence is bounded below by the derivative at b₀/δ on the relevant interval, including zero by integration. Jensen for r*κ_δ and periodic translation invariance give ∫ a_δ^{2/3}≥L(K). Integrating (6) gives

    L(K_δ)≥L(K)+c₁ δ^{1/3},     c₁>0.             (7)

The support function h is b-Lipschitz in angular distance. Thus ||h_δ−h||∞≤bδ. Put ε=bδ/a, take δ small enough that ε<1/2, and shrink K_δ by factor 1−ε about the origin to C_δ=(1−ε)K_δ. Since h≥a, the support bounds imply

    (1−ε)h ≤ h_δ ≤ (1+ε)h,
    (1−ε)^2 K ⊂ C_δ ⊂ (1−ε)(1+ε)K ⊂ K.         (8)

In particular |C_δ|≥(1−ε)^4 A. By affine perimeter homogeneity of degree 2/3 and (7),

    L(C_δ)≥(1−ε)^{2/3}(L+c₁ δ^{1/3}).

Consequently for any fixed finite λ≥0,

    Φ_λ(C_δ)/Φ_λ(K)
       ≥(1−ε)^{2+4λ}(1+(c₁/L)δ^{1/3})³ >1

for sufficiently small δ, as the positive order δ^{1/3} term dominates the O_λ(δ) loss. Thus K cannot be saturated. This argument does not require a smooth constituent or an isolated facet: every nonzero singular component of the planar surface area measure is excluded.

### 2.2. Infinite first variation from zero or excessively small radius

Let D be a disk of radius d>0 contained in K; its center does not matter. For 0≤t≤1 form C_t=(1−t)K+tD⊂K by convexity. By Minkowski additivity of S_K in dimension two, the AC density along the segment is r_t=(1−t)r+td. Thus

    L(C_t)=∫ [(1−t)r+td]^{2/3} dθ.

At each angle the right derivative at t=0 is (2/3)r^{-1/3}(d−r) if r>0, and +∞ if r=0. The secant slopes of the concave function of t increase monotonically as t↓0 and have integrable lower bound −r^{2/3} (use the secant from 0 to 1). Monotone convergence after this lower bound therefore gives the integral right derivative in the extended real sense. If zeros have positive measure, the derivative is +∞. If r>0 a.e. and ∫r^{-1/3}=∞, it is also +∞, because the formal derivative integrates to (2/3)(d∫r^{-1/3}−∫r^{2/3}) with finite negative part. On the other hand |C_t| is the quadratic mixed-area polynomial, so its right derivative is finite; the initial area is positive. Hence the derivative of logΦ_λ(C_t) at zero is +∞ for any finite λ, and some sufficiently small t>0 strictly increases Φ. This proves the remaining universal obstructions (ii) and (iii) of Theorem A. This reasoning did not presuppose that S_K is purely AC, although the prior subsection already excluded all singular parts.

## 3. Complete general variational threshold in the remaining case

Assume henceforth S_K=r dθ, r>0 a.e., q=r^{-1/3}∈L¹. For any compact convex nonempty D⊂K, including lower-dimensional sets, the function f=h_D−h_K is continuous and nonpositive. If D⊊K, it is strictly negative on some open interval of directions (support functions determine convex bodies), and since r>0 a.e., Δ_K(D)>0. The area satisfies

    |(1−t)K+tD|=(1−t)^2 A+2t(1−t)V(K,D)+t²|D|,

where V is planar mixed area with 2V(K,D)=∫h_D dS_K. Thus its right derivative at0 is ∫ f r dθ=−Δ_K(D).

Exactly as in subsection 2.2, now with r_D rather than disk density d, the difference quotient for

    L((1−t)K+tD)=∫[(1−t)r+t r_D]^{2/3} dθ

is pointwise monotone upwards as t↓0 and bounded below by −r^{2/3}. Its extended right derivative equals

    (2/3)∫q(r_D−r) dθ = (2/3) Γ_K(D).             (9)

Here ∫qr=∫r^{2/3}=L and the nonnegative integral ∫q r_D is defined even when infinite. Integrating the derivative uses monotone convergence with the stated lower bound; no regularity of D and no integrability of the product q r_D need be assumed. The right derivative of logΦ_λ along this segment from K is therefore

    D_K(D) = −(λ/A)Δ_K(D)+(2/L)Γ_K(D),            (10)

including +∞ when Γ is infinite. To justify passing to log in the infinite case, L(C_t)→L(K): nonnegative Minkowski additivity of densities gives liminf by concavity and limsup by classical upper semicontinuity (or dominated convergence bounded by r^{2/3}+r_D^{2/3}). Thus the ratio of the logarithmic difference to the actual difference tends to 1/L.

We need the global, not merely local, optimality condition. Along every Minkowski interval of convex subsets of K, affine perimeter is concave by (1), since AC densities add and s^{2/3} is concave. For positive lengths this implies log-concavity by monotonicity and concavity of log. The square root of area is concave by Brunn–Minkowski, hence area is log-concave for positive area. Therefore logΦ_λ is concave on every segment where it is finite (with extended log0=−∞ at zero objective). For C_t from K, both area and L are positive for t<1 by inclusion of a positive homothetic copy for the area, and by L(C_t)≥(1−t)^{2/3}L for length. If K is saturated, every D_K(D)≤0 necessarily. Conversely if all these derivatives are nonpositive, concavity gives logΦ(D)−logΦ(K)≤D_K(D)≤0 for any D with positive Φ, and zero-objective D cannot improve K. Hence saturation holds exactly when (10) is nonpositive for every proper D⊊K. Because every Δ_K(D)>0 this is exactly (2), including the possibility of infinite supremum and the nonstrict endpoint inequality when finite. This completes Theorem A, and shows any finite threshold is attained at equality.

For completeness, uniqueness of the maximizer does not rely on differentiability. As in [2], if C,D are both maximizers for λ>0, the Minkowski average remains feasible and the log-concavity inequalities above imply equality in both factors. The arithmetic/geometric mean inequality on the square roots of equal or unequal areas forces equal area, and equality in Brunn–Minkowski then implies C,D translates. If they were translates by nonzero v, their Minkowski segment extension C+[0,v]⊂K would have strictly greater area than C. Adding a segment changes only the singular part of the curvature measure (two atoms at normals perpendicular to v), hence leaves affine perimeter exactly unchanged by (1). This would strictly increase Φ_λ, contradiction. λ=0 uses classical Bárány uniqueness [4]. Thus saturation identifies the actual unique limiting shape whenever the probabilistic result of [2] applies.

## 4. Explicit distribution criterion when r is positive and continuous

Now h∈C² and r=h+h''>0 throughout the circle, so r has a positive minimum and q=r^{-1/3} is continuous positive bounded. For a D⊂K with h_D−h_K=f, the signed measure

    f''+f = (r_D−r) dθ + σ_D^s                       (11)

has finite total variation, where σ_D^s≥0 is D's singular curvature. From (10), the right derivative is

    D_K(D) = (λ/A)∫f r dθ
            + (2/L)∫q(r_D−r) dθ.                   (12)

We establish the distribution criterion (3) in both directions.

### 4.1. Necessity

Take any smooth nonnegative periodic test function φ. For sufficiently small t>0, h_t=h−tφ is a support function: h_t''+h_t=r−t(φ''+φ)>0 by the positive minimum of r and bounded second derivative of φ. The standard support-function criterion in the plane is precisely that h''+h is nonnegative, with periodicity; here strict positivity gives a full-dimensional positively curved convex body. Also h_t≤h so the body lies in K. If K maximizes Φ_λ, the right derivative along this inward smooth support variation must be nonpositive. Applying the mixed-area derivative and the smooth density variation, it equals

    −(λ/A)∫φ r dθ −(2/L)∫q(φ''+φ) dθ
      = −⟨μ_λ,φ⟩.

Consequently μ_λ is a positive distribution. A positive distribution on the compact circle is a finite nonnegative measure (it extends to continuous test functions by bounding against the constant test1; then Riesz representation). This proves necessity; it uses no differentiability of q beyond continuity.

### 4.2. Sufficiency, including nonsmooth competitors

Assume μ_λ in (3) is a nonnegative finite measure. Since r dθ is finite, ν=q''+q is therefore a finite signed measure. For any competitor D⊂K, f=h_D−h_K is continuous, f''+f is a finite signed measure by (11), and q continuous with q''+q a finite signed measure. Periodic integration by parts is valid in the form

    ∫ q d(f''+f) = ∫ f d(q''+q).                    (13)

To see this rigorously, take an even smooth approximate identity κ_ε. Then q*κ_ε→q uniformly and f*κ_ε→f uniformly; convolution preserves distributions. Compute

    ∫ (q*κ_ε) d(f''+f)
       = ∫ f [(q*κ_ε)''+q*κ_ε] dθ
       = ∫ (f*κ_ε) d(q''+q),

the first equality by the definition of the distributional second derivative evaluated on a smooth test, the second by Fubini with the even kernel and finite signed measure ν. Taking ε→0 using uniform convergence proves (13). In particular no product of singular distributions is involved.

Since q>0 and σ_D^s≥0, (11) and (13) give

    ∫ q(r_D−r)dθ
       = ∫q d(f''+f)−∫q dσ_D^s
       ≤ ∫f dν.

Substituting into (12) yields

    D_K(D) ≤ ∫ f dμ_λ ≤ 0,

because f≤0 and μ_λ is nonnegative. The global concavity argument of Section 3 then proves that K is saturated. This verifies sufficiency for every convex competitor, not just those with smooth support. Thus (3) is exact.

### 4.3. Reading the threshold from the measure

If ν=q''+q is not a finite signed measure, (3) cannot be nonnegative for any finite λ, proving the specified infinite case. If ν is a finite signed measure, write ν=ν_+−ν_- for its Jordan decomposition. Because the two parts are mutually singular, the measure (λ/A)r dθ+(2/L)ν is nonnegative if and only if

    ν_- ≤ [λ L/(2A)] r dθ.                        (14)

Indeed necessity follows by restricting to a negative Hahn set supporting ν_-, while sufficiency follows by adding the nonnegative positive part. Thus a finite λ is possible exactly as in (4), and the smallest value is that displayed essential supremum, with respect to r dθ. In the C⁴ support case q is C², so ν has continuous density q''+q and r continuous positive; the essential supremum equals the ordinary maximum of the negative part divided by r, yielding (5). This proves Theorem B.

## 5. Concrete regularity examples and unbounded near-disk thresholds

We construct bodies from a prescribed positive continuous radius r of period π. Such r satisfies the two compatibility conditions ∫ r cosθ=∫ r sinθ=0. Equivalently the ODE h''+h=r has a unique π-periodic C² solution (no nonzero π-periodic homogeneous mode). The solution is a support function by the standard nonnegative-curvature-measure characterization. To see its strict positivity as well, r≥a>0 implies h−a has nonnegative curvature measure and hence is also a support function. It is π-periodic, so represents a centrally symmetric compact convex set; in particular it contains 0 and has nonnegative support. Therefore h≥a. The constructed body is centrally symmetric with interior and positive continuous curvature; higher smoothness of r gives higher smoothness of h.

### 5.1. Continuous positive curvature does not guarantee finite saturation

Let 0<ε<1 and θ be the normal angle. Set

    q(θ)=1−ε|sin(2θ)|,
    r(θ)=q(θ)^{-3}.

Then r is continuous positive and π-periodic (indeed period π/2). Let h solve h''+h=r as above, giving K=-K of C² support and positive continuous curvature. On the open intervals between θ_j=jπ/2, q''+q=1+3ε|sin(2θ)|. At each θ_j the first derivative of q has a downward jump of size 4ε, because |sin(2θ)| is locally 2|θ−θ_j|+o(|θ−θ_j|). Thus distributionally

    q''+q = (1+3ε|sin(2θ)|) dθ −4ε Σ_{j=0}^3 δ_{θ_j}.

The negative part contains nonzero atoms, singular with respect to r dθ, regardless of λ. Therefore λ_c(K)=∞ by Theorem B. Notice that this example has no singular part of the original surface area measure; the obstruction instead lies in the negative singular part of the curvature of q, so it is not covered merely by Theorem A's first obstruction.

### 5.2. Smooth examples with an explicit finite threshold

For even integer k≥2 and 0<a<1 define

    q_{k,a}(θ)=1+a cos(kθ),
    r_{k,a}(θ)=(1+a cos(kθ))^{-3}.

Let K_{k,a} be the origin-symmetric smooth body with this radius constructed by solving h''+h=r as above. Since q''+q=1−(k²−1)a cos(kθ), (5) reduces to

    λ_c(K_{k,a}) =
       (2A_{k,a}/L_{k,a}) (1+a)^3 ((k²−1)a−1)_+.   (15)

For proof, put u=cos(kθ). The positive portion of the expression being maximized is ((k²−1)a u−1)(1+a u)^3. Where this is positive, both factors are positive strictly increasing functions of u; if that portion is empty the maximum of the positive part is zero. Otherwise it is attained at u=1, giving (15). This formula includes explicitly smooth bodies with positive threshold whenever a>1/(k²−1).

Now let k→∞ through even integers and choose a=1/k. Then r_{k,a}→1 uniformly. We claim the support functions h_k→1 in C². Write r̄_k for the mean of r_k. All nonzero Fourier frequencies of r_k are multiples of k, and their coefficients have absolute value ≤||r_k−r̄_k||∞. The π-periodic support ODE gives h_k's mean r̄_k and its coefficient at nonzero frequency j k as r̂_k(j k)/(1−j² k²). The series for h_k−r̄_k is absolutely uniformly summable, with

    ||h_k−r̄_k||∞ ≤
        2||r_k−r̄_k||∞ Σ_{j≥1} (j²k²−1)^{-1} = o(1).

The equality of Fourier solutions follows either by the ODE uniqueness or by the fact that the constructed smooth π-periodic h has these coefficients. Thus h_k→1 uniformly. Since h_k''=r_k−h_k, the second derivatives converge uniformly to zero; also ||h_k'||∞≤2π||h_k''||∞ (periodic derivative has mean zero, hence vanishes at some point). Therefore h_k→1 in C². Consequently area A_k→π by Hausdorff continuity, and L_k=∫r_k^{2/3}→2π by uniform convergence. Formula (15) then gives

    λ_c(K_k) / k
       = (2A_k/L_k)(1+1/k)^3 (k−1/k−1)/k → 1.

Every λ_c(K_k) is finite but they become arbitrarily large even within an arbitrarily small C² support neighborhood of the disk. Since λ_c is affine-invariant, one may also rescale all the examples to unit area without changing this result.

## 6. Probabilistic interpretation and source scope

For the random planar uniform hull conditioned to have n vertices among n+m points, the companion theorem [2] (mathematically dual-internal-audited separately before this companion) gives the conditional limit shape as the unique maximizer C_λ of Φ_λ when m/n→λ finite, even at λ=0 (Bárány's unweighted shape at λ=0). Consequently saturation of the deterministic objective at λ is equivalent, under that theorem, to convergence of the conditional hull to the entire container K. The probability of a fixed positive Hausdorff deviation then has exponential decay in n by the LDP of [2]. The present contribution characterizes precisely when that limiting object equals K. The source [1, Theorem 1.19] previously proved the monotone implication that if the conditional hull converges to K at one λ, then it does so at every larger λ. We respect that priority; the new contribution is the actual threshold and its geometric characterization, not the monotone implication or an alternative proof of the earlier bi-pointed result.

All examples in Section 5 are fixed bodies, not bodies varying with the sample size for a single limit theorem. The family k→∞ only demonstrates nonuniformity of λ_c over a C² neighborhood. We make no claim of uniform probabilistic convergence over k and λ, or of a threshold for m/n→∞ where [2]'s finite-ratio LDP is outside its stated scope. The deterministic statements hold for any area normalization. 

## 7. Sources and priority

[1] J.-F. Marckert, L. Morin, Conditioning random points by the number of vertices of their convex hull: the bi-pointed case, arXiv2510.26330v1, October 30, 2025, https://arxiv.org/abs/2510.26330 . Section 1.3 defines the weighted functional; Proposition 1.16 gives existence, equal-area comparison, symmetry, and the hyperbolic free-arc description; Corollary 1.17 gives the disk case; §1.4 Theorem 1.19 is monotone conditional saturation. Conjectures 1.20 and 1.21 general-domain probability and shape targeted in [2]. The present exact curvature threshold is not stated in those source clauses; no first claim for the earlier results.

[2] The planar random convex hull conditioned on any finite vertex/interior ratio: exact variational large deviations, unique maximizer, and Marckert–Morin Conjectures 1.20 and 1.21, companion research theorem, exact preceding proof SHA256 10f0782b40a2bb70fec0ee231fb7aeb87799de60ab2f035e8b2fe034f1355891 and reviewed status-only v2 SHA256 9392ffcb6ee2850c04187393ca3396afc110352335f79f10425d7911b096877c, December 25, 2026. Two independent internal mathematical audits passed; no external peer review. The deterministic uniqueness argument is reproduced briefly here, and all probabilistic interpretations explicitly depend on this theorem.

[3] W. Chen, R. Howard, E. Lutwak, D. Yang, G. Zhang, A generalized affine isoperimetric inequality, arXiv:math/0402083v2, https://arxiv.org/abs/math/0402083 . §4 Proposition 4.2 provides the exact distributional decomposition h''+h=(D²h+h)dθ+singular nonnegative measure; the immediately preceding formula gives planar affine perimeter ∫(D²h+h)^{2/3}dθ. Author PDF https://people.math.sc.edu/howard/Reprints/affine.pdf p8. These are classical facts, not new here. Support-function characterization, first mixed area variation, and Brunn–Minkowski equality are standard convex geometry.

[4] I. Bárány, Affine perimeter and limit shape, J. Reine Angew. Math. 484 (1997), 71–84. Classical uniqueness of maximal affine perimeter in a fixed convex container (unweighted λ=0), and prior affine perimeter geometry.

[5] I. Bárány, Sylvester's question: The probability that n points are in convex position, Ann. Probab. 27 (1999), 2020–2034, DOI10.1214/aop/1022874826. Original unweighted fixed-domain probability and limit-shape result, not a novel claim.

[6] R. Schneider, Affine surface area and convex bodies of elliptic type, Periodica Mathematica Hungarica 69 (2014), 120–125, DOI10.1007/s10998-014-0050-3, author PDF https://home.mathematik.uni-freiburg.de/rschnei/Aff.surf.ell.type.pdf . §2 defines elliptic type by f_K^{-1/(n+1)} being a support function; Theorem 1 establishes strict inclusion monotonicity for such bodies, with earlier inequality credited to Leichtweiß 1988 and Lutwak 1991. Its introduction credits I. Bárány and M. Prodromou, On maximal convex lattice polygons inscribed in a plane convex set, Israel J. Math.154 (2006), 337–360, for both planar directions (elliptic type implies maximal affine perimeter, and planar maximal affine-perimeter body is elliptic type), thereby exactly covering the λ=0 endpoint of (3) in the stated C²-positive-radius class. The positive-tilt threshold and examples are the proposed distinct scope.

Conventional indexed searches of authors and affine-perimeter area saturation, weighted shape curvature threshold found only the original source and adjacent classical affine differential geometry, not an exact matching threshold or examples. The preceding companion's exact 2510.26330 direct WRS query and its broader LDP queries were zero; dedicated supplementary direct WRS queries affine perimeter area saturation threshold, weighted affine perimeter curvature saturation, conditioned random hull finite saturation threshold, and Marckert Morin saturation curvature were all zero. Broad author search Marckert Morin returned only the separate fixed-floor P008543 result, with no overlap. Direct LTS exact source 2510.26330 not in catalog, indexed EvidencePress/Hexagon/Diderot exact-source queries gave no matching general-domain result. These checks are not comprehensive, in particular broader phrase screening on registries other than WRS is indexed rather than exhaustive. Priority remains provisional.

**End reviewed manuscript.**
