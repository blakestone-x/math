# Sharp maximal ratio of an ellipsoidal facet to the parallel central section of a polar zonoid

January 2, 2027. Short sharp geometric companion.

## 1. Statement

Let K⊂R^n, n≥3, be an origin-symmetric full-dimensional convex body whose polar K° is a zonoid. Suppose K has an ellipsoidal facet F (a proper support face of dimension n−1 which is an ellipsoid in its supporting affine hyperplane). Let H be the parallel central section of K. Write m=n−1 and let c_m=E|U_1| with U uniform on S^{m−1}; explicitly c_m=Γ(m/2)/(√π Γ((m+1)/2)). Then
  |F|_m / |H|_m ≤ c_m^m.
This inequality is invariant under invertible linear changes since F,H have parallel tangent spaces and their m-volumes receive the same determinant factor. Equality is attained among **bi-zonoids**, not only polar zonoids: the uniform-latitude example of our separate direct family theorem [P,Q] in dimension n has both K and K° zonoidal and exactly this ratio. In the normalized rotational case, the corresponding ratio of facet radius to equatorial section radius is at most c_m∼√(2/(πm)), sharply.

The result concerns the ratio to the parallel central section and an ellipsoidal facet, not arbitrary shaped facets or the size relative to total surface area. It quantitatively explains how actual facets can persist in the new all-dimensional bi-zonoid family while shrinking after axial/horizontal normalization toward the already known Gaussian bi-zonoids.

## 2. Affine normalization and exact probability representation

A linear change and shear put the supporting hyperplane of F into t=1 in R×R^m, its center at (1,0), and F={(1,x):|x|≤1}. To see this, first select the axial linear functional scaled to unit support value; it is nonzero since K contains a centered ball. The t-coordinate of every point in F is one. Translate only the horizontal coordinates of that affine slice by the shear x↦x−t x₀, where (1,x₀) is its center; the map is linear on ambient space and fixes t=0. Finally apply an invertible horizontal linear change taking its ellipsoid to B_2^m. Such transformations preserve the polar-zonoid property because polarity interchanges a linear map with its inverse transpose, and zonoids are closed under linear images.

Let f(t,x)=∥(t,x)∥_K=h_{K°}(t,x). There is a finite nonnegative even spherical generating measure μ of K° such that
 f(t,x)=∫ |αt+u·x| dμ(α,u)
with (α,u) unit vectors in R×R^m. The whole normalized facet satisfies f(1,x)=1 for all |x|≤1, and f(1,0)=1 gives ∫|α|dμ=1. For any such x,
 0 = (f(1,x)+f(1,−x))/2−f(1,0)
   = ∫[max(|α|,|u·x|)−|α|]dμ.
The scalar identity (|a+b|+|a−b|)/2=max(|a|,|b|) was used. The integrand is nonnegative, so vanishes almost everywhere. Take a countable dense subset of the horizontal unit ball and intersect the full-measure sets for these x; continuity in x then gives |u|≤|α| simultaneously for μ-almost every generator. Since (α,u) has unit ambient norm, α≠0 on that set.

Define the probability measure ν on B_2^m by pushing |α|dμ forward under y=u/α (with arbitrary definition on the null exceptional set). Then exactly
 f(t,x)=∫_{B_2^m}|t+y·x|dν(y).
For |x|≤1 one has 1+y·x≥0, and the facet equality gives 1=1+ x·∫y dν. Hence ν has zero first moment. In particular the full facet condition can equivalently be read as ν supported in the unit ball, mean zero, and the polar of conv(−supp ν) exactly the unit ball: at t=1,
 f(1,x)=1+2∫(−1−y·x)_+ dν(y),
which equals1 iff 1+y·x≥0 on the support by continuity. This characterization is not required for the bound but verifies the meaning of the normalization.

## 3. Sharp bound and equality

The central section H at t=0 has gauge
 h(x)=f(0,x)=∫ |y·x|dν(y).
It is continuous positive for nonzero x because K is full-dimensional compact. Let σ denote normalized spherical measure on S^{m−1}. Rotational invariance and Tonelli give
 ∫ h(θ)dσ(θ)=∫ E|U·y|dν(y)=c_m∫ |y|dν(y)≤c_m.
