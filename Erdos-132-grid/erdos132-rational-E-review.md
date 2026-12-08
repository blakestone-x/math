# All rational affine-exception ratios for four symmetric anchors

**Theorem.** Let a finite planar set determine at most eight distinct positive distances and contain at least seventeen points. If four collinear points have successive gaps proportional to 1:t:1 and the ratio t is a rational member of the existing affine exception set E, then t is 1 or 2. This does not exclude rational ratios outside E, nor any of the quadratic members of E.

The input [symmetric-affine-exception-index.json](symmetric-affine-exception-index.json) records irreducible factors for rank and pair-consistency exceptions. A rational root must come from a linear factor. There are 28 distinct linear factors, each written as a·t−b with coprime positive integers a,b. The prior small-gap proof covers those with a,b≤6 (including the previously classified realizable ratios 1 and 2), and the continuous upper-tail proof covers t≥14. There are just seven other ratios listed below. A set of at least 17 with five points on the anchor line must have them evenly spaced by the earlier five-collinear theorem; any symmetric four-subset then has ratio 1 or 2. Consequently all seven remaining ratios require exactly four points on their anchor line, and we test for thirteen off-line points.

The supplementary checker reuses the rational affine profile and stationary-distance pruning from the original [small-gap certificate](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/symmetric-four-small-gaps.md), and computes its seven-case input directly from E. It enumerates the four known positions in an eight-entry palette (unused entries may be padded by arbitrary distinct positive values), each possible anchor-radius tuple and each feasible affine flat. The four anchors are 0,a,a+b,2a+b. At any flat capable of producing thirteen off-line vertices, its stationary signed vertices have rational x and squared height, so unordered-pair squared distances are exactly rational values or expressions A±√B with A,B rational. When √B is irrational, the rational part and signed radical are uniquely determined by the value. Thus equality and the remaining budget of free colors are exact, even though moving vertices are allowed for free in this rejection test. All seven fibers are excluded.

| Ratio | Flats | Feasible profiles | Nonfinite critical flats |
|---:|---:|---:|---:|
| 8 | 14,833 | 2,370 | 50 |
| 10 | 14,833 | 2,370 | 50 |
| 12 | 14,833 | 2,370 | 50 |
| 8/3 | 14,521 | 2,353 | 50 |
| 10/3 | 14,730 | 2,370 | 50 |
| 9/4 | 14,396 | 2,353 | 50 |
| 2/7 | 12,105 | 2,108 | 49 |

The checker uses guarded safe-integer arithmetic for the affine system and BigInt for geometry. Run it with Node 18+ from the directory containing the existing JSON index. This is a finite exception-set reduction, not a solution of Erdős–Pach #132.