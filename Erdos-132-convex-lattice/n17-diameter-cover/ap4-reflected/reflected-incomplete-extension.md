# No reflected AP4 crossing with an incomplete seven-point palette

**Proposition.** Let a planar set have at most eight distances and diameter one. Suppose it has a diameter-degree-four vertex \(O\), whose four unit neighbors are equally angularly spaced on their short arc, and a true crossing \(PQ\) interchanged by reflection through the short-arc bisector. If the seven references \(O,A_0,A_1,A_2,A_3,P,Q\) determine fewer than eight squared distances, then the set has at most fifteen points. The companion [complete-palette proof](reflected-complete.md) covers the other case, so **a seventeen-point counterexample has no reflected true crossing at an AP4 diameter star**. The result does not rule out asymmetric true crossings or settle the entire AP4 degree-four regime.

Use the phases and notation of [the finite ledger](reflected-incomplete-phases.md). The checker below independently reconstructs its univariate polynomials, factors them, and isolates their real roots in \(0<t<9/100\) by exact SymPy rational isolating intervals of width at most \(10^{-42}\). There are 59 phase rows. The phase and row determine \(h\) rationally except when the selected old incidences have the same cosine, when the old hit gives \(h=\cos\gamma_k\pm\sqrt{L_k-(1/2+\sin\gamma_k)^2}\). Both signs are tested. No intermediate rounding selects a branch; intervals are rounded outwards on the grid \(2^{-150}\mathbb Z\). Point-coordinate arithmetic uses rational expressions in \(t,h\), not approximate trigonometry.

## Geometry and zero tests

For every \(h\) choice, the checker filters \(0<h<\sqrt3/2\), the short-arc inequality \(\sin(3u)<1/2\), the required old assignments, strictly ordered anchor distances, mutual distances at most one, and strict noncollinearity of the seven diameter endpoints. Each rejection checks an interval inequality or an exact equality. There are 29 retained algebraic support descriptions, allowing repeats.

An exact equality is evaluated in the arithmetic of pairs \(a+bz\) over \(\mathbb Q[t]/(f)\), where \(f\) is the irreducible phase factor. In a rational branch \(b=z=0\); in a quadratic branch \(z\) is the signed square root of the specific reduced radicand \(H\). If \(a=b=0\), or \(a=0=H\), the result is zero. Otherwise a nonzero residue of \(a^2-Hb^2\) certifies nonzero. If that norm is zero, exactly one of the two conjugate interval tests must contain zero; the replay asserts this and resolves the sign-specific equality accordingly. The equality tests also handle exact parallelism and centers that fall exactly on a circle. No numerical tolerance is interpreted as equality.

## Candidate positions and label groups

With the four old labels \(L=\{S_1,S_2,S_3,1\}\), any extra point lies in one of these four explicitly generated pools:

1. Two old incidences: an intersection of two circles centered at distinct references, with both squared radii in \(L\).
2. One old incidence: an intersection of its reference circle with the perpendicular bisector of an equal pair among the other six reference distances. Such a pair exists because there are at most four novel values.
3. No old incidence and three equal incidences: a circumcenter of three references.
4. No old incidence and no equality triple: the seven reference incidences must split as \(2+2+2+1\), so the point intersects two nonparallel pair bisectors, unless all three bisectors coincide. The sole coincident-bisector moving case was excluded in [the AP4 axis lemma](../diameter-degree-four-ap4-axis.md). This dependency is essential: coincident bisectors are not treated as if they yielded finitely many points on their own.

For clarity, for two circle centers \(a,b\), put \(v=b-a\), \(s=|v|^2\), \(w=(d_a-d_b+s)/(2s)\), and let \(J\) rotate by \(\pi/2\). The candidates are
\[
 a+w v\ \pm\ Jv\sqrt{(d_a-w^2s)/s}.
\]
For a circle centered at \(c\) and bisector of \(a,b\), the perpendicular foot is \(c+w v\) with \(w=(|b|^2-|a|^2-2v\cdot c)/(2s)\); the two candidates are obtained with the same formula relative to \(c\). Circumcenters and bisector intersections are linear systems in two coordinates. A determinant interval including zero is skipped only after the checker establishes exact zero; if bisectors are parallel and distinct there is no intersection, and if coincident, another independent pair is selected by the pool unless the excluded axis case applies. In circle-generated candidates a box is removed as an already counted reference only when that very reference satisfies the reconstruction equations exactly and has the appropriate sign on the transverse coordinate. These tests are certified, including tangencies.

Examine every candidate box. Reject certified distances greater than one, radius at least one, or more than eight pairwise separated **groups** of reference-distance intervals. To form groups sort closed intervals by their lower endpoints and merge all overlapping intervals; different groups are disjoint, so distinct groups require distinct exact squared distances. Include the seven support's own distance intervals among the intervals when doing this first palette test. Any actual additional point survives.

Take the union of the distance intervals supplied by all surviving candidate boxes and the fixed support, and group again. Mark a group as fixed if it contains any support distance interval. A valid metric palette must devote at least one slot to each fixed group. Every exact distance involving at least one reference is enclosed by one of the groups. The checker considers all ways of choosing the remaining slots from the enlarged list of groups **with repetition and including the fixed groups**. Thus it does not assume distinct novel values cannot land within one interval, and it does not assume they have all been measured. Any unused slots may be padded by repeating an interval, since distances between extra points alone are not needed in this upper bound.

For each such eight-slot interval palette, use the four-anchor consistency identity and explicit reconstruction from the complete-palette proof. Test all four anchor choices, then test the radial identity and distances to \(O,P,Q\) against the interval palette. A proposed four-tuple produces at most one extra point for fixed exact label values, so the number of accepted tuples is a valid upper bound even when intervals are repeated. The candidate-generation phase may generate the same position many times; this cannot inflate the theorem's final point count, which uses the separate four-tuple count for each possible palette.

## Replay bounds

Nineteen support descriptions admit no extra point even before completing their palettes. The other ten support descriptions fall into three repeated ledger patterns, all with both extreme contacts. It is not necessary to identify their exact duplicates to obtain the bound.

| Candidate constructions passing first palette test | Resulting disjoint label groups | Palettes checked with repetition | Maximal accepted four-tuples | Support descriptions |
|---:|---:|---:|---:|---:|
| 47 | 14 | 105 | 2 | 3 |
| 146 | 13 | 91 | 8 | 3 |
| 158 | 18 | 171 | 2 | 4 |

At most eight additional points can coexist, so the incomplete-palette configuration has at most \(7+8=15\) points. The bound is not asserted sharp. Together with the complete-palette case, this proves that any degree-four AP4 star in a seventeen-point counterexample admits **only asymmetric** true crossings.

**Replay.** `python reflected-incomplete-extension.py | diff -u reflected-incomplete-extension-replay.txt -` with Python 3 and SymPy 1.14.
