# Neither five-actual-root palette is possible at a split residue-F8 place

**Reduction.** A hypothetical 17-point Erdős–Pach #132 counterexample with split metric at a dyadic place of residue \(\mathbb F_8\) cannot have exactly five actual root colors. We exclude both placements of the diameter with **two positive shoulders** at a minimum-root-degree pivot. The configuration with five frequent root colors and an empty shoulder is excluded separately by [the empty-shoulder theorem](rare-distance-split-F8-q5-empty-shoulders-17.md). There is no assumption that the dyadic base completion be unramified over \(\mathbb Q_2\). These proofs are restricted to the split residue-F8 type, not a general F8, sextic, or #132 closure.

## 1. Cap six and the three separate cases

Use the [split normalization](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md) and [core bounds](../Erdos-132-grid/rare-distance-core-exclusions.md). In the exact five-root palette there are three deeper colors, so an axis has at most seven points. The [axis-cap theorem](rare-distance-split-F8-q5-heptagon-axes-17.md) lowers this to six in either diameter placement: seven old points on an axis would be the regular heptagon, since the other seven-point three-distance model contains an equilateral triangle and split residue \(\mathbb F_8\) admits no primitive cube root. If the heptagon varies in the other coarse digit, its projection has seven distinct digits (reduction is injective on seventh roots), so an outsider sees at least six distinct root residues, impossible. If it occupies one site, all ten other points must be root to it by cap seven, and the four-cosine-level affine rigidity shows that at most eight outsiders can see the heptagon in a common palette of five squared colors. Only this axis cap is needed here; the additional six-vertex deletion claim of the axis-cap theorem is not used.

Let \(R\) count root pairs, \(D=136-R\), and \(t\) be the minimum root degree. The union of the two axes at a pivot has size at most \(6+6-1=11\), so \(t\ge6\). Also \(t\le\lfloor2R/17\rfloor\). Write \(A,B\) for the exclusive shoulder populations and \(C\) for the pivot site population. The two axes give
\[
       A+B+C=17-t,\qquad A+C,B+C\le6,\qquad
       A,B\ge11-t,\quad C\le t-5.
\]
The exhaustive split is:

1. **Diameter at root.** Four frequent colors and the diameter are root; three frequent colors are old. Thus \(76\le R\le82\), \(54\le D\le60\), and \(6\le t\le9\). In particular both shoulders are positive (each at least two). The present scan covers every such \(t\).
2. **Diameter deeper, both shoulders positive.** Five frequent colors are root; the deeper colors are two frequent colors and the diameter. Thus \(90\le R\le96\), \(40\le D\le46\), and \(6\le t\le11\). The present scan covers every such \(t\) with both shoulders positive.
3. **Diameter deeper, an empty shoulder.** The preceding [empty-shoulder theorem](rare-distance-split-F8-q5-empty-shoulders-17.md) excludes this case separately. No part of it is silently absorbed in the present scan.

## 2. Necessary exact residue caps, including the diameter

Every actual root color belongs to one root norm residue. For each active residue \(\lambda\), allocate \(f_\lambda\ge0\) actual frequent colors and \(d_\lambda\in\{0,1\}\) copies of the diameter indicator, with \(f_\lambda+d_\lambda\ge1\). The total is four frequent plus one diameter in case 1, and five frequent plus no diameter in case 2. Set \(L_\lambda=18f_\lambda+4d_\lambda\); their sum is the above lower bound on \(R\). For \(E_\lambda\) the root edges counted so far in a residue and \(D_{\rm part}\) the current deeper edges, a necessary upper test is
\[
          E_\lambda\le L_\lambda+\min(6,D_{\max}-D_{\rm part}).
\]
Indeed the other residues need at least their respective lower bounds, the eventual \(R\) is at most six above its lower bound, and its eventual value is at most \(136-D_{\rm part}\). Both restrictions remain safe as more points are added.

