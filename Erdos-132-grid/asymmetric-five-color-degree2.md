# Five line distances from nonsymmetric AP-three anchors: degree two

**Theorem (computer-assisted).** In a planar set with at least 17 points and at most eight distances, suppose four collinear anchors have exactly five inter-anchor distances. Write their gaps, after reversal and scale if needed, as \((1,1,t)\) with \(t\ne1,2\), or \((1,t,1+t)\) with \(t\ne1\). Then \([\mathbf Q(t):\mathbf Q]\le2\).

This excludes the entire cubic stratum, improving the [cubic degree bound](asymmetric-five-color-degree3.md). It neither resolves the rational/quadratic ratios nor asserts that any are realizable.

## Setup

Use the five chambers, radius templates and generic affine traversal of the earlier bound. At least 13 points off the anchor line require at least seven distinct ordered triples of squared radii to the AP. At a cubic ratio all dependencies among the variable parts of actual constant AP rows lift generically, since their known polynomial terms have degree at most two. The old-only AP identities have zero height, and each proportional nonzero affine AP row class contains at most three ordered triples. Thus the projected rank of the constant AP equations is 2 or 3. A palette forcing equality of distinct squared colors, or forcing a zero color, cannot support an actual set.

## Constant rank two

Reuse the exact enumeration of rank-two AP sum spaces, with at least seven distinct AP triples. Write their Cramer pencils as \((Y_j+V_j z)/\Delta\), with \(\deg Y_j\le2\) and constant \(V_j,\Delta\). Each remaining equation has the form \(A_i(T)z+B_i(T)=0\) with degrees at most one and three. If every actual profile has \(A_i(t)=0\), every such \(A_i\) is identically zero, since \(t\) is cubic. Their \(B_i\)'s must either vanish identically or be multiples of the primitive cubic minimal polynomial. The replay below also checks this no-base branch directly by aggregating common cubic factors of the \(B_i\)'s for all \(A_i\equiv0\).

Otherwise select a base with \(A_i(t)\ne0\). This is any nonzero linear or constant \(A_i\), so the real specialization is safe. In that origin pencil all other realized rows have residual \(A_iB_j-A_jB_i\), of degree at most four. An irreducible cubic factor of a quartic residual has a rational linear complementary factor; exact rational-root search and division produce the cubic factor (or a reducible cubic overcount). Tally distinct AP triples per cubic together with every identically compatible triple. No cubic obtains seven distinct AP triples in either branch.

## Constant rank three

Three independent constant AP rows determine the eight palette entries as degree-two polynomials over a constant denominator. Group the normalized AP rows by their projected primitive direction. Enumerate all triples of independent projected directions and one affine row from each group. Cramer's rule gives a candidate palette. Drop identically zero or coincident colors and retain only palettes with at least seven distinct **symbolically compatible AP triples**, by exact substitution of their constant AP rows. All actual AP rows are included because their dependencies lift. Deduplicate exact normalized Cramer palettes.

For each remaining profile the other radius equation has degree at most three. A nonzero one vanishing at a cubic parameter must be a scalar multiple of its minimal polynomial. Count its AP-triple support together with all exact identity profiles. There are no supported cubic factors. If all realized rows are identities instead, the generic traversal rejects the palette.

The arithmetic of the rank-three search is integral: a primitive projected \(3\times3\) determinant has magnitude at most \(48\) and each cofactor at most 8. The rows are scaled by at most two, and the old squared colors have coefficients at most 16. The intermediate products of these small integer data fit signed 32-bit arithmetic.

## Counts and replay

| Chamber | Rank-two pencil bases | Rank-three bases before palette deduplication | Rank-three palettes with seven AP triples | Supported cubic guards |
|---|---:|---:|---:|---:|
| A: \(0<t<1\) | 162 | 8,038,896 | 204,842 | 0 |
| A: \(1<t<2\) | 293 | 8,120,371 | 206,693 | 0 |
| A: \(t>2\) | 185 | 8,284,205 | 132,431 | 0 |
| B: \(0<t<1\) | 90 | 7,957,862 | 198,621 | 0 |
| B: \(t>1\) | 90 | 7,957,862 | 201,149 | 0 |

```sh
node verify_asymmetric_five_color_generic.js
node verify_asymmetric_five_color_cubic_rank2.js
g++ -std=c++17 -O3 verify_asymmetric_five_color_cubic_rank3.cpp -o /tmp/e132-ap-three
/tmp/e132-ap-three
```
