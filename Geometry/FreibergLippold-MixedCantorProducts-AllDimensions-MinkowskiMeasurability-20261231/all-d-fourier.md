# Full arbitrary-dimensional mixed-product noncancellation via local Fourier regularity

Companion to base freeze10926B and group8447B. Retain strict-disjoint-hull self-similar Cantor sets K_i in R with 0<D_i<1, independently lattice or nonlattice, with arbitrary different ratios and phases. The conclusion here replaces the codimension restriction in base §4 and frequency-group condition: **for every d≥2, the Euclidean product is Minkowski measurable iff all factors are nonlattice.** Affirmative content and dimension formula are those in base §§1–3. No assertion for general higher-dimensional fractals or overlapping hulls.

## 1. Scaling limits in squared distance

Fix any vanishing scale sequence and take a common subsequence as in base §2. If the product is Minkowski measurable with unnormalized content M>0 and dimension D=Σ D_i, the base Eq(4) forces
```
V∞(t) = M t^{d−D},   all t>0.
```
Write a_i=(1−D_i)/2∈(0,1/2), A=Σ a_i, and define for x>0
```
h_i(x)=G_i(√x)/(2√x),
```
extended by 0 to negative x. Each h_i is nonincreasing on positive x and satisfies c_i x^{a_i−1} ≤ h_i(x) ≤ C_i x^{a_i−1} there. For a nonlattice factor h_i(x) is a positive constant times x^{a_i−1}, smooth on positive x. For a lattice factor h_i(x) is locally a constant times x^{−1/2} between a locally finite set of positive jumps, and every jump is strictly downward; there are jumps by base Eq(3). Values at single jump points are irrelevant to integrals.

The substitution x_i=u_i² into base Eq(4) gives
```
V∞(√y) = ∫_0^y f(v) dv,  f = h_1 * ⋯ * h_d,
```
where the convolution on the positive half-line is locally integrable (each h_i integrable on bounded intervals; Tonelli). Thus measurability forces
```
f(y) = M A y^{A−1}   for almost every y>0.            (1)
```
We contradict this smooth density by localized analysis at a downward jump.

## 2. Fourier regularity tools

Fourier convention \hat u(ξ)=∫_R u(x)e^{−iξx} dx. All functions subsequently transformed are compactly supported L¹.

(a) If s(x)≥0 is supported on [0,ε], nonincreasing on positive x, and s(x)≤C x^{a−1} with 0<a<1, then
```
|ŝ(ξ)| ≤ C' (1+|ξ|)^{−a}.                            (2)
```
Indeed |ξ|≤1 is handled by L¹. For |ξ|>1, set b=1/|ξ|. Integral on (0,b) has magnitude≤C b^a/a. On [b,∞) the function is nonnegative decreasing and zero beyond ε, hence its variation is at most s(b) and Stieltjes integration by parts against e^{−iξx}/(−iξ) bounds the integral by 2 s(b)/|ξ|≤2C|ξ|^{−a}; if b≥ε the tail is zero. This includes arbitrary jumps.

(b) A compactly supported piecewise smooth function of bounded variation has Fourier decay O((1+|ξ|)^{−1}) by the same Stieltjes integration by parts. If it is continuous and its piecewise first derivative has bounded variation, Fourier decay is O((1+|ξ|)^{−2}), by one ordinary weak integration by parts followed by Stieltjes integration by parts. Compactly supported C∞ has all power decay.

(c) If compactly supported u∈L¹ has Fourier decay O((1+|ξ|)^{−p}), it has a representative C^γ for every positive noninteger γ<p−1. Here C^γ means m=floorγ continuous derivatives and mth derivative locally Hölder γ−m. Indeed \hat u and |ξ|^γ \hat u are integrable; Fourier inversion and dominated differentiation up to m identify derivatives, and |e^{iξδ}−1|≤2|ξδ|^{γ−m} gives Hölder bound. In particular Taylor expansion at any point has remainder O(|δ|^γ). Alternatively, this last fact follows directly by integrating finite Taylor expansion of e^{iξδ}, whose remainder has magnitude≤C_m|ξδ|^γ for m<γ<m+1.

## 3. Localization, many large coordinates

Suppose some factor is lattice. Choose lattice index i0 maximizing a_i among lattice factors, and any jump t0>0 of h_{i0} of magnitude J>0. Set a_*=a_{i0}, β=A−a_*>0 (d≥2).

Truncate every h_i by a smooth nonnegative compact cutoff which is identically 1 for 0≤x≤2t0. This does not change convolution on a neighborhood of t0, since all summands x_i≥0. Continue writing h_i for the truncations in this section. Choose ε>0 sufficiently small that dε<t0/4, and sufficiently small that the interval [t0−2dε,t0+2dε] contains no jump of any of the original h_i except possibly t0. Such ε exists because there are finitely many factors and jumps locally finite away from zero. Let χ be smooth nonincreasing on positive x, identically 1 for 0≤x≤ε/2 and 0 for x≥ε, with values in [0,1]. Write
```
s_i=χ h_i,   l_i=(1−χ)h_i.
```
The small s_i is nonnegative decreasing on positive x and supported on [0,ε], since the outer cutoff is identically 1 throughout [0,ε]; hence (2). The large l_i is compactly supported away from 0, piecewise smooth with finitely many jumps and bounded variation; (b) applies. In particular l_i is C∞ for a nonlattice factor.

