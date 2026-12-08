# Symmetric four-point gaps: no degree-four ratios

**Theorem (computer-assisted).** Every symmetric four-point gap ratio \(t=b/a\) in a planar set with at least 17 points and at most eight distinct distances is algebraic of degree at most three. This closes the degree-four stratum left by [the previous bound](symmetric-four-degree4.md); the cubic, quadratic and rational strata are not classified.

## 1. Reduction to either seven or eight stationary radius colors

Assume \(\tau=t\) has algebraic degree four. If any line contains five points, the squared-spectrum argument in the [degree-24 proof](symmetric-affine-projection-degree24.md) makes the ratio quadratic, so suppose no five points are collinear. The [moving-color lemma](symmetric-moving-colors.md) applies outside its 14 exceptions of degrees at most three. It shows that the affine palette of the realized tuples either has rank four, or exactly one of the unknown colors moves and the other seven colors support all 13 off-line profiles. In the second case the stationary radius system has rank three. The [sum-row lemma](symmetric-sum-row-degree12.md) gives at least two independent variable sum rows.

For any actual family of these sum rows, its full adjusted rows \(K\) have the same rank as the variable projections. Indeed any rational dependence among the variable projections produces a known-color polynomial of degree at most two that vanishes at \(\tau\), hence is identically zero. The injectivity on known-label coefficient vectors of sum zero then gives the same dependence among the full \(K\) rows. No assumption about the 941 affine exceptional ratios is made in the argument below.

## 2. Exceptional radius cases by sum rank

A Cramer basis here is always selected at the actual ratio, so its determinant does not vanish there. As a rational-function palette it has numerator degrees at most \(2+d\) and denominator degree at most \(d\), where \(d\) is the number of difference rows in the basis. The old squared colors have the same maximum numerator degree.

- **Seven stationary colors, three sum rows.** Their palette comes from a rank-three basis of sums only. Every radius residual has degree at most three and vanishes identically. This gives a generic seven-color radius palette supporting 13 points, excluded by the [previous seven-color projection](symmetric-affine-projection-degree24.md).
- **Seven stationary colors, two sum rows.** Use two sums and one difference; its difference residuals have degree at most four. The seven-color program enumerates all adjusted-sum planes and all such bases. As in the quintic-radius projection, it tallies generic profiles and common residual factors, with at most four centered points. Across 5,464 upper-side and 6,266 lower-side planes there is no sufficient generic palette and no quartic guard. Thus this case is impossible, even when a pair of complete tuples is not generically compatible.
- **Eight stationary colors, four sum rows.** Use four sums only. The residual degrees are at most three, so all realized radius assignments hold generically.
- **Eight stationary colors, two sum rows.** Use two sums and two differences. In the adjusted-sum plane, all realized sum rows are already satisfied formally. Their difference residuals have degree at most five. For an actual quartic the nonzero residuals of realized profiles must have a common factor of degree four. The full-rank/two-sum program uses the same Cramer palettes as the quintic radius projection but accumulates a coprime partition of the residual factors, so it also catches a quartic factor inside a quintic residual. Across 55,613 upper and 63,747 lower planes, no degree-at-least-four factor can support enough additional profiles; only the generic branch remains.
- **Eight stationary colors, three sum rows.** Use three sums and one difference. The exceptional branch is enumerated by the rank-three program described next. It leaves no quartic guards, so only the generic branch remains here too.

In the plane computations each profile is labeled by its right-half radius pattern and palette indices. A fixed noncentral adjusted row and tied midpoint type admit at most one such profile, because the uncanceled radii and that fixed horizontal midpoint determine the remaining radius. A fixed strict row determines the two ordered pairs of colors directly. Thus the radius-only caps of four points per noncentral slot and at most four centered points in total are safe when counting which adjusted-row subspaces need a test. All programs safely overcount until their exact geometry steps.

### Three-sum spaces

