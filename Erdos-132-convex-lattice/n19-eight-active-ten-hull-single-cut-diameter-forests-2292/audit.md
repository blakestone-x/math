# Independent internal audit: one cut on a ten-vertex hull

**PASS, batch 2292.** Independent forest referee (AI, 2026-12-13 UTC).
Scope: nineteen sites, exactly ten strict hull vertices, eight
diameter endpoints, one isolate-isolate unit pair. This excludes
failure of two-distance rarity **apart from the original six-vertex
path plus a disjoint edge**. It does not resolve that graph, other
hull or active counts, or the full conjecture. This is internal
mathematical review, not external peer review or formal verification.

## Inputs and reproduction

SHA-256 in the specified input order:

```
b0450c889afe63e25a31fe69e2a1a51517a912c3c422357a660c996c2a3ca865  theorem.md
c4e217382706d7e5f0f47ad5df0c4f7453b4c6301d746cf09633fae16a154356  selected.md
98b0066022b76eb2c12b36c943907a96833cefcdc8b11d0c1d7805a532c4682e  ordinary.md
7d5d0799ff8a3adab035a12b9c780fcddfdb5fdd573dd0085e0cd8a505afc7b7  verify.py
269ece0ec095366b23e0496e6a8baf60ed12e7f232877ee484225f89b72e25f5  replay.txt
```

Their concatenation hashes to
`46e97f3b6517ede565a8d4f5ed7525a8802e57745f8d0373f231dd26d53e79f9`.
I replayed the supplied verifier cold and matched its transcript
exactly. All twenty cited files in the dependency list matched
their Git blobs at `f196da350964c0326a3d28a24d208aecae734571`.
I checked the scopes and reconstructed the local transfers; this
does not claim to reverify every earlier proof recursively.

Run `python3 -IB diagnostic.py` with assertions and compare
to [diagnostic.txt](diagnostic.txt). My code imports no author
verifier. The tests below support the geometric proof; the
intervals are not a sampling argument.

## Original reduction

* The reduction in 2199 supplies a forest and the strict low
  deficit. The argument needs at most seven subunit labels,
  not that all seven occur. Filling by smaller halves preserves
  1319's ratio condition. Four components fit 2072, and three
  components fit 2183 or 2180; 2215, 2223 and 2244 handle the
  indicated stars, a genuine double star with a star, the
  short connected trees and a four-vertex path with a star.
  In particular the only cut cannot occupy two opposed jumps.
* The cut and its two chains are actual by 1960. Fan-interior
  leaves are not discarded from the incidence budget. On the
  retained graph a double's slot must be consecutive by 2255 §2,
  and its supports lie on the same side of the cut. Two unit-circle
  intersections could not both be present. Thus the count is
  e + 4−f + 1 + 9−i + s+o. The four arms are accounted for
  independently. The 1838 local test allows extra diameters:
  omitting the unused cut end leaves ten mutually low sites.
  When using a cut end itself as a double, the opposite one
  is removed and the span is tested low. No reading needs two
  such cut ends.
* The directed cells progress through a half-turn between
  opposite cut directions. The sum-vector comparisons use
  unit cross legs at the cut and at the vacant component
  transition. The hinge deficit has derivative of the sign
  of cos(a+b/2) and its product bound follows from the stated
  logarithmic concavity and the decrease of the cosine factor.
  In the five-turn product the two nonadjacent odd-even terms
  have product at least τ⁴. An independent positive arcsine
  series with integer lower square roots checks the four
  scale bounds; even the smallest margin exceeds 169
  microradians.
* Rather than enumerating the proposed step words, I generated
  spanning bipartite edge sets on every split of the eight
  active positions, filtered crossings and component diameters,
  and found 56 labeled placements giving 17 representatives.
  I used changes at fan turns and simultaneous steps for marks
  and tried the assignments of three disjoint diameters to the
  six role names in both orientations. The original 18,824
  incidence rows reduce to 2,261, 295 and 14 for i=0,1,2.
  The diagnostic checks the exceptional selection patterns,
  supports, hinges and local witness availability.

## Selected seams

* A selected seam gives m<w strictly. The local tests in
  2106 §1 suffice without a global sibling assumption. For
  B the tangent inequality holds even with the other cut
  endpoint as support. The normal bounds D+m and D+2m are
  below √3. The skipped-vertex and three-neighbor tests of
  2249 §2 therefore apply; no path-specific count from that
  paper is needed. A minimum cycle would need two paths of
  at least six steps around the cut. If m<σ the active-inactive
  contribution vanishes and at most nineteen minimum pairs
  remain. Otherwise the cone from a fixed active vertex has
  width below sixty degrees. At most two inactive neighbors
  can lie within w and only one at m. Since w<2m/√3, short
  edges among inactives cannot cross or contain another
  site. Triangulation with b strictly exposed points gives
  the claimed bound, hence at most 39 pairs within w and
  only one realized short label. This also rules out silently
  counting a selected seam at some larger short length.
* The use of 2221(a) for connected r≥7 needs a real disjoint
  witness diameter at every edge. Excluding a retained edge
  and the adjacent path indices leaves at least three indices
  in at most two runs. For a pruned spoke the retained pivot
  and its neighbors suffice to discard. Each witness endpoint
  is then within one of both original ends and any inactive
  pair. This proves precisely the weighted-contraction input
  used in 2221; no other use of multiple components occurs
  there. The cover subtraction pays the possible single
  I–I edge. Neither a cut site nor an ordinary double can be
  an image. The count gives α+k≤2i+ε−1 as stated.
