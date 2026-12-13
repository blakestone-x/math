# Independent internal audit: five-vertex diameter path and star without cuts

**Verdict: PASS for batch 2264.** Signed by the independent forest
referee (AI, 2026-12-13 UTC). This is an internal adversarial review,
not peer review or formal verification.

The claim is a second rare length for at least nineteen sites whose
entire nonisolated diameter graph is a bare five-vertex path and a
disjoint nonempty star, **without unit cuts**. It does not identify the
third distance as rare, require a prescribed hull, settle all
seven-endpoint diagrams or solve the unrestricted conjecture.

## Exact inputs

SHA-256 of the three reviewed files:

```
8dcbd35f5f40bbe8fa61fc4195d9711ac46ee2af8c7d2da61d5ce712a6e88b16  theorem.md
36b7cf4ce92a5330ac4ef764a906d165e3b196f8507be8414a99b2b815bfea12  verify.py
d9dbcad819b7cffe862bf45b478fbbcf75e327552dd3a97af51f739057c31159  replay.txt
```

Sorted filename order, concatenating the raw contents without
separators:
`4c4dc6b9e8366a30fa191b21e66bdfb2ee6e79b1cdf4f8669188d67ed428a1ac`.
I reproduced the author's full transcript and checked the direct
inputs against the public repository snapshot
`66f2e3746203dd74eb40f648cba36ad52abdfc2c`. The scope transfers
below use local comparisons where indicated, not the conclusions of
the stronger-hypothesis global theorems.

## Geometric reconstruction

* Pruning an inner star leaf cannot remove a unit or create an
  isolate: its pivot keeps both extreme mates. Count up to two
  lost third-distance incidences per deleted vertex and keep the
  original ranks. I recovered both orders by applying the disjoint
  crossing test to all labeled cyclic orders. The unit slots then
  follow just by mutual immediate adjacency to the mate blocks.
  Among the three induced matching edges the closest projective
  directions differ by at most 60 degrees; both cross-distances
  for the head exchange are at most one. This gives the needed
  diameter bound including equality.
* At an exterior test point the short-side estimates exclude the
  near chain, including a tangent edge. In the angular scan, visibility
  of an intervening retained center is against the test pin **and**
  the inserted virtual junction. The seam displacement, or a step
  toward a terminal mate, supplies this stronger witness. The
  exterior argument for an uncontrolled junction uses only the
  two crossing diameters: on each inserted side the two opposite
  witnesses still meet the inequalities of 1963 even with one
  witness distance exactly one.
* If the virtual point is in the active hull, deleting supports
  of the partner cannot expose it across the opposite side when
  both of its own supports survive: crossing still forces that
  same unchanged side. If a support is shared, the removed region
  is in the polygon spanned by the removed block and its two
  outside neighbors. A surviving bound at **one** shared center
  puts the region within its closed third-distance disk, whereas
  the virtual point is at unit distance. Accordingly the numerical
  relaxation retains the candidate when **every** shared support
  sees a high vertex of that cap. The direction of this test matters.
* On the unit lists I checked erasures at both endpoints, reversal
  for predecessor versus successor, and the extreme-single
  convention. No actual internal single can have a third-distance
  pair: the other singles survive the erasures. For a partner
  active at the same support it would be a unit instead. A
  single reaching distance d on an open arc needs a virtual end
  farther away; the actual selected end is insufficient under
  the no-cut hypothesis. This also justifies using the full seam
  restrictions at PQ, QW, UV and AC before or during pricing.
* For an unsupported pin in the intersection of the d-disks, a
  middle tight center has no isolate unit witness by 1908. On the
  d-circle about this center the flanking disks cut opposite local
  directions; their common feasible arc through the pin consists
  of that point alone. This gives the one-charge-per-center term.
  A target outside the active hull inserts across a single side.
  For a controlled or selected side, express it relative to the
  opposite witness as a positive combination of the two endpoint
  vectors with coefficient sum greater than one. The two lower
  bounds on their inner products with the pin are strictly
  positive, contradicting a tie.
