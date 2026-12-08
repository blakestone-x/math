# Proper binary palette span is impossible also in the mixed seven-hue F64 branch

**Restricted exclusion.** Consider a hypothetical 17-point Erdős–Pach counterexample in the split unramified dyadic residue-\(\mathbb F_{64}\) model. Assume **all pairs are root**, and the eight actual squared colors occupy seven active product residues. Thus exactly one hue \(d\) carries two actual colors and every other hue is monochromatic. The binary affine palette span cannot be proper. Along with the [all-monochromatic trace-hyperplane exclusion](erdos132-f64-all-root-trace-hyperplane-mono-exclusion.md) and the [at-least-seven-hue theorem](erdos132-f64-all-root-at-least-seven-residues.md), this forces full binary affine span in any remaining all-root case. It says nothing about full-span cases, deeper layers, or sextic closure.

## Trace-hyperplane model

Use \(q(x,y)=xy\) on \(E^2\), with \(E=\mathbb F_{64}\). The preceding binary-span result shows that a proper palette span would be a binary linear hyperplane and that the translated site span \(W\) would be binary six-dimensional and maximal totally singular for \(Q_\ell(x,y)=\operatorname{Tr}(\ell xy)\). Rescale the second coordinate to set \(\ell=1\); this only permutes product hues by one common nonzero scalar.

The first projection has rank \(j=5\) or \(6\) because it contains 17 distinct digits. Its image \(X\) is \(E\) for \(j=6\); when \(j=5\), a trace-preserving change \((x,y)\mapsto(ax,a^{-1}y)\) normalizes \(X\) to \(H=\ker\operatorname{Tr}\). The vertical kernel is \(X^\perp\), by inclusion under the polar form and dimension. Thus \(W\) is specified by an alternating binary form \(A(x,x')=\operatorname{Tr}(xL(x'))\), where \(L:X\to E/X^\perp\) is the graph map modulo that kernel. Every alternating form gives the corresponding candidate \(W\). We enumerate \(2^{10}\) forms for \(j=5\) and \(2^{15}\) for \(j=6\); the checker reconstructs both available projections, including both vertical choices when \(j=5\). Their ranks are \(5/5\) (868 eligible forms) and \(6/6\) (13,888 eligible forms). To see the equality of eligible ranks, the second projection has dimension \(\operatorname{rank}A+(6-j)\), with \(\operatorname{rank}A\) even, and must be at least five.

## Monochrome fixed-difference token bound with one mixed hue

Fix a nonzero step \(w\in W\) whose hue \(q(w)\) is not \(d\) or zero. An unordered \(w\)-pair inside \(W\) is a token \(\{x,x+w\}\), i.e. a coset in \(W/\langle w\rangle_{\mathbb F_2}\). For two distinct tokens represented at difference \(z\), their cross pair products are \(q(z),q(z+w)\). These must both be nonzero in an all-root support. In addition, one of the following must hold:
\[
 z\in E w,\qquad q(z)=d,\qquad q(z+w)=d .
\]
Indeed otherwise the four sites form a binary parallelogram in independent \(E\)-directions and all three opposite pairs have monochromatic hues. The real quadruple would have all opposite lengths equal, hence be a rectangle. Its Pythagorean relation would reduce to \(q(w)+q(z)+q(w+z)=0\), but this equals \(w_x z_y+w_y z_x\ne0\). This is the same geometric identity used in the all-monochromatic step cap, now permitting either cross hue to be mixed.

Declare the two tokens compatible when they pass the nonzero test and at least one of the three alternatives. This is a translation-invariant graph on the 32 cosets under binary addition in \(W\). To bound a physical collection of same-step pairs, translate one token to zero; the rest must form a clique within its neighbors. Test this small neighbor graph exactly, stopping at a clique of seven neighbors because there are at most eight disjoint \(w\)-pairs on 17 points. This is an upper bound, not an assertion that a passing token clique is physically realizable. For a step of mixed hue \(d\) we instead use the unqualified upper bound eight.

For each hue sum the resulting step caps. We first use the looser, cheaper degree bound (one plus the zero-token neighbor count, capped at eight) in place of the exact token clique bound. For mixed hue \(d\) its bound is \(8|\{w:q(w)=d\}|\); fewer than three such differences cannot meet the minimum 22 pairs of that hue. For a mono frequent hue use the exact clique bounds to test capacity 18 after the degree screen; a possible mono diameter uses only the looser degree capacity threshold 4, an intentional relaxation.

If \(d\) contains the diameter and one frequent color, it needs capacity at least 22 and **six** mono hues need capacity at least 18. If \(d\) contains two frequent colors, it needs capacity at least 36 and **five** mono hues need capacity at least 18, along with a distinct mono diameter of capacity at least 4. These are necessary windows, not frequency realizations.

## Small palette list inside the trace model and exhaustive product graphs

For each passing \(W,d\), enumerate the seven-hue palettes given by the two lists: \(d\) plus any six high-capacity mono hues, or \(d\) plus five high-capacity mono hues and a distinct mono hue with degree capacity at least 4 when the mixed bound reaches 36. The initial mixed-step threshold ensures the first branch has capacity at least 22. Skip those \(W\) whose whole nonzero product set lies in \(\mathbb F_8^\times\), since their actual palette lies there and the independently proved scalar-subfield all-root closure applies (before normalization by \(\ell\), these are still scalar copies). Require full affine spans over \(\mathbb F_4,\mathbb F_8\) and binary affine span of size 32 in the normalized trace hyperplane. Every actual palette in this remaining branch is covered.

In each surviving graph translate one selected site to zero, which preserves \(W\) and every product. The other 16 sites would have to form a clique from neighbors of zero, adjacent when their binary difference has a hue in the list. Use the exact greedy-color prefix clique bound from the earlier pair-palette scan. This intentionally allows any actual metric realization or color assignment compatible with the product graph; no lift conditions are imposed on the terminal candidates.

| First/second binary projection ranks | Eligible forms | Mixed-hue choices with at least 3 steps | After degree screen | After exact token caps | Forms represented | Scalar norm choices skipped |
|---|---:|---:|---:|---:|---:|---:|
| \(5/5\) | 868 | 8,474 | 2,912 | 12 | 3 | 0 |
| \(6/6\) | 13,888 | 134,806 | 62,293 | 2,506 | 196 | 49 |

After the scalar skip there are 57,093 palette descriptions; 44,982 meet the three affine-span tests. Among these, 3,969 have maximum product clique size 4, and 41,013 have maximum size 16. None admit 17. The exact token searches visit 11,503,413 nodes and the palette graph searches visit 771,470 nodes, with explicit abort bounds. These are small graphs inside fixed, fully parameterized trace spaces; there is **no** loop over ambient seven-hue palettes.

Run \(\texttt{node verify_f64_all_root_trace_hyperplane_mixed_17.js}\), standalone without inputs. The code asserts the finite-field arithmetic, projection ranks and sizes, all threshold counts, capacity and graph node counts, and zero completions.
