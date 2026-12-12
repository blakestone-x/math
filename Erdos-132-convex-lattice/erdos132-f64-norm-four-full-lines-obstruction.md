# No four parallel full lines in the doubled norm residue

In the **all-root scalar-\(\mathbb F_8^\times\) palette** branch for a planar 17-point set in the split residue-\(\mathbb F_{64}\) model, use the [subfield norm-plane reduction](erdos132-f64-split-subfield-obstructions.md). Thus the occupied sites are a set \(S\subset E=\mathbb F_{64}\), edge hues are \(N(x+y)\in k^\times\) for \(k=\mathbb F_8\), and all seven hues occur. Assume eight actual squared colors, so one hue \(d\) has two actual colors and all other hues are monochromatic.

**Four parallel full \(\mathbb F_4\)-lines in a Hamming direction of \(d\) are impossible, even if cross edges of hue \(d\) are allowed.** This differs from the [analytic three-line obstruction](erdos132-f64-norm-full-line-incompatibility.md), which imposes no cross \(d\)-edges. In particular, a single Hamming direction contributes at most 22 edges of the doubled hue.

## The two necessary tests

Scale the chosen direction to \(L=\mathbb F_4\), which scales \(d\) to \(1\). Assume four full lines \(A_1,A_2,A_3,A_4\) of that direction are occupied. We apply two tests just to their 16 sites.

1. **Entirely monochromatic opposite pairs.** If the sites contain a binary parallelogram with directions independent over \(k\), the three hues of its opposite pairs cannot all differ from 1. If they did, all opposite pairs would have equal real lengths. The real quadruple would then be a rectangle, giving a Pythagorean relation between three scaled squared colors. Reducing that relation would contradict the nonzero polarized norm of the two independent directions, as in the subfield proof.
2. **Opposite pairs with exactly one possible split hue.** Fix \(w\in L^\times\). The four lines contain eight unordered edges of fixed difference \(w\), each of hue 1. For two such edges \(\{x,x+w\},\{y,y+w\}\), put \(v=x+y\). If \(v\notin w k\) and both \(N(v)\) and \(N(v+w)\) differ from 1, the two edges must get *different* actual colors. Otherwise, their opposite pair would have equal color, and the other two opposite pairs are monochromatic, giving the same rectangular contradiction. This makes a graph on the eight fixed-step edge tokens that must admit a two-coloring. Its condition is independent of the choice of token endpoints. Check it for each of the three \(w\in L^\times\).

Only necessity is used: a coloring satisfying any one step would not establish global realization or consistency across steps.

## Exact finite replay

Translate one full line to \(L\). There are 16 cosets of \(L\) in \(E\), so the other three give exactly \(\binom{15}{3}=455\) choices. For each, the checker directly tests all point triples for their affine fourth point to detect test 1. If test 1 passes it enumerates all 128 two-color assignments of the eight tokens up to swapping the color names, independently at each nonzero \(w\). The resulting counts are:

| Outcome | Choices |
|---|---:|
| Contains a forbidden parallelogram from test 1 | 35 |
| Passes test 1, but some step admits no two-color assignment | 420 |
| Passes both necessary tests | 0 |

The file \(\texttt{verify_f64_norm_four_full_lines_17.js}\) is standalone and verifies the field arithmetic, both subfields, normalization, and exact counts. No packages or inputs are needed. Its assignment enumeration does not use the prototype graph-bipartiteness algorithm.

## Per-direction bound

A Hamming direction partitions the 17 occupied sites into parallel lines. If it has at most two full lines, then it gives at most \(17+2\cdot2=21\) edges of hue \(d\), using \(\binom j2\le j\) for occupancy \(j\le3\). If it has three full lines, 12 sites contribute 18 edges. The remaining five sites occupy lines of size at most three, with at most four more edges (attained by occupancies \(3+2\)). Four full lines were excluded, so the general per-direction bound is 22.

Attaining 22 forces the occupancy pattern \(4+4+4+3+2\). The analytic three-line argument then gives a pair of full lines with four cross \(d\)-edges in one of the other two directions. There is also at least one edge in the last direction, by the ordinary 17-sites/16-lines pigeonhole argument. Thus attainment of 22 in any one direction requires at least 27 total edges of the doubled hue.

This excludes an occupancy pattern in the scalar-subfield all-root branch only. It does not rule out the branch as a whole or resolve either F64 or sextic geometry.