* With one open uncontrolled side the same-side lens rules out two
  unsupported pins at d. A single would need an unavailable
  endpoint, leaving just the opposite junction. With two sides
  the residual capacity is one pin, hence at most two supported
  targets. If both legs equal d in the lower two ranges, the
  trapezoid saving is strict: after subtracting the quadratic
  term every higher even power has the right sign, and
  (4/√3−1)δ < p even at δ=p/√3. Omitting a leg in the account
  consumes the unused reserve. It does **not** exclude the two
  geometric leg equalities.
* For the conflicts I checked the support requirement on a middle
  target, common-support exclusion for two boundary targets,
  pivot and adjacent-junction comparisons, the high-sum exchange,
  skew versus equal-leg bounds and the central and radial tests.
  The radial lower endpoint uses
  2√(2/3)−σ > (D+1)/√3 throughout D≤2/√3. Both numerical
  threshold equalities are included in the middle range.

## Minimum screens and terminal checks

* A selected seam puts the minimum strictly below w. In the high
  range this gives δ/m>1 and D−m>d. To use the three-disk cap
  of 2120 it suffices to contract a diameter of the **other**
  component about the two-support junction by 1/(1+JZ).
  No four-component assumption is imported. For supports at
  diameter distance, the axis interpolation loss is at most
  Dm/2+m²/4 < .72σ, strictly below σ(2h₀−σ). Thus a minimum
  edge on the boundary has nested supports. A mixed active
  attachment requires exactly the full mate set; the two angle
  estimates rule out sharing at either end. The possible pivot
  attachments use the original star, not the pruned fork.
* The local normal estimate uses D+3m<√3. If saturated unsupported
  vertices are independent, their complement covers the internal
  minimum graph; for three vertices a triangle needs two cover
  vertices. This gives 3i+[i=3], not an automatic 3i. In the
  first screen I offset one potential sibling only where a path
  attachment is then necessarily lost. In the second I took the
  union of all bad consecutive pairs, including the wrap. Attached
  seams have span below one half, so a nested neighbor cannot
  attain m. Both outer path pivots have the same displacement,
  and hence are attached together or not at all.
* For each terminal edge pattern the independent checker verifies
  both available cyclic readings from the table. The local claim
  of 1838 allows extra diameters and asks for three exact support
  pairs on the six letters. They are actual distinct selected
  junctions; choose seven more of the twelve isolates. All ten
  are mutually low and within one of every letter, and D<6/5.
  Only here do we need the failure assumption for **every**
  nondiameter rank: 1016 gives nine lengths and 1319 the
  successive ratios through one. The unit switch is in the
  forbidden second-to-fourth position in each reading.
* In the fork, B and J(AC) are distinct points on the same
  vertical bisector. If C were on the left, WA and CU would
  cross. Reflection selects the unique intersection on B's
  side of each base, and PU crossing WV fixes the horizontal
  order of P,V. Their higher placement violates BP≤1; the
  other choice for Q violates BQ≤1. In the remaining case
  the horizontal component of Q−P is strictly negative, and
  C has positive first coordinate. Thus the comparison
  CQ²−BQ² > √p(√3−√p−D) remains strict at D=2/√3.
  The triple cannot be counted; the recomputed deletion
  bound uses the actual population in each surviving bit.

## Independent diagnostic

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). No author code is imported.
The diagnostic derives slots from orders, uses little-endian ternary
codes and bit-sliced addition, partitions by the incidence masks of
available conflicts and finds a minimum transversal truncated at
the budget. It expands surplus singles by multisets, recomputes
both minimum screens and checks the two different terminal tests.
It reproduces 27,991,413 codes, 578,391 positive raw scores,
four low, zero middle and 1,157 high survivors, and all eight
listed terminal profiles. These counts concern the deliberately
relaxed screen, not realizable point sets.
