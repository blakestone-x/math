# Thin-helmet resonance: rigorous negative comparison at the critical aperture

Companion to the main rigorous thin-helmet asymptotic for Bucur–Laugesen–Martinet–Nahon, arXiv:2503.15385v1 §5. 26 December 2026. Same research program, not a separate resolution. Independent internal mathematical audits passed; priority provisional.

Use all notation and geometric arm/cross metric estimates of the main frozen manuscript. Let θ₁ be the unique fixed aperture from the main theorem with λ₀=λ(θ₁)=ν(θ₁)=π²/[4(π−θ₁)²]. We prove that the helmet cannot be a counterexample at exact resonance. More strongly, for any family of base apertures θ_ε=θ₁+O(ε),

    μ₁(H_{θ_ε,ε}) ≤ λ₀−c ε log(1/ε)

for all sufficiently small ε, for some c>0 depending only on θ₁ and the fixed O(ε) bound. No matching lower estimate or sharp coefficient is claimed. The equal-area cap of such a helmet has aperture θ₁+O(ε), hence eigenvalue λ₀+O(ε), strictly larger for small ε. This includes the fixed base θ₁ and the original area-preserving family with target θ₁.

## 1. Graph trial and its action

Put ℓ_ε=π−θ_ε, k_ε=π/(2ℓ_ε), ν_ε=k_ε²=λ₀+O(ε). These parameters remain in a compact positive interval. On each of the four arms in the rectangular coordinates of the main theorem, take the same longitudinal profile

    f_ε(t)=sin(k_ε t),   ψ_ε(t)=1−t/ℓ_ε,
    F_ε(t)=f_ε(t)+b ψ_ε(t),   0≤t≤ℓ_ε,

where b>0 is chosen below. Its cap-end value is b and center-end value is 1, so take the node value identically 1. Extend constantly in the transverse direction. The compatible arm/cross traces make this an H¹ strap function wε. The graph action for each arm at λ₀ is

    Q₀(f_ε+bψ_ε)
     = ∫(|f_ε'|²−λ₀f_ε²)
       +2b∫(f_ε'ψ_ε'−λ₀ f_ε ψ_ε)
       +b² Q₀(ψ_ε).

The first integral is (ν_ε−λ₀)∫f_ε²=O(ε), using f_ε(0)=0 and f_ε'(ℓ_ε)=0. Integration by parts gives the cross term

    ∫(f_ε'ψ_ε'−λ₀ f_ε ψ_ε)
       = [f_ε'ψ_ε]_0^{ℓ_ε}+(ν_ε−λ₀)∫f_ε ψ_ε
       = −k_ε+O(ε).

The last quadratic term is bounded in absolute value by Cb². Summing four arms, the graph action is therefore

    Q_total = −8k_ε b + O(ε+bε+b²).

The metric/area comparison on the rectangles differs relatively by O(ε), and the node area is O(ε²), so for b≤1 the physical strap form is

    q_{λ₀,Sε}(wε)=∫_{Sε}(|∇wε|²−λ₀wε²)
                 ≤ −16ε k_ε b + O(ε²+ε b²).                  (1)

Here the auxiliary width ε'=arcsin ε gives only o(ε²) error, and all profile derivatives and norms are uniformly bounded. The strap squared norm is bounded above and below by positive constants times ε, since b→0, the graph sine profiles have positive limiting mass and the node has negligible area. The strap integral is O(ε).

## 2. Logarithmic boundary relaxation on the cap

Let q_i be the four cap-boundary interface centers at angles φ=iπ/2. Choose disjoint fixed-size smooth cap-boundary half-disk coordinate neighborhoods around them, uniformly for θ_ε near θ₁. In each chart use radius r from q_i and choose C large enough that the cap trace arc meeting the corresponding strip lies entirely in r≤Cε. Fix r₀>0 smaller than the chart radius. Define the continuous H¹ cutoff

    ηε(r)=1                                 if r≤Cε,
           log(r₀/r)/log(r₀/(Cε))           if Cε<r<r₀,
           0                                 if r≥r₀.

In the chart, the metric is uniformly comparable to Euclidean; the same is true across the varying cap apertures. Writing L=log(1/ε), elementary polar integration in the half-disk gives

    ∫ |∇ηε|² ≤ C/L,
    ∫ |ηε|² ≤ C/L²,
    ∫ |ηε| ≤ C/L.

The first integral is bounded by a constant times ∫_{Cε}^{r₀}r⁻¹dr /log²(r₀/(Cε)); the second and third follow from finiteness of ∫₀^{r₀} [log(r₀/r)]^p r dr for p=1,2, plus the O(ε²) core. Define vε to be b times the sum of the four cutoffs on the cap. Because their supports are disjoint, its energy is O(b²/L), squared norm O(b²/L²), integral O(b/L), and its trace on every cap/strap interface is exactly b.

Gluing vε to wε gives uε∈H¹(H_{θ_ε,ε}) without a trace jump across any interface.

## 3. Choice of relaxation and strict sign

Choose b=δ ε L, with fixed δ>0 sufficiently small; then b→0. By (1) and the cap energy estimate,

    q_{λ₀,H}(uε) ≤ −16 k_ε δ ε² L + C δ² ε² L + O(ε²+ε³L²).

Since k_ε is bounded below by a positive constant, choose δ small enough to make the coefficient of ε²L strictly negative. The remaining O(ε²+ε³L²) is o(ε²L). Hence q≤−c₁ε²L.

The integral of uε is O(ε)+O(b/L)=O(ε). The area of H remains bounded below by a positive constant, so its mean mε=O(ε). Subtract the mean. The gradient is unchanged and

    q_{λ₀,H}(uε−mε)=q_{λ₀,H}(uε)+λ₀ |H|mε²
                      ≤ −c₂ ε²L

for all sufficiently small ε. The squared norm of this mean-zero trial function lies in [c₃ε,C₃ε], by the strap mass lower/upper bound, cap mass O(b²/L²)=O(ε²), and mean subtraction O(ε²). Therefore the Rayleigh quotient yields

    μ₁(H_{θ_ε,ε})−λ₀ ≤ −c₂ ε²L/(C₃ε)
                       =−c ε log(1/ε).

As the equal-area cap eigenvalue is λ₀+O(ε), the resonance comparison is strictly negative. This completes the fixed-aperture criterion from the main theorem: for each θ>θ₁, all small positive widths give counterexamples; for each θ≤θ₁, all small widths do not. No uniform boundary-layer result for θ−θ₁ on a wider variable scale is asserted.

The mechanism is a logarithmic trace-relaxation trial at a small cap attachment, not a formal resonance expansion. It does not establish the full sharp resonance asymptotic, and does not answer either separate general open question of the source.