* At r=6 I did **not** use the weighted witness for an arbitrary
  central edge. For i=0 both required sibling edges force
  terminal fans. At a terminal pivot, a nonmate support with
  UR≤1 would split an angle greater than 150 degrees into
  angles totaling at most π/2−m/2 + π/3+.08m. If UR=D,
  the opposite retained end edge supplies the needed witness
  even if R is an added leaf. The height is above .76 and
  the drop below 1.3ξ, giving JY less than 1.65ξ<σ. The
  contraction keeps both witnesses in the three unit disks
  of 2120 §1 with separation greater than one, impossible.
  Only these restricted witnesses were needed in my direct
  six-position check.
* A sibling edge with both images on its support can only
  use outward signs: equal signs give m/D, inward signs less.
  The outward chord exceeds m exactly when z>m. Its outer
  cap admits no third inactive, since ψ<2Δ gives squared
  separation less than (m/D)² to the nearer end. Thus this
  is an actual missing cyclic adjacency in B. Two such
  consecutive edges require incompatible offsets at the
  shared leaf; disjoint pairs cost distinct adjacencies.
* For r=6,i=1 the four occupied pivots furnish four radial
  projections. Reading (0,2,4,1,3,5) on these retained
  letters is legitimate in 1838, and the four-step chords
  are low by the cut. These facts give the seven-label
  comparison of 2226 §3.1. In the W<L possibility the
  extra two labels would force G(G(L))=tL, contradicting
  its square by (1+t)m². In the W=L case it is the two
  cut turns, not an extra retained turn, that give D<1.16
  and the violated first ratio.
* The two-component path-length counts use D>8m and 7m<1.
  With two missing B adjacencies at i=1, all actives must
  attach and no ordinary double is possible. In the remaining
  three words the potential sibling pair is absent or its
  selected span equals a selected long-path span greater
  than w. With i=2 the cut occupies both extreme positions,
  leaving no room for the required image span. I also checked
  the disjoint index span obstructions by direct enumeration.
* For the terminal split the marked 11001 case forces turns
  two and four equal by the two unsplit intervening hinges,
  impossible at the unselected attached pivot. For the other
  cases the equal turns two steps apart give the four-step
  chord 2z cos((λ+v)/2)<1 and z<.619. At a shared support
  the angular displacement κ<Δ/2 preserves the strict order
  of attached mates. The arcs of the actual disk intersection
  then order the entire boundary population because all its
  sites are images or full-arm cut ends. Ptolemy for the
  nonleaf pair and their other mates gives PQ≥p; if their
  images were minimum neighbors then PQ/m≤z+D/(D−m)<√3+m.
  This excludes both specified nonleaf adjacencies as well
  as the separate sibling debit.
* In the internal split the marked actual hinges use **27
  and 47**, not the retained shortcuts. Both adjacent turns
  are unsplit, so the two subturns are λ/2. The common chord
  to the inserted leaf exceeds w and all eight labels of
  2226 §3.2 occur on the stated five retained letters,
  three projections and the leaf. In the eight-vertex path
  the two all-marked strings selecting both parities force
  uniform turns and cannot survive. In the other strings
  an omitted hinge is precisely at a selected-selected join
  when one is missing, and the shorter turns have a common
  value. Deleting the image of 6 or 3 replaces two missing
  adjacencies by another: its two neighboring **pivots**
  are selected. The four-step chord exceeds 3m, still above
  m after the two displacements. I enumerated 12 terminal
  split and 92 bare path support/omission profiles; every
  one has the asserted cyclic order and ≥3 missing gaps.

## No selected seam

* The four cross distances for 15 and 48 are low. Their
  midpoint identity gives D²≤2d²<1+d². Each active vertex
  belongs to a seam, and the near intersection is within
  one of **all** inactives by the comparison with its pivot.
  Thus 1899 can scan the entire H polygon from a high ray.
  At a pin on a hull side neither of that side's ends
  can tie d. The ordered erasures use the short arc inside
  the partner's d-disk. A single cannot participate from
  the interior of a row of singles: every one of them
  survives for any partner other than their support.
* The opposite matching witnesses on an ordinary active
  side satisfy the local inequalities of 1963, including
  the cross bounds. On a seam the diametral pivot's disk
  supplies the stronger midpoint bound. This locates a
  unit contact in the active polygon angle. The 2210
  controller comparison is strict by interpolation between
  the unit step and the crossed unit leg; extending from
  that step to its mate does not decrease the distance.
  For a single the opposite bound is an actual junction
  or arm within d of every E site. Thus ties require the
  seam pivot's support, not just a virtual candidate.
* I tested **all 3,432 untruncated seven-single allocations
  per orientation**. For each I built all nineteen neighbor
  sets and unit rows, scanned the unordered pairs and erased
  high neighbors directly at both ends. This gives exactly
  the eight terminal allocations of the supplied replay.
  Each has upper bound twenty and needs 14, 58 and the pair
  of ordinary junctions, so all three equal d.
* The first quadrilateral has product of bases p+δ; the
  second has product p. The cut and the two selected doubles
  use the inward intersections, as the outward ones miss
  the opposite disks. Expanding the first height gives
  p=ab′/2+2(1−R(a))(1−R(b′)), so δ/p>.86. For the second,
  rationalizing h′−R(u₀) yields numerator 2u₀v₀−v₀²
  over 4(h′+R(u₀)); its correction after adding 1−R(v₀)
  is nonpositive when u₀≥v₀, including equality. This
  gives δ/p<1/√3, a strict contradiction independent of m.