Normalize full adjusted rows up to nonzero scalar. Enumerate their spans of dimension three by successive quotients: group projective directions modulo a first direction, then group again modulo a second quotient direction. Retain a subspace only for its earliest representatives and when its crude profile cap reaches 13. The fixed small prime 32,749 preserves all ranks needed for equality of these spaces and for independent variable projection: the original entries have magnitude at most five, and any needed minor has size at most four and absolute value at most \(4!\,5^4=15{,}000\). In particular quotient coincidences cannot hide or create distinct rational subspaces. The program also rejects a row space when an integer combination of its rows gives suffix coefficients all of one sign and not all zero: the corresponding form cannot vanish at a strictly increasing palette. The two- and three-row tests use a perpendicular or cross product of suffix columns to demonstrate such a combination.

Choose three independent sum rows of the space. They describe the palette as an affine line in one free parameter \(z\), with constant denominator and polynomial numerators of degree at most two for its fixed part. Each difference row becomes \(A_i(t)z+B_i(t)=0\), with \(\deg A_i\le1\), \(\deg B_i\le3\). At the actual quartic at least one selected row has \(A_i(\tau)\ne0\), since the affine rank is four. Fix that row as base. A second row with \(A_j\equiv0\) is either universally compatible or has a nonzero degree-at-most-three residual, impossible here. Otherwise its compatibility is tested by \(A_iB_j-A_jB_i\), of degree at most four. A nonzero such residual at an actual degree-four root must be proportional to its primitive irreducible quartic. Any residual vanishing at \(-2,-1,0,\) or \(1\) cannot be such a polynomial. Group the remaining primitive quartics, add their slot counts to the generic ones, and test palette order and the possible real interval by the safe coefficient sign tests. On the upper side this examines 1,998,828 sum spaces and on the lower side 2,291,789. No candidate quartic remains on either side. The two final summaries have `hit:0` and empty `K` arrays.

## 3. Exact geometry for the generic quartic palettes

The generic decisive-nonedge extractor in the [degree-six proof](symmetric-four-degree6.md) applies now, with all independent-sum ranks and a guard threshold of degree four. For each locally retained polynomial, factor it over the rationals, retain each irreducible quartic with a real root in the permitted tail-bounded interval, and keep its originating palette. Any actual representation in a generic palette must be in such a fiber: lifting its signed coordinates would otherwise preserve every decisive field nonedge, contradicting the exact field clique rejection.

Evaluate each of these fibers, not merely its guard factor. Work modulo its irreducible quartic \(f\) for exact equality tests. Isolate each positive real root in the corresponding interval using exact rational algebraic isolation. A polynomial is zero at that root exactly when its remainder modulo \(f\) is zero. Otherwise, refine the isolating interval by bisection until a rational Horner interval for the remainder has one sign; because the value is nonzero this terminates. This gives exact signs for palette order, heights and actual signed edge compatibility.

In a candidate palette with denominator \(\Delta\) and first-radius numerator \(R\), write \(x=X/(2\Delta)\). The height has numerator \(4\Delta R-X^2\) over \(4\Delta^2\). Keep only positive heights, and both signs and every reflected slot. For two slots, using \(R,S,X,Y,E\) as in the degree-12 note, the canceled edge polynomial must vanish modulo \(f\); the sign of \(A-c\) in that squared identity is the sign of \(2\Delta(R+S-E)-XY\), and must equal the product of the vertical signs. This builds the true signed graph in that fiber. Reject it if there is no clique of size 13.

| Side | Guard factors with real roots | Palette-root pairs | Failed order | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|---:|
| \(t>1\) | 131 | 583 | 347 | 0 | 236 |
| \(0<t<1\) | 72 | 360 | 191 | 16 | 153 |

No fiber realizes an allowed configuration. This finishes the generic case and the degree-four stratum.

## Replay

- `node verify_symmetric_quartic_rank2_radii.js` checks eight colors with two independent sums.
- `node verify_symmetric_quartic_seven_color_radii.js` checks the nonfinite radius branch.
- `node verify_symmetric_quartic_rank3_radii.js` lists the three-sum exceptional projection. It must print final empty `K` arrays on both sides. This is the longest check (minutes rather than seconds).
- `node verify_symmetric_quartic_geometry_projection.js | python verify_symmetric_quartic_geometry_fibers.py` checks the generic quartic fibers using exact SymPy rational-polynomial arithmetic.
