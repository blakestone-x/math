# Adjacent-equal five-chord arc: the long last gap is impossible at seventeen points

**Proposition.** A seventeen-point planar set with at most eight distances cannot have a degree-four true crossing whose supporting short arc has gaps \((a,a,z)\) with \(z>2a>0\). The reflected orientation \((z,a,a)\) is equivalent. This excludes the long-gap adjacent-equal regime, not the \(z<a\) and \(a<z<2a\) adjacent-equal regimes.

The arc offsets are \(0,a,2a,\delta=2a+z\), with \(\delta<\pi/3\). The [preceding long-gap proposition](two-novel-necessary.md) supplies both distinct novel labels in the two crossing lists. Thus the full palette consists of the five old nonunit labels \(a,2a,z,a+z,\delta\), the unit, and the two novel labels \(n_1<n_2\).

## 1. Exact profile and support covers

Place the two novel tags where prescribed in the two increasing near-to-far lists and append the unit only at a contact. Keep all four contact flags. Strict angular contraction and the applicable unit-triangle rotor inequalities give linear inequalities in the gaps and \(n_1,n_2\). Normalize the gap sum to one; the ratio line is the open segment from \((0,0,1)\) to \((1/4,1/4,1/2)\). Fourier–Motzkin projection in the two unknown angles and the inverse-slope shared-span tests give the exact ratio domains for the two strict radius signs and for equal radii. If one pair of opposite near/far tags agrees at equal radii, the other must agree because the incidence functions use the same angular deviation and the same radius. The equality branch is retained otherwise, including possible isolated phases.

With a contact there is an old nonunit tag at the same endpoint, and contraction to the unit gives \(\delta>1/2\). With no contact, one assigned old nonunit tag at each endpoint ensures every label angle at either endpoint is less than \(2\delta\); use a triangle at an old \(P\)-incidence to get \(1<3\delta\). The scale bounds are thus \([1/2,22/21]\) or \([1/3,22/21]\), respectively, with an explicit measured cosine gate for the strict aperture \(\delta<\pi/3\). The homogeneous upper bounds \(n_2<(44/21)\delta\) or \(n_2<(22/7)\delta\) are safe in those respective cases. Use the separate eliminations of the other novel angle to enclose each novel tag in each ratio/scale cell.