In radial coordinates H has radial function 1/h on the unit sphere. With κ_m=|B_2^m|, its volume is therefore
 |H|_m=κ_m∫ h(θ)^{-m}dσ(θ)
      ≥κ_m [∫h dσ]^{-m}≥κ_m c_m^{-m},
because t↦t^{-m} is strictly convex on (0,∞) and decreasing. Since |F|_m=κ_m, this proves the sharp ratio bound.

Equality is possible only if |y|=1 for ν-almost every y and h is a constant (necessarily c_m) on the unit sphere, by the equality cases of the last two inequalities. Conversely these two conditions give equality. When ν is supported on the unit sphere, uniqueness of the even generating measure in the cosine transform says h(θ)=c_m exactly when the even part (ν+reflection ν)/2 equals normalized spherical measure; the odd part is invisible in h, and ν already has zero first moment by the facet condition. Thus the exact equality criterion in the normalized probability representation is
 ν supported on S^{m−1}, even part uniform.
In particular the uniform sphere law attains it. This statement describes equality among polar zonoids through the representation; it does not assert which nonzero odd parts also make K a zonoid.

For the canonical direct uniform-latitude example h_{K°}(t,x)=E|t+U·x|, its facet is exactly the normalized unit disk, while h(0,x)=c_m|x|; hence H is the ball of radius1/c_m and equality holds. The all-dimensional theorem [P] and its direct-odd strengthening [Q] establish that this same K is a zonoid in every n≥3. Therefore the bound is sharp even within the smaller bi-zonoid class in every stated dimension. Without [Q], the purely geometric bound for all polar zonoids and equality by the even dimensions of [P] do not require extra assumptions.

For completeness, changing variables in the sphere-coordinate beta density gives
 c_m = Γ(m/2)/(√π Γ((m+1)/2)).
Stirling's gamma ratio or the normalized sphere-coordinate central limit gives c_m∼√(2/(πm)). Thus in the rotational subclass the facet radius can be at most this fraction of the equatorial radius; the direct uniform latitude pair attains it exactly. This is an affine-invariant sharp cross-sectional ratio when the facet is ellipsoidal, not a universal assertion for arbitrary facet shapes.

## 4. Sources and scope

[P] B. Stone, *Faceted zonoids whose polars are zonoids in every dimension*, January 2, 2027, immutable https://github.com/blakestone-x/math/blob/548e2136b84b52768ceef8ce404f65d1abd855c2/Geometry/LonkeAlfonseca-FacetedBiZonoids-ReversedSingleLatitude-AllDimensions-UniformCompleteMonotonicity-20270102/proof.md (blob 7189372547941ec06775a94c617f95f1a251a0e3). [Q] B. Stone, direct uniform-latitude odd profile theorem with exact facet contact exponent, immutable https://github.com/blakestone-x/math/blob/7abb396f9b48e4896f4e8a63d397f2aec87b23d4/Geometry/LonkeAlfonseca-SingleLatitudeBiZonoid-DirectOddDimensions-FacetContactExponent-20270102/proof.md (blob 9da75f7bbe71fea017f0d76843c0fb2e3bed74d6). Their novelty and antecedents, including Lonke 1997 and Ryabogin–Zvavitch 2026, are recorded there. We only use their proven existence to realize equality in the bi-zonoid class; the new upper bound is the elementary independent probability and Jensen argument above. Standard spherical integration, cosine-transform uniqueness and affine invariance are credited.

## Verification receipt

Root, prior and discovery independently cold-reconstructed the complete mathematical version of 6,951 bytes, including the normalization, dense simultaneous generator inequalities, probability change, sharp radial-volume Jensen and equality criterion (all HARD). Current independent direct search and dual native AIRR/WRS registry screening through 15:37 UTC found no matching sharp ellipsoidal facet/central-section ratio for polar zonoids (scoped GREEN); the closest generic intersection body and classical ellipsoid section results differ. No priority on Jensen or first full-dimensional faceted bi-zonoid existence is claimed here.