Expand the convolution as sum indexed by subsets R of large factors. R empty is supported on [0,dε] and vanishes near t0. For |R|=r≥2 the Fourier transform of the convolution is the exact product of transforms (L¹ convolution/Fubini), of magnitude
```
O((1+|ξ|)^{−p_R}),   p_R = r + A − Σ_{i∈R} a_i.
```
For every such R,
```
(p_R−1)−β = r−1 + a_* − Σ_{i∈R}a_i > 0,
```
because Σ_{R} a_i<r/2 and r≥2. Fix a positive noninteger γ with β<γ<β+1 and γ<p_R−1 for every |R|≥2 (finitely many strictly positive margins). By (c) every R-term with at least two large factors is C^γ. This applies without any limitation on dimension or A.

## 4. Exactly one large factor and the uncancellable singularity

Consider R={i}. If i nonlattice, l_i smooth compactly supported, hence the convolution is C∞ (differentiate the smooth factor under the L¹ convolution). If i lattice, its finite downward jumps at positive b have magnitudes J_{i,b}>0; the truncations and cutoff may shrink a jump but cannot change its sign, since cutoff factors are nonnegative smooth. For each nonzero jump choose a compactly supported smooth function ψ_b on (0,∞) identically 1 on an open neighborhood of b. The step model
```
q_{i,b}(x) = −J_{i,b} ψ_b(x) 1_{x≥b}
```
has exactly the same jump at b. Subtract all these models from l_i. The resulting r_i is continuous, compactly supported away from 0, piecewise smooth with finitely many pieces and first derivative of bounded variation (on each piece smooth with bounded first and second derivatives, finite one-sided limits, and finitely many derivative jumps). Thus r_i Fourier decay O((1+|ξ|)^{−2}). Convolving it with all s_j,j≠i gives Fourier decay with p_i=2+A−a_i. Since i lattice, a_i≤a_* and p_i−1≥β+1>γ, so these residuals are C^γ by (c).

For q-step models with jump b≠t0, their convolution with k_i=*_{j≠i}s_j is smooth near t0: k_i is L¹ supported in [0,(d−1)ε]. For x in a sufficiently small fixed neighborhood of t0 and 0≤u≤(d−1)ε, the argument x−u stays uniformly away from b, by ε choice; thus q_{i,b}(x−u) lies in smooth region with bounded derivatives of every fixed order on the compact argument range. Differentiate under convolution. This holds for all b≠t0 (including those near 0, which are away from the argument range). For b=t0, q_{i,t0}*k_i evaluated at t0+δ is exactly
```
−J_{i,t0} ∫_0^δ k_i(u)du     for δ>0 sufficiently small,
0                          for δ<0 sufficiently small,
```
because u≥0, only u≤δ contributes, and ψ_t0=1 in neighborhood of t0. At t0 the jump coefficient equals that of original h_i since the outer cutoff is 1, χ=0. Every such coefficient is positive before the minus sign.

All convolutions now have continuous representatives near t0, including the above integrated L¹ functions. Combining finite expansions, write f(t0+δ)=R(δ)−U(δ), where R∈C^γ near δ=0 and
```
U(δ)=Σ_{i with jump at t0} J_{i,t0} ∫_0^δ k_i(u)du   (δ>0), 
U(δ)=0                                            (δ≤0).
```
All terms nonnegative. For i0, s_j=h_j on (0,ε/2), and h_j(x)≥c_j x^{a_j−1}. Thus for 0<δ<ε/2, by Tonelli, scaling of simplex integral,
```
∫_0^δ k_{i0}(u)du
=∫_{x_j≥0, Σ_{j≠i0}x_j≤δ} ∏_{j≠i0}s_j(x_j) dx
≥ c δ^{Σ_{j≠i0}a_j} = c δ^β.                        (3)
```
The constant is strictly positive finite by a_j>0. Hence U(δ)≥Jc δ^β for all sufficiently small positive δ.

If (1) holds a.e., continuity gives equality everywhere near t0. The smooth power density then shows U(δ)=R(δ)−MA(t0+δ)^{A−1} is C^γ. Since U vanishes on a left interval, all its derivatives at 0 up to floorγ are 0 (continuity), and the Taylor remainder estimate from C^γ gives U(δ)=O(δ^γ). This contradicts (3) because γ>β, including when β is an integer. This proves complete no-cancellation in every dimension. For d=1 the ordinary lattice/nonlattice dichotomy is classical. QED.

## Scope and dependence

This proof depends on base §§1–3 for exact scaling-limit densities and dimension, but completely replaces the cap restriction of base §4 and the frequency-group restrictions of group8447B. The general Karamata product theorem of group §1 is independently valid and may be retained as a separate lemma/companion, although not needed for the full lattice criterion. Full all-dimensional product theorem applies to strict-disjoint self-similar hull Cantor factors, including mixed ratios, phases and dimensions; not the general higher-dimensional Lapidus conjecture. The Fourier smoothing tools are elementary; novel mechanism is identifying a localized lowest-order singularity among the single-jump contributions and separating all multiple-large terms by their strict smoothing gap. Current/historical scope of strong all-dimensional theorem needs final prior gate.
