# Disjoint new spoke labels cannot extend in the symmetric minimum half

In the N17 residual of Erdős–Pach #132, suppose the subcubic diameter graph has cover number at least four and a symmetric nonregular diameter five-cycle in the minimum fixed-deficit half with leafless fixed site. Then the two nonaxial maximum-site leaves cannot have disjoint spoke-gap label pairs if all four gap labels are new. This theorem uses the N17 frequency hypothesis of eight distances, each nondiameter occurring at least 18 times.

Use the [symmetric phase atlas](../c5-symmetric-minimum-nonaxial-maximum-pair-atlas.md) and its notation. At the two required maximum sites \(X_2,X_3\), write the position angles as \(x,y\in(0,\beta)\), measured from their mutual ordinary spoke. Their two gap pairs are \(\{x,\beta-x\}\) and \(\{y,\beta-y\}\). Under the hypothesis the core of seven reference points measures the exact complete palette
\[
 {\cal P}=\{D_0,D_c,B,1,S_x,S_{\beta-x},S_y,S_{\beta-y}\},
 \qquad S_t=2-2\cos t .
\]
At least one middle-site leaf \(G\) is required by the cover. We may assume it is at \(X_1\) by reflecting, with no order assumption on \(x,y\).

## 1. Thirteen exact two-parameter charts

The two positive middle-site gap angles sum to \(\gamma\) and each is strictly smaller than \(\gamma\). As \(\gamma\) itself and the larger old angles are unavailable, the source list for either gap is
\[
       (2\theta,\ x,\ \beta-x,\ y,\ \beta-y).
\]
The unordered pairs with repetition give fifteen indexed possibilities, but the two complementary pairs from one maximum site sum to \(\beta>\gamma\) and are excluded. For every remaining pair we allow either gap to be the angle from \(X_1X_0\).

* For two copies of \(2\theta\), the equality \(\gamma=4\theta\) fixes \(T\) in its isolating bracket \(.13791710\pm 2\cdot10^{-8}\). Its uniqueness follows since \(\gamma-4\theta=\pi/2-5\theta-\beta\) has derivative \(1/w-5/C<0\) on \(0<T<T_*\). The verifier checks opposite chord-square signs at the bracket endpoints. The two free variables are \(\tan(x/2),\tan(y/2)\).
* For \(2\theta\) and one new gap, or two copies of the same new gap, that selected maximum-site gap is respectively \(\gamma-2\theta\) or \(\gamma/2\). Its position angle follows immediately, taking the complement from \(\beta\) when the chosen label is the second gap. Use \(T\) and the half-angle tangent of the other position angle as the free variables.
* When the two selected gaps come from different maximum sites, use \(T,\tan(x/2)\) as free variables. The designated gap at \(X_3\) is \(\gamma\) minus the designated gap at \(X_2\); again complement from \(\beta\) if needed to obtain its position angle \(y\).

All angle algebra uses sine-cosine pairs, with \(\gamma=\pi/2-\theta-\beta\) and the positive gamma half-angle where needed. Each chart checks the open spoke gaps. Every half-angle tangent is smaller than \(1/\sqrt3<.58\) since each maximum deficit is at most \(\pi/3\). For the charts with free \(T\), the lower bound is \(T\ge1/256\), by \(D_0=4T^2\) and the [ambient N17 distance-ratio bound](https://github.com/blakestone-x/math/blob/316b3347ec3010bead2713f3d11c05760748f178/Erdos-132-convex-lattice/n17-diameter-cover/c7-five-deficit-ratio-complete/README.md#a-universal-distance-ratio-obstruction-at-seventeen-points). The upper bound is \(T<.23130\): the atlas shows that the disjoint-new configuration requires \(L(\beta/2)\le B\), and the [axial computation](../c5-symmetric-minimum-maximum-site-axial-pair/README.md) brackets that threshold below .23130.

## 2. Directed geometry and finite point count

Compute both maximum-site leaves and the proposed middle leaf from their reconstructed angle pairs. All their squares to each other and to the five trunk points (other than already fixed unit diameters) must lie in \({\cal P}\), not exceed one, and have lower physical bound \(1/16384\). Test those conditions by interval enclosures. Also, a split of the eight certified palette labels into a lower and an upper group with the lower group's greatest upper bound less than a quarter of the upper group's least lower bound contradicts the consecutive squared-distance ratio. These ratio and minimum tests concern the ambient set and are used only in the N17 frequency setting.

For any surviving proposed eight-point support (the trunk and three leaves), the two unit-separated trunk centers \(X_2,X_3\) determine every additional point from its ordered pair of squares to those centers:
\[
 Y=X_2+(u,v),\qquad v=(1+a-b)/2,\qquad u=\pm\sqrt{a-v^2}.
\]
Keep both signs and check every reference square. Merge enclosing rectangles only if their combined rectangular hull's squared diameter is strictly below \(1/16384\); one such rectangle can hold at most one point. At most eight surviving rectangles then gives at most 16 points.

The thirteen exact directed covers in the lexicographic order of the allowed source-index pairs have cell counts
\[
 39,\ 609,\ 1103,\ 609,\ 1103,\ 191,\ 571,\ 1013,\ 437,\ 1229,\ 1899,\ 187,\ 437 .
\]
The maximal depth is 16. All covers terminate with no unresolved cell, using arithmetic outward on denominator \(2^{55}\). No equality branch, missing color, or numerical endpoint is inferred from a sample.

## 3. Scope and synthesis

This closes the last minimum-side leafless subcubic symmetric case. The [old-spoke obstruction](../c5-symmetric-minimum-any-maximum-old-spoke/README.md) excludes any old gap. In the remaining all-new case, a shared gap forces true mirror or complementary positions. The [true-mirror exclusion](../c5-symmetric-minimum-mirror-no-old-spokes/README.md) (and its [constant-gap chart](../c5-symmetric-minimum-mirror-constant-gap/README.md)) and the [complementary exclusion](../c5-symmetric-minimum-complementary-no-old-spokes/README.md) exclude those; the remaining pairs are exactly the disjoint case proved here. Axial and mixed pairs were separately dealt with in the [axial](../c5-symmetric-minimum-maximum-site-axial-pair/README.md) and [mixed](../c5-symmetric-minimum-maximum-site-mixed-pair/README.md) packets.

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic `../d4-symmetric-short-middle/verify.js` present. This is a symmetric C5 result; it does not assert closure for an all-five-distinct nonregular C5 or for another trunk.
