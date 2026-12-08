# Rational ratios with three or four rank-preserving sum rows

**Scoped exclusion.** Suppose a 17-point planar set has at most eight distances, no five collinear points, and four symmetric collinear anchors with gaps \(a,b,a\). Put \(t=b/a\), and suppose \(t\) is rational and outside the [explicit affine exception set \(E\)](symmetric-affine-exception-index.json). Let \(r\) be the rank of the variable-color part of the realized sum rows. If \(r\) is 3 or 4 and the full adjusted sum rows also have rank \(r\), no such configuration exists.

The equality of the two ranks is a hypothesis: at a rational ratio it is not automatic. This does not close the rational problem, handle configurations inside \(E\), or rule out the known \(t=2\) set.

## Three-sum radius projection

Outside \(E\) the [radius-only reduction](symmetric-radius-only-reduction.md) gives an eight-color full-rank realized radius system and a nongeneric radius equation. Under rank preservation, the full adjusted rows of all actual profiles are within one three-dimensional span whose variable part has rank three. Enumerate these spaces by the exact projective quotient and weighted support procedure of the [three-sum cubic projection](symmetric-cubic-three-sum-projection.md). The rank-preservation hypothesis is used in place of that proof's argument based on irrationality degree. The same low-color exceptions are already in \(E\).

A three-sum space has a Cramer pencil with colors \((Y_k+V_kz)/d\), with constant nonzero \(d\) and direction \(V\). For an allowed profile the difference equation is \(A_i(T)z+B_i(T)=0\), with \(\deg A_i\le1,\deg B_i\le3\). At the actual ratio some realized profile has \(A_i(t)\ne0\), by full rank. Pick it as the base. The residual for any other profile is \(A_iB_j-A_jB_i\). It has degree at most four, and every nonzero realized residual vanishes at \(t\). In particular an \(A_j\equiv0\) profile still contributes the residual \(A_iB_j\).

Factor out zero roots from each residual, then list every positive rational root by the rational-root theorem, including roots of a residual of degree one. Discard the 28 linear roots in \(E\) and the six real intervals already excluded. A generic residual supports every candidate; any other residual supports just its exact rational roots. Tally necessary support with at most four slots per noncentered profile and four centered slots total. No root outside \(E\) reaches 13 slots.

| Side | Adjusted three-spaces | Pencil bases | Rational roots with sufficient radius support outside \(E\) |
|---|---:|---:|---:|
| Above 1 | 1,998,828 | 6,298,298 | 0 |
| Below 1 | 2,291,789 | 7,286,272 | 0 |

The embedded affine rational exclusions are the reduced numerator/denominator pairs of the 28 linear factors in the same index checked by [the coefficient-height replay](symmetric-four-coefficient-height.md). Roots at \(t=0\) cannot be gap ratios. The projection uses exact signed 64-bit polynomial arithmetic and signed 128-bit rational-root evaluation. For example, a \(3\times3\) direction determinant has magnitude at most 48 and each pencil polynomial numerator coefficient at most 960, so the product difference residual has coefficients bounded by \(4\cdot192\cdot7680=5,898,240\). Root-test numerator and denominator divisors are no larger than this, and their degree-four homogeneous evaluation stays within the signed 128-bit range.

## Four-sum exact fibers

Use the [canonical four-space search](symmetric-cubic-four-sum-fibers.md), again replacing the cubic rank-injectivity argument with the rank-preservation hypothesis. The rank-four sum span determines all palette colors with a constant denominator and polynomial numerators of degree at most two. Every nonzero realized difference residual has degree at most three. Instead of extracting only irreducible cubics, list every positive rational root of the residuals via the rational-root theorem and accumulate its supported radius profiles with the generic profiles. Both real tail intervals are used. Every retained rational root is checked at its particular ordered palette and full list of eligible origin profiles; the positive-height and signed pair-distance tests of the [three-sum fiber replay](symmetric-cubic-three-sum-fibers.md) work with exact rational substitution in place of algebraic interval bisection.

| Side | Necessary rational guards | Distinct root-and-origin tests | Palette order fails | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|---:|
| Above 1 | 23 | 36,169 | 35,582 | 42 | 545 |
| Below 1 | 10 | 1,323 | 973 | 173 | 177 |

No fiber survives. Counts are not numbers of point sets.

## Replay

```sh
set -o pipefail
g++ -std=c++17 -O3 verify_symmetric_rational_three_sum_projection.cpp -o /tmp/e132-rat-three
/tmp/e132-rat-three
g++ -std=c++17 -O3 verify_symmetric_rational_four_sum_projection.cpp -o /tmp/e132-rat-four
/tmp/e132-rat-four | python verify_symmetric_rational_four_sum_fibers.py
```
