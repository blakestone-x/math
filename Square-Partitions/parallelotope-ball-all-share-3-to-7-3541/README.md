# The ball needs a longer fence than every skew box in dimensions 3–7

At every volume split, a parallelotope (any nonsingular affine image of a cube) needs strictly less dividing perimeter than its equal-volume ball. This includes rectangular boxes and arbitrary shears.

| Dimension | Uniform strict upper bound for box perimeter divided by ball perimeter |
|---:|---:|
| 3 | 100/103 |
| 4 | 200/201 |
| 5 | 499/500 |
| 6 | 9999/10000 |
| 7 | 999/1000 |

The common mechanism combines vertex sectors, projected cuts and the short central section along a longest edge. In dimension seven the balance adapts separately to each share; a finite exact cap comparison then covers the full interval.

- **Dimensions 3–5:** [Proof](theorem.md) · [Independent audit](independent-audit.md)
- **Dimension 6:** [Proof](dim6.md) · [Independent audit](dim6-audit.md) · [Standalone exact checker](verify-dim6.js)
- **Dimension 7:** [Proof](dim7.md) · [Independent audit](dim7-audit.md) · [Standalone exact checker](verify-dim7.js)
- [Root audit](root-audit.md). To replay the two scripts, run `node verify-dim6.js` and `node verify-dim7.js` from this directory.

The theorem compares profiles; it does not identify every minimizing cut in a skew box, optimize these constants, or cover dimensions above seven. Internal mathematical audit is not external peer review.