# Cubic radius exceptions: the nonfinite branch and two independent sums

This is a **necessary-candidate reduction**, not a list of geometrically feasible cubic gap ratios. For a cubic symmetric ratio, outside the four cubic exceptions in the [low-color table](symmetric-moving-colors.md):

1. If the realized affine palette has positive dimension, its ratio must be the root in \((0,1)\) of \(t^3+2t^2-2\).
2. If the palette has full rank, exactly two independent sum rows, and its realized radius tuples do not already hold on a generic formal palette, its ratio is among the 32 entries of the [explicit cubic radius index](symmetric-cubic-radius-index.json) (18 above 1 and 14 below).

The cubic exceptions from the low-color table are the roots of \(t^3+2t^2-t-1\) and \(t^3+4t^2+3t-1\) below 1, and \(t^3+t^2-2t-3\) and \(t^3+t^2-2t-1\) above 1. These are not asserted feasible. The full-rank cases of three or four independent sum rows, the generic geometric fibers, and the rational and quadratic strata are not classified in this note.

## Method

No cubic candidate can contain a five-point line, since the normalized squared spectrum of the five-collinear branch makes its symmetric ratio quadratic. The moving-color proof shows, outside the four exceptions, that a positive-dimensional palette moves one entry and that all actual radius profiles use seven stationary colors. Otherwise there are eight fixed palette colors. In either case the [adjusted sum-row argument](symmetric-sum-row-degree12.md) gives at least two independent variable sum rows: its potential obstruction has degree at most two and cannot vanish at a cubic ratio. Likewise linear relations among actual sum rows lift from variable projections to their full adjusted label vectors.

Use the adjusted-sum plane enumeration of the [quartic proof](symmetric-four-degree3.md). In the full-rank case with two independent sums choose those two sums and two difference rows as a Cramer basis at the actual ratio. Every actual profile has an identically satisfied sum equation because its adjusted sum row lies in the same plane. The remaining residuals have degree at most five. In the seven-color case with two sums use one difference row rather than two; the difference residual degree is at most four. Any cubic root must be detected by a common cubic factor of all the nonzero residuals of its realized tuples. The code projects via a coprime partition into common factors and tallies supported profile types, with the same no-five cap of four centered points. Factors are kept only when this bound can reach 13 signed points. Radius ordering and geometry are not used to infer feasibility from a retained factor.

For seven colors with three independent sums, use three sums only as the Cramer basis. The same adjusted-sum three-space enumeration gives color numerators of degree at most two and difference residuals of degree at most three. A nonzero realized residual must be proportional to a common cubic minimal polynomial. Group these and count their projected support. There is no generic seven-color palette with enough radius slots in either rank branch. After factoring the guards, both seven-color branches give the same sole cubic candidate \(t^3+2t^2-2\) in the lower interval and none above 1.

| Branch | Critical sum spaces, upper/lower | Retained cubic factors, upper/lower |
|---|---:|---:|
| Eight colors, two sums | 55,613 / 63,747 | 18 / 14 |
| Seven colors, two sums | 5,464 / 6,266 | 0 / 1 |
| Seven colors, three sums | 55,489 / 63,524 | 0 / 1 |

The two lower seven-color guards represent the same ratio, not two distinct ones.

**Replay:** Pipe each of [verify_symmetric_cubic_full_rank_two_sums.js](verify_symmetric_cubic_full_rank_two_sums.js), [verify_symmetric_cubic_seven_rank2.js](verify_symmetric_cubic_seven_rank2.js), and [verify_symmetric_cubic_seven_rank3.js](verify_symmetric_cubic_seven_rank3.js) to [factor_symmetric_cubic_radius_guards.py](factor_symmetric_cubic_radius_guards.py) using Node.js 18+ and Python/SymPy. Exact real-root counts are used only for the necessary-factor filter.
