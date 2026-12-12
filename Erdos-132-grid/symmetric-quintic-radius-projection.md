# Quintic symmetric gap ratios have generic radius palettes

**Proposition (computer-assisted).** If a symmetric four-point gap ratio \(t=b/a\) of a planar set of at least 17 points with at most eight distinct positive distances has algebraic degree five, then its full-rank radius palette fits a generic affine flat over \(\mathbb Q(t)\). In particular, no exceptional radius-only fiber of degree five needs a separate geometry check.

The [degree-12 sum-row lemma](symmetric-sum-row-degree12.md) and [affine projection](symmetric-affine-projection-degree24.md) give full rank and at least two independent sum rows in this setting. A five-collinear line elsewhere would give a quadratic ratio, so the no-five condition holds everywhere. If at least three sum rows are independent, the Cramer denominator has degree at most one and palette numerators at most three. All realized radius residuals have degree at most four and therefore vanish identically for a quintic ratio. We handle exactly two independent sum rows below.

## The adjusted-sum plane

Let \(A=1,B=t^2,C=(1+t)^2,D=(2+t)^2\) be the four known colors. For each right-half radius tuple let \(V\) be the full eight-color coefficient row of \(r_0+r_3-r_1-r_2\), and use the adjusted row \(K=2V-e_D+e_B\) as in the sum-row lemma. Any linear dependence over \(\mathbb Q\) of the variable coefficients of realized sum rows also holds on all eight coefficients. Indeed its known-color residual is a degree-at-most-two polynomial vanishing at a quintic ratio, and the known-color map is injective on sum-zero vectors. Thus the full adjusted rows lie in a two-dimensional plane with independent variable projections.

Enumerate the six possible radius rank patterns over all 70 placements of the four known colors on each side of \(t=1\). Outside the explicit low-color exceptions, every noncentral tuple uses at least two unknown colors and every centered one at least one; the variable sum row is nonzero. Group proportional adjusted rows and enumerate their two-dimensional spans by grouping projective directions modulo the first direction. This constant-vector step uses arithmetic modulo 1009 losslessly: the entries of \(K\) have magnitude at most 5, so every minor relevant to ranks at most three has absolute value at most \(3!\,5^3=750<1009\). The two directions must also have independent variable projections.

For a fixed full row \(K\) and rank pattern, at most one profile of that kind can occur at a strict real palette. For an untied tuple the positive and negative pairs determine the assignment uniquely. For a tied-midpoint tuple the non-canceled entries give fixed radii at a fixed horizontal position, determining the repeated radius as well. A centered tuple has both labels determined by \(K\). Grant each retained noncentral pattern four points and each centered pattern two, with at most four centered points in a no-five set. Keep only planes whose sum-compatibility upper bound reaches 13.

## Projecting quintic radius guards

For a candidate plane take two independent variable sum rows, and append the difference rows of any two eligible tuples. The actual full-rank palette has such a basis because its sum rank is two. Generate every rank-four basis this way. Normalize and deduplicate the Cramer palettes at the certified finite-field probe from the [degree-48 proof](symmetric-four-finite-algebraic.md): all relevant ranks and affine compatibility are preserved by the probe, including equality of full-rank palette solutions. Discard a palette generically forced to have coincident or zero entries. Discard ones that cannot have the required strict order, using only the exact coefficient sign test on the real-tail-bounded intervals from the [degree-six projection](symmetric-four-degree6.md).

For each remaining Cramer palette test every potential tuple. Its sum residual has degree at most four and must vanish identically at a quintic ratio; check that identity with the certified field probe and exact polynomial arithmetic. Its difference residual has degree at most five. Either it vanishes identically, or it can vanish at a quintic ratio only if its primitive polynomial is exactly the primitive minimal polynomial of that ratio up to sign. Tally generic and quintic-matching tuples. A proposed quintic is retained only if the combined profile weight can reach 13 with the same centered cap. Test its possible real root range by the same simple transformed coefficient sign certificate; accepting extra factors only overcounts.

| Side | Critical sum planes | Cramer palettes | Rejected by order | Residual quintics retained |
|---|---:|---:|---:|---:|
| \(t>1\) | 55,613 | 110,618 | 102,498 | 27 |
| \(t<1\) | 63,747 | 133,408 | 126,139 | 15 |

The 42 retained quintics all factor over the rationals into factors of degree at most three. Their factor counts with multiplicity are \((85,13,8)\) above 1 and \((37,7,8)\) below 1 in degrees \(1,2,3\). There is no irreducible quintic and hence no exceptional degree-five radius event. Geometry for generic palettes is a separate step.

**Replay:** `node verify_symmetric_quintic_radius_projection.js | python factor_symmetric_quintic_radius_guards.py` (Node.js 18+ and Python with SymPy).