# Symmetric four-anchor gap ratio: algebraic degree at most two

**Theorem (computer-assisted).** If a planar set with at least 17 points and at most eight distinct distances contains four collinear anchors with consecutive gaps \(a,b,a\), then the positive real ratio \(t=b/a\) has algebraic degree at most two over \(\mathbf Q\).

The result does not assert that all quadratic or rational ratios are feasible. It does not handle an arbitrary nonsymmetric four-anchor arrangement or resolve unrestricted Erdős #132.

## Reduce to a no-five cubic fiber

The [degree-three theorem](symmetric-four-degree3.md) already bounds the degree by three. In the presence of any five collinear points, the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) gives the squared palette \(\{1,3,4,7,9,12,13,16\}\) in its own unit normalization. Since both anchor gaps \(a,b\) are distances in that one set, \(t^2=b^2/a^2\) is then a quotient of integers, proving degree at most two immediately.

Otherwise use the same symmetry anchors in a 17-point subset with no five collinear, and suppose the ratio is cubic. The [cubic radius projections](symmetric-cubic-radius-projections.md) show that, apart from four isolated low-color cubics and one additional possible nonfinite cubic, any surviving cubic has eight colors and a full-rank realized radius system. The five exceptions are globally excluded by the [isolated cubic geometry checks](symmetric-five-exceptional-cubic-fibers.md). The [independent-sum lemma](symmetric-sum-row-degree12.md) now gives at least two independent sum rows.

## Generic and nongeneric full-rank palettes

Choose a basis of four variable rows at the actual ratio, using at least two sum rows. Its determinant \(\Delta\) has degree at most two, because each variable sum row is constant and there are at most two variable difference rows. It is nonzero at the cubic ratio, hence a nonzero polynomial, and likewise has no cubic real root. If each realized radius tuple is satisfied identically in the resulting rational-function palette, the [generic-geometry exact rerun](symmetric-radius-only-reduction.md) rejects the corresponding cubic fiber, regardless of membership in the affine guard index. The affine-index avoidance hypothesis in that note served only to establish full rank, obtain two independent sums, and ensure that the denominator does not vanish at the actual ratio. All three facts have just been established directly at the cubic ratio. The symbolic-to-finite-field traversal preserves the generic raw radius rank via its certified determinant bounds before its exact real-fiber step, and the cubic ratio is neither exceptional rational knot \(1\) nor \(2\).

If a realized radius tuple fails identically, consider the rank of the sum rows. The [two-sum origin checker](symmetric-cubic-two-sum-fibers.md), [three-sum origin checker](symmetric-cubic-three-sum-fibers.md), and [four-sum origin checker](symmetric-cubic-four-sum-fibers.md) reject ranks two, three and four, respectively. In each of these branches the finite list is only a list of possible radius-polynomial guards until its originating palettes and geometric profiles have been tested. All such tests reject the necessary 13-clique. These cases exhaust the assumed cubic.
