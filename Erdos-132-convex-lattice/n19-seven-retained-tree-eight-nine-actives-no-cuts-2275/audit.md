# Independent internal referee report: seven retained vertices with extra fan leaves

**PASS for batch 2275.** Independent nonauthor forest referee (AI,
2026-12-13 UTC), not external peer review or formal verification.
This concerns exactly nineteen points, one nontrivial diameter tree on
eight or nine active vertices, seven retained, strict minimum gap and
no unit cuts between inactive sites. The hull size is unrestricted.
It uses neither an eight-hull theorem nor an occupied-jump result.

## Reviewed SHA-256

```
670176bd4be49ba4df0ac8d054013ff3511e88af6a4731815ff7e8e10b45207a  theorem.md
9d97aebc4681b1b76d84440254c85884a2154130a18271f29b694b135fce05d5  verify.py
b67cd434e50b46fc7fe084c8f9b56eb9a4cafe2c8d0e90db3dcd4c88f98b0bf0  replay.txt
```

The sorted raw concatenation is
`9422f7ebb3b2a0ac22697da1edd0990d605227ce380a8ee26d56d1762d718b5d`.
I reproduced the supplied transcript and checked the direct local
inputs against the public repository, using the cited order-nineteen
reduction and snapshot `80a05b8b122e08c8e101bdc3db31378aa12fe319`
for the relative references.

## Transfer and endpoints

* The insertion lists cover repeated pivots as well as neighboring
  splits. Pruned letters are still present for original marks and
  all minimum counts. A noncrossing disjoint unit and diameter
  require two diameter diagonals. Testing just this rule on all
  original nonedges recovers the six slots including actual fan
  hinges. In contrast the gap set is taken on the seven retained
  letters; none of those chords is a mark or a diameter.
* The initial bound D<1.2 uses only the five retained turns.
  In 1838 I used the local six-letter claim, which allows additional
  diameters. All three required gap chords are low, the three
  sites have the exact stated support sets, and the original
  ten or eleven inactive sites supply ten mutually low points,
  keeping all three doubles. The ratio condition follows from
  richness at every nondiameter length, not from a hull premise.
  I checked these readings in both orientations, with inserted
  letters eligible as members of the six.
* For m≤σ the active-to-inactive term can occur only at
  equality, on one mate ray, hence only for a leaf. Consecutive
  sibling edges cost at most u−v, even for two leaves inserted at
  one pivot. Three minimum neighbors in the supported layer
  would force neighboring normals separated by at least 120
  degrees. The three-contact bound at an unsupported site uses
  its own angular cells and the weaker D+2m<√3. The resulting
  integer upper bound is strictly under twenty on every mask.
* For m>σ I recovered the angle bounds by splitting just one
  turn and not applying a hinge inequality **across** the split.
  Each diameter admits another with no cross-diameter contact,
  checked on all insertion lists. This suffices for the
  three-disk contraction about a junction over the entire
  inactive hull. It justifies the short-level and attachment
  comparisons of 2218 and the one-step cap of 2230, including
  possible inactive sites on the hull (no hull count enters). The short graph costs at
  most 33+i. All selected seams therefore attach at the
  common minimum and have equal retained turns.
* In 2230's local argument the boundary-cycle contradiction uses
  only b≤11 and the new scale. The loss when two unsupported
  sites are adjacent uses i≤2, so no extra extreme point is
  required. Mixed contacts of an unsupported site count in its
  three-contact allowance, not in F. An attached neighbor of a
  selected seam in the supported minimum graph needs a common
  mate and a leaf. A terminal fan gives at most one slot even
  with several leaves, because the unit support arc has the seam
  at one end. I enumerated F, component count and sibling count
  explicitly rather than relying on the compressed inequalities.
* With two terminal insertions equality forces both slots to
  be used. The innermost subturn against the neighboring hinge
  has chord p, bounding every relevant leaf chord from below.
  The resulting lower and upper bounds on z are incompatible.
  For the four-run and bisected cases the needed comparisons
  of 2226 use only actual selected projections, the extra
  retained turn for the four-run equality case, and the low
  hinge chords from the six-letter reading. Neither the number
  of centers nor a nonvertex occupation assumption transfers.
* For the 82 zigzag masks there is a single ten-vertex path
  and all eight actives attach to distinct positions. Each
  diameter and each original unit gets its required separation
  by going along the path with one extra edge at each end.
  I generated all placements satisfying just the diameter
  constraints first (6, 152, 6 for split pivots 3, 4, 5);
  none survives the necessary unit and seam constraints.
  For a terminal insertion I retained its own original hinge.
  Comparing the first marked hinge with the second, or with
  the third if 25 is missing, forces the proper subturn at
  the indicated position. The ten conflicting
  selections drop out and each of the three remaining words
  occurs four times.

## Separate interval check

Run `python3 -IB diagnostic.py` and compare the output with
[diagnostic.txt](diagnostic.txt). No author code is imported. The
first screen contains 1,755 masks and the incidence screen 124.
For the twelve remaining terminal masks I independently covered
the three words using **sines of half-angles** in [0,1/2] rather
than quarter-angle tangents, trisection of the longer side rather
than alternating bisection, and integer intervals at scale 2⁴⁴.
The projected distance uses the rationalized expression
h/(cos(x/2)+√(cos²(x/2)−h)). Both ends of every subinterval are
included. I tested the ordinary equalities and selected disjoint
low intervals in decreasing lower-endpoint order. All boxes
closed, with maximum trisection depths 10, 15 and 10.