The [oriented two-anchor method](../d5-sum/two-contacts.md#2-endpoint-reconstruction-without-a-fully-known-anchor-pair) constructs each endpoint from any of its pairs of assigned distances, independently of the other endpoint. There are always older assigned labels available and projected novel squared intervals can also be used. In each pair's midpoint frame the square-root branch is negative because the endpoint lies before or after the entire arc and has radius \(<1\). Intersect the interval reconstructions and tighten both novel squared values against the measured incidences. Test the remaining anchor incidences, unit \(PQ\) distance, radius upper bounds and signs, orientation sectors and complete palette. If both opposite near/far pairs match, the endpoints reflect across the ray at angle \(\delta/2\); midpoint-frame ordinates are \(\mp1/2\), and both near/far values give additional enclosures of the common abscissa. At every phase, all interval operations are outward; a pair with no positive denominator bound can be skipped rather than falsely excluding a cell.

When the geometry alone does not decide a cell, the full palette is known in intervals, so use the [eight-label candidate check](../d5-sum/two-contacts.md#3-exact-enlargement-and-boundary-gates): transfer by \((T-P)\overline{(Q-P)}\) to diameter coordinates. There are only \(8^3\) possible squared-incidence triples to \(P,Q\) and a third support reference with determinate nonzero vertical coordinate. Each triple fixes at most one point, recoverable with linear equations. Directed inequalities retain every candidate compatible with the remaining support labels. Fewer than ten possible additions excludes seventeen points in that cell.

## 2. Two geometric guards

If \(p_0=a\) and \(p_2=2a\) when \(a\le10^{-3}\), the incidence \(PA_2=\ell_{2a}\) equals the chord at offset \(2a\) from \(A_0\). As in the [local-equality estimate](../diameter-degree-four-d6-zero-contact-sole-reveal.md#3-additional-directed-boundary-gates), writing \(\epsilon=1-r_P\) and \(\theta>0\) for the deviation of \(P\)'s ray before \(A_0\), the equality
\[
 \ell_g^2=\epsilon^2+r_P\ell_{g+\theta}^2,\qquad g=2a,
\]
implies \(0<\epsilon<\ell_g^2\) and \(PA_0<2\ell_g^2\). The stated argument applies also at \(g\le0.002\): \(r_P^{-1/2}-1\le2\epsilon\), \(\ell_\theta\le4\ell_g\epsilon\) and \(1+4\ell_g<2\). This would make \(PA_0<8a^2\), contradicting \(PA_0=\ell_a>0.99a\).

If radii are equal and \(p_1=q_1\), the common anchor tag fixes equal absolute angular deviations from \(O A_1\), so \(P,Q\) reflect across that ray. In its frame their ordinates are \(-1/2,+1/2\). The squared incidences to \(A_0=e^{-ia}\) then differ by exactly \(2\sin a\), with \(Q\)'s the larger. In a profile with \((p_0,q_0)=(z,a+z)\) or \((a+z,\delta)\) the same difference is
\[
 4\sin(a/2)\sin((p_0+q_0)/2).
\]
Thus \(\sin((p_0+q_0)/2)=\cos(a/2)\), impossible because \(p_0,q_0\le\delta<\pi/3\) and \(a<\pi/3\).

## 3. Palette-size checks at collapsed-gap phases

All size gates have \(a\le10^{-3}\) and ensure that the only short labels are \(\ell_a,\ell_{2a}\). Their squared ratio is \(4\cos^2(a/2)\), within \(1/50\) of \(4\). Hence within each primary class the two squared labels scaled by \(\ell_a^2\) are in the robust binary bands about \(1,4\). The [exact 64-pattern determinant certificate](../diameter-degree-four-d6-zero-contact-sole-reveal.md#3-additional-directed-boundary-gates), included in the replay, excludes four points in a class. The primary classes are the equivalence classes by short distance or equality; twice the short upper bound \(0.002\) lies below the lower bound on any other label, so the relation is transitive.

* **Long remaining labels.** When \(\ell_z\ge4/5\), all three old long labels are at least \(4/5\). A novel label at one of the first three anchors on either endpoint's list is within \(2a\) in length of any old long tag on that same list's first three anchors, by the triangle inequality; unit \(Q A_0\) can be used in the same way. A far novel \(P A_3\) is greater than any preceding old long tag. The gate needs each novel label to be forced to length \(\ge3/4\) by these tests or by its directed measured interval. Then every interclass distance is at least \(3/4\) at diameter one. Four planar representatives with that property are impossible by the [large-distance angle argument](../diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries); hence there are at most nine points.
* **Two bands among remaining labels.** When \(a\le10^{-4}\), put the three old long labels' squares inside the interior tolerance \(0.004\) about \(0.267949\) or \(0.381966\), using the same center for all three. From an old medium incidence among an endpoint's first three anchors, each novel incidence within those three anchors differs in square by at most \(4a\) (difference of distances \(\le2a\), sum \(\le2\)), so is within \(0.005\) of the chosen center. A novel label can also be certified by its directed interval to lie within this medium band or the unit band \(1\pm0.005\). For the unit band only the lower bound needs testing because the diameter is one. When both novel labels are certified, interclass representatives use just the medium and unit bands. The [exact six-point two-band Gram certificates](../diameter-degree-four-d6-double-interior-reveal.md) apply to both centers and are included in the replay: 28 or 21 viable local quadruple assignments, respectively, but no compatible assignment to six points out of \(2^{15}\). At most five classes of at most three points give at most fifteen points.

## Replay

| Contact count | Raw strict profiles | After rotor | Radius/span exclusions | Exact interval closures | Directed cells |
|---|---:|---:|---:|---:|---:|
| Zero | 764 | 764 | 228 | 536 | 30,370 |
| One | 659 | 415 | 48 | 367 | 49,206 |
| Two | 171 | 171 | 66 | 105 | 9,702 |
| Total | 1,594 | 1,350 | 342 | 1,008 | 89,278 |

The respective maximum depths are 23, 29 and 22.

Standard Python 3, no external packages. Geometry and all Gram bounds are exact, and unresolved interval cells are hard failures. The replay includes an ordered-profile ledger digest for each contact count.

`python diameter-degree-four-d5-equal-long-all-contacts.py | diff -u diameter-degree-four-d5-equal-long-all-contacts-replay.txt -`
