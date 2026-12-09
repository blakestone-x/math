# Reflected seven-cycle: the A-short equals AD-skip-three shard

**Proposition.** A planar set determining at most eight distances and containing an exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk with \(q_a=f(a,d)\) has at most fifteen points. Thus this shard is excluded at seventeen points. This is not an exclusion of every smaller extension.

Use the [five one-parameter models](c7-four-deficits-2221-reflected-five-models.md), in particular its exact degree-eight radical model for \(A\)-short \(=AD\) with scale \(4\tau^2>0\). Its quadratic equation for \(C\), evaluated at \(C=1\), has value \((r-1)(4r^2+2r-1)\). The positive root is \(C<1\), so this value is negative and \(r>(\sqrt5-1)/4>3/10\). Thus the full physical radius range lies in \([3/10,1/2]\). The same polynomial model has exactly eight formal squared labels, all represented in the same scaled coordinates.

## Adaptive exact cover for a complete palette

If all eight formal labels are distinct, every extra point assigns one of them to each of anchors \(P_0,P_3,P_4\). These are noncollinear in a true support. On a rational parameter cell, evaluate the positive radical choices, anchor coordinates, squared labels and diameter by outward dyadic intervals. If a physical inequality or positive radicand is impossible throughout the cell, discard it. Otherwise, for all \(8^3\) assignments take interval Cramer enclosures from subtracting the squared-distance equations. Reject a box only if its first absolute distance, its diameter constraint, or one of its distances to the seven anchors cannot fit. Include the reference coordinate boxes themselves.

Merge any intersecting coordinate boxes, always retaining their bounding box and revisiting earlier boxes after growth. A cell is certified only if every final cluster's squared diameter is strictly below the least lower bound of an old squared label, and there are at most sixteen clusters. Then each cluster contains at most one actual point: distinct points in a complete-palette configuration are separated by at least the least old distance. Rank boundedness is pointwise on the cell; no compatibility among different candidate assignments is presumed.

Bisect otherwise, to depth 17. This certifies 754 cells, including 18 with no physical point, and the maximum cluster count among certified physical cells is fifteen. The 70 undecided smallest cells merge exactly into
\[
 [50629/163840,\ 101263/327680],\qquad[16381/32768,\ 1/2].
\]
These two narrow strips are not discarded or inferred safe by interpolation.

## Exact residual strips and incomplete palettes

Use the same preliminary interval reconstruction on each whole strip, but now retain the label assignments themselves. The two lists have 112 and 100 assignments, each with four symbolic reference identities removed. Every other assignment has a nonzero first absolute norm polynomial over the rational parameter field. Isolate its roots only in the corresponding strip. The two strips contribute one possible full-palette extension phase in total. Quadratic norm projections of all pairwise old label differences independently give eight possible palette-collision phases in the whole open radius interval; the first-distance strip phase is already in that list.

Evaluate these phases in the true positive radical tower by exact recursive signs as in [C-short \(=CC\)](c7-four-deficits-2221-reflected-c-cc.md). Four rows are outside the real radical domain, one has repeated deficits, and one row has a full palette but is not in the necessary strip-extension list (outside the strips the cover already applies). The two remaining supports have seven old labels. Enumerate all three-known-hit constructions at all 35 triples, and all 35 circumcenters to cover a repeated sole novel radius. Exact absolute tests and palette membership admit no new point at either support. Thus the full branch is bounded by fifteen.

**Replay.** `python c7-four-deficits-2221-reflected-a-ad.py | diff -u c7-four-deficits-2221-reflected-a-ad-replay.txt -` with Python 3 and SymPy 1.14. The [five-model verifier](c7-four-deficits-2221-reflected-five-models.py) is the companion check of its symbolic coordinate identities and field independence; the cap script itself has no imported companion dependency.