A **root-residue common-neighbor cap** applies to each pair of distinct physical points. For any center pair, a candidate common neighbor has its two squared radii drawn from the same permitted exact colors. Each ordered pair of radii corresponds to two circles with distinct centers, with at most two intersections. If both radii are \(\Delta\), the distance between the two intersections, when both exist, is
\[
              2\sqrt{\Delta^2-e^2/4}\ge\sqrt3\,\Delta>\Delta
\]
for the distance \(e\le\Delta\) of the centers. So at most one such intersection can belong to the actual point set. This gives the following caps for the **whole graph of that residue**:

| Exact colors in a residue | Common-neighbor cap |
|---|---:|
| Diameter alone | 1 |
| One frequent color alone | 2 |
| One frequent color and the diameter | 7 |
| Two frequent colors | 8 |
| Three or more colors | No imposed cap |

A pair in two different digit sites tests the intersection of their residue neighborhoods. If both centers belong to the same site, one tests the site's full residue neighborhood, and the test is applied only if its weight is at least two (the physical centers are still distinct). A candidate neighbor site contributes its full population if adjacent in the indicated residue. When adding new supported sites, all weights already assigned stay fixed; any fixed pair's common-neighbor population can only increase, and new center pairs can only increase the maximum over pairs. Hence an allocation rejected by the computed cap can never be restored by adding sites. No square-free large biclique obstruction is used, and no frequency lower-bound test is needed because no complete weights are found.

## 3. Weighted enumeration with six-point axis caps

Normalize a pivot and one site on each positive shoulder to \((0,0),(0,1),(1,0)\). This places 1 in the active root palette. Every other shoulder digit belongs to the palette (its product with the normalized opposite shoulder is itself), and every product between the two shoulder digit sets must belong to the palette. For each \(1\le h\le5\) enumerate size-\(h\) palettes containing 1 up to Frobenius. Enumerate all normalized shoulder digit sets meeting the product condition, keeping one order under swapping axes. Then enumerate every positive weighting of the pivot and shoulders satisfying the inequalities in Section 1 for the chosen \(t\).

An outside candidate has both coordinates nonzero and every nonzero product with the pivot and shoulders in the palette. Recursively choose outside sites in digit order, requiring the product with every previously chosen site to be either zero (deeper) or in the palette. Assign each selected site a positive weight at once and enforce original row/column cap six. Exact counts are maintained: adding a site of weight \(w\) adds \(w\) times the preexisting population along its two axes plus \(\binom w2\) to \(D_{\rm part}\), and products to existing sites supply their weighted root counts. A point in a site of weight \(w\) with axis populations \(r,c\) has exactly \(r+c-w-1\) deeper neighbors, so test this is never more than \(16-t\); along an extension it cannot decrease. The code bounds possible remaining outside population by the available axis capacities in either coordinate, and rejects a prefix when its exact counts violate every possible color allocation by Section 2. Completion requires \(t\) outsiders and the indicated lower \(D\) bound. The upper \(D\) bound is maintained during the traversal. Everything is computed in the polynomial field \(\mathbb F_2[Z]/(Z^3+Z+1)\).

The [standalone verifier](verify_split_F8_q5_positive_shoulders_17.js) hard-checks all 20 root-diameter \((h,t)\) counters and all 30 positive-shoulder deeper-diameter counters. It finds zero complete profiles in all cases. The largest single branch uses 42,383 recursive nodes when the diameter is root, or 72,283 when it is deeper. Counts are for normalized necessary descriptions, not real configurations.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_split_F8_q5_positive_shoulders_17.js

Optional argument \(\texttt{root}\) or \(\texttt{deeper}\) selects the corresponding positive-shoulder branch. The deeper-diameter empty case is replayed by the two independent commands in [its own note](rare-distance-split-F8-q5-empty-shoulders-17.md). Together with the earlier [exclusion of more than five actual colors at the root](rare-distance-split-F8-six-frequent-fewer-residues-17.md), this leaves at most four actual root colors in the restricted split residue-F8 local type.
