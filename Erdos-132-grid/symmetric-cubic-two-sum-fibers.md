# Cubic ratios cannot have a full-rank palette with only two independent sums

Assume a symmetric gap ratio \(t=b/a\) in a planar set of at least 17 points and at most eight distances is cubic. The [five isolated cubic fibers](symmetric-five-exceptional-cubic-fibers.md) exclude the low-color and nonfinite branches. The [independent-sum theorem](symmetric-sum-row-degree12.md) gives at least two independent sum rows in the remaining full-rank case. If there are exactly two, the radius tuples are either generic or nongeneric.

Generic radius palettes cannot realize such a ratio: outside the affine exceptions this follows from the [all-low-degree generic fiber check](symmetric-radius-only-reduction.md), and the same exact check covers a generic full-rank cubic palette even if its ratio also lies in the affine guard set. In fact a Cramer denominator using two independent sums has degree at most two, so it cannot vanish at any cubic ratio. The modular generic enumeration and its decisive-nonedge reduction therefore do not need to exclude an affine ratio when the palette is already generic.

For the nongeneric two-sum palettes, use the [two-sum cubic radius projection](symmetric-cubic-radius-projections.md). Keep every originating palette for the 32 irreducible cubic guards; do not treat the guard itself as evidence of a configuration. At each exact positive real root and each originating palette, test strict order and both radius equations at that root before forming the signed candidates with positive height. The exact signed-edge test and 13-clique check are the same as in the [quartic algebraic fibers](symmetric-four-degree3.md), using rational-polynomial remainders and refining isolating intervals to determine signs. No modular sign transfer is assumed in this check.

| Side | Originating palette-root pairs | Rejected by order | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|
| \(t>1\) | 570 | 477 | 7 | 86 |
| \(0<t<1\) | 660 | 563 | 18 | 79 |

None survives. Therefore any remaining cubic ratio requires a nongeneric full-rank palette with at least three independent sum rows. This does not resolve the three-sum or four-sum cubic radius branches.

**Replay:** `node verify_symmetric_cubic_two_sum_fiber_projection.js | python verify_symmetric_cubic_two_sum_fibers.py` (Node.js 18+ and Python/SymPy).
